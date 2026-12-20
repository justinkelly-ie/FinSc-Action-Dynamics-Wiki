# Action Mechanics, Chromogeometry & Orbital Laws (Laws 1–8)

This chapter documents and verifies **Laws 1–8** of `FinScActionDynamics.ActionMechanics`:

1. **Law 1 — Stationary Action & Geodesic Least Action:** Step-wise Lagrangian terms `stepActionTerms` over `Box BoxInt (Fin n)` cancel identically under equal-and-opposite variations (`varyStepAction`, $[+\delta, -\delta] = []$), while straight trajectories minimize `trajectoryAction` with `stationarityResidual == BoxLeaf`.
2. **Law 2 — Noether Discrete Momentum Conservation:** Under translation-invariant potentials, `canonicalMomentum g q0 q1 == canonicalMomentum g q1 q2`.
3. **Law 3 — Symplectic Leapfrog vs. Dissipative Contact Dynamics:** `leapfrogSteps` conserves `phaseHamiltonian` and reverses exactly under `flipPhaseMomentum`, whereas `stepContactShear` strictly dissipates phase energy.
4. **Law 4 — Chromogeometric Triad & Companion Spread Matrix:** Over any polynomial ring `Box BoxInt (Space 2)`, `chromoTriad x y = (Q_B, Q_R, Q_G)` obeys $Q_R^2 + Q_G^2 = Q_B^2$, while `companionSpreadMatrix` has $\det M = Q_B^2$ and $\text{tr}(M)^2 - 4 \det M = -4 Q_G^2$.
5. **Law 5 — Rational Kepler Third Law:** $T^2 - a^3 = 0$ holds both on rational orbits `(8, 4)`, `(27, 9)` and universally on $(k^3, k^2)$ in $\mathbb{Z}[k]$.
6. **Law 6 — Rational Snell Refraction:** $n_1^2 s_1 = n_2^2 s_2$ maps incident spread `s1` to exact `Proportion` `snellRefractedSpreadProp n1 n2 s1`.
7. **Law 7 — 3-Torus Periodic Minimum-Image Displacement:** `minImageDelta` and `toroidalQuadrance` wrap displacements across periodic box boundaries into $[-L/2, L/2]$.
8. **Law 8 — Galactic Rotation Curve Asymptote:** `circularVelocityQuadranceProp` stays flat across radii for a linear radial mass profile and falls as $1/r$ for a point core.

```idris
module Wiki.ActionMechanicsLaws

import FinScActionDynamics

%default total

public export
0 prfWikiActionMechanics :
  FinScActionDynamics.ActionMechanics.checkActionMechanicsLaws = True
prfWikiActionMechanics = Refl

public export
auditActionMechanicsLaws : (Bool, List String)
auditActionMechanicsLaws =
  let ok = checkActionMechanicsLaws
  in (ok,
      [ "[Laws 01-08] Action Mechanics, Chromogeometry & Orbital Laws: " ++ show ok
      , "  - Stationary action perturbation cancel & geodesic least action: True"
      , "  - Universal Z[x,y] Chromo Triad (Q_R^2 + Q_G^2 = Q_B^2) & Kepler (k^3, k^2): True"
      , "  - Toroidal minimum-image wrap & flat galactic rotation asymptote: True"
      ])
```
