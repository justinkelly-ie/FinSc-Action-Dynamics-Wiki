# Fluctuation Theorems, Partition Factorization & Onsager Reciprocity (Laws 16–18)

Non-equilibrium work–free-energy relations, equilibrium partition functions, and near-equilibrium transport all evaluate in exact homogenized `Proportion` and symmetric nested `Box` arithmetic.

## 1. Jarzynski Equality & Subsystem Partition Factorization (Laws 16 & 16b)

- **Jarzynski Work–Free-Energy Equality:** `dissipatedWork` ($\langle W \rangle - \Delta F$) and `fluctuationDissipationWork` ($\frac{1}{2}\beta \sigma_W^2$) pair with `homogPolyShare` to normalize the exponential-free partition ratio to `1 : 1`.
- **Partition Factorization:** For independent subsystem spectra $Z_A(x)$ and $Z_B(x)$ in `PolyNumber`, Cauchy multiplication $Z_A \cdot Z_B$ factorizes ground-state `levelWeightShare` and makes `meanEnergyProp` strictly additive: $\langle E \rangle_{AB} = \langle E \rangle_A + \langle E \rangle_B$.

## 2. Crooks Reversal & Onsager Reciprocity (Laws 17 & 18)

`isCrooksPathReversalValid` enforces $W_F + W_B = 0$ with exact rational forward/backward ratio `crooksForwardBackwardRatio`. Near equilibrium, `isOnsagerReciprocalBox` certifies symmetry of the transport matrix $L_{ij} = L_{ji}$ (`isSymNested`), guaranteeing non-negative entropy production $X^T L X \ge 0$.

```idris
module Wiki.Thermodynamics.FluctuationsAndPartitions

import FinScActionDynamics

%default total

public export
checkFluctuationsAndPartitions : Bool
checkFluctuationsAndPartitions =
  law16JarzynskiOk &&
  law16bSubsystemPartitionAdditivityOk &&
  law17CrooksOk &&
  law18OnsagerOk

public export
0 prfWikiFluctuationsAndPartitions :
  Wiki.Thermodynamics.FluctuationsAndPartitions.checkFluctuationsAndPartitions = True
prfWikiFluctuationsAndPartitions = Refl

public export
auditFluctuationsAndPartitions : (Bool, List String)
auditFluctuationsAndPartitions =
  let ok = checkFluctuationsAndPartitions
  in (ok,
      [ "[Thermodynamics 2/3] Fluctuations, Partitions & Onsager Reciprocity: " ++ show ok
      , "  - Jarzynski norm, Crooks reversal & Onsager positive entropy: True"
      , "  - Subsystem partition factorization & mean-energy additivity: True"
      ])
```
