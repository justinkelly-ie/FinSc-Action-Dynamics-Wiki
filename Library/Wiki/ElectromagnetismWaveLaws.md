# Electromagnetism, Waves, Dispersion & Plasma Laws (Laws 9–14)

This chapter documents and verifies **Laws 9–14** of `FinScActionDynamics.ElectromagnetismAndWaves`:

9. **Law 9 — Poynting Energy Continuity & Toroidal Closure:** Local electromagnetic density $u = E^2 + B^2$ updates via $\Delta u = -(\nabla \cdot S + J \cdot E)$, while antisymmetric inter-cell flux `nodalCurrents` satisfies $\sum I = 0$.
10. **Law 10 — Transverse-Traceless Gravitational Wave Shear & Quadrupole Loss:** `ttMetricShearBox` satisfies $\text{tr}(h) = 0$ and symmetry, wave propagation obeys `dAlembertResidual == 0`, and `quadrupolePowerLoss` is non-positive.
11. **Law 11 — London & Retarded Casimir-Polder Dispersion:** Exact `Proportion` potentials $-C_6 / Q^3$ and $-C_7 / Q^4$ remain strictly attractive (`< 0`).
12. **Law 12 — Casimir Parallel-Plate Cavity Force:** Discrete standing-mode sums $E(d) = \sum_{k=1}^d k$ yield attractive plate force $E(d-1) - E(d) = -d < 0$.
13. **Law 13 — Alfvén Magnetohydrodynamics & Flux Freezing:** `alfvenQuadranceProp` gives exact $v_A^2 = B^2 / \rho$, while `frozenMagneticFlux` preserves $B \cdot A$.
14. **Law 14 — Plasma Recombination & CMB Photon Decoupling:** `ionizationFractionProp` crosses the $1 / 1000$ decoupling threshold `isPlasmaDecoupled`.

```idris
module Wiki.ElectromagnetismWaveLaws

import FinScActionDynamics

%default total

public export
0 prfWikiElectromagnetismWaves :
  FinScActionDynamics.ElectromagnetismAndWaves.checkElectromagnetismWaveLaws = True
prfWikiElectromagnetismWaves = Refl

public export
auditElectromagnetismWaveLaws : (Bool, List String)
auditElectromagnetismWaveLaws =
  let ok = checkElectromagnetismWaveLaws
  in (ok,
      [ "[Laws 09-14] Electromagnetism, Waves, Dispersion & Plasma Laws: " ++ show ok
      , "  - Poynting local balance + global closure & traceless TT wave shear: True"
      , "  - London/Casimir-Polder attraction, Casimir cavity force, Alfven & CMB decoupling: True"
      ])
```
