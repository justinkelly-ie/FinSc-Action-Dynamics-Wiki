module Wiki.Main

import Data.List
import System
import Wiki.ActionMechanicsLaws
import Wiki.ElectromagnetismWaveLaws
import Wiki.ThermodynamicsInfoLaws
import Wiki.QuantumSpinLaws
import Wiki.TopologyCondensedLaws
import Wiki.ParticleNuclearLaws
import Wiki.GravityCosmologyLaws
import Wiki.EmpiricalBenchmarkSpec

%default total

covering
main : IO ()
main = do
  putStrLn "========================================================"
  putStrLn "  FINSC-ACTION-DYNAMICS: 60 LAWS OF PHYSICS WIKI SUITE  "
  putStrLn "========================================================"
  let reports : List (Bool, List String)
      reports =
        [ auditActionMechanicsLaws
        , auditElectromagnetismWaveLaws
        , auditThermodynamicsInfoLaws
        , auditQuantumSpinLaws
        , auditTopologyCondensedLaws
        , auditParticleNuclearLaws
        , auditGravityCosmologyLaws
        , auditEmpiricalCatalog
        ]
  traverse_ (\(_, lns) => traverse_ putStrLn lns) reports
  qcOk <- runQuickCheckPhysicsProps
  putStrLn ("  [QuickCheck] Randomized physics law properties: " ++ show qcOk)
  if all Builtin.fst reports && qcOk
    then putStrLn "ALL 60 LAWS OF PHYSICS & EMPIRICAL BENCHMARKS PASSED"
    else do
      putStrLn "FINSC-ACTION-DYNAMICS WIKI SUITE FAILED"
      exitFailure
