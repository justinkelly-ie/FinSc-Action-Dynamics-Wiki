# Helmholtz Free Energy, Polynomial Expansion & Entropic Arrow (Laws 15–15c)

In finite multiset thermodynamics, energy, entropy, and free energy are exact integer inner products and `PolyNumber` expansions (`Box BoxInt Nat`) with zero floating-point drift.

## 1. Multi-Sector Helmholtz Linearity (Law 15)

Given internal energy weights $U$, entropy weights $S$, and sector counts $N$ in `Box BoxInt k`, `helmholtzFreeEnergyBox temp uW sW cnt` computes $(U - T S) \cdot N$. Over the 5-variable polynomial ring `Box BoxInt (Space 5)`, $(U_1 + U_2 - T(S_1 + S_2)) N = (U_1 - T S_1) N + (U_2 - T S_2) N$, verified at compile time (`QTT 0`).

## 2. Temperature-Expansion `PolyNumber` & Legendre Derivative (Law 15b)

Encoding $F(T) = U - S \cdot T$ directly into `freeEnergyTempPoly u s` (`PolyNumber = Box BoxInt Nat`) makes thermodynamic differentiation purely algebraic: `derivePoly` extracts $-S = \partial F / \partial T$ identically without limits.

## 3. Monotone Entropic Cascade & Telescoping Second Law (Law 15c)

Along any trajectory `[(u_0, s_0), (u_1, s_1), ...]`, `isFreeEnergyCascadeMonotone` certifies $\Delta F_k \le 0$ at each step, while `cascadeFreeEnergyDrop` telescopes via $[+F_{\text{mid}}, -F_{\text{mid}}] = []$ to the net endpoint drop $F_{\text{final}} - F_{\text{initial}}$.

```idris
module Wiki.Thermodynamics.FreeEnergyAndEntropicArrow

import FinScActionDynamics

%default total

public export
checkFreeEnergyAndEntropicArrow : Bool
checkFreeEnergyAndEntropicArrow =
  law15HelmholtzOk &&
  law15bFreeEnergyPolyOk &&
  law15cEntropicCascadeOk

public export
0 prfWikiFreeEnergyAndEntropicArrow :
  Wiki.Thermodynamics.FreeEnergyAndEntropicArrow.checkFreeEnergyAndEntropicArrow = True
prfWikiFreeEnergyAndEntropicArrow = Refl

public export
auditFreeEnergyAndEntropicArrow : (Bool, List String)
auditFreeEnergyAndEntropicArrow =
  let ok = checkFreeEnergyAndEntropicArrow
  in (ok,
      [ "[Thermodynamics 1/3] Free Energy PolyNumber & Entropic Arrow: " ++ show ok
      , "  - Universal 5-var Helmholtz linearity & derivePoly entropy extraction: True"
      , "  - Monotone free-energy cascade & telescoping second-law drop: True"
      ])
```
