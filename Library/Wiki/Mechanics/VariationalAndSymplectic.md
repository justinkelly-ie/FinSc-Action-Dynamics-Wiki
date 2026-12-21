# Variational Mechanics, Noether Momentum & Symplectic Integrators (Laws 1–3)

In finite multiset physics, dynamics does not require smooth manifolds or infinitesimal limits $\delta t \to 0$. A trajectory of length $N + 2$ is simply a finite nested multiset `Box (Box BoxInt k) (Fin (S (S n)))`, and the discrete action is the total mass of its step-wise Lagrangian multiset `stepActionTerms`.

## 1. Stationary Action & Geodesic Least Action (Laws 1 & 1b)

Adding an arbitrary perturbation $+\delta$ at step $t$ together with its equal-and-opposite counterweight $-\delta$ (`varyStepAction`) leaves the action multiset unchanged by the fundamental annihilation rule $[+\delta, -\delta] = []$. On a flat metric `blueMetric` with zero potential (`emptyRecBox`), straight-line trajectories minimize `trajectoryAction` with vanishing discrete Euler–Lagrange residual:

$$\text{stationarityResidual}(g, V, q_0, q_1, q_2) = \text{BoxLeaf}.$$

## 2. Discrete Noether Momentum & Symplectic Time-Reversal (Laws 2 & 3)

Whenever the potential $V$ is translation-invariant, the `canonicalMomentum g q_t q_{t+1}` between consecutive steps is conserved (`isNoetherMomentumConserved`). Under `leapfrogSteps`, the phase-space Hamiltonian $H(q, p) = Q_g(p) + V(q)$ is preserved and momentum-flipping `flipPhaseMomentum` reverses the trajectory identically, whereas linear drag `stepContactShear` strictly dissipates $H$.

```idris
module Wiki.Mechanics.VariationalAndSymplectic

import FinScActionDynamics

%default total

public export
checkVariationalAndSymplectic : Bool
checkVariationalAndSymplectic =
  law01StationaryActionOk &&
  law01bGeodesicLeastActionOk &&
  law02NoetherMomentumOk &&
  law03SymplecticVsContactOk

public export
0 prfWikiVariationalAndSymplectic :
  Wiki.Mechanics.VariationalAndSymplectic.checkVariationalAndSymplectic = True
prfWikiVariationalAndSymplectic = Refl

public export
auditVariationalAndSymplectic : (Bool, List String)
auditVariationalAndSymplectic =
  let ok = checkVariationalAndSymplectic
  in (ok,
      [ "[Mechanics 1/3] Variational Action, Noether & Symplectic Leapfrog: " ++ show ok
      , "  - Stationary action cancellation & geodesic least action: True"
      , "  - Noether momentum & time-reversible leapfrog vs contact dissipation: True"
      ])
```
