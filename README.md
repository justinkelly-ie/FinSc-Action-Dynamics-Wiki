# FinSc-Action-Dynamics-Wiki: The 80 Laws of Physics & Empirical Benchmarks

Literate Idris 2 verification suite and reference catalog for **Layer 5 `FinSc-Action-Dynamics`**, built on the 4-layer core stack (`FinSc-Box -> FinSc-SpaceTime -> FinSc-Lens -> FinSc-Physics`).

```text
FinSc-Box             (Layer 1: Pure Nested Box, RecBox, PolyNumber, Space n)
    │
    ▼
FinSc-SpaceTime       (Layer 2: Time.{Horizon, Stream}, Geometry + Blind Dynamics)
    │
    ▼
FinSc-Lens            (Layer 3: Non-Perturbing Horizons, Proportion Readouts, BlackBoxLab)
    │
    ▼
FinSc-Physics         (Layer 4: Variational, GaugeSpin, Conservation)
    │
    ▼
FinSc-Action-Dynamics (Layer 5: 80 Constructive Laws of Physics + Empirical Benchmarks)
                        └── Verified by FinSc-Action-Dynamics-Wiki (off the main build path)
```

## Wiki Chapters

### Mechanics & Astrodynamics (`Library/Wiki/Mechanics/`)
- [`VariationalAndSymplectic.md`](Library/Wiki/Mechanics/VariationalAndSymplectic.md) — Laws 1, 1b, 2, 3: Stationary action cancellation, geodesic least action, Noether momentum, symplectic leapfrog vs contact dissipation.
- [`ChromogeometryAndOptics.md`](Library/Wiki/Mechanics/ChromogeometryAndOptics.md) — Laws 4, 4b, 5, 6: Chromogeometric triad & companion spread matrix, rational Kepler 3rd law, rational Snell spread refraction.
- [`ToroidalAndGalacticDynamics.md`](Library/Wiki/Mechanics/ToroidalAndGalacticDynamics.md) — Laws 7, 7b, 8, 8b, 8c: 3-torus minimum-image wrap, pairwise 2-body momentum conservation, core+halo crossover & galactic rotation asymptote, projective multi-lens gravitational deflection.

### Electromagnetism, Optics & Waves (`Library/Wiki/Electromagnetism/`)
- [`PotentialsGaugeAndDuality.md`](Library/Wiki/Electromagnetism/PotentialsGaugeAndDuality.md) — Laws 9, 9b, 9c: Poynting energy continuity & toroidal closure, potential drop & plaquette gauge invariance + closed-surface solenoidal cancellation, electric-magnetic quarter-turn duality.
- [`RelativisticFieldsAndOptics.md`](Library/Wiki/Electromagnetism/RelativisticFieldsAndOptics.md) — Laws 9d, 9e, 10: Relativistic `(2+1)D` traceless EM matrix & unimodular boost invariance, dielectric interface & optical transfer stack determinants, transverse-traceless gravitational shear & quadrupole loss.
- [`DispersionCavitiesAndPlasma.md`](Library/Wiki/Electromagnetism/DispersionCavitiesAndPlasma.md) — Laws 11, 11b, 12, 13, 14: London & Casimir-Polder dispersion, multipole `PolyNumber` superposition & derivative, Casimir parallel-plate cavity force, Alfvén MHD speed & flux freezing, CMB plasma decoupling.

### Condensed Matter, Gauge Loops & Lattice Fluids (`Library/Wiki/Condensed/`)
- [`LatticeGaugeAndColorAlgebra.md`](Library/Wiki/Condensed/LatticeGaugeAndColorAlgebra.md) — Laws 30, 30b, 30c, 31, 32: Gaussian Wilson loop gauge invariance, QTT `1` linear bilateral flux conservation, `Fin 3` traceless `SU(3)` color-generator commutators, quantized plaquette flux, parity-odd Chern-Simons photon mass.
- [`QuantumHallAndStringDefects.md`](Library/Wiki/Condensed/QuantumHallAndStringDefects.md) — Laws 33, 34, 35, 36: Bulk-edge $\mathbb{Z}_2$ parity correspondence, Kitaev toric code string endpoint annihilation, fractional quantum Hall anyons, zero-dissipation Hall viscosity.
- [`SuperconductivityAndFluids.md`](Library/Wiki/Condensed/SuperconductivityAndFluids.md) — Laws 37, 38, 39, 40: Landauer-Büttiker multi-terminal conduction, superconducting flux quantization & Josephson phase, BCS gap & condensation energy, D2Q9 lattice fluid conservation.

