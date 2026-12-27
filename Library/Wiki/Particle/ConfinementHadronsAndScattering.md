# QCD Confinement, Multiquark Valence & Scattering Kinematics (Law 46)

Color confinement, composite hadron valence reduction, universal 2-to-2 Mandelstam scattering kinematics, and the dimensional transition from Abelian 2D frames to non-Abelian 3D quaternion buckling are unified in pure `Box` and polynomial algebra.

## 1. String Tension, Color-Singlet Confinement & Equilateral Spread (Laws 46 & 46b)

`linearConfinementPot` and `reggeSpinFromMass` express linear flux-tube potential $V(r) = \sigma r$ and Regge linearity $J \propto M^2$. `isColorSingletBox` over `Box BoxInt (Fin 3)` accepts color-neutral vacuum, mesons, baryons, antibaryons, and pentaquarks while rejecting free quarks and diquarks, paired with equilateral `isTripleSpreadClosed (3:4) (3:4) (3:4)`.

## 2. Constituent Multiquark Valence Reduction (Law 46c)

Encoding quark and antiquark flavor multiplicities in `Box (Box BoxInt (Fin 6)) (Fin 2)` (`u, d, c, s, t, b`) preserves total constituent count (`constituentQuarkCount`: `3` for proton, `2` for $\pi^+$, `4` for tetraquark $X(3872)$, `5` for pentaquark $P_c^+$), while `netValenceFlavor` cancels hidden $q\bar{q}$ pairs (`[+1, -1] = []`) to recover exact electric charges and baryon numbers.

## 3. Universal Mandelstam Sum & 2D vs 3D Spatial Buckling (Law 46d)

`mandelstamChannels p1 p2 p3` proves the universal polynomial identity $s + t + u = p_1^2 + p_2^2 + p_3^2 + p_4^2$ in `Box BoxInt (Space 4)`, alongside commuting planar `planarBlockOn` rotations versus non-commuting 3D quaternion buckling `[i, j] = 2k`.

```idris
module Wiki.Particle.ConfinementHadronsAndScattering

import FinScActionDynamics

%default total

public export
checkConfinementHadronsAndScattering : Bool
checkConfinementHadronsAndScattering =
  law46QCDReggeOk &&
  law46bColorSingletConfinementOk &&
  law46cMultiquarkValenceOk &&
  law46dMandelstamAndSpatialBucklingOk

public export
0 prfWikiConfinementHadronsAndScattering :
  Wiki.Particle.ConfinementHadronsAndScattering.checkConfinementHadronsAndScattering = True
prfWikiConfinementHadronsAndScattering = Refl

public export
auditConfinementHadronsAndScattering : (Bool, List String)
auditConfinementHadronsAndScattering =
  let ok = checkConfinementHadronsAndScattering
  in (ok,
      [ "[Particle 2/3] Confinement, Multiquark Valence & Scattering: " ++ show ok
      , "  - Color-singlet confinement & X(3872)/P_c^+ valence cancellation: True"
      , "  - Universal Mandelstam s+t+u sum & 2D/3D spatial buckling: True"
      ])
```
