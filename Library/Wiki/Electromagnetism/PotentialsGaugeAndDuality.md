# Electromagnetic Potentials, Plaquette Gauge Invariance & Duality (Laws 9–9c)

Electromagnetic fields, gauge shifts, and closed-surface flux conservation are direct consequences of signed multiset cancellation on directed node-link `Box (Box BoxInt k) k` graphs.

## 1. Poynting Continuity & Global Toroidal Closure (Law 9)

Local electromagnetic energy density $u = E^2 + B^2$ updates conservatively by subtracting outward Poynting divergence and Joule dissipation (`stepPoyntingCell`). Across any antisymmetric inter-cell flux matrix, `nodalCurrents` sums to zero (`totalMassBox == 0`).

## 2. Potential Drop, Plaquette Gauge Invariance & Solenoidal Closure (Law 9b)

Shifting every directed link $(u, v)$ by a scalar potential difference $\phi_v - \phi_u$ (`shiftLinksByPotential`) leaves any closed loop sum `loopLinkSum` strictly invariant because interior terms cancel pairwise ($[+\phi_v, -\phi_v] = []$). Similarly, summing antisymmetric magnetic fluxes over all four oriented triangular faces of a closed tetrahedron yields `0` (no magnetic monopoles), while `faradayLoopEMFProp` gives exact rational Faraday induction $-\Delta \Phi / \Delta t$.

## 3. Electric–Magnetic Quarter-Turn Duality (Law 9c)

The channel rotation $(E, B) \mapsto (-B, E)$ (`emDualTurn`) squares to $(-E, -B)$, returns to $(E, B)$ in four steps, and preserves total field quadrance $(E \cdot E) + (B \cdot B)$ identically.

```idris
module Wiki.Electromagnetism.PotentialsGaugeAndDuality

import FinScActionDynamics

%default total

public export
checkPotentialsGaugeAndDuality : Bool
checkPotentialsGaugeAndDuality =
  law09PoyntingOk &&
  law09bPlaquetteGaugeAndSolenoidOk &&
  law09cEMDualityOk

public export
0 prfWikiPotentialsGaugeAndDuality :
  Wiki.Electromagnetism.PotentialsGaugeAndDuality.checkPotentialsGaugeAndDuality = True
prfWikiPotentialsGaugeAndDuality = Refl

public export
auditPotentialsGaugeAndDuality : (Bool, List String)
auditPotentialsGaugeAndDuality =
  let ok = checkPotentialsGaugeAndDuality
  in (ok,
      [ "[Electromagnetism 1/3] Poynting, Gauge Loops & EM Duality: " ++ show ok
      , "  - Plaquette U(1) gauge invariance & closed-surface solenoid = 0: True"
      , "  - Electric-magnetic quarter-turn duality & quadrance invariance: True"
      ])
```