### Thermodynamics, Statistical Mechanics & Information (`Library/Wiki/Thermodynamics/`)
- [`FreeEnergyAndEntropicArrow.md`](Library/Wiki/Thermodynamics/FreeEnergyAndEntropicArrow.md) — Laws 15, 15b, 15c: Multi-sector Helmholtz linearity, temperature-expansion `PolyNumber` & Legendre entropy derivative, monotone entropic cascade telescoping.
- [`FluctuationsAndPartitions.md`](Library/Wiki/Thermodynamics/FluctuationsAndPartitions.md) — Laws 16, 16b, 17, 18: Jarzynski equality, subsystem partition factorization & mean-energy additivity, Crooks reversal, Onsager reciprocity.
- [`InformationAndRenormalization.md`](Library/Wiki/Thermodynamics/InformationAndRenormalization.md) — Laws 19, 20, 21, 22, 22b: Landauer erasure, Kraft-McMillan prefix & Stern-Brocot depth, Callan-Symanzik beta & Fisher quadrance, 2x2 plaquette RG coarse-graining & cyclic work-heat balance.

### Quantum Coherence, Gates & Relativistic Spinors (`Library/Wiki/Quantum/`)
- [`BornCoherenceAndNoCloning.md`](Library/Wiki/Quantum/BornCoherenceAndNoCloning.md) — Laws 23, 23b, 23c, 24: Born rule projection, ensemble purity & magic trace channels, QTT `1` readout & algebraic no-cloning obstruction, Bohmian potential.
- [`GatesStabilizersAndOracles.md`](Library/Wiki/Quantum/GatesStabilizersAndOracles.md) — Laws 25, 25b, 25c, 25d: Teleportation 4-syndrome restoration, square-root-free Hadamard & Bell entanglement, Clifford stabilizers, 2-qubit Deutsch-Jozsa interference.
- [`CavitySpinorsAndRunningCoupling.md`](Library/Wiki/Quantum/CavitySpinorsAndRunningCoupling.md) — Laws 26, 27, 27b, 28, 29: Jaynes-Cummings Rabi splitting, bispinor boost chain, chiral grade-5 projectors & Weyl spread persistence, spinor shear coupling, vacuum polarization.

### Particle, Gravity & Empirical Benchmarks
- [`ParticleNuclearLaws.md`](Library/Wiki/ParticleNuclearLaws.md) — Laws 41–51: Chiral anomaly, Higgs mass, CKM unitarity, Jarlskog CP, PMNS neutrino oscillation, QCD string/Regge, baryogenesis, triple-alpha, Iron-56 binding, homochirality, Oregonator.
- [`GravityCosmologyLaws.md`](Library/Wiki/GravityCosmologyLaws.md) — Laws 52–60: Degeneracy collapse hierarchy, Kerr Penrose, Hawking-Page, Hawking radiation, Page curve, holographic bound, Ryu-Takayanagi, DeWitt supermetric & Wheeler-DeWitt constraint, cosmic genesis & `3+1D` freeze-out.
- [`EmpiricalBenchmarkSpec.md`](Library/Wiki/EmpiricalBenchmarkSpec.md) — CODATA 2022, PDG 2024, and Planck 2018 exact rational intervals + `idris2-QuickCheck` property tests.

---

## Complete 80-Law Catalog

