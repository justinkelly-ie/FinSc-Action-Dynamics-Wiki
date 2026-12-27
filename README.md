# FinSc-Action-Dynamics-Wiki: The 91 Laws of Physics & Empirical Benchmarks

Literate Idris 2 verification suite and reference catalog for **Layer 5 `FinSc-Action-Dynamics`**, built on the 4-layer core stack (`FinSc-Box -> FinSc-SpaceTime -> FinSc-Lens -> FinSc-Physics`).

> **Overview Essays:** [Arc II.1 — Mechanics, Electromagnetism & Entropy (Laws 1–22)](https://justinkelly-ie.github.io/2026/12/21/mechanics-electromagnetism-and-entropy-without-continua.html) · [Arc II.2 — Quantum, Lattice & Nuclear Laws (Laws 23–51)](https://justinkelly-ie.github.io/2026/12/21/from-no-cloning-to-pentaquarks-quantum-lattice-and-nuclear-laws.html) · [Arc II.3 — Horizons, Spin Networks & Benchmarks (Laws 52–60b)](https://justinkelly-ie.github.io/2026/12/21/horizons-spin-networks-and-empirical-benchmarks.html) · [Wiki & Proof Index](https://justinkelly-ie.github.io/wiki/)

```text
FinSc-Box             (Layer 1: Pure Nested Box, RecBox, PolyNumber, Space n)
    │
    ▼
FinSc-SpaceTime       (Layer 2: Time.{Horizon, Stream}, Geometry + Blind Dynamics)
    │
    ▼
FinSc-Lens            (Layer 3: Non-Perturbing Horizons, Proportion Readouts, Universe Lab)
    │
    ▼
FinSc-Physics         (Layer 4: Variational, GaugeSpin, Conservation)
    │
    ▼
FinSc-Action-Dynamics (Layer 5: 91 Constructive Laws of Physics + 10 Empirical Benchmarks)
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
- [`BornCoherenceAndNoCloning.md`](Library/Wiki/Quantum/BornCoherenceAndNoCloning.md) — Laws 23, 23b, 23c, 23d, 24: Born rule projection, ensemble purity & magic trace channels, QTT `1` readout & algebraic no-cloning obstruction, Pauli exclusion antisymmetric wedge & Fermi-Dirac occupation, Bohmian potential.
- [`GatesStabilizersAndOracles.md`](Library/Wiki/Quantum/GatesStabilizersAndOracles.md) — Laws 25, 25b, 25c, 25d: Teleportation 4-syndrome restoration, square-root-free Hadamard & Bell entanglement, Clifford stabilizers, 2-qubit Deutsch-Jozsa interference.
- [`CavitySpinorsAndRunningCoupling.md`](Library/Wiki/Quantum/CavitySpinorsAndRunningCoupling.md) — Laws 26, 27, 27b, 28, 29: Jaynes-Cummings Rabi splitting, bispinor boost chain, chiral grade-5 projectors & Weyl spread persistence, spinor shear coupling, vacuum polarization.

### Particle Physics, Nuclear Binding & Chemical Chirality (`Library/Wiki/Particle/`)
- [`ElectroweakAndFlavor.md`](Library/Wiki/Particle/ElectroweakAndFlavor.md) — Laws 41, 42, 42b, 43, 44, 45: Chiral anomaly & Atiyah–Singer topological index, Higgs minimum & W boson mass, 1-loop Schwinger magnetic anomaly, CKM & PMNS MagicBox unitarity, Jarlskog CP invariant.
- [`ConfinementHadronsAndScattering.md`](Library/Wiki/Particle/ConfinementHadronsAndScattering.md) — Laws 46, 46b, 46c, 46d: QCD string tension & Regge linearity, `SU(3)` color-singlet confinement & equilateral spread, constituent multiquark valence (`X(3872)`, `P_c^+`), universal Mandelstam sum & 2D/3D spatial buckling.
- [`NucleosynthesisAndChirality.md`](Library/Wiki/Particle/NucleosynthesisAndChirality.md) — Laws 47, 48, 48b, 49, 49b, 50, 51: Constructive baryogenesis, triple-alpha & alpha-ladder nucleosynthesis (`C-12 -> Mg-24`), Iron-56 peak binding & cubic shell `PolyNumber`, L/D homochirality, Oregonator switch.

### Gravity, Holography & Cosmic Genesis (`Library/Wiki/Gravity/`)
- [`CompactObjectsAndHorizons.md`](Library/Wiki/Gravity/CompactObjectsAndHorizons.md) — Laws 52, 53, 54, 55: Degeneracy collapse hierarchy, Kerr Penrose extraction, Hawking–Page topological crossover, Hawking evaporation conservation.
- [`HolographyAndSpinNetworks.md`](Library/Wiki/Gravity/HolographyAndSpinNetworks.md) — Laws 56, 57, 57b, 58, 58b: Unitary Page entropy curve, holographic saturation, relativistic `(3+1)D` fluid stress-energy trace, homologous entanglement cuts, spin-edge triad admissibility & area-preserving rewiring.
- [`QuantumCosmologyAndGenesis.md`](Library/Wiki/Gravity/QuantumCosmologyAndGenesis.md) — Laws 59, 59b, 60, 60b: DeWitt supermetric & Wheeler–DeWitt constraint, cosmological sparse `Space 1` wave light-cone, cosmic genesis (`0 = +amp - amp`) & `3+1D` freeze-out, slow-roll cosmic inflation (`n_s`, `r`).

### Empirical Benchmarks
- [`EmpiricalBenchmarkSpec.md`](Library/Wiki/EmpiricalBenchmarkSpec.md) — 10 CODATA 2022, PDG 2024, Fermilab, and Planck 2018 exact rational intervals + 10 `idris2-QuickCheck` property tests.

---

## Complete 91-Law Catalog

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
| 12 | Casimir Parallel-Plate Pressure | `-cCas / d^4` (`casimirPlatePressureProp`) | `ElectromagnetismAndWaves` | `prfLaw12_CasimirParallelPlateAttraction` | [Dispersion & Plasma](Library/Wiki/Electromagnetism/DispersionCavitiesAndPlasma.md) |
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
| 23 | Born Rule, Coherence, No-Cloning & Pauli Exclusion | `bornRuleProjection`, `ensembleCoherenceDeficit`, `noCloningCrossResidual`, `fermionWedge`, `fermiDiracOccupationProp` | `QuantumAndSpin` | `prfLaw23_BornRuleRationalNormalization`, `prfLaw23b_PureVsMixedCoherenceAndTraceChannel`, `prfLaw23c_NoCloningSuperpositionObstruction`, `prfLaw23d_PauliExclusionWedgeAndFermiDirac` | [Born, Coherence & No-Cloning](Library/Wiki/Quantum/BornCoherenceAndNoCloning.md) |
| 24 | Bohmian Quantum Potential | `-Laplacian(R) / (2 R)` | `QuantumAndSpin` | `prfLaw24_BohmianPotentialVanishesOnUniformAmplitude` | [Born, Coherence & No-Cloning](Library/Wiki/Quantum/BornCoherenceAndNoCloning.md) |
| 25 | Teleportation, Bell States, Clifford & Deutsch–Jozsa | `bellCorrectionMatrix`, `hadamardBox2`, `cnotBox4`, `deutschJozsaInterference` | `QuantumAndSpin` | `prfLaw25_QuantumTeleportationAllFourSyndromes`, `prfLaw25b_HadamardInvolutionAndBellStateCreation`, `prfLaw25c_CliffordGateConjugationAndBellStabilizers`, `prfLaw25d_DeutschJozsaHadamardInterference` | [Gates, Stabilizers & Oracles](Library/Wiki/Quantum/GatesStabilizersAndOracles.md) |
| 26 | Jaynes-Cummings Rabi Splitting Quadrance | `4 g^2 (n + 1)` (`jaynesCummingsBlock`, `rabiSplittingQuadrance`) | `QuantumAndSpin` | `prfLaw26_JaynesCummingsVacuumRabiSplitting` | [Cavity, Spinors & Coupling](Library/Wiki/Quantum/CavitySpinorsAndRunningCoupling.md) |
| 27 | Bispinor Boost Chain & Chiral Projectors | `collapsePlanarBoostChain`, `chiralProjLeft`, `companionSpreadMatrix` | `QuantumAndSpin` | `prfLaw27_BispinorPositiveDensityAndBoostChainDeterminant`, `prfLaw27b_ChiralProjectorsAndUniversalWeylSpreadBoost` | [Cavity, Spinors & Coupling](Library/Wiki/Quantum/CavitySpinorsAndRunningCoupling.md) |
| 28 | Gauge-Covariant & Metric Shear Coupling | `dPsi - q A psi`, `ttMetricShearBox` | `QuantumAndSpin` | `prfLaw28_GaugeCovariantAndSpinorShearCoupling` | [Cavity, Spinors & Coupling](Library/Wiki/Quantum/CavitySpinorsAndRunningCoupling.md) |
| 29 | 1-Loop Dyson QED Running Coupling | `alpha0 / (1 - alpha0 * Pi)` (`1/137 -> 1/128`) | `QuantumAndSpin` | `prfLaw29_VacuumPolarizationUVScreening` | [Cavity, Spinors & Coupling](Library/Wiki/Quantum/CavitySpinorsAndRunningCoupling.md) |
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
| 41 | Chiral Anomaly & Atiyah-Singer Index | `nL - nR = Q_top`, `tr(gradeFlip5) = 0` | `ParticleAndNuclear` | `prfLaw41_ChiralAnomalyAndAtiyahSingerIndex` | [Electroweak & Flavor](Library/Wiki/Particle/ElectroweakAndFlavor.md) |
| 42 | Higgs Vacuum, W Mass & Schwinger Anomaly | `lam (phi^2 - v^2/2)^2`, `alpha / (2 pi)` | `ParticleAndNuclear` | `prfLaw42_HiggsVacuumMinimumAndWBosonMass`, `prfLaw42b_SchwingerMagneticAnomalyAndFermilabConsistency` | [Electroweak & Flavor](Library/Wiki/Particle/ElectroweakAndFlavor.md) |
| 43 | CKM Quark Mixing Unitarity | `isMagicBoxOn dom 10000 ckmProbabilityBox` | `ParticleAndNuclear` | `prfLaw43_CKMFlavorUnitarityMagicBox` | [Electroweak & Flavor](Library/Wiki/Particle/ElectroweakAndFlavor.md) |
| 44 | Jarlskog CP-Violation Invariant | `3 : 100000 > 0` | `ParticleAndNuclear` | `prfLaw44_JarlskogCPViolationStrictlyPositive` | [Electroweak & Flavor](Library/Wiki/Particle/ElectroweakAndFlavor.md) |
| 45 | Neutrino PMNS Oscillation Conservation | `isMagicBoxOn dom 9 pmnsStepMatrix` | `ParticleAndNuclear` | `prfLaw45_NeutrinoOscillationProbabilityConservation` | [Electroweak & Flavor](Library/Wiki/Particle/ElectroweakAndFlavor.md) |
| 46 | QCD Confinement, Multiquarks & Mandelstam | `isColorSingletBox`, `netValenceFlavor`, `s+t+u = sum p_i^2` | `ParticleAndNuclear` | `prfLaw46_QCDStringTensionAndReggeTrajectoryLinearity`, `prfLaw46b_ColorSingletConfinementAndTripleSpreadClosure`, `prfLaw46c_MultiquarkValenceTetraquarkAndPentaquark`, `prfLaw46d_UniversalMandelstamSumAndSpatialBuckling` | [Confinement & Scattering](Library/Wiki/Particle/ConfinementHadronsAndScattering.md) |
| 47 | Constructive Baryogenesis | `annihilateBaryonPairs` -> `2 * min` photons | `ParticleAndNuclear` | `prfLaw47_BaryogenesisChargeAndQuantaConservation` | [Nucleosynthesis & Chirality](Library/Wiki/Particle/NucleosynthesisAndChirality.md) |
| 48 | Triple-Alpha & Alpha-Ladder Nucleosynthesis | `3 He-4 -> C-12`, `fuseAlphaSteps` (`C-12 -> Mg-24`) | `ParticleAndNuclear` | `prfLaw48_TripleAlphaCarbon12NucleonBalance`, `prfLaw48b_AlphaLadderNucleosynthesisAndIsospinBalance` | [Nucleosynthesis & Chirality](Library/Wiki/Particle/NucleosynthesisAndChirality.md) |
| 49 | Iron-56 Peak & Cubic Shell `PolyNumber` | `nuclearBindingPerNucleon 26 56`, `nuclearShellBindingPoly` | `ParticleAndNuclear` | `prfLaw49_Iron56PeakBindingDominance`, `prfLaw49b_NuclearShellBindingPolyAndMarginalSeparation` | [Nucleosynthesis & Chirality](Library/Wiki/Particle/NucleosynthesisAndChirality.md) |
| 50 | Macromolecular Homochirality | `negateBox` (`PosBit <-> NegBit`), `-18` peptide | `ParticleAndNuclear` | `prfLaw50_HomochiralityInversionAndPeptideCondensation` | [Nucleosynthesis & Chirality](Library/Wiki/Particle/NucleosynthesisAndChirality.md) |
| 51 | Oregonator Chemical Oscillation | `stepOregonator` autocatalytic switch | `ParticleAndNuclear` | `prfLaw51_OregonatorAutocatalyticOscillationSwitch` | [Nucleosynthesis & Chirality](Library/Wiki/Particle/NucleosynthesisAndChirality.md) |
| 52 | Degeneracy Collapse Hierarchy | `degeneracySupportMargin`, `compactStarRegime` | `GravityAndCosmology` | `prfLaw52_ChandrasekharAndTOVCollapseHierarchy` | [Compact Objects & Horizons](Library/Wiki/Gravity/CompactObjectsAndHorizons.md) |
| 53 | Kerr Ergosphere & Penrose Extraction | `M^2 - a^2`, `r_E = 2M`, `-E_cap > 0` | `GravityAndCosmology` | `prfLaw53_KerrErgosphereAndPenroseExtraction` | [Compact Objects & Horizons](Library/Wiki/Gravity/CompactObjectsAndHorizons.md) |
| 54 | Hawking-Page AdS Phase Transition | `(T_HP - T) * scale < 0` | `GravityAndCosmology` | `prfLaw54_HawkingPageThermalToBlackHoleCrossover` | [Compact Objects & Horizons](Library/Wiki/Gravity/CompactObjectsAndHorizons.md) |
| 55 | Hawking Horizon Evaporation | `T_H = 1 / (2 Area)`, `M + E_rad = const` | `GravityAndCosmology` | `prfLaw55_HawkingEvaporationMassRadiationConservation` | [Compact Objects & Horizons](Library/Wiki/Gravity/CompactObjectsAndHorizons.md) |
| 56 | Unitary Page Entropy Curve | `min t (N - t)` | `GravityAndCosmology` | `prfLaw56_UnitaryPageCurveEndpointsAndSymmetry` | [Holography & Spin Networks](Library/Wiki/Gravity/HolographyAndSpinNetworks.md) |
| 57 | Holographic Bound & `(3+1)D` Fluid Stress Trace | `6 L^2`, `stressEnergyTrace4D` (`rho - 3P = 0`) | `GravityAndCosmology` | `prfLaw57_BekensteinHawkingHolographicSaturation`, `prfLaw57b_RelativisticFluidStressAndRadiationTraceZero` | [Holography & Spin Networks](Library/Wiki/Gravity/HolographyAndSpinNetworks.md) |
| 58 | Entanglement Cuts & Spin-Network Rewiring | `minimalBoundaryCut`, `isAdmissibleSpinTriad`, `isMagicBoxOn` | `GravityAndCosmology` | `prfLaw58_RyuTakayanagiComplementarityAndSubadditivity`, `prfLaw58b_SpinTriadAdmissibilityAndAreaRewiringConservation` | [Holography & Spin Networks](Library/Wiki/Gravity/HolographyAndSpinNetworks.md) |
| 59 | DeWitt Supermetric & Cosmological Wave Stencil | `scaledDeWittSupermetric`, `evolveCosmologicalWave1D` | `GravityAndCosmology` | `prfLaw59_DeWittSupermetricAndWheelerDeWittZeroConstraint`, `prfLaw59b_CosmologicalWaveLightConeAndReversibility` | [Quantum Cosmology & Genesis](Library/Wiki/Gravity/QuantumCosmologyAndGenesis.md) |
| 60 | Cosmic Genesis (`3+1D`) & Slow-Roll Inflation | `freezeUniverseEpoch0D`, `slowRollSpectralIndexProp` | `GravityAndCosmology` | `prfLaw60_VacuumSplitZeroSumGenesis`, `prfLaw60b_SlowRollInflationPlanckConsistency` + live `3+1D` | [Quantum Cosmology & Genesis](Library/Wiki/Gravity/QuantumCosmologyAndGenesis.md) |

## Building & Running

```bash
idris2 --build finsc-action-dynamics-wiki.ipkg
./build/exec/finsc-action-dynamics-wiki
```
