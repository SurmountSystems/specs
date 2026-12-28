/-
  Runtime checks for Slix spec encodings and proofs.
  Theorems in Proofs_0021.lean already fail to typecheck if the split
  is mashed. This executable re-checks the decidable facts so a silent
  Bool regression prints FAIL lines.

  TDD named contracts:

  1. slixSpecNumber and specNumber are 21.
  2. File name is 0021_Slix.md.
  3. A conforming Slix is not claimed.
  4. Draconian file is 0022_Draconian_Spatial_Encoding.md.
  5. Anunnaki file is 0014_Anunnaki_Encoding.md.
  6. Systems Lean file is 0002_Systems_Lean.md.
  7. Surmount App file is 0018_Surmount_App.md.
  8. This document names no builder host.
-/

import SlixSpec

open SlixSpec

theorem slix_spec_number_is_21 :
    slixSpecNumber = 21 :=
  rfl

theorem spec_file_is_0021_slix :
    specFileName = "0021_Slix.md" :=
  rfl

theorem mash_spec_and_proof_is_false : mashSpecAndProofIsFalse := by
  intro h
  cases h

theorem clause41_systems_lean_type_theory :
    clause41SystemsLeanTypeTheory :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause42_anunnaki_language_encoding :
    clause42AnunnakiLanguageEncoding :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem clause43_draconian_spatial_encoding :
    clause43DraconianSpatialEncoding :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause44_surmount_app_bootstrap :
    clause44SurmountAppBootstrap :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem required_conformance_holds :
    requiredConformanceHolds = true :=
  rfl

structure Case where
  name : String
  ok : Bool
  detail : String := ""
  deriving Repr

def expectTrue (name : String) (b : Bool) : Case :=
  { name := name, ok := b, detail := if b then "" else "expected true" }

def expectFalse (name : String) (b : Bool) : Case :=
  { name := name, ok := !b, detail := if !b then "" else "expected false" }

def expectEqNat (name : String) (got want : Nat) : Case :=
  if got == want then
    { name := name, ok := true }
  else
    { name := name, ok := false, detail := s!"expected {want}, got {got}" }

def expectEqString (name : String) (got want : String) : Case :=
  if got == want then
    { name := name, ok := true }
  else
    { name := name, ok := false, detail := s!"expected {want}, got {got}" }

def runCases : List Case :=
  [
    expectEqNat "slixSpecNumber = 21" slixSpecNumber 21,
    expectEqNat "specNumber is 21" specNumber 21,
    expectTrue "slixSpecNumber matches specNumber"
      (slixSpecNumber == specNumber),
    expectEqString "specFileName = 0021_Slix.md"
      specFileName "0021_Slix.md",
    expectEqString "product name is Slix" productName "Slix",
    expectEqString "version is 0.1.0" specVersion "0.1.0",
    expectEqString "version date is 20261228" specVersionDate "20261228",
    expectFalse "conformingSlixClaimed = false" conformingSlixClaimed,
    expectFalse "repository does not ship Slix" repositoryShipsSlix,
    expectFalse "products are not claimed never started"
      productsClaimedNeverStarted,
    expectFalse "namesBuilderHost = false" namesBuilderHost,
    expectFalse "names no laptop" namesLaptop,
    expectEqString "systemsLeanSpecFileName = 0002_Systems_Lean.md"
      systemsLeanSpecFileName "0002_Systems_Lean.md",
    expectEqString "anunnakiSpecFileName = 0014_Anunnaki_Encoding.md"
      anunnakiSpecFileName "0014_Anunnaki_Encoding.md",
    expectEqString
      "draconianSpecFileName = 0022_Draconian_Spatial_Encoding.md"
      draconianSpecFileName "0022_Draconian_Spatial_Encoding.md",
    expectEqString "surmountAppSpecFileName = 0018_Surmount_App.md"
      surmountAppSpecFileName "0018_Surmount_App.md",
    expectTrue "Systems Lean is the type theory" systemsLeanIsTypeTheory,
    expectTrue
      "Anunnaki is frequency ranked text and metadata bitstreams"
      anunnakiIsFrequencyRankedTextAndMetadataBitstreams,
    expectTrue "Draconian Clause 4.1 intervals in one dimension"
      draconianClause41OneDimensionalIntervals,
    expectTrue "Draconian Clause 4.2 nested squares in two dimensions"
      draconianClause42TwoDimensionalNestedSquares,
    expectTrue "Draconian Clause 4.3 octree volumes in three dimensions"
      draconianClause43ThreeDimensionalOctreeVolumes,
    expectTrue
      "Draconian Clause 4.4 spacetime and versioned hierarchies"
      draconianClause44FourDimensionalSpacetimeAndVersionedHierarchies,
    expectTrue "Draconian Clause 4.5 Slix store and derivation layouts"
      draconianClause45SlixStoreAndDerivationLayouts,
    expectTrue "Surmount App is the standalone OS bootstrap target"
      surmountAppIsStandaloneOsBootstrapTarget,
    expectFalse "standalone OS bootstrap is not claimed"
      standaloneOsBootstrapClaimed,
    expectFalse "mash of encodings and proofs does not conform"
      mashEncodingsAndProofsConforms,
    expectTrue "Unlicense via specification 0009" unlicenseViaSpec0009,
    expectTrue "lix.systems is a Form 1 pin at ref/lix" lixSystemsPinned,
    expectTrue "lix.systems is a Form 1 pin under ref/"
      lixSystemsIsForm1PinUnderRef,
    expectTrue "lix.systems is named prior art in residual"
      lixSystemsNamedPriorArtInResidual,
    expectTrue "spec encoding module is marked as spec encoding"
      markedAsSpecEncoding,
    expectFalse "spec encoding module is not marked as proof" markedAsProof,
    expectFalse "mashed fixture does not conform"
      (conformingThisRepo mashedFixture),
    expectTrue "mashed fixture hides the split" (hidesSplit mashedFixture),
    expectTrue "separate spec encoding fixture conforms"
      (conformingThisRepo specEncodingFixture),
    expectTrue "separate proof fixture conforms"
      (conformingThisRepo proofFixture),
    expectTrue "clause41 Systems Lean type theory holds" clause41Holds,
    expectTrue "clause42 Anunnaki language encoding holds" clause42Holds,
    expectTrue "clause43 Draconian spatial encoding holds" clause43Holds,
    expectTrue "clause44 Surmount App bootstrap holds" clause44Holds,
    expectTrue "clause45 Unlicense and Formal Vibefication split holds"
      clause45Holds,
    expectTrue "clause46 host lock holds" clause46Holds,
    expectTrue "required conformance holds" requiredConformanceHolds
  ]

def main (_args : List String) : IO UInt32 := do
  let mut failed : Nat := 0
  for c in runCases do
    if c.ok then
      IO.println s!"PASS {c.name}"
    else
      failed := failed + 1
      if c.detail.isEmpty then
        IO.eprintln s!"FAIL {c.name}"
      else
        IO.eprintln s!"FAIL {c.name}: {c.detail}"
  if failed == 0 then
    IO.println s!"slix_tests: {runCases.length} passed"
    return 0
  else
    IO.eprintln s!"slix_tests: {failed} failed"
    return 1
