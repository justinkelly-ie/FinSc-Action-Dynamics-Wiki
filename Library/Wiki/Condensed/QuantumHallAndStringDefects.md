# Bulk–Edge Parity, $\mathbb{Z}_2$ String Defects & Hall Viscosity (Laws 33–36)

Quantum Hall quantization, $\mathbb{Z}_2$ string-net endpoint annihilation, and dissipationless skew stress tensors all emerge from `MultisetBit` (`OneBit + OneBit = EmptyBit`) and antisymmetric nested `Box` matrices.

## 1. Bulk $\mathbb{Z}_2$ Parity & String Endpoint Annihilation (Laws 33 & 34)

- **Bulk–Edge Correspondence:** `edgeChannelsFromBulkZ2` maps a `MultisetBit` bulk $\mathbb{Z}_2$ topological-insulator index directly to protected edge conductance channels.
- **Toric String Endpoints:** Accumulating oriented lattice edges in `Box MultisetBit (Space 2)` (`z2StringEndpoints`) computes the $\mathbb{Z}_2$ homology boundary $\partial$ of 1-chains: shared interior vertices cancel via `OneBit + OneBit = EmptyBit`, leaving 2 endpoint defects for an open string and `BoxLeaf` ($\partial \text{loop} = 0$) for any closed loop.

## 2. Fractional Quantum Hall & Dissipationless Hall Viscosity (Laws 35 & 36)

`laughlinChargeProp p q` represents exact fractional quasiparticle charge $p/q$ with braiding period $2q$. Meanwhile, an antisymmetric Hall viscosity stress tensor `fromListMirroredNested negate [(i0, i1, v1)]` satisfies $v^T S v = 0$ identically over `Box BoxInt (Space 2)`, proving zero viscous dissipation.

```idris
module Wiki.Condensed.QuantumHallAndStringDefects

import FinScActionDynamics

%default total

public export
checkQuantumHallAndStringDefects : Bool
checkQuantumHallAndStringDefects =
  law33BulkEdgeParityOk &&
  law34Z2StringEndpointsOk &&
  law35FQHOk &&
  law36HallViscosityOk

public export
0 prfWikiQuantumHallAndStringDefects :
  Wiki.Condensed.QuantumHallAndStringDefects.checkQuantumHallAndStringDefects = True
prfWikiQuantumHallAndStringDefects = Refl

public export
auditQuantumHallAndStringDefects : (Bool, List String)
auditQuantumHallAndStringDefects =
  let ok = checkQuantumHallAndStringDefects
  in (ok,
      [ "[Condensed 2/3] Bulk-Edge Parity, Z_2 Strings & Hall Viscosity: " ++ show ok
      , "  - Z_2 open-string 2-defect vs closed-loop BoxLeaf annihilation: True"
      , "  - Laughlin FQH Proportion & zero-dissipation Hall viscosity: True"
      ])
```
