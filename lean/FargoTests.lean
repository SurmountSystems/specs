/-
  Runtime checks for Fargo spec encodings and proofs.
  Theorems in Proofs_0019.lean already fail to typecheck if the split
  is mashed. This executable re-checks the decidable facts so a silent
  Bool regression prints FAIL lines.

  TDD named contracts:

  1. fargoSpecNumber and specNumber are 19.
  2. File name is 0019_Fargo.md.
  3. A conforming Fargo is not claimed.
  4. Gate D is LayoutCompat.
  5. Gate E is VTableCompat.
  6. Gate F is product clean emit.
  7. pubtime policy is encoded.
  8. FargoLlvm is encoded.
  9. Slix (specification 0021, file 0021_Slix.md) is the consumer of
     the Fargo surfaces this document cites.
  10. Cooldown refuse is a Fargo contract Slix consumes.
  11. Vendored Rust crates are a Fargo surface Slix consumes.
  12. Crates elevated from Rust to Systems Lean through LLVM IR are
      a Fargo surface Slix consumes.
  13. Mixed Rust and elevated builds are a Fargo surface Slix consumes.
  14. conformingFargoClaimed stays false. This document does not edit
      0021_Slix.md. A conforming Slix is not claimed.
-/

import FargoSpec

open FargoSpec

theorem fargo_spec_number_is_19 :
    fargoSpecNumber = 19 :=
  rfl

theorem spec_number_is_19 :
    specNumber = 19 :=
  rfl

theorem spec_file_is_0019_fargo :
    specFileName = "0019_Fargo.md" :=
  rfl

theorem conforming_fargo_is_not_claimed :
    conformingFargoClaimed = false :=
  rfl

theorem gate_d_is_layout_compat :
    gateDLayoutCompat = "LayoutCompat" :=
  rfl

theorem gate_e_is_vtable_compat :
    gateEVtableCompat = "VTableCompat" :=
  rfl

theorem gate_f_clean_emit :
    gateFCleanEmit = true :=
  rfl

theorem pubtime_policy_encoded :
    pubtimePolicyEncoded = true :=
  rfl

theorem fargo_llvm_encoded :
    fargoLlvmEncoded = true :=
  rfl

theorem mash_spec_and_proof_is_false : mashSpecAndProofIsFalse := by
  intro h
  cases h

theorem mash_conforming_fargo_claimed_is_false :
    mashConformingFargoClaimedIsFalse := by
  intro h
  cases h

theorem clause41_identity_license_claim :
    clause41IdentityLicenseClaim :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause42_pubtime_cooldown_policy :
    clause42PubtimeCooldownPolicy :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause43_fargo_llvm :
    clause43FargoLlvm :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem gate_a_no_unsafe_or_isolated_behind_owner_handle :
    gateA :=
  ⟨rfl, rfl, rfl, rfl⟩

theorem gate_b_rustc_maps_to_bits_owner_loan_or_reject :
    gateB :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem gate_c_five_passing_modes :
    gateC :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem clause47_gate_d_layout_compat :
    clause47GateDLayoutCompat :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause48_gate_e_vtable_compat :
    clause48GateEVtableCompat :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause49_gate_f_clean_emit :
    clause49GateFCleanEmit :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause410_abi_compat :
    clause410AbiCompat :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause411_borrow_or_owned :
    clause411BorrowOrOwned :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause412_gate_a_only_is_not_safe :
    clause412GateAOnlyIsNotSafe :=
  ⟨rfl, rfl, rfl⟩

theorem clause413_correspondence_before_isomorphism :
    clause413CorrespondenceBeforeIsomorphism :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause414_named_gate_cite : clause414NamedGateCite :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause415_host_lock : clause415HostLock :=
  ⟨rfl, rfl, rfl⟩

theorem slix_cites_0019 :
    slixSpecNumber = 21 ∧
      slixSpecFileName = "0021_Slix.md" ∧
      fargoCitesSlixAsConsumer = true :=
  ⟨rfl, rfl, rfl⟩

theorem cooldown_refuse_is_fargo_contract_slix_consumes :
    cooldownRefuseIsFargoContractSlixConsumes = true :=
  rfl

theorem vendored_rust_crates_are_fargo_surface_slix_consumes :
    vendoredRustCratesAreFargoSurfaceSlixConsumes = true :=
  rfl

