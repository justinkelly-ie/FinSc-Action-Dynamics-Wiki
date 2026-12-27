# Born Projection, Coherence, No-Cloning, Pauli Exclusion & Bohmian Potential (Laws 23–24)

Quantum probabilities, mixed-state decoherence, the no-cloning obstruction, Pauli antisymmetry, and Bohmian quantum potentials are expressed without complex floats or Hilbert-space axioms using `RecBox`, `PureObservation`, and `Box` Laplacians.

## 1. Born Rule & Ensemble Coherence Deficit (Laws 23 & 23b)

`bornRuleProjection` normalizes polynomial spectrum weights into exact `Proportion`s summing to `1 : 1`. For any ensemble of state vectors, `ensembleCoherenceDeficit` vanishes (`0`) on pure states (`ensembleCoherenceShare == 1 : 1`) and maximizes on orthogonal mixtures (`0 : 1` coherence share), while `isMagicBoxOn` certifies trace-preserving mixing channels.

## 2. QTT `1` Readout, Algebraic No-Cloning & Pauli Exclusion (Laws 23c & 23d)

`measureSpinorQuadranceOnce` returns a non-interfering `PureObservation` witness (`0 same : uOut = uIn`), while `noCloningCrossResidual a b` shows that quadratic cloning $C(\psi) = \psi \otimes \psi$ has non-zero cross-interference on superpositions $a + b$, obstructing any linear universal cloner. Complementarily, `fermionWedge a b = a (x) b - b (x) a` proves exchange antisymmetry and exact two-fermion Slater annihilation $\psi \wedge \psi = []$ (`BoxLeaf`) universally over `polyVar`, while `fermiDiracOccupationProp` recovers `<n> = q / (1 + q)` from the Pauli partition `PolyNumber` $Z_F(x) = 1 + x$.

## 3. Bohmian Quantum Potential (Law 24)

`bohmianPotentialAt` evaluates $-\nabla^2 R / (2 R)$ from `stencilLaplacian`, vanishing identically (`BoxLeaf`) on uniform symbolic amplitude profiles.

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
  law23dPauliExclusionOk &&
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
      [ "[Quantum 1/3] Born Rule, Coherence, No-Cloning, Pauli Exclusion & Bohmian: " ++ show ok
      , "  - Pure vs mixed coherence deficit & Magic trace channel: True"
      , "  - QTT 1 readout, no-cloning & Pauli wedge/Fermi-Dirac exclusion: True"
      ])
```
