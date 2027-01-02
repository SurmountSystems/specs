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
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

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

theorem spec_version_is_020 : specVersion = "0.2.0" := rfl

theorem spec_version_date_is_20261230 : specVersionDate = "20261230" := rfl

theorem conforming_slix_not_claimed : conformingSlixClaimed = false := rfl

theorem rust_lix_first_does_not_claim_conformance :
    rustLixFirstTrack = true ∧
      rustTrackClaimsConformingSlix = false ∧
      systemsLeanElevationClaimedComplete = false ∧
      differentialConformanceAgainstPinnedLix = true :=
  ⟨rfl, rfl, rfl, rfl⟩

theorem blake3_domain_separation : clause47Blake3DomainSeparation :=
  ⟨rfl, rfl, rfl, rfl⟩

theorem bao_verified_streaming : clause48BaoVerifiedReads :=
  ⟨rfl, rfl⟩

theorem keyed_4096_bao_tree : clause49KeyedBaoTreeChunks :=
  ⟨rfl, rfl, rfl, rfl⟩

theorem carbonado_v2_encrypt_then_mac : clause410CarbonadoV2 :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem sha256_nix_store_interop : clause411Sha256NixInterop :=
  ⟨rfl, rfl, rfl, rfl⟩

theorem verified_source_history_layer : clause412VerifiedSourceHistory :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem lix_compatibility_matrix : clause413LixCompatibilityMatrix :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem determinate_nix_not_adopted : clause414DeterminateNixNotAdopted :=
  ⟨rfl, rfl⟩

theorem fargo_cite_refuses_cooldown : clause415FargoCite :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem logical_store_not_spatial_must : clause416LogicalStoreOwnership :=
  ⟨rfl, rfl, rfl, rfl⟩

theorem surmount_os_server_first : clause417SurmountOsServerFirst :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem benchmarks_unmeasured : clause418BenchmarksUnmeasured :=
  ⟨rfl, rfl, rfl⟩

theorem naming_table : namingTable :=
  ⟨rfl, rfl, rfl, rfl⟩

theorem residual_honesty_020 : residualHonesty020 :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem cites_0022_clause_45_for_spatial_placement :
    cites0022Clause45ForSpatialPlacement = true := rfl

theorem no_cnp_bytes : inventsCnpProtocolBytes = false := rfl

theorem no_git_bolt_fork_invention : inventsGitBoltForkBehavior = false := rfl