| # | Physics Law | Core Algebraic Expression | Module | `QTT 0` Witness | Chapter |
| :---: | :--- | :--- | :--- | :--- | :--- |
| 1 | Stationary Action & Geodesic Least Action | `varyStepAction` (`+delta - delta = 0`), `trajectoryAction` | `ActionMechanics` | `prfLaw01_StationaryActionPerturbationCancels`, `prfLaw01b_GeodesicLeastAction` | [Variational & Symplectic](Library/Wiki/Mechanics/VariationalAndSymplectic.md) |
| 2 | Noether Discrete Momentum | `canonicalMomentum g q0 q1 == canonicalMomentum g q1 q2` | `ActionMechanics` | `prfLaw02_NoetherMomentumConservation` | [Variational & Symplectic](Library/Wiki/Mechanics/VariationalAndSymplectic.md) |
| 3 | Symplectic Leapfrog vs Contact Shear | `leapfrogSteps` vs `stepContactShear` | `ActionMechanics` | `prfLaw03_SymplecticVsContactDissipation` | [Variational & Symplectic](Library/Wiki/Mechanics/VariationalAndSymplectic.md) |
| 4 | Chromogeometric Triad & Companion Spread | `Q_R^2 + Q_G^2 = Q_B^2`, `det M = Q_B^2` | `ActionMechanics` | `prfLaw04_ChromoPythagoreanTriadUniversal`, `prfLaw04b_CompanionSpreadDetDiscriminantUniversal` | [Chromogeometry & Optics](Library/Wiki/Mechanics/ChromogeometryAndOptics.md) |
| 5 | Rational Kepler 3rd Law | `T^2 - a^3 = 0` (`(k^3, k^2)` in `Z[k]`) | `ActionMechanics` | `prfLaw05_RationalKeplerThirdLaw` | [Chromogeometry & Optics](Library/Wiki/Mechanics/ChromogeometryAndOptics.md) |
| 6 | Rational Snell Refraction | `n1^2 s1 = n2^2 s2` | `ActionMechanics` | `prfLaw06_RationalSnellRefraction` | [Chromogeometry & Optics](Library/Wiki/Mechanics/ChromogeometryAndOptics.md) |
| 7 | 3-Torus Minimum-Image & 2-Body Momentum | `minImageDelta`, `stepToroidalTwoBodyKick` | `ActionMechanics` | `prfLaw07_ToroidalMinimumImageWrap`, `prfLaw07b_ToroidalTwoBodyMomentumConservation` | [Toroidal & Galactic](Library/Wiki/Mechanics/ToroidalAndGalacticDynamics.md) |
| 8 | Galactic Halo Crossover & Projective Lensing | `enclosedRadialMass`, `composeProjectiveDeflections` | `ActionMechanics` | `prfLaw08_FlatGalacticRotationAsymptote`, `prfLaw08b_GalacticCoreHaloAdditivityAndCrossover`, `prfLaw08c_ProjectiveMultiLensDeflection` | [Toroidal & Galactic](Library/Wiki/Mechanics/ToroidalAndGalacticDynamics.md) |
| 9 | Poynting Continuity, Plaquette Gauge & EM Duality | `stepPoyntingCell`, `shiftLinksByPotential`, `emDualTurn`, `emFieldMatrix2x2`, `opticalStackNested` | `ElectromagnetismAndWaves` | `prfLaw09_PoyntingEnergyContinuityAndGlobalClosure`, `prfLaw09b_PlaquetteGaugeInvarianceAndSolenoidClosure`, `prfLaw09c_ElectricMagneticDualityAndEnergyInvariance`, `prfLaw09d_RelativisticEMMatrixInvariantAndBoost`, `prfLaw09e_DielectricTransferDeterminantUniversal` | [Potentials & Duality](Library/Wiki/Electromagnetism/PotentialsGaugeAndDuality.md), [Relativistic & Optics](Library/Wiki/Electromagnetism/RelativisticFieldsAndOptics.md) |
| 10 | Traceless TT Gravitational Wave & Quadrupole | `traceNested h = 0`, `-q3Dot^2 <= 0` | `ElectromagnetismAndWaves` | `prfLaw10_TracelessGravitationalWaveAndQuadrupoleLoss` | [Relativistic & Optics](Library/Wiki/Electromagnetism/RelativisticFieldsAndOptics.md) |
| 11 | Dispersion & Multipole `PolyNumber`s | `-C6 / Q^3`, `-C7 / Q^4`, `multipolePoly`, `derivePoly` | `ElectromagnetismAndWaves` | `prfLaw11_LondonAndCasimirPolderAttraction`, `prfLaw11b_MultipolePolySuperpositionAndDerivative` | [Dispersion & Plasma](Library/Wiki/Electromagnetism/DispersionCavitiesAndPlasma.md) |
| 12 | Casimir Parallel-Plate Force | `E(d-1) - E(d) = -d` | `ElectromagnetismAndWaves` | `prfLaw12_CasimirParallelPlateAttraction` | [Dispersion & Plasma](Library/Wiki/Electromagnetism/DispersionCavitiesAndPlasma.md) |
| 13 | Alfvén MHD Speed & Flux Freezing | `v_A^2 = B^2 / rho`, `B * Area` | `ElectromagnetismAndWaves` | `prfLaw13_AlfvenQuadranceAndFluxFreezing` | [Dispersion & Plasma](Library/Wiki/Electromagnetism/DispersionCavitiesAndPlasma.md) |
| 14 | Plasma Recombination Decoupling | `nFree / nTotal <= 1/1000` | `ElectromagnetismAndWaves` | `prfLaw14_PlasmaRecombinationDecoupling` | [Dispersion & Plasma](Library/Wiki/Electromagnetism/DispersionCavitiesAndPlasma.md) |
| 15 | Helmholtz Free Energy, `PolyNumber` & Entropic Cascade | `(U - T S) <.> cnt`, `freeEnergyTempPoly`, `cascadeFreeEnergyDrop` | `ThermodynamicsAndInfo` | `prfLaw15_HelmholtzFreeEnergyLinearity`, `prfLaw15b_FreeEnergyPolyEvaluationAndEntropyDerivative`, `prfLaw15c_MonotoneFreeEnergyCascadeTelescoping` | [Free Energy & Entropic Arrow](Library/Wiki/Thermodynamics/FreeEnergyAndEntropicArrow.md) |
| 16 | Jarzynski Equality & Partition Factorization | `W_diss = <W> - dF`, `meanEnergyProp (zA * zB)` | `ThermodynamicsAndInfo` | `prfLaw16_JarzynskiDissipatedWorkAndEnsembleNorm`, `prfLaw16b_PartitionFactorizationAndMeanEnergyAdditivity` | [Fluctuations & Partitions](Library/Wiki/Thermodynamics/FluctuationsAndPartitions.md) |
| 17 | Crooks Fluctuation Path Reversal | `w_F + w_B = 0`, `q^(w_F - dF)` | `ThermodynamicsAndInfo` | `prfLaw17_CrooksFluctuationPathReversal` | [Fluctuations & Partitions](Library/Wiki/Thermodynamics/FluctuationsAndPartitions.md) |
| 18 | Onsager Reciprocity & Entropy Production | `isSymNested L`, `X^T L X >= 0` | `ThermodynamicsAndInfo` | `prfLaw18_OnsagerReciprocalAndPositiveEntropyProduction` | [Fluctuations & Partitions](Library/Wiki/Thermodynamics/FluctuationsAndPartitions.md) |
| 19 | Landauer Information Erasure | `eraseRegisterBits` (`E_act + E_sink` inv.) | `ThermodynamicsAndInfo` | `prfLaw19_LandauerErasureEnergyConservation` | [Info & Renormalization](Library/Wiki/Thermodynamics/InformationAndRenormalization.md) |
| 20 | Kraft Prefix & Stern-Brocot Depth | `sum c_l 2^(L-l) <= 2^L` | `ThermodynamicsAndInfo` | `prfLaw20_KraftPrefixCodeAndSternBrocotDepth` | [Info & Renormalization](Library/Wiki/Thermodynamics/InformationAndRenormalization.md) |
| 21 | Callan-Symanzik Beta & Fisher Quadrance | `rgBetaStepProp`, `fisherQuadranceSum` | `ThermodynamicsAndInfo` | `prfLaw21_CallanSymanzikBetaDragAndFisherMetric` | [Info & Renormalization](Library/Wiki/Thermodynamics/InformationAndRenormalization.md) |
| 22 | 2x2 Plaquette RG & Cyclic Work–Heat Balance | `coarseGrainPlaquetteBox`, `multiBlockPlaquetteFlux`, `trajectoryEnergyChange` | `ThermodynamicsAndInfo` | `prfLaw22_RGPlaquetteFluxInvariance`, `prfLaw22b_CyclicFirstLawAndMultiBlockRGFixedPoint` | [Info & Renormalization](Library/Wiki/Thermodynamics/InformationAndRenormalization.md) |
| 23 | Born Rule, Ensemble Coherence & No-Cloning | `bornRuleProjection`, `ensembleCoherenceDeficit`, `noCloningCrossResidual` | `QuantumAndSpin` | `prfLaw23_BornRuleRationalNormalization`, `prfLaw23b_PureVsMixedCoherenceAndTraceChannel`, `prfLaw23c_NoCloningSuperpositionObstruction` | [Born, Coherence & No-Cloning](Library/Wiki/Quantum/BornCoherenceAndNoCloning.md) |
| 24 | Bohmian Quantum Potential | `-Laplacian(R) / (2 R)` | `QuantumAndSpin` | `prfLaw24_BohmianPotentialVanishesOnUniformAmplitude` | [Born, Coherence & No-Cloning](Library/Wiki/Quantum/BornCoherenceAndNoCloning.md) |
| 25 | Teleportation, Bell States, Clifford & Deutsch–Jozsa | `bellCorrectionMatrix`, `hadamardBox2`, `cnotBox4`, `deutschJozsaInterference` | `QuantumAndSpin` | `prfLaw25_QuantumTeleportationAllFourSyndromes`, `prfLaw25b_HadamardInvolutionAndBellStateCreation`, `prfLaw25c_CliffordGateConjugationAndBellStabilizers`, `prfLaw25d_DeutschJozsaHadamardInterference` | [Gates, Stabilizers & Oracles](Library/Wiki/Quantum/GatesStabilizersAndOracles.md) |
| 26 | Jaynes-Cummings Vacuum Rabi Splitting | `2 g (n + 1)` doublet gap | `QuantumAndSpin` | `prfLaw26_JaynesCummingsVacuumRabiSplitting` | [Cavity, Spinors & Coupling](Library/Wiki/Quantum/CavitySpinorsAndRunningCoupling.md) |
| 27 | Bispinor Boost Chain & Chiral Projectors | `collapseDihedronBoostChain`, `chiralProjLeft`, `companionSpreadMatrix` | `QuantumAndSpin` | `prfLaw27_BispinorPositiveDensityAndBoostChainDeterminant`, `prfLaw27b_ChiralProjectorsAndUniversalWeylSpreadBoost` | [Cavity, Spinors & Coupling](Library/Wiki/Quantum/CavitySpinorsAndRunningCoupling.md) |
| 28 | Gauge-Covariant & Metric Shear Coupling | `dPsi - q A psi`, `ttMetricShearBox` | `QuantumAndSpin` | `prfLaw28_GaugeCovariantAndSpinorShearCoupling` | [Cavity, Spinors & Coupling](Library/Wiki/Quantum/CavitySpinorsAndRunningCoupling.md) |
| 29 | Vacuum Polarization Running Coupling | `alpha0 + alpha0 q^2 / (3(N+1))` | `QuantumAndSpin` | `prfLaw29_VacuumPolarizationUVScreening` | [Cavity, Spinors & Coupling](Library/Wiki/Quantum/CavitySpinorsAndRunningCoupling.md) |
| 30 | Wilson Loop, QTT `1` Flux & `SU(3)` Color Algebra | `gaugeTransformTriangle`, `transferFluxLinear`, `su3GeneratorBox` | `CondensedAndLattice` | `prfLaw30_GaussianWilsonLoopGaugeInvariance`, `prfLaw30b_LinearBilateralFluxConservation`, `prfLaw30c_Su3TracelessGeneratorsAndCommutators` | [Lattice Gauge & Color](Library/Wiki/Condensed/LatticeGaugeAndColorAlgebra.md) |
| 31 | Quantized Plaquette Flux on `T^2` | `quantizedPlaquetteFlux` | `CondensedAndLattice` | `prfLaw31_PlaquetteFluxQuantizationAndSubdivision` | [Lattice Gauge & Color](Library/Wiki/Condensed/LatticeGaugeAndColorAlgebra.md) |
| 32 | Parity-Odd Chern-Simons Photon Mass | `k * e^2` parity oddness | `CondensedAndLattice` | `prfLaw32_ParityOddPhotonMassAndZeroLimit` | [Lattice Gauge & Color](Library/Wiki/Condensed/LatticeGaugeAndColorAlgebra.md) |
| 33 | Bulk–Edge `Z_2` Parity Correspondence | `edgeChannelsFromBulkZ2` | `CondensedAndLattice` | `prfLaw33_BulkParityEdgeChannelCorrespondence` | [Quantum Hall & Strings](Library/Wiki/Condensed/QuantumHallAndStringDefects.md) |
| 34 | Kitaev Toric Code `Z_2` String Endpoints | `z2StringEndpoints` (`OneBit + OneBit = EmptyBit`) | `CondensedAndLattice` | `prfLaw34_Z2OpenStringAndClosedLoopAnnihilation` | [Quantum Hall & Strings](Library/Wiki/Condensed/QuantumHallAndStringDefects.md) |
| 35 | Fractional Quantum Hall Anyons | `p : q` charge, `2q` braiding period | `CondensedAndLattice` | `prfLaw35_FractionalQuantumHallChargeAndAnyonPeriod` | [Quantum Hall & Strings](Library/Wiki/Condensed/QuantumHallAndStringDefects.md) |
| 36 | Dissipationless Hall Viscosity | `metricQuadrance (eta * skew) v == 0` | `CondensedAndLattice` | `prfLaw36_HallViscosityZeroDissipationUniversal` | [Quantum Hall & Strings](Library/Wiki/Condensed/QuantumHallAndStringDefects.md) |
| 37 | Landauer-Büttiker Multi-Terminal | `nodalCurrents gMat v`, `sum I = 0` | `CondensedAndLattice` | `prfLaw37_LandauerBuettikerReciprocityAndCurrentConservation` | [Supercond. & Fluids](Library/Wiki/Condensed/SuperconductivityAndFluids.md) |
| 38 | Flux Quantization & Josephson Phase | `n * Phi_0`, `(phi + 2V) mod period` | `CondensedAndLattice` | `prfLaw38_FluxQuantizationAndJosephsonPeriodicity` | [Supercond. & Fluids](Library/Wiki/Condensed/SuperconductivityAndFluids.md) |
| 39 | BCS Superconducting Gap & Saving | `bcsPairingGap`, `-dos * gap^2 / 2` | `CondensedAndLattice` | `prfLaw39_BCSGapAndNegativeCondensationEnergy` | [Supercond. & Fluids](Library/Wiki/Condensed/SuperconductivityAndFluids.md) |
| 40 | D2Q9 Lattice Fluid Conservation | `d2q9Mass`, `d2q9Momentum` | `CondensedAndLattice` | `prfLaw40_D2Q9LatticeFluidMassMomentumConservation` | [Supercond. & Fluids](Library/Wiki/Condensed/SuperconductivityAndFluids.md) |
| 41 | Chiral Anomaly & Atiyah-Singer Index | `nL - nR = Q_top`, `tr(gradeFlip5) = 0` | `ParticleAndNuclear` | `prfLaw41_ChiralAnomalyAndAtiyahSingerIndex` | [Particle & Nuclear](Library/Wiki/ParticleNuclearLaws.md) |
| 42 | Higgs Vacuum Minimum & W Boson Mass | `lam (phi^2 - v^2/2)^2`, `g^2 v^2 / 4` | `ParticleAndNuclear` | `prfLaw42_HiggsVacuumMinimumAndWBosonMass` | [Particle & Nuclear](Library/Wiki/ParticleNuclearLaws.md) |
| 43 | CKM Quark Mixing Unitarity | `isMagicBoxOn dom 10000 ckmProbabilityBox` | `ParticleAndNuclear` | `prfLaw43_CKMFlavorUnitarityMagicBox` | [Particle & Nuclear](Library/Wiki/ParticleNuclearLaws.md) |
| 44 | Jarlskog CP-Violation Invariant | `3 : 100000 > 0` | `ParticleAndNuclear` | `prfLaw44_JarlskogCPViolationStrictlyPositive` | [Particle & Nuclear](Library/Wiki/ParticleNuclearLaws.md) |
| 45 | Neutrino PMNS Oscillation Conservation | `isMagicBoxOn dom 9 pmnsStepMatrix` | `ParticleAndNuclear` | `prfLaw45_NeutrinoOscillationProbabilityConservation` | [Particle & Nuclear](Library/Wiki/ParticleNuclearLaws.md) |
| 46 | QCD String Tension & Regge Linearity | `sigma * r`, `J ~ M^2` | `ParticleAndNuclear` | `prfLaw46_QCDStringTensionAndReggeTrajectoryLinearity` | [Particle & Nuclear](Library/Wiki/ParticleNuclearLaws.md) |
| 47 | Constructive Baryogenesis | `annihilateBaryonPairs` -> `2 * min` photons | `ParticleAndNuclear` | `prfLaw47_BaryogenesisChargeAndQuantaConservation` | [Particle & Nuclear](Library/Wiki/ParticleNuclearLaws.md) |
| 48 | Triple-Alpha Nucleosynthesis | `3 He-4 -> C-12` (`12` nucleons) | `ParticleAndNuclear` | `prfLaw48_TripleAlphaCarbon12NucleonBalance` | [Particle & Nuclear](Library/Wiki/ParticleNuclearLaws.md) |
| 49 | Iron-56 Peak Nuclear Binding | `nuclearBindingPerNucleon 26 56` peak | `ParticleAndNuclear` | `prfLaw49_Iron56PeakBindingDominance` | [Particle & Nuclear](Library/Wiki/ParticleNuclearLaws.md) |
| 50 | Macromolecular Homochirality | `negateBox` (`PosBit <-> NegBit`), `-18` peptide | `ParticleAndNuclear` | `prfLaw50_HomochiralityInversionAndPeptideCondensation` | [Particle & Nuclear](Library/Wiki/ParticleNuclearLaws.md) |
| 51 | Oregonator Chemical Oscillation | `stepOregonator` autocatalytic switch | `ParticleAndNuclear` | `prfLaw51_OregonatorAutocatalyticOscillationSwitch` | [Particle & Nuclear](Library/Wiki/ParticleNuclearLaws.md) |
| 52 | Degeneracy Collapse Hierarchy | `degeneracySupportMargin`, `compactStarRegime` | `GravityAndCosmology` | `prfLaw52_ChandrasekharAndTOVCollapseHierarchy` | [Gravity & Cosmo.](Library/Wiki/GravityCosmologyLaws.md) |
| 53 | Kerr Ergosphere & Penrose Extraction | `M^2 - a^2`, `r_E = 2M`, `-E_cap > 0` | `GravityAndCosmology` | `prfLaw53_KerrErgosphereAndPenroseExtraction` | [Gravity & Cosmo.](Library/Wiki/GravityCosmologyLaws.md) |
| 54 | Hawking-Page AdS Phase Transition | `(T_HP - T) * scale < 0` | `GravityAndCosmology` | `prfLaw54_HawkingPageThermalToBlackHoleCrossover` | [Gravity & Cosmo.](Library/Wiki/GravityCosmologyLaws.md) |
| 55 | Hawking Horizon Evaporation | `T_H = 1 / (2 Area)`, `M + E_rad = const` | `GravityAndCosmology` | `prfLaw55_HawkingEvaporationMassRadiationConservation` | [Gravity & Cosmo.](Library/Wiki/GravityCosmologyLaws.md) |
| 56 | Unitary Page Entropy Curve | `min t (N - t)` | `GravityAndCosmology` | `prfLaw56_UnitaryPageCurveEndpointsAndSymmetry` | [Gravity & Cosmo.](Library/Wiki/GravityCosmologyLaws.md) |
| 57 | Bekenstein-Hawking Holographic Bound | `6 L^2` bulk saturation | `GravityAndCosmology` | `prfLaw57_BekensteinHawkingHolographicSaturation` | [Gravity & Cosmo.](Library/Wiki/GravityCosmologyLaws.md) |
| 58 | Ryu-Takayanagi Entanglement Area | `min subLen (totalLen - subLen)` | `GravityAndCosmology` | `prfLaw58_RyuTakayanagiComplementarityAndSubadditivity` | [Gravity & Cosmo.](Library/Wiki/GravityCosmologyLaws.md) |
| 59 | DeWitt Supermetric & Wheeler-DeWitt | `scaledDeWittSupermetric`, `H_total = 0` | `GravityAndCosmology` | `prfLaw59_DeWittSupermetricAndWheelerDeWittZeroConstraint` | [Gravity & Cosmo.](Library/Wiki/GravityCosmologyLaws.md) |
| 60 | Cosmic Genesis & `3+1D` Freeze-Out | `vacuumSplitRoot0D` -> `freezeHereditaryEpoch0D` | `GravityAndCosmology` | `prfLaw60_VacuumSplitZeroSumGenesis` + live `3+1D` check | [Gravity & Cosmo.](Library/Wiki/GravityCosmologyLaws.md) |

## Building & Running

```bash
idris2 --build finsc-action-dynamics-wiki.ipkg
./build/exec/finsc-action-dynamics-wiki
```
