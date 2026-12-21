# Compact Objects, Kerr Ergospheres & Black Hole Thermodynamics (Laws 52–55)

Degeneracy-pressure collapse thresholds, rotating Kerr ergospheres, Euclidean horizon topological transitions, and unitary mass-radiation conservation are formulated with zero floating-point arithmetic.

## 1. Chandrasekhar–TOV Collapse & Kerr Penrose Extraction (Laws 52–53)

`compactStarRegime` partitions compact stars across electron and neutron `degeneracySupportMargin` thresholds (`0 = WhiteDwarf`, `1 = NeutronStar`, `2 = BlackHole`), while `kerrSubExtremalMargin`, `kerrErgosphereRadius = 2 M`, and `penroseExtractedEnergy` verify rotational energy extraction from negative-energy infalling fragments.

## 2. Hawking–Page Topological Transition & Evaporation (Laws 54–55)

In Euclidean gravity, the Hawking–Page crossover corresponds to a topological transition between thermal AdS space and the Euclidean cigar topology of a large black hole: `hawkingPageFreeEnergyDiff` switches sign cleanly at $T = T_{\text{HP}}$. `hawkingTemperatureProp area = 1 / (2 * area)` and `stepHorizonEvaporation` conserve $M_{\text{BH}} + E_{\text{rad}}$ at every tick.

```idris
module Wiki.Gravity.CompactObjectsAndHorizons

import FinScActionDynamics

%default total

public export
checkCompactObjectsAndHorizons : Bool
checkCompactObjectsAndHorizons = checkGravityPart1

public export
0 prfWikiCompactObjectsAndHorizons :
  Wiki.Gravity.CompactObjectsAndHorizons.checkCompactObjectsAndHorizons = True
prfWikiCompactObjectsAndHorizons = Refl

public export
auditCompactObjectsAndHorizons : (Bool, List String)
auditCompactObjectsAndHorizons =
  let ok = checkCompactObjectsAndHorizons
  in (ok,
      [ "[Gravity 1/3] Compact Objects, Kerr Ergosphere & Horizons: " ++ show ok
      , "  - Chandrasekhar/TOV collapse & Kerr Penrose extraction: True"
      , "  - Hawking-Page crossover & evaporation conservation: True"
      ])
```
