#ifndef FP64_EMU_DUAL_PIPE_CUH
#define FP64_EMU_DUAL_PIPE_CUH

// Host-side dual-pipe work-stealing scheduler built on CCCL Runtime.

#include <fp64_emu/detail/config.cuh>

#include <cuda/algorithm>
#include <cuda/buffer>
#include <cuda/devices>
#include <cuda/memory_pool>
#include <cuda/std/span>
#include <cuda/stream>

#include <cstddef>
#include <stdexcept>
#include <string>

namespace fp64_emu::dual_pipe {

#if defined(__CUDACC__) || defined(__CUDA__)
// Loops over [0, total) in contiguous tile_size chunks claimed dynamically via atomicAdd.
// Both barriers are required to prevent a WAR race on s_base and caller shared memory.
template <typename Fn>
FP64_EMU_DEVICE void for_each_tile(int* counter, int total, int tile_size, Fn&& fn) noexcept {
    __shared__ int s_base;
    while (true) {
        if (threadIdx.x == 0) s_base = atomicAdd(counter, tile_size);
        __syncthreads();
        const int base = s_base;
        if (base >= total) break;
        fn(base);
        __syncthreads();
    }
}

// Warp-level dynamic work-stealing loop for intra-CTA warp-specialized dual-pipe kernels.
// Lane 0 of each warp claims the next `tile_size` items via atomicAdd and broadcasts across
// the warp via __shfl_sync (no __syncthreads and no shared memory required).
template <typename Fn>
FP64_EMU_DEVICE void for_each_warp(int* counter, int total, int tile_size, Fn&& fn) noexcept {
    const int lane = static_cast<int>(threadIdx.x & 31);
    while (true) {
        int base = 0;
        if (lane == 0) base = atomicAdd(counter, tile_size);
        base = __shfl_sync(0xFFFFFFFFu, base, 0);
        if (base >= total) break;
        fn(base, lane);
    }
}

// Bounded warp-level work-stealing loop: uses atomicCAS so warps exiting at `claim_limit`
// never advance `*counter` past `claim_limit`, letting a faster concurrent stream on the same
// counter claim the reserved tail `[claim_limit, total)` without skipping any tile.
template <typename Fn>
FP64_EMU_DEVICE void
for_each_warp_bounded(int* counter, int claim_limit, int tile_size, Fn&& fn) noexcept {
    const int lane = static_cast<int>(threadIdx.x & 31);
    while (true) {
        int base = claim_limit;
        if (lane == 0) {
            int cur = atomicAdd(counter, 0);
            while (cur < claim_limit) {
                const int prev = atomicCAS(counter, cur, cur + tile_size);
                if (prev == cur) {
                    base = cur;
                    break;
                }
                cur = prev;
            }
        }
        base = __shfl_sync(0xFFFFFFFFu, base, 0);
        if (base >= claim_limit) break;
        fn(base, lane);
    }
}
#endif

// Estimates emulated blocks/SM that fit alongside native_blocks_per_sm native blocks/SM.
FP64_EMU_NODISCARD inline int co_resident_emu_blocks(
    int native_max_blocks_per_sm,
    int emulated_max_blocks_per_sm,
    int native_blocks_per_sm
) noexcept {
    if (native_max_blocks_per_sm <= 0 || emulated_max_blocks_per_sm <= 0) return 1;
    int clamped_nat = (native_blocks_per_sm < native_max_blocks_per_sm)
                          ? native_blocks_per_sm
                          : (native_max_blocks_per_sm - 1);
    if (clamped_nat <= 0) return emulated_max_blocks_per_sm;
    int rem = (emulated_max_blocks_per_sm * (native_max_blocks_per_sm - clamped_nat)) /
              native_max_blocks_per_sm;
    return rem > 0 ? rem : 1;
}

namespace detail {

// Restores the caller's CUDA current device around C runtime calls that lack explicit device args.
class scoped_device_guard {
   private:
    int prev_device_ = 0;
    bool switched_ = false;

