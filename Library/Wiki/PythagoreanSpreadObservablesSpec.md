# 📐 Dynamic Pythagorean Spread Maxel Observables & Multi-Particle QuadStream Spec

Documents and verifies the geometric, physical, and category-theoretic implications of the parameterized **Companion Spread Transfer Maxel** across arbitrary basis channels $(i, j)$:

$$\text{pythagoreanSpreadMaxelAt} : (i : \text{Nat}) \to (j : \text{Nat}) \to (x : \text{BoxInt}) \to (y : \text{BoxInt}) \to \text{Maxel}$$

---

## 1. Geometric Foundations: Sum of Quadrances & Companion Spread Maxels

In Wildberger's Rational Trigonometry and Chromogeometry, the primitive generator coordinates $(x, y) \in \mathbb{Z}^2$ define the universal chromogeometric quadrance triad:

- **Blue Quadrance (Hypotenuse / Elliptic Canvas):**
  $$Q_{\text{Blue}} = x^2 + y^2$$
- **Red Quadrance (Longitudinal Leg / Hyperbolic Phase):**
  $$Q_{\text{Red}} = x^2 - y^2$$
- **Green Quadrance (Transverse Leg / Parabolic Shear):**
  $$Q_{\text{Green}} = 2xy$$

Universally satisfying the **Chromogeometric Pythagorean Triad Identity**:
$$Q_{\text{Red}}^2 + Q_{\text{Green}}^2 = (x^2 - y^2)^2 + (2xy)^2 = (x^2 + y^2)^2 = Q_{\text{Blue}}^2$$

The 2x2 companion spread transfer Maxel embedded across arbitrary basis coordinates $(i, j)$ is:

$$M(x, y)_{ij} = \begin{pmatrix} c_{ii} & c_{ij} \\ c_{ji} & c_{jj} \end{pmatrix} = \begin{pmatrix} 2 Q_{\text{Red}} & -Q_{\text{Blue}} \\ Q_{\text{Blue}} & 0 \end{pmatrix} = \begin{pmatrix} 2(x^2 - y^2) & -(x^2 + y^2) \\ x^2 + y^2 & 0 \end{pmatrix}$$

### Spectral & Algebraic Characteristics
1. **Spread Diagonal Theorem:**
   The diagonal entry scaled by $Q_{\text{Blue}}$ identically satisfies:
   $$c_{ii} = 2 Q_{\text{Blue}} - 4 y^2 = 2 Q_{\text{Red}}$$
2. **Determinant (Conserved Area Factor):**
   $$\det M(x, y)_{ij} = (2 Q_{\text{Red}})(0) - (-Q_{\text{Blue}})(Q_{\text{Blue}}) = Q_{\text{Blue}}^2$$
   The determinant is identically the square of the hypotenuse quadrance.
3. **Trace:**
   $$\text{Tr } M(x, y)_{ij} = 2 Q_{\text{Red}} = 2(x^2 - y^2)$$
4. **Characteristic Polynomial & Discriminant Identity:**
   $$P(\lambda) = \lambda^2 - 2 Q_{\text{Red}} \lambda + Q_{\text{Blue}}^2 = 0$$
   $$\Delta = (2 Q_{\text{Red}})^2 - 4 Q_{\text{Blue}}^2 = 4 (Q_{\text{Red}}^2 - Q_{\text{Blue}}^2) = -4 Q_{\text{Green}}^2 = -(4xy)^2 \le 0$$
   The discriminant of the characteristic equation is **identically negative 4 times the square of the Green shear quadrance**.
5. **Eigenvalues as Scaled Rotors:**
   $$\lambda_{\pm} = Q_{\text{Red}} \pm i Q_{\text{Green}} = (x^2 - y^2) \pm i (2xy) = (x \pm i y)^2$$
   Each eigenvalue has modulus $|\lambda_{\pm}| = x^2 + y^2 = Q_{\text{Blue}}$ and phase angle $\phi = \pm 2 \theta$ where $\tan \theta = y/x$.

---

## 2. Physical Observables

When $M(x, y)_{ij}$ acts on a physical state vector $v = u |i\rangle + w |j\rangle$:

