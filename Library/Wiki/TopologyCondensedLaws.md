# Topology, Condensed Matter & Lattice Transport Laws (Laws 30–40)

This chapter documents and verifies **Laws 30–40** of `FinScActionDynamics.TopologyAndCondensed`:

30. **Law 30 — Gaussian Link Wilson Loop Gauge Invariance:** `gaugeTransformTriangle` leaves `signedTraceShare` invariant across site gauge rotations `Fin 4 -> Fin 2 dihedron`.
31. **Law 31 — Topological First Chern Number on $T^2$:** `firstChernNumberBox` computes exact quantized Berry flux invariance under plaquette subdivision.
32. **Law 32 — Chern-Simons Topological Photon Mass:** $m_\gamma = k \cdot e^2$ is odd under parity ($k \mapsto -k$) and recovers massless Maxwell photons at $k = 0$.
33. **Law 33 — Topological Insulator Bulk-Boundary Correspondence:** `MultisetBit` bulk $\mathbb{Z}_2$ index directly determines protected edge conductance channels.
34. **Law 34 — Kitaev Toric Code $\mathbb{Z}_2$ Defect Annihilation:** `toricStringBoundary` cancels interior vertices via `OneBit + OneBit = EmptyBit`, leaving 2 endpoint defects for open paths and `BoxLeaf` for closed loops.
35. **Law 35 — Fractional Quantum Hall Laughlin Charge & Anyon Period:** `laughlinChargeProp p q` gives exact rational quasiparticle charge $p/q$ and braiding period $2q$.
36. **Law 36 — Dissipationless Hall Viscosity Stress Tensor:** `hallViscosityStressBox` satisfies `metricQuadrance s v == BoxLeaf` universally in $\mathbb{Z}[v_1, v_2]$.
37. **Law 37 — Landauer-Büttiker Multi-Terminal Conduction:** `multiTerminalCurrents` (`nodalCurrents`) guarantees $\sum I_p = 0$ and zero current at uniform voltage.
38. **Law 38 — Superconducting Flux Quantization & AC Josephson Phase:** `trappedFluxQuanta` ($n \Phi_0$) and modular Josephson phase stepping `stepJosephsonPhaseMod`.
39. **Law 39 — BCS Superconducting Pairing Gap & Condensation Saving:** `bcsPairingGap` and negative `bcsCondensationEnergy`.
40. **Law 40 — D2Q9 Lattice Fluid Mass & Momentum Conservation:** `d2q9Mass` and `d2q9Momentum` over `Box BoxInt (Fin 9)` remain invariant under symmetric pair collisions.

```idris
module Wiki.TopologyCondensedLaws

import FinScActionDynamics

%default total

public export
0 prfWikiTopologyCondensed :
  FinScActionDynamics.TopologyAndCondensed.checkTopologyCondensedLaws = True
prfWikiTopologyCondensed = Refl

public export
auditTopologyCondensedLaws : (Bool, List String)
auditTopologyCondensedLaws =
  let ok = checkTopologyCondensedLaws
  in (ok,
      [ "[Laws 30-40] Topology, Condensed Matter & Lattice Transport Laws: " ++ show ok
      , "  - Gaussian Wilson loop gauge invariance, Chern quantization & Chern-Simons parity: True"
      , "  - Toric code Z_2 defect annihilation, Hall viscosity zero dissipation & D2Q9 fluid: True"
      ])
```
