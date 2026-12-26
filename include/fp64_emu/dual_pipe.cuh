#ifndef FP64_EMU_DUAL_PIPE_CUH
#define FP64_EMU_DUAL_PIPE_CUH

// Optional host-side dual-pipe scheduler requiring CCCL Runtime headers.
// The core arithmetic and math headers in include/fp64_emu/ require only the CUDA Toolkit.

#include "detail/config.cuh"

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

// Estimates emulated blocks/SM that fit alongside nat_bps native blocks/SM.
FP64_EMU_NODISCARD inline int
co_resident_emu_blocks(int nat_max_bps, int emu_max_bps, int nat_bps) noexcept {
    if (nat_max_bps <= 0 || emu_max_bps <= 0) return 1;
    int clamped_nat = (nat_bps < nat_max_bps) ? nat_bps : (nat_max_bps - 1);
    if (clamped_nat <= 0) return emu_max_bps;
    int rem = (emu_max_bps * (nat_max_bps - clamped_nat)) / nat_max_bps;
    return rem > 0 ? rem : 1;
}

// Runs a persistent native-FP64 worker grid on aux_stream_ concurrently with an emulated-FP64
// worker grid on main_s, sharing a work-stealing counter in d_next_.
//
// Member order ensures d_next_ enqueues stream-ordered deallocation on aux_stream_ before
// aux_stream_ is destroyed.
class runner {
   private:
    cuda::device_ref dev_;
    int num_sms_;
    cuda::stream aux_stream_;
    cuda::event ev_start_;
    cuda::event ev_done_;
    cuda::device_buffer<int> d_next_;

   public:
    explicit runner(cuda::device_ref device, std::size_t num_counters = 0)
        : dev_(device),
          num_sms_(cuda::device_attributes::multiprocessor_count(device)),
          aux_stream_(device),
          ev_start_(device),
          ev_done_(device),
          d_next_(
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
        return dev_;
    }

    FP64_EMU_NODISCARD int multiprocessor_count() const noexcept {
        return num_sms_;
    }

    // Returns true when total_blocks is large enough to saturate SMs across both pipes rather
    // than running latency-bound in a single native wave.
    FP64_EMU_NODISCARD bool
    should_use_dual_pipe(int total_blocks, int min_blocks_per_sm = 4) const noexcept {
        return total_blocks > num_sms_ * min_blocks_per_sm;
    }

    void ensure_counters(cuda::stream_ref main_s, std::size_t n) {
        if (d_next_.size() >= n) return;
        ev_start_.record(main_s);
        aux_stream_.wait(ev_start_);
        d_next_ = cuda::make_buffer<int>(
            aux_stream_, cuda::device_default_memory_pool(dev_), n, cuda::no_init
        );
        ev_done_.record(aux_stream_);
        main_s.wait(ev_done_);
    }

    template <typename KernelFn>
    FP64_EMU_NODISCARD int
    max_blocks_per_sm(KernelFn kernel, int block_size, std::size_t dyn_smem = 0) const {
        int bps = 0;
        // No CCCL Runtime C++ equivalent for occupancy queries.
        cudaError_t err =
            cudaOccupancyMaxActiveBlocksPerMultiprocessor(&bps, kernel, block_size, dyn_smem);
        if (err != cudaSuccess) {
            throw std::runtime_error(
                std::string("cudaOccupancyMaxActiveBlocksPerMultiprocessor failed: ") +
                cudaGetErrorString(err)
            );
        }
        return bps;
    }

