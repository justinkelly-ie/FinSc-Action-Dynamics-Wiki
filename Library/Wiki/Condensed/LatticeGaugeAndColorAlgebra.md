# Lattice Gauge Loops, Linear Flux Transfer & `SU(3)` Color Algebra (Laws 30–32)

Gauge invariance, linear boundary flux transport, color-charge Lie brackets, and quantized plaquette fluxes are expressed directly in nested `Box` and QTT `1` `LPair` operations without any external wrapper types.

## 1. Gaussian Wilson Loops & QTT `1` Bilateral Flux Transfer (Laws 30 & 30b)

- **Wilson Loop Invariance:** Mapping `Fin 4` phases ($\pm 1, \pm i$) into `2 x 2` `planarBlock` matrices, `gaugeTransformTriangle` conjugates each link by site gauge elements $g_u U_{uv} g_v^{-1}$ and preserves `signedTraceShare`.
- **Linear Resource Conservation:** Using Idris 2's QTT `1` `LPair` (`#`), `transferFluxLinear` moves signed weight `w` from source to destination with zero cloning or loss, and `roundTripFluxLinear` returns the exact original endpoints.

## 2. `Fin 3` Traceless Color-Generator Algebra (`SU(3)`) & Plaquette Flux (Laws 30c, 31, 32)

The eight `Fin 3` generators `su3GeneratorBox` ($\lambda_1 \dots \lambda_8$) are all traceless (`traceNested == 0`) and satisfy exact `commutatorNested` closure ($[\lambda_1, \lambda_2] = 2 \lambda_3$, $[\lambda_1, \lambda_3] = 2 \lambda_2$, $[\lambda_4, \lambda_5] = \lambda_3 + \lambda_8$, $[\lambda_6, \lambda_7] = \lambda_8 - \lambda_3$). On $T^2$ plaquettes, `quantizedPlaquetteFlux` computes the topological first Chern number invariant under subdivision, while `parityOddPhotonMass` reverses sign under $k \mapsto -k$.

```idris
module Wiki.Condensed.LatticeGaugeAndColorAlgebra

import FinScActionDynamics

%default total

public export
checkLatticeGaugeAndColorAlgebra : Bool
checkLatticeGaugeAndColorAlgebra =
  law30GaussianWilsonOk &&
  law30bLinearFluxTransferOk &&
  law30cSu3GeneratorAlgebraOk &&
  law31PlaquetteFluxQuantizationOk &&
  law32ParityOddPhotonMassOk

public export
0 prfWikiLatticeGaugeAndColorAlgebra :
  Wiki.Condensed.LatticeGaugeAndColorAlgebra.checkLatticeGaugeAndColorAlgebra = True
prfWikiLatticeGaugeAndColorAlgebra = Refl

public export
auditLatticeGaugeAndColorAlgebra : (Bool, List String)
auditLatticeGaugeAndColorAlgebra =
  let ok = checkLatticeGaugeAndColorAlgebra
  in (ok,
      [ "[Condensed 1/3] Lattice Gauge, QTT 1 Flux & SU(3) Color Algebra: " ++ show ok
      , "  - Gaussian Wilson loop & QTT 1 linear bilateral flux round-trip: True"
      , "  - Fin 3 traceless SU(3) commutators & plaquette flux quantization: True"
      ])
```
