# Teleportation, Hadamard–Bell Entanglement, Stabilizers & Deutsch–Jozsa (Laws 25–25d)

Square-root-free Clifford gates, Bell-state entanglement, stabilizer commutation, and quantum oracle interference all execute in exact integer `Box (Box BoxInt k) k` matrix composition.

## 1. Bell-Syndrome Teleportation & Hadamard–CNOT Entanglement (Laws 25 & 25b)

`reconstructTeleportedState` verifies involution $U^T U = I_2$ across all four Bell syndromes `(bZ, bX)`. Scaling the Hadamard gate to integer entries (`hadamardBox2 = S_2 + D_2`) gives $H^2 = 2 I_2$ without $\sqrt{2}$, and composing `(H (x) I)` followed by `cnotBox4` on $|00\rangle$ yields the maximally entangled Bell state `bellPhiPlusBox` with exact `1 : 2` outcome `Proportion`s.

## 2. Clifford Conjugation & Deutsch–Jozsa Interference (Laws 25c & 25d)

- **Clifford Stabilizers:** $H X H = 2 Z$ and $H Z H = 2 X$, while two-qubit operators $X \otimes X$ and $Z \otimes Z$ commute (`commutatorNested == BoxLeaf`) and stabilize `bellPhiPlusBox`.
- **Deutsch–Jozsa Classification:** `deutschJozsaInterference f` applies $H^{\otimes 2} O_f H^{\otimes 2} |00\rangle$, yielding $\pm 4 |00\rangle$ for constant oracles and exact `0` amplitude at `|00>` for balanced oracles in a single oracle evaluation.

```idris
module Wiki.Quantum.GatesStabilizersAndOracles

import FinScActionDynamics

%default total

public export
checkGatesStabilizersAndOracles : Bool
checkGatesStabilizersAndOracles =
  law25TeleportationOk &&
  law25bHadamardBellEntanglementOk &&
  law25cCliffordStabilizerOk &&
  law25dDeutschJozsaInterferenceOk

public export
0 prfWikiGatesStabilizersAndOracles :
  Wiki.Quantum.GatesStabilizersAndOracles.checkGatesStabilizersAndOracles = True
prfWikiGatesStabilizersAndOracles = Refl

public export
auditGatesStabilizersAndOracles : (Bool, List String)
auditGatesStabilizersAndOracles =
  let ok = checkGatesStabilizersAndOracles
  in (ok,
      [ "[Quantum 2/3] Teleportation, Bell States, Stabilizers & Deutsch-Jozsa: " ++ show ok
      , "  - Square-root-free Hadamard H^2 = 2 I & Bell Phi+ stabilizers: True"
      , "  - Single-query 2-qubit Deutsch-Jozsa constant vs balanced interference: True"
      ])
```
