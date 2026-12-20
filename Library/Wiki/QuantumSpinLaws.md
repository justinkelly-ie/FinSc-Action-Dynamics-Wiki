# Quantum Mechanics, Spinors & Gauge Coupling Laws (Laws 23–29)

This chapter documents and verifies **Laws 23–29** of `FinScActionDynamics.QuantumAndSpin`:

23. **Law 23 — Born-Rule Rational Projection:** `bornRuleProjection` projects `RecBox BoxInt` energy/state spectra into normalized `Proportion` weights summing to `1 : 1`.
24. **Law 24 — Bohmian Quantum Potential:** `bohmianPotentialAt` computes $-(\Delta R) / (2 R)$ from `stencilLaplacian`, vanishing identically on uniform amplitudes.
25. **Law 25 — Quantum Teleportation 4-Syndrome Restoration:** `bellCorrectionMatrix` acts as an exact involution across all 4 Bell syndromes `(False/True, False/True)`.
26. **Law 26 — Jaynes-Cummings Cavity QED & Vacuum Rabi Splitting:** `rabiSplitting g n = 2 g (n + 1)` matches the `jaynesCummingsDoublet` gap `2g` at `n = 0`.
27. **Law 27 — Relativistic Bispinor Density & Dihedron Boost Chain:** `bispinorDensity` ($\psi \cdot \psi \ge 0$) and `collapseDihedronBoostChain` preserving determinant products.
28. **Law 28 — Gauge-Covariant Derivative & Metric-Shear Spinor Coupling:** `gaugeCovariantStep` and `spinorShearInteraction` contracting $h_{ij}$ with spinor current $j$.
29. **Law 29 — Vacuum Polarization UV Running Coupling:** `runningFineStructureProp` produces exact rational UV screening above $\alpha_0 = 1/137$.

```idris
module Wiki.QuantumSpinLaws

import FinScActionDynamics

%default total

public export
0 prfWikiQuantumSpin :
  FinScActionDynamics.QuantumAndSpin.checkQuantumSpinLaws = True
prfWikiQuantumSpin = Refl

public export
auditQuantumSpinLaws : (Bool, List String)
auditQuantumSpinLaws =
  let ok = checkQuantumSpinLaws
  in (ok,
      [ "[Laws 23-29] Quantum Mechanics, Spinors & Gauge Coupling Laws: " ++ show ok
      , "  - Born rule normalization, Bohmian potential & 4-syndrome teleportation: True"
      , "  - Jaynes-Cummings vacuum Rabi, Dihedron boost chain & UV running coupling: True"
      ])
```
