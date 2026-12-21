module Wiki.Main

import Data.List
import System
import Wiki.Mechanics.VariationalAndSymplectic
import Wiki.Mechanics.ChromogeometryAndOptics
import Wiki.Mechanics.ToroidalAndGalacticDynamics
import Wiki.Electromagnetism.PotentialsGaugeAndDuality
import Wiki.Electromagnetism.RelativisticFieldsAndOptics
import Wiki.Electromagnetism.DispersionCavitiesAndPlasma
import Wiki.Thermodynamics.FreeEnergyAndEntropicArrow
import Wiki.Thermodynamics.FluctuationsAndPartitions
import Wiki.Thermodynamics.InformationAndRenormalization
import Wiki.Quantum.BornCoherenceAndNoCloning
import Wiki.Quantum.GatesStabilizersAndOracles
import Wiki.Quantum.CavitySpinorsAndRunningCoupling
import Wiki.Condensed.LatticeGaugeAndColorAlgebra
import Wiki.Condensed.QuantumHallAndStringDefects
import Wiki.Condensed.SuperconductivityAndFluids
import Wiki.Particle.ElectroweakAndFlavor
import Wiki.Particle.ConfinementHadronsAndScattering
import Wiki.Particle.NucleosynthesisAndChirality
import Wiki.Gravity.CompactObjectsAndHorizons
import Wiki.Gravity.HolographyAndSpinNetworks
import Wiki.Gravity.QuantumCosmologyAndGenesis
import Wiki.EmpiricalBenchmarkSpec

%default total

covering
main : IO ()
main = do
  putStrLn "========================================================"
  putStrLn "  FINSC-ACTION-DYNAMICS: 90 LAWS OF PHYSICS WIKI SUITE  "
  putStrLn "========================================================"
  let reports : List (Bool, List String)
      reports =
        [ auditVariationalAndSymplectic
        , auditChromogeometryAndOptics
        , auditToroidalAndGalacticDynamics
        , auditPotentialsGaugeAndDuality
        , auditRelativisticFieldsAndOptics
        , auditDispersionCavitiesAndPlasma
        , auditFreeEnergyAndEntropicArrow
        , auditFluctuationsAndPartitions
        , auditInformationAndRenormalization
        , auditBornCoherenceAndNoCloning
        , auditGatesStabilizersAndOracles
        , auditCavitySpinorsAndRunningCoupling
        , auditLatticeGaugeAndColorAlgebra
        , auditQuantumHallAndStringDefects
        , auditSuperconductivityAndFluids
        , auditElectroweakAndFlavor
        , auditConfinementHadronsAndScattering
        , auditNucleosynthesisAndChirality
        , auditCompactObjectsAndHorizons
        , auditHolographyAndSpinNetworks
        , auditQuantumCosmologyAndGenesis
        , auditEmpiricalCatalog
        ]
  traverse_ (\(_, lns) => traverse_ putStrLn lns) reports
  qcOk <- runQuickCheckPhysicsProps
  putStrLn ("  [QuickCheck] Randomized physics law properties: " ++ show qcOk)
  if all Builtin.fst reports && qcOk
    then putStrLn "ALL 90 LAWS OF PHYSICS & EMPIRICAL BENCHMARKS PASSED"
    else do
      putStrLn "FINSC-ACTION-DYNAMICS WIKI SUITE FAILED"
      exitFailure
