/-
  Runtime checks for Draconian Spatial Encoding spec encodings and proofs.
  Theorems in Proofs_0022.lean already fail to typecheck if the split
  is mashed. This executable re-checks the decidable facts so a silent
  Bool regression prints FAIL lines.

  TDD named contracts:

  1. draconianSpatialSpecNumber and specNumber are 22.
  2. File name is 0022_Draconian_Spatial_Encoding.md.
  3. A conforming encoder is not claimed.
  4. Clauses 4.1 through 4.4 exist as encodings.
  5. Clause 4.5 cites 0021_Slix.md for object identity only.
  6. Clause 4.5 owns spatial placement, alignment, address mapping,
     and invalid spatial input. It does not own a hash MUST, a Bao
     MUST, Carbonado integration, or derivation record fields.
  7. Published round trip vectors and malformed spatial inputs match
     the mapping in Clause 4.5.
  8. A conforming encoder is not claimed.
  9. Clause 4.6 cites 0018_Surmount_App.md and
     0011_Surmount_Systems_Tech_Tree.md.
  10. This document names no builder host.
-/

import DraconianSpatialSpec

open DraconianSpatialSpec

theorem draconian_spatial_spec_number_is_22 :
    draconianSpatialSpecNumber = 22 :=
  rfl

theorem spec_file_is_0022_draconian_spatial_encoding :
    specFileName = "0022_Draconian_Spatial_Encoding.md" :=
  rfl

theorem mash_spec_and_proof_is_false : mashSpecAndProofIsFalse := by
  intro h
  cases h

theorem clause41_intervals_in_one_dimension :
    clause41IntervalsInOneDimension :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause42_nested_squares_in_two_dimensions :
    clause42NestedSquaresInTwoDimensions :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause43_octree_volumes_in_three_dimensions :
    clause43OctreeVolumesInThreeDimensions :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause44_spacetime_and_versioned_hierarchies :
    clause44SpacetimeAndVersionedHierarchies :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause45_slix_store_and_derivation_layouts :
    clause45SlixStoreAndDerivationLayouts :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem owns_spatial_placement : ownsSpatialPlacement = true := rfl

theorem owns_alignment : ownsAlignment = true := rfl

theorem owns_address_mapping : ownsAddressMapping = true := rfl

theorem owns_invalid_spatial_input : ownsInvalidSpatialInput = true := rfl

theorem does_not_own_hash_must : ownsHashMust = false := rfl

theorem does_not_own_bao_must : ownsBaoMust = false := rfl

theorem does_not_own_carbonado_integration :
    ownsCarbonadoIntegrationMust = false :=
  rfl

theorem does_not_own_derivation_record_fields :
    ownsDerivationRecordFields = false :=
  rfl

theorem does_not_own_store_object_version_field :
    ownsStoreObjectVersionField = false :=
  rfl

theorem cites_0021_for_object_identity_only :
    cites0021ForObjectIdentityOnly = true :=
  rfl

theorem spatial_address_does_not_define_identity :
    spatialAddressDefinesIdentity = false :=
  rfl

theorem no_published_hash_bytes :
    publishedHashBytes = none :=
  rfl

theorem conforming_encoder_still_not_claimed :
    conformingEncoderClaimed = false :=
  rfl

theorem round_trip_dim1_depth8 :
    mapIdentityToAddress 1 8 vectorDim1Depth8Identity =
      some vectorDim1Depth8Address := by
  decide

theorem round_trip_dim2_depth4 :
    mapIdentityToAddress 2 4 vectorDim2Depth4Identity =
      some vectorDim2Depth4Address := by
  decide

theorem round_trip_dim3_depth2 :
    mapIdentityToAddress 3 2 vectorDim3Depth2Identity =
      some vectorDim3Depth2Address := by
  decide

theorem round_trip_dim4_depth2 :
    mapIdentityToAddress 4 2 vectorDim4Depth2Identity =
      some vectorDim4Depth2Address := by
  decide

theorem round_trip_depth0_empty_address :
    mapIdentityToAddress 1 0 vectorRootIdentity = some vectorRootAddress := by
  decide

theorem round_trip_address_dim1 :
    roundTripAddress vectorDim1Depth8Address 8 = some vectorDim1Depth8Address := by
  decide

theorem malformed_padding_does_not_round_trip :
    roundTripAddress vectorDim3Depth2Identity 6 = none := by
  decide

