# Thermodynamics, Statistical Mechanics & Information Laws (Laws 15–22)

This chapter documents and verifies **Laws 15–22** of `FinScActionDynamics.ThermodynamicsAndInfo`:

15. **Law 15 — Multi-Sector Helmholtz Free Energy:** `helmholtzFreeEnergyBox temp uW sW cnt` computes $(U - T S) \cdot \text{cnt}$ as a pure `Box` inner product.
16. **Law 16 — Jarzynski Work–Free-Energy Equality:** `dissipatedWork`, `fluctuationDissipationWork`, and normalized `jarzynskiEnsembleRatio` via `homogPolyShare`.
17. **Law 17 — Crooks Fluctuation Path-Reversal Invariant:** Forward/backward work symmetry ($w_F + w_B = 0$) and exact rational forward/backward path ratio.
18. **Law 18 — Onsager Reciprocity & Entropy Production:** `isOnsagerReciprocalBox` (`isSymNested`) and non-negative `entropyProductionRateBox` (`metricQuadrance`).
19. **Law 19 — Landauer Information Erasure Cost:** `eraseRegisterBits` erases `Box MultisetBit (Fin n)` bits while conserving `activeE + sinkE`.
20. **Law 20 — Kraft-McMillan Prefix Optimality & Stern-Brocot Depth:** `isValidPrefixCodeBox` over `Box BoxInt Nat` length histograms and total `sternBrocotDepth`.
21. **Law 21 — Callan-Symanzik Beta Drag & Fisher Information Quadrance:** `rgBetaStepProp` and `fisherQuadranceSum` over `Box BoxInt k`.
22. **Law 22 — 2x2 Plaquette RG Coarse-Graining & Magic Scale Invariance:** `coarseGrainPlaquetteBox` and `isMagicBoxOn` identity operator verification.

```idris
module Wiki.ThermodynamicsInfoLaws

import FinScActionDynamics

%default total

public export
0 prfWikiThermodynamicsInfo :
  FinScActionDynamics.ThermodynamicsAndInfo.checkThermodynamicsInfoLaws = True
prfWikiThermodynamicsInfo = Refl

public export
auditThermodynamicsInfoLaws : (Bool, List String)
auditThermodynamicsInfoLaws =
  let ok = checkThermodynamicsInfoLaws
  in (ok,
      [ "[Laws 15-22] Thermodynamics, Statistical Mechanics & Information Laws: " ++ show ok
      , "  - Helmholtz F=U-TS, Jarzynski normalization & Crooks reversal: True"
      , "  - Onsager reciprocity, Landauer erasure conservation, Kraft prefix & RG plaquette: True"
      ])
```