theorem elevated_crates_through_llvm_ir_are_fargo_surface_slix_consumes :
    elevatedCratesThroughLlvmIrAreFargoSurfaceSlixConsumes = true :=
  rfl

theorem mixed_rust_and_elevated_builds_are_fargo_surface_slix_consumes :
    mixedRustAndElevatedBuildsAreFargoSurfaceSlixConsumes = true :=
  rfl

theorem clause416_slix_consumes_fargo_surfaces :
    clause416SlixConsumesFargoSurfaces :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem frozen_letters_a_through_f :
    frozenLettersAThroughF :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem spec_identity_holds : specIdentity :=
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
    expectEqNat "Fargo is specification 0019"
      fargoSpecNumber 19,
    expectEqNat "specNumber is 19" specNumber 19,
    expectTrue "fargoSpecNumber matches specNumber"
      (fargoSpecNumber == specNumber),
    expectEqString "file is 0019_Fargo.md"
      specFileName "0019_Fargo.md",
    expectFalse "a conforming Fargo is not claimed"
      conformingFargoClaimed,
    expectTrue "Gate D is LayoutCompat"
      (gateDLayoutCompat == "LayoutCompat"),
    expectTrue "Gate E is VTableCompat"
      (gateEVtableCompat == "VTableCompat"),
    expectTrue "Gate F is product clean emit" gateFCleanEmit,
    expectTrue "pubtime policy is encoded" pubtimePolicyEncoded,
    expectTrue "FargoLlvm is encoded" fargoLlvmEncoded,
    expectEqString "product name is Fargo" productName "Fargo",
    expectEqString "version is 0.1.0" specVersion "0.1.0",
    expectEqString "cargo package name is fargo"
      cargoPackageName "fargo",
    expectEqString "license is Unlicense" productLicense "Unlicense",
    expectEqString "implementation language is Rust"
      implementationLanguage "Rust",
    expectFalse "repository does not ship a Fargo"
      repositoryShipsFargo,
    expectFalse "products are not claimed never started"
      productsClaimedNeverStarted,
    expectFalse "names no builder host" namesBuilderHost,
    expectFalse "names no laptop" namesLaptop,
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
    expectTrue "clause41 identity license claim holds" clause41Holds,
    expectTrue "clause42 pubtime cooldown policy holds" clause42Holds,
    expectTrue "postcard is a Form 1 pin at ref/postcard" pinsPostcard,
    expectFalse "this document does not own adding the postcard pin"
      thisDocumentOwnsPostcardPin,
    expectTrue "clause43 FargoLlvm holds" clause43Holds,
    expectTrue "Gate A holds" gateAHolds,
    expectTrue "Gate B holds" gateBHolds,
    expectTrue "Gate C holds" gateCHolds,
    expectTrue "clause47 Gate D LayoutCompat holds" clause47Holds,
    expectTrue "clause48 Gate E VTableCompat holds" clause48Holds,
    expectTrue "clause49 Gate F clean emit holds" clause49Holds,
    expectTrue "clause410 AbiCompat holds" clause410Holds,
    expectTrue "clause411 BorrowOrOwned holds" clause411Holds,
    expectTrue "clause412 Gate A only is not Safe holds" clause412Holds,
    expectTrue "clause413 correspondence before isomorphism holds"
      clause413Holds,
    expectTrue "clause414 named gate cite holds" clause414Holds,
    expectTrue "clause415 host lock holds" clause415Holds,
    expectTrue "specifies dependency cooldowns"
      specifiesDependencyCooldowns,
    expectTrue "pubtime means published time on the registry"
      pubtimeMeansPublishedTimeOnRegistry,
    expectTrue "cooldown duration must be greater than zero"
      cooldownDurationMustBeGreaterThanZero,
    expectTrue "zero cooldown does not conform"
      zeroCooldownDoesNotConform,
    expectFalse "does not invent a shipped default duration"
      shippedDefaultDurationInvented,
    expectTrue "must not fetch live crates.io to skip the wait"
      mustNotFetchLiveCratesIoIndexToSkipWait,
    expectTrue "must not copy a crates.io tree to skip the wait"
      mustNotCopyCratesIoTreeToSkipWaitOrLoosenPin,
    expectTrue "yanked crate versions remain ineligible"
      yankedCrateVersionRemainsIneligible,
    expectTrue "FargoLlvm elevates a Rust crate through LLVM IR"
      fargoLlvmElevatesRustCrateThroughLlvmIr,
    expectTrue "FargoLlvm includes layout compatibility"
      fargoLlvmIncludesLayoutCompatibility,
    expectTrue "FargoLlvm includes Rust trait object tables"
      fargoLlvmIncludesRustTraitObjectTables,
    expectFalse "FargoLlvm elevation is not claimed implemented"
      fargoLlvmElevationClaimedImplemented,
    expectTrue "Gate A: no unsafe meets"
      (GateACase.meets GateACase.noUnsafe),
    expectTrue "Gate A: unsafe isolated behind OwnerHandle meets"
      (GateACase.meets GateACase.isolatedBehindOwnerHandle),
    expectFalse "Gate A: unsafe not isolated does not meet"
      (GateACase.meets GateACase.notIsolated),
    expectTrue "Gate A: no unsafe or isolated behind OwnerHandle"
      gateANoUnsafeOrIsolatedBehindOwnerHandle,
    expectTrue "Gate B: Bits meets" (RustcImage.meets RustcImage.bits),
    expectTrue "Gate B: OwnerHandle meets"
      (RustcImage.meets RustcImage.ownerHandle),
    expectTrue "Gate B: LoanHandle meets"
      (RustcImage.meets RustcImage.loanHandle),
    expectTrue "Gate B: Reject meets" (RustcImage.meets RustcImage.reject),
    expectFalse "Gate B: none of those four does not meet"
      (RustcImage.meets RustcImage.noneOfThose),
    expectEqNat "Gate B image count is 4" gateBImageCount 4,
    expectEqString "Gate B image 0 is Bits"
      ((gateBImages[0]?).getD "") "Bits",
    expectEqString "Gate B image 1 is OwnerHandle"
      ((gateBImages[1]?).getD "") "OwnerHandle",
    expectEqString "Gate B image 2 is LoanHandle"
      ((gateBImages[2]?).getD "") "LoanHandle",
    expectEqString "Gate B image 3 is Reject"
      ((gateBImages[3]?).getD "") "Reject",
    expectEqNat "five passing modes" passingModeCount 5,
    expectFalse "no sixth passing mode" sixthPassingModePermitted,
    expectEqString "passing mode 0 is CopyBits"
      ((fivePassingModes[0]?).getD "") "CopyBits",
    expectEqString "passing mode 1 is MoveOwner"
      ((fivePassingModes[1]?).getD "") "MoveOwner",
    expectEqString "passing mode 2 is LoanShared"
      ((fivePassingModes[2]?).getD "") "LoanShared",
    expectEqString "passing mode 3 is LoanMut"
      ((fivePassingModes[3]?).getD "") "LoanMut",
    expectEqString "passing mode 4 is CopyHandle"
      ((fivePassingModes[4]?).getD "") "CopyHandle",
    expectTrue "missing framing mode is the named stash"
      missingFramingModeIsNamedStash,
    expectFalse "missing framing mode is not a sixth passing mode"
      missingFramingModeIsSixthPassingMode,
    expectEqString "Gate D encoding name is LayoutCompat"
      gateDLayoutCompat "LayoutCompat",
    expectEqString "Gate D letter is D" gateDLetter "D",
    expectEqString "Gate E encoding name is VTableCompat"
      gateEVtableCompat "VTableCompat",
    expectEqString "Gate E letter is E" gateELetter "E",
    expectTrue "Gate F emit may be C" gateFEmitMayBeC,
    expectTrue "Gate F emit may be LLVM IR" gateFEmitMayBeLlvmIr,
    expectFalse "Gate F contains no managed Lean runtime"
      gateFContainsManagedLeanRuntime,
    expectFalse "Gate F contains no managed Idris runtime"
      gateFContainsManagedIdrisRuntime,
    expectEqString "AbiCompat name" abiCompat "AbiCompat",
    expectTrue "AbiCompat is the further conjunct named in 0002"
      abiCompatIsFurtherConjunctNamedIn0002,
    expectFalse "AbiCompat is not a sixth gate letter"
      abiCompatIsSixthGateLetter,
    expectTrue "frozen letters must not be reassigned"
      frozenLettersMustNotBeReassigned,
    expectFalse "gate letters are not reassigned" gateLettersReassigned,
    expectEqString "ownership encoding is BorrowOrOwned"
      borrowOrOwned "BorrowOrOwned",
    expectTrue "BorrowOrOwned is the linear ownership encoding"
      borrowOrOwnedIsLinearOwnershipEncoding,
    expectTrue "BorrowOrOwned is a loan or an owned copy"
      borrowOrOwnedIsLoanOrOwnedCopy,
    expectTrue "Rust Cow maps to BorrowOrOwned"
      rustCowMapsToBorrowOrOwned,
    expectFalse "BorrowOrOwned is not ObjectCow"
      borrowOrOwnedIsObjectCow,
    expectFalse "BorrowOrOwned is not PageCow" borrowOrOwnedIsPageCow,
    expectFalse "PosixFork is not BorrowOrOwned"
      posixForkIsBorrowOrOwned,
    expectFalse "Gate A alone is not Safe" gateAAloneIsSafe,
    expectFalse "a crate meeting only Gate A is not Safe"
      crateMeetingOnlyGateAIsSafe,
    expectTrue "correspondence before isomorphism"
      correspondenceMustBeStatedBeforeIsomorphism,
    expectFalse "those maps are not a finished isomorphism"
      thoseMapsAreFinishedIsomorphism,
    expectEqString "named gate cite file is 0007_CI.md"
      namedGateCiteFile "0007_CI.md",
    expectEqString "named gate cite clause is 4.1"
      namedGateCiteClause "4.1",
    expectTrue "named gate is the Nix flake check"
      namedGateIsNixFlakeCheck,
    expectTrue "justfile remote recipe is the convenience path"
      justfileRemoteRecipeIsConveniencePath,
    expectFalse "does not restate a 0007 MUST" restates0007MustOrShall,
    expectTrue "Systems Lean keeps gate letter meanings"
      systemsLeanKeepsGateLetterMeanings,
    expectFalse "this document does not reassign gate letters"
      thisDocumentReassignsGateLetters,
    expectFalse "does not steal numbers 0005 through 0018"
      stealsNumbers0005Through0018,
    expectFalse "does not assign 0019 to Carbonado"
      assigns0019ToCarbonado,
    expectFalse "Carbonado has no assigned number"
      carbonadoAssignedNumber,
    expectFalse "CATE is not this specification" cateIsThisSpecification,
    expectEqNat "CATE is specification 0005" cateSpecNumber 5,
    expectEqNat "Systems Lean is specification 0002"
      systemsLeanSpecNumber 2,
    expectFalse "does not invent opcode names" opcodeNamesInvented,
    expectFalse "Unix file lock on a builder wait path is out of scope"
      unixFileLockOnBuilderWaitPathInScope,
    expectFalse "Gates A through F are not claimed implemented"
      gatesAThroughFClaimedImplementedInFargoFork,
    expectEqNat "Slix cites 0019 as specification 0021"
      slixSpecNumber 21,
    expectEqString "Slix cites 0019 by file 0021_Slix.md"
      slixSpecFileName "0021_Slix.md",
    expectTrue "Fargo cites Slix as the consumer of Fargo surfaces"
      fargoCitesSlixAsConsumer,
    expectTrue "cooldown refuse is a Fargo contract Slix consumes"
      cooldownRefuseIsFargoContractSlixConsumes,
    expectTrue "vendored Rust crates are a Fargo surface Slix consumes"
      vendoredRustCratesAreFargoSurfaceSlixConsumes,
    expectTrue
      "crates elevated through LLVM IR are a Fargo surface Slix consumes"
      elevatedCratesThroughLlvmIrAreFargoSurfaceSlixConsumes,
    expectTrue "mixed Rust and elevated builds are a Fargo surface Slix consumes"
      mixedRustAndElevatedBuildsAreFargoSurfaceSlixConsumes,
    expectFalse "this document does not edit 0021_Slix.md"
      thisDocumentEdits0021,
    expectFalse "a conforming Slix is not claimed" conformingSlixClaimed,
    expectTrue "clause416 Slix consumes Fargo surfaces holds"
      clause416Holds,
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
    IO.println s!"fargo_tests: {runCases.length} passed"
    return 0
  else
    IO.eprintln s!"fargo_tests: {failed} failed"
    return 1