theorem malformed_dimension_zero : malformedDimensionZero = true := by
  decide

theorem malformed_dimension_five : malformedDimensionFive = true := by
  decide

theorem malformed_bit_length_three : malformedBitLengthThree = true := by
  decide

theorem malformed_empty_identity : malformedEmptyIdentity = true := by
  decide

theorem malformed_nonzero_padding : malformedNonzeroPadding = true := by
  decide

theorem malformed_depth_zero_nonempty : malformedDepthZeroNonempty = true := by
  decide

theorem malformed_parent_bits : malformedParentBits = true := by
  decide

theorem clause45_spatial_placement : clause45SpatialOk = true := by
  decide

theorem clause46_nested_square_graphs_tiled_pty_and_tech_dag :
    clause46NestedSquareGraphsTiledPtyAndTechDag :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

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
    expectEqNat "draconianSpatialSpecNumber = 22" draconianSpatialSpecNumber 22,
    expectEqNat "specNumber is 22" specNumber 22,
    expectTrue "draconianSpatialSpecNumber matches specNumber"
      (draconianSpatialSpecNumber == specNumber),
    expectEqString "specFileName = 0022_Draconian_Spatial_Encoding.md"
      specFileName "0022_Draconian_Spatial_Encoding.md",
    expectEqString "product name is Draconian Spatial Encoding"
      productName "Draconian Spatial Encoding",
    expectEqString "version is 0.1.0" specVersion "0.1.0",
    expectEqString "version date is 20261228" specVersionDate "20261228",
    expectFalse "conformingEncoderClaimed = false" conformingEncoderClaimed,
    expectFalse "repository does not ship an encoder" repositoryShipsEncoder,
    expectFalse "products are not claimed never started"
      productsClaimedNeverStarted,
    expectFalse "namesBuilderHost = false" namesBuilderHost,
    expectFalse "namesLaptop = false" namesLaptop,
    expectTrue "clause 4.1 intervals in one dimension holds" clause41Holds,
    expectEqNat "clause 4.1 dimension count is 1" dimensionCount41 1,
    expectEqNat "clause 4.1 child count is 2" childCount41 2,
    expectEqNat "clause 4.1 bits per level is 1" bitsPerLevel41 1,
    expectTrue "clause 4.2 nested squares in two dimensions holds" clause42Holds,
    expectEqNat "clause 4.2 dimension count is 2" dimensionCount42 2,
    expectEqNat "clause 4.2 child count is 4" childCount42 4,
    expectEqNat "clause 4.2 bits per level is 2" bitsPerLevel42 2,
    expectTrue "clause 4.3 octree volumes in three dimensions holds"
      clause43Holds,
    expectEqNat "clause 4.3 dimension count is 3" dimensionCount43 3,
    expectEqNat "clause 4.3 child count is 8" childCount43 8,
    expectEqNat "clause 4.3 bits per level is 3" bitsPerLevel43 3,
    expectTrue "clause 4.4 spacetime and versioned hierarchies holds"
      clause44Holds,
    expectEqNat "clause 4.4 dimension count is 4" dimensionCount44 4,
    expectEqNat "clause 4.4 child count is 16" childCount44 16,
    expectEqNat "clause 4.4 bits per level is 4" bitsPerLevel44 4,
    expectTrue "axis 3 is time or version" axis3IsTimeOrVersion,
    expectTrue "Draconian Spatial Encoding clause 4.5 spatial placement ownership holds"
      clause45Holds,
    expectEqString "clause 4.5 cites 0021_Slix.md"
      slixSpecFileName "0021_Slix.md",
    expectTrue "clause 4.5 cites Slix" clause45CitesSlix,
    expectTrue "0022 owns spatial placement" ownsSpatialPlacement,
    expectTrue "0022 owns alignment" ownsAlignment,
    expectTrue "0022 owns address mapping" ownsAddressMapping,
    expectTrue "0022 owns invalid spatial input" ownsInvalidSpatialInput,
    expectFalse "0022 does not own a hash MUST" ownsHashMust,
    expectFalse "0022 does not own a Bao MUST" ownsBaoMust,
    expectFalse "0022 does not own Carbonado integration"
      ownsCarbonadoIntegrationMust,
    expectFalse "0022 does not own derivation record fields"
      ownsDerivationRecordFields,
    expectFalse "0022 does not own a store object version field"
      ownsStoreObjectVersionField,
    expectTrue "0022 cites 0021 for object identity only"
      cites0021ForObjectIdentityOnly,
    expectFalse "spatial address does not define object identity"
      spatialAddressDefinesIdentity,
    expectTrue "no hash bytes are published" (publishedHashBytes == none),
    expectTrue "no Bao parameters are published"
      (publishedBaoParameters == none),
    expectTrue "round trip dimension 1 depth 8"
      (mapIdentityToAddress 1 8 vectorDim1Depth8Identity ==
        some vectorDim1Depth8Address),
    expectTrue "round trip dimension 2 depth 4"
      (mapIdentityToAddress 2 4 vectorDim2Depth4Identity ==
        some vectorDim2Depth4Address),
    expectTrue "round trip dimension 3 depth 2"
      (mapIdentityToAddress 3 2 vectorDim3Depth2Identity ==
        some vectorDim3Depth2Address),
    expectTrue "round trip dimension 4 depth 2"
      (mapIdentityToAddress 4 2 vectorDim4Depth2Identity ==
        some vectorDim4Depth2Address),
    expectTrue "round trip depth 0 empty address"
      (mapIdentityToAddress 1 0 vectorRootIdentity == some vectorRootAddress),
    expectTrue "round trip address dimension 1"
      (roundTripAddress vectorDim1Depth8Address 8 ==
        some vectorDim1Depth8Address),
    expectTrue "round trip rejects nonzero padding on A5 at 6 bits"
      (roundTripAddress vectorDim3Depth2Identity 6 == none),
    expectTrue "malformed dimension 0" malformedDimensionZero,
    expectTrue "malformed dimension 5" malformedDimensionFive,
    expectTrue "malformed bit length 3" malformedBitLengthThree,
    expectTrue "malformed empty identity" malformedEmptyIdentity,
    expectTrue "malformed nonzero padding" malformedNonzeroPadding,
    expectTrue "malformed depth 0 nonempty address" malformedDepthZeroNonempty,
    expectTrue "malformed parent bits" malformedParentBits,
    expectTrue "aligned dimension 1 depth 8"
      (addressAligned 1 8 vectorDim1Depth8Address),
    expectFalse "unaligned padding is not aligned"
      (addressAligned 3 2 vectorDim3Depth2Identity),
    expectTrue "dimension 4 axis 3 level 0 is high"
      (vector4Axis3Level0 == some true),
    expectTrue "dimension 4 axis 3 level 1 is low"
      (vector4Axis3Level1 == some false),
    expectTrue "map rejects dimension 5"
      (mapIdentityToAddress 5 1 vectorRootIdentity == none),
    expectTrue "map rejects short identity"
      (mapIdentityToAddress 1 8 [] == none),
    expectEqNat "five published round trip vectors" publishedRoundTripCount 5,
    expectEqNat "seven published malformed spatial inputs"
      publishedMalformedCount 7,
    expectTrue "clause 4.5 spatial placement holds" clause45SpatialOk,
    expectTrue "clause 4.6 nested square graphs, tiled PTY, Tech DAG holds"
      clause46Holds,
    expectEqString "clause 4.6 cites 0018_Surmount_App.md"
      surmountAppSpecFileName "0018_Surmount_App.md",
    expectEqString "clause 4.6 cites 0011_Surmount_Systems_Tech_Tree.md"
      techTreeSpecFileName "0011_Surmount_Systems_Tech_Tree.md",
    expectTrue "clause 4.6 cites 0018" clause46Cites0018,
    expectTrue "clause 4.6 cites 0011" clause46Cites0011,
    expectFalse "mash of encodings and proofs does not conform"
      mashEncodingsAndProofsConforms,
    expectTrue "Unlicense via specification 0009" unlicenseViaSpec0009,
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
    expectTrue "clause41 holds" clause41Holds,
    expectTrue "clause42 holds" clause42Holds,
    expectTrue "clause43 holds" clause43Holds,
    expectTrue "clause44 holds" clause44Holds,
    expectTrue "clause45 holds" clause45Holds,
    expectTrue "clause46 holds" clause46Holds,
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
    IO.println s!"draconian_spatial_tests: {runCases.length} passed"
    return 0
  else
    IO.eprintln s!"draconian_spatial_tests: {failed} failed"
    return 1