    // Exact SM co-residency budget when native and emulated kernels hit different bottlenecks
    // (e.g., native SMEM-limited vs emulated register-limited): computes the maximum emulated
    // blocks/SM that fit alongside `nat_bps` native blocks in registers, shared memory, and
    // threads/SM.
    template <typename NatKernel, typename EmuKernel>
    FP64_EMU_NODISCARD int co_resident_blocks(
        NatKernel k_nat,
        int nat_block,
        int nat_bps,
        EmuKernel k_emu,
        int emu_block,
        std::size_t nat_dyn_smem = 0,
        std::size_t emu_dyn_smem = 0
    ) const {
        cudaFuncAttributes nat_attr{};
        cudaFuncAttributes emu_attr{};
        if (cudaFuncGetAttributes(&nat_attr, k_nat) != cudaSuccess ||
            cudaFuncGetAttributes(&emu_attr, k_emu) != cudaSuccess) {
            return co_resident_emu_blocks(
                max_blocks_per_sm(k_nat, nat_block, nat_dyn_smem),
                max_blocks_per_sm(k_emu, emu_block, emu_dyn_smem),
                nat_bps
            );
        }
        // Warp register allocation granularity on Blackwell (sm_120) is 8 regs/thread.
        auto align8 = [](int r) {
            return ((r + 7) / 8) * 8;
        };
        auto align1024 = [](std::size_t b) {
            return ((b + 1023u) / 1024u) * 1024u;
        };

        const int sm_regs = cuda::device_attributes::max_registers_per_multiprocessor(dev_);
        const int sm_threads = cuda::device_attributes::max_threads_per_multiprocessor(dev_);
        const int sm_blocks = cuda::device_attributes::max_blocks_per_multiprocessor(dev_);
        const auto sm_smem = static_cast<std::size_t>(
            cuda::device_attributes::max_shared_memory_per_multiprocessor(dev_)
        );

        // Model per-SMSP register file partitioning (4 partitions/SM on sm_120) so high-register
        // 1-warp CTAs do not over-subscribe individual SMSPs and serialize the second stream.
        constexpr int kSmspCount = 4;
        const int smsp_regs = sm_regs / kSmspCount;
        const int nat_warps_blk = (nat_block + 31) / 32;
        const int emu_warps_blk = (emu_block + 31) / 32;
        const int nat_regs_warp = align8(nat_attr.numRegs) * 32;
        const int emu_regs_warp = align8(emu_attr.numRegs) * 32;
        const int nat_total_warps = nat_bps * nat_warps_blk;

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

        const std::size_t nat_smem_blk = align1024(nat_attr.sharedSizeBytes + nat_dyn_smem);
        const std::size_t emu_smem_blk = align1024(emu_attr.sharedSizeBytes + emu_dyn_smem);

        const int rem_threads = sm_threads - nat_bps * nat_block;
        const int rem_blocks = sm_blocks - nat_bps;
        const std::size_t used_smem = static_cast<std::size_t>(nat_bps) * nat_smem_blk;
        if (by_regs <= 0 || rem_threads <= 0 || rem_blocks <= 0 || used_smem >= sm_smem) return 1;
        const std::size_t rem_smem = sm_smem - used_smem;

        int by_smem = (emu_smem_blk > 0u) ? static_cast<int>(rem_smem / emu_smem_blk) : sm_blocks;
        int by_threads = rem_threads / emu_block;
        int emu_max = max_blocks_per_sm(k_emu, emu_block, emu_dyn_smem);
        return std::max(
            1,
            std::min(
                std::min(emu_max, by_regs), std::min(std::min(by_smem, by_threads), rem_blocks)
            )
        );
    }

    void reset_counters(cuda::stream_ref main_s, std::size_t count = 1) {
        cuda::fill_bytes(main_s, cuda::std::span<int>{d_next_.data(), count}, 0);
    }

    FP64_EMU_NODISCARD int* counter_ptr(std::size_t idx = 0) noexcept {
        return d_next_.data() + idx;
    }

    template <typename LaunchNat, typename LaunchEmu>
    void launch_dynamic(cuda::stream_ref main_s, LaunchNat&& launch_nat, LaunchEmu&& launch_emu) {
        ensure_counters(main_s, 1);
        reset_counters(main_s, 1);
        int* ctr = counter_ptr(0);
        ev_start_.record(main_s);
        aux_stream_.wait(ev_start_);
        // Launch the smaller native grid on main_s (no cross-stream wait) so it occupies its
        // reserved SM slots first, while the emulated grid fills the remaining SM capacity.
        launch_nat(main_s, ctr);
        launch_emu(aux_stream_, ctr);
        ev_done_.record(aux_stream_);
        main_s.wait(ev_done_);
    }

    template <typename LaunchNat, typename LaunchEmu>
    void launch_pair(
        cuda::stream_ref main_s,
        int nat_blocks_per_sm,
        int emu_blocks_per_sm,
        LaunchNat&& launch_nat,
        LaunchEmu&& launch_emu
    ) {
        ev_start_.record(main_s);
        aux_stream_.wait(ev_start_);
        // Launch the smaller native grid on main_s (no cross-stream wait) so it occupies its
        // reserved SM slots first, while the emulated grid fills the remaining SM capacity.
        launch_nat(main_s, num_sms_ * nat_blocks_per_sm);
        launch_emu(aux_stream_, num_sms_ * emu_blocks_per_sm);
        ev_done_.record(aux_stream_);
        main_s.wait(ev_done_);
    }

    // Single-stream launch helper for intra-CTA warp-specialized dual-pipe kernels:
    // resets counter 0 on main_s and runs one kernel with zero cross-stream event syncs.
    template <typename LaunchFn>
    void launch_fused(cuda::stream_ref main_s, LaunchFn&& launch_fn) {
        ensure_counters(main_s, 1);
        reset_counters(main_s, 1);
        launch_fn(main_s, counter_ptr(0));
    }

    // Launches disjoint native-FP64 and emulated-FP64 grids concurrently with zero atomics.
    template <typename LaunchNat, typename LaunchEmu>
    void launch_split(cuda::stream_ref main_s, LaunchNat&& launch_nat, LaunchEmu&& launch_emu) {
        ev_start_.record(main_s);
        aux_stream_.wait(ev_start_);
        launch_nat(main_s);
        launch_emu(aux_stream_);
        ev_done_.record(aux_stream_);
        main_s.wait(ev_done_);
    }
};

}  // namespace fp64_emu::dual_pipe

#endif  // FP64_EMU_DUAL_PIPE_CUH
