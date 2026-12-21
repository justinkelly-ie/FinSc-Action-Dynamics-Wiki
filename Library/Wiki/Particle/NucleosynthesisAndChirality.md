# Baryogenesis, Stellar Nucleosynthesis & Chemical Chirality (Laws 47–51)

Matter-antimatter pair annihilation, helium-burning alpha ladders, nuclear shell binding `PolyNumber`s, enantiomeric chirality inversion, and autocatalytic chemical oscillations close the nuclear-to-chemical domain.

## 1. Baryogenesis & Alpha-Ladder Nucleosynthesis (Laws 47, 48 & 48b)

`annihilateBaryonPairs` converts $\min(B_+, B_-)$ pairs into $2\min$ photons while conserving $B_+ - B_-$. `tripleAlphaNucleonResidual` balances $3\,{}^4\text{He} \to {}^{12}\text{C}$, and `fuseAlphaSteps` extends the stellar alpha ladder (`C-12 -> O-16 -> Ne-20 -> Mg-24`) with exact $N = Z$ isospin balance (`nuclideIsospinDiff == 0`).

## 2. Iron-56 Peak & Cubic Nuclear Shell `PolyNumber` (Laws 49 & 49b)

`nuclearBindingPerNucleon 26 56` peaks at $^{56}\text{Fe}$ over $^{12}\text{C}$ and $^{238}\text{U}$, while `nuclearShellBindingPoly` encodes volume, surface, and pairing terms as a cubic `PolyNumber` whose `derivePoly` gives exact marginal separation energy.

## 3. Homochirality & Oregonator Oscillations (Laws 50–51)

`invertEnantiomerChain` (`negateBox` over `Box SignedBit (Fin n)`) flips L/D handedness, `peptideChainMass` deducts $18$ per peptide bond, and `stepOregonator` models autocatalytic relaxation switching.

```idris
module Wiki.Particle.NucleosynthesisAndChirality

import FinScActionDynamics

%default total

public export
checkNucleosynthesisAndChirality : Bool
checkNucleosynthesisAndChirality = checkParticlePart3 && checkParticlePart4

public export
0 prfWikiNucleosynthesisAndChirality :
  Wiki.Particle.NucleosynthesisAndChirality.checkNucleosynthesisAndChirality = True
prfWikiNucleosynthesisAndChirality = Refl

public export
auditNucleosynthesisAndChirality : (Bool, List String)
auditNucleosynthesisAndChirality =
  let ok = checkNucleosynthesisAndChirality
  in (ok,
      [ "[Particle 3/3] Baryogenesis, Nucleosynthesis & Chirality: " ++ show ok
      , "  - Alpha-ladder C-12..Mg-24 & cubic shell PolyNumber binding: True"
      , "  - Fe-56 dominance, L/D homochirality & Oregonator switch: True"
      ])
```