   public:
    explicit scoped_device_guard(int target_device) {
        if (cudaGetDevice(&prev_device_) == cudaSuccess && prev_device_ != target_device) {
            if (cudaSetDevice(target_device) == cudaSuccess) {
                switched_ = true;
            }
        }
    }
    ~scoped_device_guard() {
        if (switched_) {
            (void)cudaSetDevice(prev_device_);
        }
    }
    scoped_device_guard(const scoped_device_guard&) = delete;
    scoped_device_guard& operator=(const scoped_device_guard&) = delete;
};

}  // namespace detail

// Runs a persistent native-FP64 worker grid concurrently with an emulated-FP64 worker grid,
// sharing a work-stealing counter in work_counters_.
//
// Member order ensures work_counters_ enqueues stream-ordered deallocation on aux_stream_ before
// aux_stream_ is destroyed.
class runner {
   private:
    cuda::device_ref device_;
    int sm_count_;
    cuda::stream aux_stream_;
    cuda::event ev_start_;
    cuda::event ev_done_;
    cuda::device_buffer<int> work_counters_;

   public:
    explicit runner(cuda::device_ref device, std::size_t num_counters = 0)
        : device_(device),
          sm_count_(cuda::device_attributes::multiprocessor_count(device)),
          aux_stream_(device),
          ev_start_(device),
          ev_done_(device),
          work_counters_(
              cuda::make_buffer<int>(
                  aux_stream_,
                  cuda::device_default_memory_pool(device),
                  num_counters,
                  cuda::no_init
              )
          ) {}

    runner(const runner&) = delete;
    runner& operator=(const runner&) = delete;
    runner(runner&&) = default;
    runner& operator=(runner&&) = default;
    ~runner() = default;

    FP64_EMU_NODISCARD cuda::device_ref device() const noexcept {
        return device_;
    }

    FP64_EMU_NODISCARD int multiprocessor_count() const noexcept {
        return sm_count_;
    }

    // Returns true when total_blocks is large enough to saturate SMs across both pipes rather
    // than running latency-bound in a single native wave.
    FP64_EMU_NODISCARD bool
    should_use_dual_pipe(int total_blocks, int min_blocks_per_sm = 4) const noexcept {
        return total_blocks > sm_count_ * min_blocks_per_sm;
    }

    void ensure_counters(cuda::stream_ref main_stream, std::size_t n) {
        if (work_counters_.size() >= n) return;
        ev_start_.record(main_stream);
        aux_stream_.wait(ev_start_);
        work_counters_ = cuda::make_buffer<int>(
            aux_stream_, cuda::device_default_memory_pool(device_), n, cuda::no_init
        );
        ev_done_.record(aux_stream_);
        main_stream.wait(ev_done_);
    }

    template <typename KernelFn>
    FP64_EMU_NODISCARD int
    max_blocks_per_sm(KernelFn kernel, int block_size, std::size_t dyn_smem = 0) const {
        detail::scoped_device_guard dev_guard(device_.get());
        int blocks_per_sm = 0;
        // No CCCL Runtime C++ equivalent for occupancy queries.
        cudaError_t err = cudaOccupancyMaxActiveBlocksPerMultiprocessor(
            &blocks_per_sm, kernel, block_size, dyn_smem
        );
        if (err != cudaSuccess) {
            throw std::runtime_error(
                std::string("cudaOccupancyMaxActiveBlocksPerMultiprocessor failed: ") +
                cudaGetErrorString(err)
            );
        }
        return blocks_per_sm;
    }

