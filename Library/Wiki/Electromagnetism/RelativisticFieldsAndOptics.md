# Relativistic EM Matrices, Dielectric Optics & Gravitational Shear (Laws 9d–10)

Both `(2+1)D` relativistic electromagnetic transport and multi-layer dielectric optics are governed by `2 x 2` nested `Box (Box r (Fin 2)) (Fin 2)` matrices and their exact determinant laws.

## 1. Relativistic `(2+1)D` Traceless EM Matrix & Boost Invariance (Law 9d)

Encoding $(E_r, E_s, B_z)$ into `emFieldMatrix2x2` $= \begin{pmatrix} E_s & E_r - B_z \\ E_r + B_z & -E_s \end{pmatrix}$ yields $\operatorname{tr}(W) = 0$ and $\det(W) = B_z^2 - E_r^2 - E_s^2$ universally over `Box BoxInt (Space 3)`. Any unimodular boost similarity $W' = B W B^{-1}$ ($\det B = 1$) preserves both tracelessness and $\det(W)$.

## 2. Dielectric Interface & Optical Transfer Stack (Law 9e)

An optical boundary between refractive indices $n_1, n_2$ (`dielectricInterfaceNested`) has universal polynomial determinant $4 n_1 n_2$, while phase propagation (`opticalPropagationNested phi`) has determinant $1 + \phi^2$. Composing layers via `composeNested` multiplies their determinants exactly.

## 3. Transverse-Traceless Gravitational Wave Shear (Law 10)

`ttMetricShearBox hPlus hCross` constructs a symmetric, traceless $2 \times 2$ strain matrix (`traceNested h == 0`, `isSymNested h`) paired with discrete d'Alembert wave balance and non-positive quadrupole radiation loss.

```idris
module Wiki.Electromagnetism.RelativisticFieldsAndOptics

import FinScActionDynamics

%default total

public export
checkRelativisticFieldsAndOptics : Bool
checkRelativisticFieldsAndOptics =
  law09dRelativisticEMBoostOk &&
  law09eOpticalTransferStackOk &&
  law10GravWaveOk

public export
0 prfWikiRelativisticFieldsAndOptics :
  Wiki.Electromagnetism.RelativisticFieldsAndOptics.checkRelativisticFieldsAndOptics = True
prfWikiRelativisticFieldsAndOptics = Refl

public export
auditRelativisticFieldsAndOptics : (Bool, List String)
auditRelativisticFieldsAndOptics =
  let ok = checkRelativisticFieldsAndOptics
  in (ok,
      [ "[Electromagnetism 2/3] Relativistic EM, Dielectric Optics & TT Shear: " ++ show ok
      , "  - Universal Z[Er,Es,Bz] traceless EM invariant & unimodular boost: True"
      , "  - Dielectric transfer stack det = prod(4 n1 n2 (1 + phi^2)) & TT wave: True"
      ])
```
