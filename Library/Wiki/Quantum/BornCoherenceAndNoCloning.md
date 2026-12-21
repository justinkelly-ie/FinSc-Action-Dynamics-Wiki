# Born Projection, Ensemble Coherence, No-Cloning & Bohmian Potential (Laws 23–24)

Quantum probabilities, mixed-state decoherence, the no-cloning obstruction, and Bohmian quantum potentials are expressed without complex floats or Hilbert-space axioms using `RecBox`, `PureObservation`, and `Box` Laplacians.

## 1. Born Rule & Ensemble Coherence Deficit (Laws 23 & 23b)

`bornRuleProjection` normalizes polynomial spectrum weights into exact `Proportion`s summing to `1 : 1`. For any ensemble of state vectors, `ensembleCoherenceDeficit` vanishes (`0`) on pure states (`ensembleCoherenceShare == 1 : 1`) and maximizes on orthogonal mixtures (`0 : 1` coherence share), while `isMagicBoxOn` certifies trace-preserving mixing channels.

## 2. QTT `1` Single-Copy Readout & Algebraic No-Cloning (Law 23c)

`measureSpinorQuadranceOnce` returns a non-interfering `PureObservation` witness (`0 same : uOut = uIn`), while `noCloningCrossResidual a b` shows that quadratic cloning $C(\psi) = \psi \otimes \psi$ has non-zero cross-interference on superpositions $e_0 + e_1$ (`boxNonZeroCount == 2`), obstructing any linear universal cloner.

## 3. Bohmian Quantum Potential (Law 24)

`bohmianPotentialAt` evaluates $-\nabla^2 R / (2 R)$ from `stencilLaplacian`, vanishing identically (`0 : 1`) on uniform amplitude profiles.

```idris
module Wiki.Quantum.BornCoherenceAndNoCloning

import FinScActionDynamics

%default total

public export
checkBornCoherenceAndNoCloning : Bool
checkBornCoherenceAndNoCloning =
  law23BornRuleOk &&
  law23bCoherenceAndTraceChannelOk &&
  law23cNoCloningObstructionOk &&
  law24BohmianPotentialOk

public export
0 prfWikiBornCoherenceAndNoCloning :
  Wiki.Quantum.BornCoherenceAndNoCloning.checkBornCoherenceAndNoCloning = True
prfWikiBornCoherenceAndNoCloning = Refl

public export
auditBornCoherenceAndNoCloning : (Bool, List String)
auditBornCoherenceAndNoCloning =
  let ok = checkBornCoherenceAndNoCloning
  in (ok,
      [ "[Quantum 1/3] Born Rule, Coherence, No-Cloning & Bohmian Potential: " ++ show ok
      , "  - Pure vs mixed coherence deficit & Magic trace channel: True"
      , "  - QTT 1 readout & algebraic superposition no-cloning obstruction: True"
      ])
```