    // Exact SM co-residency budget when native and emulated kernels hit different bottlenecks
    // (e.g., native SMEM-limited vs emulated register-limited): computes the maximum emulated
    // blocks/SM that fit alongside `native_blocks_per_sm` native blocks in registers, shared
    // memory, and threads/SM.
    template <typename NatKernel, typename EmuKernel>
    FP64_EMU_NODISCARD int co_resident_blocks(
        NatKernel native_kernel,
        int native_block_size,
        int native_blocks_per_sm,
        EmuKernel emulated_kernel,
        int emulated_block_size,
        std::size_t native_dynamic_smem = 0,
        std::size_t emulated_dynamic_smem = 0
    ) const {
        detail::scoped_device_guard dev_guard(device_.get());
        cudaFuncAttributes nat_attr{};
        cudaFuncAttributes emu_attr{};
        if (cudaFuncGetAttributes(&nat_attr, native_kernel) != cudaSuccess ||
            cudaFuncGetAttributes(&emu_attr, emulated_kernel) != cudaSuccess) {
            return co_resident_emu_blocks(
                max_blocks_per_sm(native_kernel, native_block_size, native_dynamic_smem),
                max_blocks_per_sm(emulated_kernel, emulated_block_size, emulated_dynamic_smem),
                native_blocks_per_sm
            );
        }
        // Warp register allocation granularity on sm_80+ is 8 regs/thread (256 regs/warp).
        auto align8 = [](int r) {
            return ((r + 7) / 8) * 8;
        };
        auto align1024 = [](std::size_t b) {
            return ((b + 1023u) / 1024u) * 1024u;
        };

        const int sm_regs = cuda::device_attributes::max_registers_per_multiprocessor(device_);
        const int sm_threads = cuda::device_attributes::max_threads_per_multiprocessor(device_);
        const int sm_blocks = cuda::device_attributes::max_blocks_per_multiprocessor(device_);
        const auto sm_smem = static_cast<std::size_t>(
            cuda::device_attributes::max_shared_memory_per_multiprocessor(device_)
        );

        // Model per-SMSP register file partitioning (4 partitions/SM on sm_80+) so high-register
        // 1-warp CTAs do not over-subscribe individual SMSPs and serialize the second stream.
        constexpr int kSmspCount = 4;
        const int smsp_regs = sm_regs / kSmspCount;
        const int nat_warps_blk = (native_block_size + 31) / 32;
        const int emu_warps_blk = (emulated_block_size + 31) / 32;
        const int nat_regs_warp = align8(nat_attr.numRegs) * 32;
        const int emu_regs_warp = align8(emu_attr.numRegs) * 32;
        const int nat_total_warps = native_blocks_per_sm * nat_warps_blk;

        int by_regs = sm_blocks;
        if (emu_regs_warp > 0) {
            if (emu_warps_blk == 1) {
                int total_emu_warps = 0;
                for (int p = 0; p < kSmspCount; ++p) {
                    const int nat_w = (nat_total_warps + (kSmspCount - 1) - p) / kSmspCount;
                    const int rem = smsp_regs - nat_w * nat_regs_warp;
                    if (rem > 0) total_emu_warps += rem / emu_regs_warp;
                }
                by_regs = total_emu_warps;
            } else {
                const int emu_w_per_smsp = (emu_warps_blk + kSmspCount - 1) / kSmspCount;
                int min_blks = sm_blocks;
                for (int p = 0; p < kSmspCount; ++p) {
                    const int nat_w = (nat_total_warps + (kSmspCount - 1) - p) / kSmspCount;
                    const int rem = smsp_regs - nat_w * nat_regs_warp;
                    const int blks_p = (rem > 0) ? (rem / (emu_w_per_smsp * emu_regs_warp)) : 0;
                    if (blks_p < min_blks) min_blks = blks_p;
                }
                by_regs = min_blks;
            }
        }

        const std::size_t nat_smem_blk = align1024(nat_attr.sharedSizeBytes + native_dynamic_smem);
        const std::size_t emu_smem_blk =
            align1024(emu_attr.sharedSizeBytes + emulated_dynamic_smem);

        const int rem_threads = sm_threads - native_blocks_per_sm * native_block_size;
        const int rem_blocks = sm_blocks - native_blocks_per_sm;
        const std::size_t used_smem = static_cast<std::size_t>(native_blocks_per_sm) * nat_smem_blk;
        if (by_regs <= 0 || rem_threads <= 0 || rem_blocks <= 0 || used_smem >= sm_smem) return 1;
        const std::size_t rem_smem = sm_smem - used_smem;

        int by_smem = (emu_smem_blk > 0u) ? static_cast<int>(rem_smem / emu_smem_blk) : sm_blocks;
        int by_threads = rem_threads / emulated_block_size;
        int emu_max =
            max_blocks_per_sm(emulated_kernel, emulated_block_size, emulated_dynamic_smem);
        return std::max(
            1,
            std::min(
                std::min(emu_max, by_regs), std::min(std::min(by_smem, by_threads), rem_blocks)
            )
        );
    }