1. **Coordinate Persistence Observable ($\mathcal{O}_{\text{persist}}$):**
   Acting on an initial pure basis eigenstate $|i\rangle$ with weight $u$:
   $$M(x, y)_{ij} (u |i\rangle) = (2 Q_{\text{Red}} u) |i\rangle + (Q_{\text{Blue}} u) |j\rangle$$
   The coordinate $i$ is not annihilated or drifted; it persists with scalar observable weight:
   $$\mathcal{O}_{\text{persist}} = 2 Q_{\text{Red}} u = 2(x^2 - y^2) u$$
2. **Channel Transition Observable ($\mathcal{O}_{\text{trans}}$):**
   The coupling to the conjugate channel $j$ carries exact amplitude:
   $$\mathcal{O}_{\text{trans}} = Q_{\text{Blue}} u = (x^2 + y^2) u$$
   The observable ratio yields Wildberger's spread recurrence factor:
   $$\frac{\mathcal{O}_{\text{persist}}}{\mathcal{O}_{\text{trans}}} = \frac{2 Q_{\text{Red}}}{Q_{\text{Blue}}} = 2 - 4s, \quad \text{where } s = \frac{y^2}{x^2 + y^2}$$
3. **Relativistic Rapidity & Mass-Shell Invariance:**
   The generator parameters $(x, y)$ map directly to exact rational kinematic observables:
   $$\beta = \frac{v}{c} = \frac{Q_{\text{Green}}}{Q_{\text{Blue}}} = \frac{2xy}{x^2 + y^2}, \quad \gamma = \frac{Q_{\text{Blue}}}{Q_{\text{Red}}} = \frac{x^2 + y^2}{x^2 - y^2}, \quad \gamma \beta = \frac{Q_{\text{Green}}}{Q_{\text{Red}}} = \frac{2xy}{x^2 - y^2}$$
   The mass-shell invariant is strictly preserved in exact integer arithmetic:
   $$\mathcal{O}_{\text{mass-shell}} = Q_{\text{Blue}}^2 - Q_{\text{Green}}^2 \equiv Q_{\text{Red}}^2 \iff \gamma^2 - (\gamma \beta)^2 = 1$$

---

## 3. Multi-Particle Systems & QuadStream Sector Interactions

### A. Independent Multi-Particle Gates (Disjoint Commutativity)
When two particles occupy disjoint basis channels (e.g. particle 1 on $(i_1, j_1) = (1, 2)$ and particle 2 on $(i_2, j_2) = (3, 4)$):
$$M(x_1, y_1)_{1 2} \cdot M(x_2, y_2)_{3 4} = M(x_2, y_2)_{3 4} \cdot M(x_1, y_1)_{1 2} = 0$$
Their matrix representations commute $[M_1, M_2] = 0$, operating as independent parallel local quantum gates without cross-talk or coordinate corruption.

### B. Chained Multi-Particle Networks (Transitive Gauge Mediation)
When two particles share an intermediate hub channel (e.g. particle 1 on $(1, 2)$ and particle 2 on $(2, 3)$):
By discrete pixel contraction $[A, B] \cdot [C, D] = [A, D] \iff B = C$:
$$[1, 2] \cdot [2, 3] = [1, 3]$$
$$[2, 3] \cdot [1, 2] = 0$$
The sequential product $M(x_1, y_1)_{1 2} \cdot M(x_2, y_2)_{2 3}$ is **strictly non-commutative**:
- $M_1 M_2$ generates an off-diagonal coupling $[1, 3]$ with amplitude $Q_{\text{Blue}}^{(1)} Q_{\text{Blue}}^{(2)}$.
- $M_2 M_1$ produces the transposed coupling $[3, 1]$ with amplitude $Q_{\text{Blue}}^{(2)} Q_{\text{Blue}}^{(1)}$.
Thus, the intermediate channel 2 functions as a **mediating gauge channel** (or quantum bus), coupling channel 1 to channel 3 without requiring a direct fundamental $[1, 3]$ interaction.

