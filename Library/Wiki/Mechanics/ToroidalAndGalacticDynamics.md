# Toroidal N-Body Dynamics, Galactic Halos & Projective Lensing (Laws 7–8c)

Periodic boundary boxes, radial mass distributions, and gravitational light-deflection chains all reduce to direct `Box` arithmetic and homogeneous `Proportion` composition.

## 1. 3-Torus Minimum Image & 2-Body Momentum Conservation (Laws 7 & 7b)

On a periodic cubic domain of side $L$, `minImageDelta` wraps coordinate differences into $[-L/2, L/2]$. Expressing the pairwise force in exact division-free rational form `(scaleM gMassProd disp, den)` guarantees odd symmetry `fst (toroidalPairForce ... p1 p2) = negateBox (fst (toroidalPairForce ... p2 p1))` with a shared denominator `den`, so `stepToroidalTwoBodyKick` conserves total linear momentum $v_1 + v_2$ identically.

## 2. Core + Halo Additivity & Flat Rotation Asymptotes (Laws 8 & 8b)

Modeling radial density as `Box BoxInt BoxInt`, `enclosedRadialMass` sums weights inside radius $r$ via `filterBox (<= r)`. Combining a compact core with an extended halo (`coreProf <+> haloProf`) yields exact additivity in both enclosed mass and circular velocity quadrance $v^2(r) \propto M(r)/r$, exhibiting a core-dominated inner region and a flat halo-dominated outer asymptote.

## 3. Gravitational Deflection & Projective Multi-Lens Composition (Law 8c)

Gravitational light deflection $\Delta \theta = \frac{4 G M}{b (1 + \text{drag})}$ is represented as an exact `Proportion`, and multiple transverse lens kicks $(v_i, d_i)$ compose in homogeneous projective coordinates via `composeProjectiveDeflections` without intermediate division.

```idris
module Wiki.Mechanics.ToroidalAndGalacticDynamics

import FinScActionDynamics

%default total

public export
checkToroidalAndGalacticDynamics : Bool
checkToroidalAndGalacticDynamics =
  law07ToroidalMinImageOk &&
  law07bToroidalTwoBodyMomentumOk &&
  law08GalacticRotationOk &&
  law08bGalacticCrossoverOk &&
  law08cProjectiveLensingChainOk

public export
0 prfWikiToroidalAndGalacticDynamics :
  Wiki.Mechanics.ToroidalAndGalacticDynamics.checkToroidalAndGalacticDynamics = True
prfWikiToroidalAndGalacticDynamics = Refl

public export
auditToroidalAndGalacticDynamics : (Bool, List String)
auditToroidalAndGalacticDynamics =
  let ok = checkToroidalAndGalacticDynamics
  in (ok,
      [ "[Mechanics 3/3] Toroidal 2-Body, Galactic Halos & Projective Lensing: " ++ show ok
      , "  - T^3 minimum-image wrap & pairwise 2-body momentum conservation: True"
      , "  - Core+halo radial additivity & projective multi-lens composition: True"
      ])
```
