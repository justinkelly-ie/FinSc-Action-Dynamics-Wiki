# Empirical Constants & QuickCheck Property Verification (`FinScActionDynamics.EmpiricalCatalog`)

This chapter verifies exact rational confidence intervals (`EmpiricalInterval = (Proportion, Proportion, Proportion)`) for **10 CODATA 2022, CERN LHC / PDG 2024, Fermilab, and Planck 2018** dimensionless physical benchmarks, alongside 10 randomized `idris2-QuickCheck` property tests across `FinSc-Action-Dynamics`.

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

public export
prop_emDualQuadranceInvariant : Integer -> Integer -> Integer -> Bool
prop_emDualQuadranceInvariant e0 e1 b0 =
  let eF : Box BoxInt (Fin 2); eF = fromSeqBox {n = 2} [MkBoxInt e0, MkBoxInt e1]
      bF : Box BoxInt (Fin 2); bF = fromSeqBox {n = 2} [MkBoxInt b0, MkBoxInt (e0 - b0)]
  in emFieldQuadrance (emDualTurn (eF, bF)) == emFieldQuadrance (eF, bF)

public export
prop_dielectricInterfaceDet : Integer -> Integer -> Bool
prop_dielectricInterfaceDet n1 n2 =
  let x = MkBoxInt n1
      y = MkBoxInt n2
  in detOn (finSupportBox 2) (dielectricInterfaceNested x y) == 4 * x * y

public export
prop_freeEnergyPolyMatchesDirect : Integer -> Integer -> Integer -> Bool
prop_freeEnergyPolyMatchesDirect u s t =
  let uB = MkBoxInt u
      sB = MkBoxInt s
      tB = MkBoxInt t
      p  = freeEnergyTempPoly uB sB
  in evalPolyAt p tB ==
     helmholtzFreeEnergyBox tB (singletonBox (the (Fin 1) FZ) uB)
       (singletonBox (the (Fin 1) FZ) sB) (singletonBox (the (Fin 1) FZ) 1)

public export
prop_hadamardDoubleScale : Integer -> Integer -> Bool
prop_hadamardDoubleScale a b =
  let v : Box BoxInt (Fin 2); v = fromSeqBox {n = 2} [MkBoxInt a, MkBoxInt b]
  in actNestedR hadamardBox2 (actNestedR hadamardBox2 v) == scaleM (MkBoxInt 2) v

public export
prop_mesonColorSinglet : Integer -> Integer -> Integer -> Bool
prop_mesonColorSinglet r g b =
  let q    = fromSeqBox {n = 3} [MkBoxInt r, MkBoxInt g, MkBoxInt b]
      qBar = fromSeqBox {n = 3} [MkBoxInt (-r), MkBoxInt (-g), MkBoxInt (-b)]
  in isColorSingletBox (q <+> qBar)

public export
prop_mandelstamSumIdentity : Integer -> Integer -> Integer -> Bool
prop_mandelstamSumIdentity a b c =
  let p1 = MkBoxInt a
      p2 = MkBoxInt b
      p3 = MkBoxInt c
  in case mandelstamChannels p1 p2 p3 of
       (s, t, u, p4) => (s + t + u) == (p1 * p1 + p2 * p2 + p3 * p3 + p4 * p4)

public export
prop_stressEnergyTrace4D : Integer -> Integer -> Bool
prop_stressEnergyTrace4D rho p =
  let rB = MkBoxInt rho
      pB = MkBoxInt p
  in stressEnergyTrace4D (isotropicFluidStress4D rB pB) == (rB - 3 * pB)

export
runQuickCheckPhysicsProps : IO Bool
runQuickCheckPhysicsProps = do
  let r1  = qc2 prop_chromoTriadIdentity
  let r2  = qc3 prop_poyntingBalance
  let r3  = qc3 prop_empiricalIntervalValid
  let r4  = qc3 prop_emDualQuadranceInvariant
  let r5  = qc2 prop_dielectricInterfaceDet
  let r6  = qc3 prop_freeEnergyPolyMatchesDirect
  let r7  = qc2 prop_hadamardDoubleScale
  let r8  = qc3 prop_mesonColorSinglet
  let r9  = qc3 prop_mandelstamSumIdentity
  let r10 = qc2 prop_stressEnergyTrace4D
  pure ((r1.pass == Just True) && (r2.pass == Just True) && (r3.pass == Just True) &&
        (r4.pass == Just True) && (r5.pass == Just True) && (r6.pass == Just True) &&
        (r7.pass == Just True) && (r8.pass == Just True) && (r9.pass == Just True) &&
        (r10.pass == Just True))

public export
auditEmpiricalCatalog : (Bool, List String)
auditEmpiricalCatalog =
  let ok = checkEmpiricalCatalog
  in (ok,
      [ "[Empirical] 10 CODATA 2022 / PDG 2024 / Fermilab / Planck 2018 Intervals: " ++ show ok
      , "  - m_p/m_e = " ++ show (fst protonElectronMassRatio) ++ ", m_mu/m_e = " ++ show (fst muonElectronMassRatio)
      , "  - alpha^-1 = " ++ show (fst inverseFineStructureConstant) ++ ", m_W/m_Z = " ++ show (fst electroweakBosonMassRatio) ++ ", n_s = " ++ show (fst cosmicInflationSpectralIndex)
      , "  - Mercury = " ++ show (fst mercuryPerihelionPrecessionArcsec) ++ ", M_Ch = " ++ show (fst chandrasekharSolarMassLimit) ++ ", Phi_0 = " ++ show (fst superconductingFluxQuantumWb15)
      , "  - a_mu = " ++ show (fst muonAnomalousMagneticMoment) ++ ", Casimir exp = " ++ show (fst casimirForceDistanceExponent)
      ])
```