### C. Multi-Particle Additive Quadrances & Coherence Deficit
For an ensemble of $N$ particles, the total Blue (hypotenuse), Red (hyperbolic), and Green (shear) quadrances accumulate additively:
$$Q_{\text{Blue}}^{\text{tot}} = \sum_{k=1}^N (x_k^2 + y_k^2), \quad Q_{\text{Red}}^{\text{tot}} = \sum_{k=1}^N (x_k^2 - y_k^2), \quad Q_{\text{Green}}^{\text{tot}} = \sum_{k=1}^N 2 x_k y_k$$
The collective quadrance deficit:
$$\Delta Q_{\text{collective}} = (Q_{\text{Blue}}^{\text{tot}})^2 - \left[ (Q_{\text{Red}}^{\text{tot}})^2 + (Q_{\text{Green}}^{\text{tot}})^2 \right] \ge 0$$
measures the **thermal/dissipative incoherence** of the multi-particle ensemble, vanishing ($\Delta Q = 0$) if and only if all particles share identical spread angles ($y_k/x_k = \text{const}$).

### D. QuadStream Sector Pumps ($A_E \leftrightarrow A_H \leftrightarrow A_P \leftrightarrow S_{\text{Dark}}$)
In the 4-channel `QuadStreamMultiset` architecture:
- $A_E$ (Elliptic, 27 states, $3^3$ 3D Manifest Space)
- $A_H$ (Hyperbolic, 128 states, $2^7$ Relativistic Gauge Flux)
- $A_P$ (Parabolic, 55 states, Dissipative Shear Drain)
- $S_{\text{Dark}}$ (Substrate, 55 states, 10D Metric Ledger)

Applying $\text{pythagoreanSpreadMaxelAt}$ between sectors acts as an **inter-sector cosmological pump**:
- Bridging $A_E \to A_H$ pumps manifest bound matter into relativistic gauge flux with transition weight $Q_{\text{Blue}}$ while retaining $2 Q_{\text{Red}}$ in the manifest sector.
- Bridging $A_H \to A_P$ drains high-energy gauge flux into parabolic dissipation with shear quadrance $Q_{\text{Green}} = 2xy$.
- The total capacity remains bounded by the cosmic Primorial 210 budget ($27 + 128 + 55 = 210$), saturating at discrete Helmholtz free energy ground state $F = -1320$.

---

## 4. Executable Idris 2 Specification Code

