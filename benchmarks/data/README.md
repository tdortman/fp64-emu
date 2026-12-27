# Benchmark Data Provenance

## `Cu_u6.eam`

- **Description:** Embedded Atom Method (EAM) interatomic potential tabulation for copper (Cu), "Universal 6" parameterization.
- **Reference:** J. B. Adams, S. M. Foiles, and W. G. Wolfer, *"Self-diffusion and impurity diffusion of fcc metals using the five-frequency model and the Embedded Atom Method"*, Journal of Materials Research **4**(1), 102–112 (1989).
- **Upstream source:** Distributed as a standard reference potential with Mantevo `miniMD` (Sandia National Laboratories, LGPL-3.0-or-later; byte-identical to `ref/Cu_u6.eam`) and LAMMPS (`potentials/Cu_u6.eam`, GPL-2.0) / NIST Interatomic Potentials Repository.
- **Usage in this repository:** Used verbatim as the EAM force-field input for `benchmarks/bench_minimd.cu`, `benchmarks/detail/minimd/cpu_ref.hpp`, and `tests/test_accuracy_apps.cu` (`MiniMdTest`).
