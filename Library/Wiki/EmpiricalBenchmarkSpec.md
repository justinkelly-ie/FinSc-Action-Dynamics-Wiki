# Empirical Constants & QuickCheck Property Verification (`FinScActionDynamics.EmpiricalCatalog`)

This chapter verifies exact rational confidence intervals (`EmpiricalInterval = (Proportion, Proportion, Proportion)`) for **CODATA 2022**, **CERN LHC / PDG 2024**, and **Planck 2018** dimensionless physical ratios, alongside randomized `idris2-QuickCheck` property tests over `ActionMechanics`, `ElectromagnetismAndWaves`, and `EmpiricalCatalog`.

```idris
module Wiki.EmpiricalBenchmarkSpec

import FinScActionDynamics
import QuickCheck

%default total

public export
0 prfWikiEmpiricalCatalog :
  FinScActionDynamics.EmpiricalCatalog.checkEmpiricalCatalog = True
prfWikiEmpiricalCatalog = Refl

public export
prop_chromoTriadIdentity : Integer -> Integer -> Bool
prop_chromoTriadIdentity x y =
  let (qB, qR, qG) = chromoTriad (MkBoxInt x) (MkBoxInt y)
  in (qR * qR + qG * qG) == (qB * qB)

public export
prop_poyntingBalance : Integer -> Integer -> Integer -> Bool
prop_poyntingBalance eb s j =
  verifyPoyntingBalance (MkBoxInt eb) (MkBoxInt eb) (MkBoxInt s) (MkBoxInt j)

public export
prop_empiricalIntervalValid : Integer -> Integer -> Integer -> Bool
prop_empiricalIntervalValid a b c =
  let lo  = MkProportion (MkBoxInt (min a (min b c))) 100
      hi  = MkProportion (MkBoxInt (max a (max b c))) 100
      nom = MkProportion (MkBoxInt (a + b + c - min a (min b c) - max a (max b c))) 100
  in isValidEmpiricalInterval (nom, lo, hi) && withinEmpiricalInterval nom (nom, lo, hi)

export
runQuickCheckPhysicsProps : IO Bool
runQuickCheckPhysicsProps = do
  let r1 = qc2 prop_chromoTriadIdentity
  let r2 = qc3 prop_poyntingBalance
  let r3 = qc3 prop_empiricalIntervalValid
  pure ((r1.pass == Just True) && (r2.pass == Just True) && (r3.pass == Just True))

public export
auditEmpiricalCatalog : (Bool, List String)
auditEmpiricalCatalog =
  let ok = checkEmpiricalCatalog
  in (ok,
      [ "[Empirical] CODATA 2022 / PDG 2024 / Planck 2018 Intervals: " ++ show ok
      , "  - m_p/m_e = " ++ show (fst protonElectronMassRatio) ++ ", m_mu/m_e = " ++ show (fst muonElectronMassRatio)
      , "  - alpha^-1 = " ++ show (fst inverseFineStructureConstant) ++ ", m_W/m_Z = " ++ show (fst electroweakBosonMassRatio) ++ ", n_s = " ++ show (fst cosmicInflationSpectralIndex)
      ])
```