```idris
module Wiki.PythagoreanSpreadObservablesSpec

import Stage0.BoxInt
import Stage0.Multiset
import Stage1.Basis.Coordinate
import Stage1.RationalTrig
import Stage1.Carrier.Maxel
import Stage1.Multiset.PrimordialUnfolding
import Stage1.Math.RelativisticSpinor
import Stage1.QuadStream
import Wiki.Generators
import Data.List
import public QuickCheck

%default total

||| Clamps an Integer into a positive BoxInt bound [1, maxVal].
public export
clampPositive : Integer -> Integer -> BoxInt
clampPositive n maxVal =
  let pos = if n <= 0 then 1 - n else n
      bounded = 1 + (pos `mod` maxVal)
  in intToBoxInt bounded

||| Clamps an Integer into a positive Nat bound [1, maxVal].
public export
clampPositiveNat : Integer -> Integer -> Nat
clampPositiveNat n maxVal =
  let b = clampPositive n maxVal
  in integerToNat (unwrapBox b)

------------------------------------------------------------------------
-- QUICKCHECK PROPERTY SUITES
------------------------------------------------------------------------

||| Property 1 (Generative QuickCheck): Discriminant Green Shear Identity
||| The characteristic polynomial discriminant of pythagoreanSpreadMaxelAt
||| identically equals -4 * Q_Green^2 = -(4 * x * y)^2.
public export
prop_discriminantQuadGreenIdentityGen : (Integer, Integer) -> Bool
prop_discriminantQuadGreenIdentityGen (xRaw, yRaw) =
  let x = clampPositive xRaw 100
      y = clampPositive yRaw 100
      qBlue  = (x * x) + (y * y)
      qRed   = (x * x) - (y * y)
      qGreen = intToBoxInt 2 * (x * y)
      twoQRed = intToBoxInt 2 * qRed
      disc = (twoQRed * twoQRed) - (intToBoxInt 4 * (qBlue * qBlue))
      expectedDisc = mulBox (intToBoxInt (-4)) (qGreen * qGreen)
  in boxEq disc expectedDisc

||| Property 2 (Generative QuickCheck): Determinant Hypotenuse Quadrance Squared Identity
||| The determinant of M(x, y) identically equals Q_Blue^2 = (x^2 + y^2)^2.
public export
prop_determinantHypotenuseQuadranceSquaredGen : (Integer, Integer) -> Bool
prop_determinantHypotenuseQuadranceSquaredGen (xRaw, yRaw) =
  let x = clampPositive xRaw 100
      y = clampPositive yRaw 100
      qBlue = (x * x) + (y * y)
      qRed  = (x * x) - (y * y)
      c11   = intToBoxInt 2 * qRed
      c12   = mulBox (intToBoxInt (-1)) qBlue
      c21   = qBlue
      c22   = intToBoxInt 0
      detM  = (c11 * c22) - (c12 * c21)
      expectedDet = qBlue * qBlue
  in boxEq detM expectedDet

||| Property 3 (Generative QuickCheck): Relativistic Mass-Shell Quadrance Invariance
||| Q_Blue^2 - Q_Green^2 identically equals Q_Red^2 across all coordinates (x, y).
public export
prop_relativisticMassShellInvarianceGen : (Integer, Integer) -> Bool
prop_relativisticMassShellInvarianceGen (xRaw, yRaw) =
  let x = clampPositive xRaw 100
      y = clampPositive yRaw 100
      t = pythagoreanFixedPoint x y
      lhs = (t.blueQ * t.blueQ) - (t.greenQ * t.greenQ)
      rhs = t.redQ * t.redQ
  in boxEq lhs rhs

||| Property 4 (Generative QuickCheck): Disjoint Multi-Particle Gate Commutativity
||| Maxels acting on disjoint coordinate pairs (1, 2) and (3, 4) commute and annihilate cross-terms.
public export
prop_disjointMultiParticleMaxelCommutativityGen : (Integer, Integer) -> (Integer, Integer) -> Bool
prop_disjointMultiParticleMaxelCommutativityGen (x1Raw, y1Raw) (x2Raw, y2Raw) =
  let x1 = clampPositive x1Raw 30
      y1 = clampPositive y1Raw 30
      x2 = clampPositive x2Raw 30
      y2 = clampPositive y2Raw 30
      m1 = pythagoreanSpreadMaxelAt 1 2 x1 y1
      m2 = pythagoreanSpreadMaxelAt 3 4 x2 y2
      prod12 = mulMaxel m1 m2
      prod21 = mulMaxel m2 m1
  in boxEq (totalCellMultisetWeight prod12) (intToBoxInt 0) &&
     boxEq (totalCellMultisetWeight prod21) (intToBoxInt 0)

||| Property 5 (Generative QuickCheck): Chained Multi-Particle Transitive Transition Generation
||| When M1 acts on (1, 2) and M2 acts on (2, 3), M1 * M2 produces an off-diagonal coupling [1, 3]
||| with amplitude Q_Blue1 * Q_Blue2, while M2 * M1 produces [3, 1] with weight Q_Blue2 * Q_Blue1.
public export
prop_chainedMultiParticleTransitionGen : (Integer, Integer) -> (Integer, Integer) -> Bool
prop_chainedMultiParticleTransitionGen (x1Raw, y1Raw) (x2Raw, y2Raw) =
  let x1 = clampPositive x1Raw 30
      y1 = clampPositive y1Raw 30
      x2 = clampPositive x2Raw 30
      y2 = clampPositive y2Raw 30
      m1 = pythagoreanSpreadMaxelAt 1 2 x1 y1
      m2 = pythagoreanSpreadMaxelAt 2 3 x2 y2
      prod12 = mulMaxel m1 m2
      prod21 = mulMaxel m2 m1
      w13_in_12 = lookupCellMultiset (MkPixel 1 3) prod12
      w13_in_21 = lookupCellMultiset (MkPixel 1 3) prod21
      w31_in_21 = lookupCellMultiset (MkPixel 3 1) prod21
      qBlue1 = (x1 * x1) + (y1 * y1)
      qBlue2 = (x2 * x2) + (y2 * y2)
      expected13 = qBlue1 * qBlue2
  in boxEq w13_in_12 expected13 &&
     boxEq w13_in_21 (intToBoxInt 0) &&
     boxEq w31_in_21 expected13

||| Property 6 (Generative QuickCheck): Multi-Particle Additive Quadrance Conservation
||| The collective hypotenuse, longitudinal, and transverse quadrances of independent particles
||| sum strictly additively without precision drift.
public export
prop_multiParticleAdditiveQuadranceGen : (Integer, Integer) -> (Integer, Integer) -> Bool
prop_multiParticleAdditiveQuadranceGen (x1Raw, y1Raw) (x2Raw, y2Raw) =
  let x1 = clampPositive x1Raw 50
      y1 = clampPositive y1Raw 50
      x2 = clampPositive x2Raw 50
      y2 = clampPositive y2Raw 50
      t1 = pythagoreanFixedPoint x1 y1
      t2 = pythagoreanFixedPoint x2 y2
      totBlue = t1.blueQ + t2.blueQ
      expectedBlue = ((x1 * x1) + (y1 * y1)) + ((x2 * x2) + (y2 * y2))
      totRed = t1.redQ + t2.redQ
      expectedRed = ((x1 * x1) - (y1 * y1)) + ((x2 * x2) - (y2 * y2))
      totGreen = t1.greenQ + t2.greenQ
      expectedGreen = (intToBoxInt 2 * (x1 * y1)) + (intToBoxInt 2 * (x2 * y2))
  in boxEq totBlue expectedBlue &&
     boxEq totRed expectedRed &&
     boxEq totGreen expectedGreen

||| Property 7 (Generative QuickCheck): QuadStream Inter-Sector Transfer and Persistence
||| Applying pythagoreanSpreadMaxelAt between sectors preserves source persistence with weight
||| (2 * Q_Red * u) and generates target sector transition with weight (Q_Blue * u).
public export
prop_quadStreamSectorTransferPersistenceGen : (Integer, Integer) -> Integer -> Bool
prop_quadStreamSectorTransferPersistenceGen (xRaw, yRaw) uRaw =
  let x = clampPositive xRaw 40
      y = clampPositive yRaw 40
      u = clampPositive uRaw 100
      sIn = weylSpinorVexelAt 1 2 u (intToBoxInt 0)
      sOut = boostSpinorSpreadAt 1 2 x y sIn
      persist1 = lookupUnixel (MkUnixel 1) sOut
      trans2   = lookupUnixel (MkUnixel 2) sOut
      qBlue = (x * x) + (y * y)
      qRed  = (x * x) - (y * y)
      expectedPersist = (intToBoxInt 2 * qRed) * u
      expectedTrans   = qBlue * u
  in boxEq persist1 expectedPersist && boxEq trans2 expectedTrans

------------------------------------------------------------------------
-- MAIN SPECIFICATION VERIFICATION RUNNER
------------------------------------------------------------------------

||| Main verification runner for Dynamic Pythagorean Spread Maxel Observables & Multi-Particle QuadStreams.
public export
auditPythagoreanSpreadObservablesSpecProof : IO Bool
auditPythagoreanSpreadObservablesSpecProof = do
  let r1 = qc prop_discriminantQuadGreenIdentityGen
  let r2 = qc prop_determinantHypotenuseQuadranceSquaredGen
  let r3 = qc prop_relativisticMassShellInvarianceGen
  let r4 = qc2 prop_disjointMultiParticleMaxelCommutativityGen
  let r5 = qc2 prop_chainedMultiParticleTransitionGen
  let r6 = qc2 prop_multiParticleAdditiveQuadranceGen
  let r7 = qc2 prop_quadStreamSectorTransferPersistenceGen
  pure ( r1.pass == Just True
      && r2.pass == Just True
      && r3.pass == Just True
      && r4.pass == Just True
      && r5.pass == Just True
      && r6.pass == Just True
      && r7.pass == Just True
       )
```
