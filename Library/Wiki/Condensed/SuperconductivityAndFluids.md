# Multi-Terminal Conduction, Superconductivity & Lattice Fluids (Laws 37–40)

Current conservation in multi-terminal networks, quantized superconducting flux, BCS pairing condensation energy, and D2Q9 lattice fluid collisions complete the condensed and lattice transport suite.

## 1. Landauer–Büttiker Conductance & Josephson / BCS Laws (Laws 37–39)

- **Multi-Terminal Conductance:** `multiTerminalCurrents` (`nodalCurrents`) over any symmetric conductance matrix `g3` enforces $\sum_p I_p = 0$ and vanishes identically (`BoxLeaf`) at uniform bias.
- **Flux Quantization & BCS Gap:** `trappedFluxQuanta` scales linearly in winding number $n \Phi_0$, `stepJosephsonPhaseMod` tracks modular AC Josephson phase evolution, and `bcsPairingGap` produces strictly negative `bcsCondensationEnergy`.

## 2. D2Q9 Lattice Fluid Conservation (Law 40)

Representing 9-velocity lattice populations in `Box BoxInt (Fin 9)` with `Space 2` velocity vectors `d2q9Velocity`, symmetric pair collisions preserve both `d2q9Mass` and `d2q9Momentum` identically.

```idris
module Wiki.Condensed.SuperconductivityAndFluids

import FinScActionDynamics

%default total

public export
checkSuperconductivityAndFluids : Bool
checkSuperconductivityAndFluids =
  law37LandauerBuettikerOk &&
  law38FluxJosephsonOk &&
  law39BCSGapOk &&
  law40D2Q9FluidOk

public export
0 prfWikiSuperconductivityAndFluids :
  Wiki.Condensed.SuperconductivityAndFluids.checkSuperconductivityAndFluids = True
prfWikiSuperconductivityAndFluids = Refl

public export
auditSuperconductivityAndFluids : (Bool, List String)
auditSuperconductivityAndFluids =
  let ok = checkSuperconductivityAndFluids
  in (ok,
      [ "[Condensed 3/3] Landauer-Buettiker, Superconductivity & D2Q9 Fluid: " ++ show ok
      , "  - Nodal current conservation & zero uniform-voltage current: True"
      , "  - Josephson phase, negative BCS energy & D2Q9 mass/momentum: True"
      ])
```
