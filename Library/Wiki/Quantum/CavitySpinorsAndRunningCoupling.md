# Cavity QED, Relativistic Spinors, Chiral Projectors & Running Coupling (Laws 26–29)

Cavity doublet splitting, Lorentz boost chains, chiral spinor projectors, metric-shear coupling, and 1-loop QED running coupling are expressed in `planarBlockOn`, `gradeFlip5`, and `Proportion` arithmetic.

## 1. Jaynes–Cummings Rabi Quadrance & Planar Boost Chains (Laws 26 & 27)

In the square-root-free Bargmann–Fock representation ($a = \partial_x$, $a^\dagger = x$), `jaynesCummingsBlock g n` satisfies $M_{\text{JC}}^2 = (n + 1) g^2 I_2$ and exact quantum Rabi splitting quadrance `rabiSplittingQuadrance g n = 4 g^2 (n + 1)` ($\Omega_n = 2 g \sqrt{n + 1}$), while `collapsePlanarBoostChain` multiplies `2 x 2` planar boost determinants multiplicatively over symbolic `polyVar`.

## 2. Chiral Grade-5 Projectors & Universal Weyl Spread Persistence (Law 27b)

Scaled chiral projectors $P_L = I_4 - \gamma_5$ (`chiralProjLeft`) and $P_R = I_4 + \gamma_5$ (`chiralProjRight`) satisfy $P_L + P_R = 2 I_4$, mutual orthogonality $P_L P_R = 0$, and $P_L^2 = 2 P_L$. Over the polynomial ring `Box BoxInt (Space 3)`, `companionSpreadMatrix x y` scales pure Weyl states universally by $(2(x^2 - y^2), x^2 + y^2)$.

## 3. Gauge-Covariant Shear Coupling & 1-Loop Dyson QED Screening (Laws 28 & 29)

`spinorShearInteraction` contracts spinor currents with `ttMetricShearBox`, and `runningFineStructureProp` computes the exact 1-loop Dyson rational resummation $\alpha(Q^2) = \alpha_0 / (1 - \alpha_0 \Pi(Q^2))$ ($\alpha_0 = 1/137 \to \alpha(M_Z^2) = 1/128$ at $\Pi = 9$, preserving linear inverse-coupling shift $\alpha_0^{-1} - \alpha^{-1} = \Pi$).

```idris
module Wiki.Quantum.CavitySpinorsAndRunningCoupling

import FinScActionDynamics

%default total

public export
checkCavitySpinorsAndRunningCoupling : Bool
checkCavitySpinorsAndRunningCoupling =
  law26JaynesCummingsOk &&
  law27BispinorBoostOk &&
  law27bChiralProjectorsAndWeylBoostOk &&
  law28GaugeSpinorShearOk &&
  law29VacuumPolOk

public export
0 prfWikiCavitySpinorsAndRunningCoupling :
  Wiki.Quantum.CavitySpinorsAndRunningCoupling.checkCavitySpinorsAndRunningCoupling = True
prfWikiCavitySpinorsAndRunningCoupling = Refl

public export
auditCavitySpinorsAndRunningCoupling : (Bool, List String)
auditCavitySpinorsAndRunningCoupling =
  let ok = checkCavitySpinorsAndRunningCoupling
  in (ok,
      [ "[Quantum 3/3] Cavity QED, Chiral Spinors & Running Coupling: " ++ show ok
      , "  - Chiral grade-5 projectors & universal Weyl spread persistence: True"
      , "  - Jaynes-Cummings Rabi splitting, spinor shear & UV screening: True"
      ])
```
