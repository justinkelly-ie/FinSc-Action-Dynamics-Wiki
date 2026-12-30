# Dispersion Forces, Multipole PolyNumbers, Casimir Cavities & Plasma (Laws 11–14)

Long-range dispersion potentials, multipole expansions, cavity mode sums, MHD flux freezing, and plasma recombination all evaluate cleanly in exact `Proportion` and `PolyNumber` (`Box BoxInt Nat`) arithmetic.

## 1. London, Casimir–Polder & Multipole `PolyNumber`s (Laws 11 & 11b)

- **Dispersion Forces:** `londonDispersionProp` ($-C_6 / Q^3$) and `casimirPolderProp` ($-C_7 / Q^4$) remain strictly negative (`< 0`) in exact rational `Proportion`.
- **Multipole `PolyNumber`s:** Encoding monopole, dipole, and quadrupole moments into `PolyNumber = Box BoxInt Nat` (`multipolePoly = fromListBox`) gives `isPolyNumber` certification, additive evaluation `evalPolyAt (p1 + p2) u == evalPolyAt p1 u + evalPolyAt p2 u`, exact algebraic differentiation `derivePoly`, and Cauchy product degree additivity (`polyDegree (p1 * p2) == 4`).

## 2. Casimir Cavity, Alfvén MHD & CMB Decoupling (Laws 12–14)

Regularized $(3+1)$D Casimir parallel-plate pressure `casimirPlatePressureProp` ($-C_{\text{Cas}} / d^4$) is strictly attractive (`< 0`) and obeys exact inverse-quartic plate-separation scaling ($2^4 P(2) = P(1)$, $3^4 P(3) = P(1)$, matching `casimirForceDistanceExponent = 4`); Alfvén speed quadrance $B^2/\rho$ and frozen flux $B \cdot A$ stay exact; and `ionizationFractionProp` tracks plasma recombination across the $1/1000$ decoupling threshold.

```idris
module Wiki.Electromagnetism.DispersionCavitiesAndPlasma

import FinScActionDynamics

%default total

public export
checkDispersionCavitiesAndPlasma : Bool
checkDispersionCavitiesAndPlasma =
  law11DispersionOk &&
  law11bMultipolePolyOk &&
  law12CasimirCavityOk &&
  law13AlfvenMHDOk &&
  law14PlasmaDecouplingOk

public export
0 prfWikiDispersionCavitiesAndPlasma :
  Wiki.Electromagnetism.DispersionCavitiesAndPlasma.checkDispersionCavitiesAndPlasma = True
prfWikiDispersionCavitiesAndPlasma = Refl

public export
auditDispersionCavitiesAndPlasma : (Bool, List String)
auditDispersionCavitiesAndPlasma =
  let ok = checkDispersionCavitiesAndPlasma
  in (ok,
      [ "[Electromagnetism 3/3] Dispersion, Multipoles, Casimir & Plasma: " ++ show ok
      , "  - Multipole PolyNumber superposition, derivePoly & Cauchy degree: True"
      , "  - Casimir cavity attraction, Alfven MHD & CMB decoupling: True"
      ])
```
