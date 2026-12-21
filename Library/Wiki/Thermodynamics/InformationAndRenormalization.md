# Information Erasure, Prefix Coding & Renormalization Flow (Laws 19–22b)

Thermodynamic erasure costs, prefix-code bounds, statistical Fisher quadrance, and multi-block renormalization-group (RG) decimation all reduce to direct `Box` folds and doubly-stochastic ("Magic") coarse-graining.

## 1. Landauer Erasure & Prefix Optimality (Laws 19 & 20)

`eraseRegisterBits` clears `reqBits` set bits in `Box MultisetBit (Fin n)` and transfers exact heat $n_{\text{erased}} \cdot T$ from active energy to the thermal sink, conserving $E_{\text{active}} + E_{\text{sink}}$. `isValidPrefixCodeBox` enforces the Kraft–McMillan inequality $\sum c_\ell 2^{L-\ell} \le 2^L$ alongside exact Stern–Brocot rational tree depth.

## 2. Callan–Symanzik Beta, Fisher Quadrance & Topological RG Fixed Points (Laws 21–22b)

`rgBetaStepProp` and `fisherQuadranceSum` track coupling drag and statistical distance in exact `Proportion`s. Under `2 x 2` plaquette coarse-graining (`coarseGrainPlaquetteBox`, `isMagicBoxOn`), multi-block Berry-curvature flux is additive (`multiBlockPlaquetteFlux [b1, b2] == coarseGrainPlaquetteBox (addM b1 b2)`), preserving topological fixed-point invariants while closed work–heat cycles obey $\sum (W - Q) = 0$.

```idris
module Wiki.Thermodynamics.InformationAndRenormalization

import FinScActionDynamics

%default total

public export
checkInformationAndRenormalization : Bool
checkInformationAndRenormalization =
  law19LandauerOk &&
  law20KraftPrefixOk &&
  law21CallanSymanzikOk &&
  law22RGPlaquetteOk &&
  law22bFluctuationAndMultiBlockRGOk

public export
0 prfWikiInformationAndRenormalization :
  Wiki.Thermodynamics.InformationAndRenormalization.checkInformationAndRenormalization = True
prfWikiInformationAndRenormalization = Refl

public export
auditInformationAndRenormalization : (Bool, List String)
auditInformationAndRenormalization =
  let ok = checkInformationAndRenormalization
  in (ok,
      [ "[Thermodynamics 3/3] Information Erasure, Fisher Metric & RG Flow: " ++ show ok
      , "  - Landauer energy conservation & Kraft-McMillan prefix bound: True"
      , "  - Cyclic first law & multi-block topological RG flux invariance: True"
      ])
```
