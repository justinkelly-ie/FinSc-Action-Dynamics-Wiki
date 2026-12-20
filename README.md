# FinSc-Action-Dynamics-Wiki: The 60 Laws of Physics & Empirical Benchmarks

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
FinSc-Action-Dynamics (Layer 5: 60 Constructive Laws of Physics + Empirical Benchmarks)
                        └── Verified by FinSc-Action-Dynamics-Wiki (off the main build path)
```

## Wiki Chapters

- [`ActionMechanicsLaws.md`](Library/Wiki/ActionMechanicsLaws.md) — Laws 1–8: Variational action, Noether momentum, symplectic vs contact, chromogeometric triad, Kepler, Snell, toroidal wrap, galactic rotation.
- [`ElectromagnetismWaveLaws.md`](Library/Wiki/ElectromagnetismWaveLaws.md) — Laws 9–14: Poynting continuity, TT gravitational waves, London/Casimir-Polder dispersion, Casimir cavity, Alfvén MHD, CMB decoupling.
- [`ThermodynamicsInfoLaws.md`](Library/Wiki/ThermodynamicsInfoLaws.md) — Laws 15–22: Helmholtz free energy, Jarzynski equality, Crooks reversal, Onsager reciprocity, Landauer erasure, Kraft prefix / Stern-Brocot, Callan-Symanzik / Fisher metric, RG plaquette coarse-graining.
- [`QuantumSpinLaws.md`](Library/Wiki/QuantumSpinLaws.md) — Laws 23–29: Born rule, Bohmian potential, quantum teleportation, Jaynes-Cummings Rabi splitting, bispinor boost chain, gauge-covariant shear coupling, vacuum polarization.
- [`TopologyCondensedLaws.md`](Library/Wiki/TopologyCondensedLaws.md) — Laws 30–40: Gaussian Wilson loop, 1st Chern number, Chern-Simons mass, topological insulator, Kitaev toric code, FQH anyons, Hall viscosity, Landauer-Büttiker, flux quantization / Josephson, BCS gap, D2Q9 fluid.
- [`ParticleNuclearLaws.md`](Library/Wiki/ParticleNuclearLaws.md) — Laws 41–51: Chiral anomaly, Higgs mass, CKM unitarity, Jarlskog CP, PMNS neutrino oscillation, QCD string/Regge, baryogenesis, triple-alpha, Iron-56 binding, homochirality, Oregonator.
- [`GravityCosmologyLaws.md`](Library/Wiki/GravityCosmologyLaws.md) — Laws 52–60: Chandrasekhar/TOV, Kerr Penrose, Hawking-Page, Hawking radiation, Page curve, holographic bound, Ryu-Takayanagi, Wheeler-DeWitt, cosmic genesis & `3+1D` freeze-out.
- [`EmpiricalBenchmarkSpec.md`](Library/Wiki/EmpiricalBenchmarkSpec.md) — CODATA 2022, PDG 2024, and Planck 2018 exact rational intervals + `idris2-QuickCheck` property tests.

---

## Complete 60-Law Catalog

| # | Physics Law | Core Algebraic Expression | Module | `QTT 0` Witness | Chapter |
| :---: | :--- | :--- | :--- | :--- | :--- |
| 1 | Stationary Action & Geodesic Least Action | `varyStepAction` (`+delta - delta = 0`), `trajectoryAction` | `ActionMechanics` | `prfLaw01_StationaryActionPerturbationCancels`, `prfLaw01b_GeodesicLeastAction` | [ActionMechanics](Library/Wiki/ActionMechanicsLaws.md) |
| 2 | Noether Discrete Momentum | `canonicalMomentum g q0 q1 == canonicalMomentum g q1 q2` | `ActionMechanics` | `prfLaw02_NoetherMomentumConservation` | [ActionMechanics](Library/Wiki/ActionMechanicsLaws.md) |
| 3 | Symplectic Leapfrog vs Contact Shear | `leapfrogSteps` vs `stepContactShear` | `ActionMechanics` | `prfLaw03_SymplecticVsContactDissipation` | [ActionMechanics](Library/Wiki/ActionMechanicsLaws.md) |
| 4 | Chromogeometric Triad & Companion Spread | `Q_R^2 + Q_G^2 = Q_B^2`, `det M = Q_B^2` | `ActionMechanics` | `prfLaw04_ChromoPythagoreanTriadUniversal`, `prfLaw04b_CompanionSpreadDetDiscriminantUniversal` | [ActionMechanics](Library/Wiki/ActionMechanicsLaws.md) |
| 5 | Rational Kepler 3rd Law | `T^2 - a^3 = 0` (`(k^3, k^2)` in `Z[k]`) | `ActionMechanics` | `prfLaw05_RationalKeplerThirdLaw` | [ActionMechanics](Library/Wiki/ActionMechanicsLaws.md) |
| 6 | Rational Snell Refraction | `n1^2 s1 = n2^2 s2` | `ActionMechanics` | `prfLaw06_RationalSnellRefraction` | [ActionMechanics](Library/Wiki/ActionMechanicsLaws.md) |
| 7 | 3-Torus Minimum-Image Wrap | `minImageDelta` into `[-L/2, L/2]` | `ActionMechanics` | `prfLaw07_ToroidalMinimumImageWrap` | [ActionMechanics](Library/Wiki/ActionMechanicsLaws.md) |
| 8 | Galactic Rotation Asymptote | `circularVelocityQuadranceProp` | `ActionMechanics` | `prfLaw08_FlatGalacticRotationAsymptote` | [ActionMechanics](Library/Wiki/ActionMechanicsLaws.md) |
| 9 | Poynting Continuity & Toroidal Closure | `Delta u = -(div S + J . E)`, `sum I = 0` | `ElectromagnetismAndWaves` | `prfLaw09_PoyntingEnergyContinuityAndGlobalClosure` | [EM & Waves](Library/Wiki/ElectromagnetismWaveLaws.md) |
| 10 | Traceless TT Gravitational Wave & Quadrupole | `traceNested h = 0`, `-q3Dot^2 <= 0` | `ElectromagnetismAndWaves` | `prfLaw10_TracelessGravitationalWaveAndQuadrupoleLoss` | [EM & Waves](Library/Wiki/ElectromagnetismWaveLaws.md) |
| 11 | London & Casimir-Polder Dispersion | `-C6 / Q^3`, `-C7 / Q^4` | `ElectromagnetismAndWaves` | `prfLaw11_LondonAndCasimirPolderAttraction` | [EM & Waves](Library/Wiki/ElectromagnetismWaveLaws.md) |
| 12 | Casimir Parallel-Plate Force | `E(d-1) - E(d) = -d` | `ElectromagnetismAndWaves` | `prfLaw12_CasimirParallelPlateAttraction` | [EM & Waves](Library/Wiki/ElectromagnetismWaveLaws.md) |
| 13 | Alfvén MHD Speed & Flux Freezing | `v_A^2 = B^2 / rho`, `B * Area` | `ElectromagnetismAndWaves` | `prfLaw13_AlfvenQuadranceAndFluxFreezing` | [EM & Waves](Library/Wiki/ElectromagnetismWaveLaws.md) |
| 14 | Plasma Recombination Decoupling | `nFree / nTotal <= 1/1000` | `ElectromagnetismAndWaves` | `prfLaw14_PlasmaRecombinationDecoupling` | [EM & Waves](Library/Wiki/ElectromagnetismWaveLaws.md) |
| 15 | Multi-Sector Helmholtz Free Energy | `(U - T S) <.> cnt` | `ThermodynamicsAndInfo` | `prfLaw15_HelmholtzFreeEnergyLinearity` | [Thermo & Info](Library/Wiki/ThermodynamicsInfoLaws.md) |
| 16 | Jarzynski Work–Free-Energy Equality | `W_diss = <W> - dF`, `homogPolyShare` | `ThermodynamicsAndInfo` | `prfLaw16_JarzynskiDissipatedWorkAndEnsembleNorm` | [Thermo & Info](Library/Wiki/ThermodynamicsInfoLaws.md) |
| 17 | Crooks Fluctuation Path Reversal | `w_F + w_B = 0`, `q^(w_F - dF)` | `ThermodynamicsAndInfo` | `prfLaw17_CrooksFluctuationPathReversal` | [Thermo & Info](Library/Wiki/ThermodynamicsInfoLaws.md) |
| 18 | Onsager Reciprocity & Entropy Production | `isSymNested L`, `X^T L X >= 0` | `ThermodynamicsAndInfo` | `prfLaw18_OnsagerReciprocalAndPositiveEntropyProduction` | [Thermo & Info](Library/Wiki/ThermodynamicsInfoLaws.md) |
| 19 | Landauer Information Erasure | `eraseRegisterBits` (`E_act + E_sink` inv.) | `ThermodynamicsAndInfo` | `prfLaw19_LandauerErasureEnergyConservation` | [Thermo & Info](Library/Wiki/ThermodynamicsInfoLaws.md) |
| 20 | Kraft Prefix & Stern-Brocot Depth | `sum c_l 2^(L-l) <= 2^L` | `ThermodynamicsAndInfo` | `prfLaw20_KraftPrefixCodeAndSternBrocotDepth` | [Thermo & Info](Library/Wiki/ThermodynamicsInfoLaws.md) |
| 21 | Callan-Symanzik Beta & Fisher Quadrance | `rgBetaStepProp`, `fisherQuadranceSum` | `ThermodynamicsAndInfo` | `prfLaw21_CallanSymanzikBetaDragAndFisherMetric` | [Thermo & Info](Library/Wiki/ThermodynamicsInfoLaws.md) |
| 22 | 2x2 Plaquette RG Coarse-Graining | `coarseGrainPlaquetteBox`, `isMagicBoxOn` | `ThermodynamicsAndInfo` | `prfLaw22_RGPlaquetteFluxInvariance` | [Thermo & Info](Library/Wiki/ThermodynamicsInfoLaws.md) |
| 23 | Born-Rule Rational Projection | `bornRuleProjection` summing to `1:1` | `QuantumAndSpin` | `prfLaw23_BornRuleRationalNormalization` | [Quantum & Spin](Library/Wiki/QuantumSpinLaws.md) |
| 24 | Bohmian Quantum Potential | `-Laplacian(R) / (2 R)` | `QuantumAndSpin` | `prfLaw24_BohmianPotentialVanishesOnUniformAmplitude` | [Quantum & Spin](Library/Wiki/QuantumSpinLaws.md) |
| 25 | Quantum Teleportation 4-Syndrome | `bellCorrectionMatrix` involutions | `QuantumAndSpin` | `prfLaw25_QuantumTeleportationAllFourSyndromes` | [Quantum & Spin](Library/Wiki/QuantumSpinLaws.md) |
| 26 | Jaynes-Cummings Vacuum Rabi Splitting | `2 g (n + 1)` doublet gap | `QuantumAndSpin` | `prfLaw26_JaynesCummingsVacuumRabiSplitting` | [Quantum & Spin](Library/Wiki/QuantumSpinLaws.md) |
| 27 | Bispinor Density & Dihedron Boost Chain | `psi <.> psi`, `collapseDihedronBoostChain` | `QuantumAndSpin` | `prfLaw27_BispinorPositiveDensityAndBoostChainDeterminant` | [Quantum & Spin](Library/Wiki/QuantumSpinLaws.md) |
| 28 | Gauge-Covariant & Metric Shear Coupling | `dPsi - q A psi`, `h_+ (j1^2 - j2^2) + 2 h_x j1 j2` | `QuantumAndSpin` | `prfLaw28_GaugeCovariantAndSpinorShearCoupling` | [Quantum & Spin](Library/Wiki/QuantumSpinLaws.md) |
| 29 | Vacuum Polarization Running Coupling | `alpha0 + alpha0 q^2 / (3(N+1))` | `QuantumAndSpin` | `prfLaw29_VacuumPolarizationUVScreening` | [Quantum & Spin](Library/Wiki/QuantumSpinLaws.md) |
| 30 | Gaussian Link Wilson Loop Gauge Invariance | `gaugeTransformTriangle`, `signedTraceShare` | `TopologyAndCondensed` | `prfLaw30_GaussianWilsonLoopGaugeInvariance` | [Topology & Cond.](Library/Wiki/TopologyCondensedLaws.md) |
| 31 | Topological 1st Chern Number on `T^2` | `totalMassBox berryFluxes / fluxQuantum` | `TopologyAndCondensed` | `prfLaw31_FirstChernIntegerQuantizationAndSubdivision` | [Topology & Cond.](Library/Wiki/TopologyCondensedLaws.md) |
| 32 | Chern-Simons Topological Mass | `k * e^2` parity oddness | `TopologyAndCondensed` | `prfLaw32_ChernSimonsParityOddAndMaxwellZeroLimit` | [Topology & Cond.](Library/Wiki/TopologyCondensedLaws.md) |
| 33 | Topological Insulator Bulk-Boundary | `MultisetBit -> BoxInt` edge channels | `TopologyAndCondensed` | `prfLaw33_TopologicalInsulatorBulkBoundaryCorrespondence` | [Topology & Cond.](Library/Wiki/TopologyCondensedLaws.md) |
| 34 | Kitaev Toric Code `Z_2` Defects | `toricStringBoundary` (`OneBit + OneBit = EmptyBit`) | `TopologyAndCondensed` | `prfLaw34_KitaevToricCodeOpenStringAndClosedLoop` | [Topology & Cond.](Library/Wiki/TopologyCondensedLaws.md) |
| 35 | Fractional Quantum Hall Anyons | `p : q` charge, `2q` braiding period | `TopologyAndCondensed` | `prfLaw35_FractionalQuantumHallChargeAndAnyonPeriod` | [Topology & Cond.](Library/Wiki/TopologyCondensedLaws.md) |
| 36 | Dissipationless Hall Viscosity | `metricQuadrance (eta * skew) v == 0` | `TopologyAndCondensed` | `prfLaw36_HallViscosityZeroDissipationUniversal` | [Topology & Cond.](Library/Wiki/TopologyCondensedLaws.md) |
| 37 | Landauer-Büttiker Multi-Terminal | `nodalCurrents gMat v`, `sum I = 0` | `TopologyAndCondensed` | `prfLaw37_LandauerBuettikerReciprocityAndCurrentConservation` | [Topology & Cond.](Library/Wiki/TopologyCondensedLaws.md) |
| 38 | Flux Quantization & Josephson Phase | `n * Phi_0`, `(phi + 2V) mod period` | `TopologyAndCondensed` | `prfLaw38_FluxQuantizationAndJosephsonPeriodicity` | [Topology & Cond.](Library/Wiki/TopologyCondensedLaws.md) |
| 39 | BCS Superconducting Gap & Saving | `bcsPairingGap`, `-dos * gap^2 / 2` | `TopologyAndCondensed` | `prfLaw39_BCSGapAndNegativeCondensationEnergy` | [Topology & Cond.](Library/Wiki/TopologyCondensedLaws.md) |
| 40 | D2Q9 Lattice Fluid Conservation | `d2q9Mass`, `d2q9Momentum` | `TopologyAndCondensed` | `prfLaw40_D2Q9LatticeFluidMassMomentumConservation` | [Topology & Cond.](Library/Wiki/TopologyCondensedLaws.md) |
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
| 52 | Chandrasekhar & TOV Collapse Limits | `<= 84` WD, `<= 108` NS, `> 108` BH | `GravityAndCosmology` | `prfLaw52_ChandrasekharAndTOVCollapseHierarchy` | [Gravity & Cosmo.](Library/Wiki/GravityCosmologyLaws.md) |
| 53 | Kerr Ergosphere & Penrose Extraction | `M^2 - a^2`, `r_E = 2M`, `-E_cap > 0` | `GravityAndCosmology` | `prfLaw53_KerrErgosphereAndPenroseExtraction` | [Gravity & Cosmo.](Library/Wiki/GravityCosmologyLaws.md) |
| 54 | Hawking-Page AdS Phase Transition | `(T_HP - T) * scale < 0` | `GravityAndCosmology` | `prfLaw54_HawkingPageThermalToBlackHoleCrossover` | [Gravity & Cosmo.](Library/Wiki/GravityCosmologyLaws.md) |
| 55 | Hawking Horizon Evaporation | `T_H = 1 / (2 Area)`, `M + E_rad = const` | `GravityAndCosmology` | `prfLaw55_HawkingEvaporationMassRadiationConservation` | [Gravity & Cosmo.](Library/Wiki/GravityCosmologyLaws.md) |
| 56 | Unitary Page Entropy Curve | `min t (N - t)` | `GravityAndCosmology` | `prfLaw56_UnitaryPageCurveEndpointsAndSymmetry` | [Gravity & Cosmo.](Library/Wiki/GravityCosmologyLaws.md) |
| 57 | Bekenstein-Hawking Holographic Bound | `6 L^2` bulk saturation | `GravityAndCosmology` | `prfLaw57_BekensteinHawkingHolographicSaturation` | [Gravity & Cosmo.](Library/Wiki/GravityCosmologyLaws.md) |
| 58 | Ryu-Takayanagi Entanglement Area | `min subLen (totalLen - subLen)` | `GravityAndCosmology` | `prfLaw58_RyuTakayanagiComplementarityAndSubadditivity` | [Gravity & Cosmo.](Library/Wiki/GravityCosmologyLaws.md) |
| 59 | DeWitt Supermetric & Wheeler-DeWitt | `2 G_{abcd}`, `H_total = 0` | `GravityAndCosmology` | `prfLaw59_DeWittSupermetricAndWheelerDeWittZeroConstraint` | [Gravity & Cosmo.](Library/Wiki/GravityCosmologyLaws.md) |
| 60 | Cosmic Genesis & `3+1D` Freeze-Out | `vacuumSplitRoot0D` -> `freezeHereditaryEpoch0D` | `GravityAndCosmology` | `prfLaw60_VacuumSplitZeroSumGenesis` + live `3+1D` check | [Gravity & Cosmo.](Library/Wiki/GravityCosmologyLaws.md) |

## Building & Running

```bash
idris2 --build finsc-action-dynamics-wiki.ipkg
./build/exec/finsc-action-dynamics-wiki
```