    void reset_counters(cuda::stream_ref main_stream, std::size_t count = 1) {
        cuda::fill_bytes(main_stream, cuda::std::span<int>{work_counters_.data(), count}, 0);
    }

    FP64_EMU_NODISCARD int* counter_ptr(std::size_t idx = 0) noexcept {
        return work_counters_.data() + idx;
    }

    void prepare_counters(cuda::stream_ref main_stream, std::size_t count) {
        ensure_counters(main_stream, count);
        reset_counters(main_stream, count);
    }

    template <typename LaunchNat, typename LaunchEmu>
    void launch_dynamic_at(
        cuda::stream_ref main_stream,
        std::size_t counter_idx,
        LaunchNat&& launch_nat,
        LaunchEmu&& launch_emu
    ) {
        int* ctr = counter_ptr(counter_idx);
        ev_start_.record(main_stream);
        aux_stream_.wait(ev_start_);
        launch_nat(main_stream, ctr);
        launch_emu(aux_stream_, ctr);
        ev_done_.record(aux_stream_);
        main_stream.wait(ev_done_);
    }

    template <typename LaunchNat, typename LaunchEmu>
    void
    launch_dynamic(cuda::stream_ref main_stream, LaunchNat&& launch_nat, LaunchEmu&& launch_emu) {
        prepare_counters(main_stream, 1);
        launch_dynamic_at(
            main_stream,
            0,
            static_cast<LaunchNat&&>(launch_nat),
            static_cast<LaunchEmu&&>(launch_emu)
        );
    }

    template <typename LaunchNat, typename LaunchEmu>
    void launch_pair(
        cuda::stream_ref main_stream,
        int nat_blocks_per_sm,
        int emu_blocks_per_sm,
        LaunchNat&& launch_nat,
        LaunchEmu&& launch_emu
    ) {
        ev_start_.record(main_stream);
        aux_stream_.wait(ev_start_);
        // Launch the smaller native grid on main_stream (no cross-stream wait) so it occupies its
        // reserved SM slots first, while the emulated grid fills the remaining SM capacity.
        launch_nat(main_stream, sm_count_ * nat_blocks_per_sm);
        launch_emu(aux_stream_, sm_count_ * emu_blocks_per_sm);
        ev_done_.record(aux_stream_);
        main_stream.wait(ev_done_);
    }

    // Single-stream launch helper for intra-CTA warp-specialized dual-pipe kernels:
    // resets counter 0 on main_stream and runs one kernel with zero cross-stream event syncs.
    template <typename LaunchFn>
    void launch_fused(cuda::stream_ref main_stream, LaunchFn&& launch_fn) {
        ensure_counters(main_stream, 1);
        reset_counters(main_stream, 1);
        launch_fn(main_stream, counter_ptr(0));
    }

    // Launches disjoint native-FP64 and emulated-FP64 grids concurrently with zero atomics.
    template <typename LaunchNat, typename LaunchEmu>
    void
    launch_split(cuda::stream_ref main_stream, LaunchNat&& launch_nat, LaunchEmu&& launch_emu) {
        ev_start_.record(main_stream);
        aux_stream_.wait(ev_start_);
        launch_nat(main_stream);
        launch_emu(aux_stream_);
        ev_done_.record(aux_stream_);
        main_stream.wait(ev_done_);
    }
};

}  // namespace fp64_emu::dual_pipe

#endif  // FP64_EMU_DUAL_PIPE_CUH