theorem no_0014_opcodes : invents0014Opcodes = false := rfl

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
    expectEqString "version is 0.2.0" specVersion "0.2.0",
    expectEqString "version date is 20261230" specVersionDate "20261230",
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
    expectTrue "Draconian Clause 4.5 is spatial placement"
      cites0022Clause45ForSpatialPlacement,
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
    expectTrue "required conformance holds" requiredConformanceHolds,
    expectTrue "Rust and Lix first track" rustLixFirstTrack,
    expectFalse "Rust track is not a conforming Slix claim"
      rustTrackClaimsConformingSlix,
    expectFalse "Systems Lean elevation is not claimed complete"
      systemsLeanElevationClaimedComplete,
    expectTrue "differential conformance against pinned Lix"
      differentialConformanceAgainstPinnedLix,
    expectTrue "BLAKE3 content addressing" blake3ContentAddressing,
    expectTrue "domain separates object classes" domainSeparatesObjectClasses,
    expectFalse "a cross class digest is not accepted" acceptsCrossClassDigest,
    expectTrue "Bao verifies before accept" baoVerifiesBeforeAccept,
    expectEqNat "keyed Bao chunk is 4096 bytes" keyedBaoChunkBytes 4096,
    expectTrue "Carbonado v2 encrypts then authenticates"
      carbonadoV2EncryptThenMac,
    expectTrue "verify authentication before decrypt"
      verifyAuthenticationBeforeDecrypt,
    expectEqNat "Reed Solomon data shards" reedSolomonDataShards 4,
    expectEqNat "Reed Solomon parity shards" reedSolomonParityShards 4,
    expectFalse "does not invent CNP bytes" inventsCnpProtocolBytes,
    expectFalse "STARPOPs protocol is not locked" starpopsProtocolLocked,
    expectTrue "retains referenced generations" retainsReferencedGenerations,
    expectTrue "SHA-256 Nix store interoperability"
      preservesNixPathNameAndSha256,
    expectTrue "a Nix signature is not a BLAKE3 proof"
      nixSignatureIsNotBlake3Proof,
    expectFalse "a Nix signature counts as a BLAKE3 proof"
      nixSignatureCountsAsBlake3Proof,
    expectTrue "verified source and history layer" verifiedSourceHistoryLayer,
    expectTrue "fit means the verified source and history layer"
      earlierNameFitMeansVerifiedSourceHistoryLayer,
    expectTrue "rejects a content hash mismatch" rejectsContentHashMismatch,
    expectFalse "git-bolt fork notes were not found" gitBoltForkNotesFound,
    expectFalse "does not invent git-bolt fork behavior"
      inventsGitBoltForkBehavior,
    expectTrue "Lix compatibility matrix is present"
      lixCompatibilityMatrixPresent,
    expectEqString "Lix peeled commit"
      lixPeeledCommit "f67b34faf17756bac7b30d7946f70d9bea92ae2d",
    expectFalse "Determinate Nix is not adopted" determinateNixAdopted,
    expectEqString "Fargo file is 0019_Fargo.md"
      fargoSpecFileName "0019_Fargo.md",
    expectTrue "refuses a dependency inside the Fargo cooldown"
      refusesDependencyInsideCooldown,
    expectFalse "does not restate Fargo gate letters" restatesFargoGateLetters,
    expectFalse "a conforming Fargo is not claimed" conformingFargoClaimed,
    expectTrue "owns logical store objects and derivation records"
      ownsLogicalStoreObjectsAndDerivationRecords,
    expectFalse "does not restate 0022 spatial requirements"
      restates0022IntervalSquareOctreeSpacetimeMust,
    expectTrue "SurmountOS is the canonical name" surmountOsIsCanonicalName,
    expectTrue "server image is specified first" serverImageSpecifiedFirst,
    expectTrue "desktop image follows the server image" desktopImageFollowsServer,
    expectTrue "no separate user package manager" noSeparateUserPackageManager,
    expectTrue "embedded Bash is banned" embeddedBashBanned,
    expectTrue "embedded Python is banned" embeddedPythonBanned,
    expectFalse "a conforming SurmountOS image is not claimed"
      conformingSurmountOsImageClaimed,
    expectFalse "benchmark baseline is unmeasured" benchmarkBaselineMeasured,
    expectFalse "does not invent benchmark numbers" inventsBenchmarkNumbers,
    expectTrue "Fix means Slix" earlierNameFixMeansSlix,
    expectTrue "FixOS means Slix" earlierNameFixOsMeansSlix,
    expectTrue "SlixOS means SurmountOS" earlierNameSlixOsMeansSurmountOs,
    expectEqNat "catalog stays 76" catalogRowCount 76,
    expectFalse "does not add a catalog row" addsCatalogRow,
    expectFalse "does not invent 0014 opcodes" invents0014Opcodes,
    expectFalse "Radicle is not pinned" radiclePinned,
    expectFalse "Heartwood is not pinned" heartwoodPinned,
    expectTrue "clause47 BLAKE3 domain separation holds" clause47Holds,
    expectTrue "clause48 Bao verified reads hold" clause48Holds,
    expectTrue "clause49 keyed Bao chunks hold" clause49Holds,
    expectTrue "clause410 Carbonado v2 holds" clause410Holds,
    expectTrue "clause411 SHA-256 interop holds" clause411Holds,
    expectTrue "clause412 verified source history holds" clause412Holds,
    expectTrue "clause413 Lix matrix holds" clause413Holds,
    expectTrue "clause414 Determinate Nix not adopted holds" clause414Holds,
    expectTrue "clause415 Fargo cite holds" clause415Holds,
    expectTrue "clause416 logical store ownership holds" clause416Holds,
    expectTrue "clause417 SurmountOS server first holds" clause417Holds,
    expectTrue "clause418 benchmarks unmeasured holds" clause418Holds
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
