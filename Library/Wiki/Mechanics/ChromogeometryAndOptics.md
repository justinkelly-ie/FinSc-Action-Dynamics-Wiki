# Chromogeometry, Companion Spreads & Rational Orbital Laws (Laws 4–6)

Over any commutative polynomial ring `Box BoxInt (Space n)`, quadratic geometry decouples completely from floating-point square roots and transcendental angles.

## 1. Chromogeometric Triad & Companion Spread Matrix (Laws 4 & 4b)

Given indeterminates $x, y$, `chromoTriad x y` produces the Blue (Euclidean), Red (Lorentzian), and Green (null-hyperbolic) quadrances:

$$Q_B = x^2 + y^2, \qquad Q_R = x^2 - y^2, \qquad Q_G = 2xy, \qquad Q_R^2 + Q_G^2 = Q_B^2.$$

Embedding these into `companionSpreadMatrix x y` $= \begin{pmatrix} 2 Q_R & -Q_B \\ Q_B & 0 \end{pmatrix}$ over `Box (Box r (Fin 2)) (Fin 2)` yields $\det M = Q_B^2$ and discriminant $\operatorname{tr}(M)^2 - 4 \det M = -4 Q_G^2$ at compile time (`QTT 0`).

## 2. Rational Kepler Third Law & Snell Refraction (Laws 5 & 6)

- **Kepler's Third Law:** The cubic-quadratic residual $T^2 - a^3$ vanishes identically both on rational orbits $(8, 4)$, $(27, 9)$ and universally on the polynomial family $(k^3, k^2)$ in $\mathbb{Z}[k]$.
- **Snell's Law in Spreads:** Replacing $\sin^2 \theta$ with rational `Proportion` spreads $s_1, s_2$, refraction obeys $n_1^2 s_1 = n_2^2 s_2$ without trigonometric functions (`snellRefractedSpreadProp`).

```idris
module Wiki.Mechanics.ChromogeometryAndOptics

import FinScActionDynamics

%default total

public export
checkChromogeometryAndOptics : Bool
checkChromogeometryAndOptics =
  law04ChromoTriadUniversalOk &&
  law04bCompanionSpreadUniversalOk &&
  law05RationalKeplerOk &&
  law06RationalSnellOk

public export
0 prfWikiChromogeometryAndOptics :
  Wiki.Mechanics.ChromogeometryAndOptics.checkChromogeometryAndOptics = True
prfWikiChromogeometryAndOptics = Refl

public export
auditChromogeometryAndOptics : (Bool, List String)
auditChromogeometryAndOptics =
  let ok = checkChromogeometryAndOptics
  in (ok,
      [ "[Mechanics 2/3] Chromogeometry, Companion Spreads & Rational Optics: " ++ show ok
      , "  - Universal Z[x,y] Chromo Triad & Companion Spread discriminant: True"
      , "  - Rational Kepler T^2 = a^3 & Snell spread refraction n1^2 s1 = n2^2 s2: True"
      ])
```
