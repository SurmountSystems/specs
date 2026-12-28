/-
  Runtime checks for the SSSSS meaning model (0004_SSSSS.md).
  Theorems in SssssProofs.lean already fail to typecheck if the model is
  widened (hashing as primary identity, Systems Lean numbered 0003,
  SSSSS numbered 0003). This executable re-checks the decidable facts
  so a silent `sorry` or a Bool regression prints FAIL lines, matching
  spec_check_tests style.
-/

import Sssss
import SssssProofs
import SpecRegistry

open Sssss
open SpecRegistry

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

def expectEmpty {α : Type} [Repr α] (name : String) (xs : List α) : Case :=
  if xs.isEmpty then
    { name := name, ok := true }
  else
    { name := name, ok := false, detail := s!"expected empty, got {repr xs}" }

def expectNonEmpty {α : Type} (name : String) (xs : List α) : Case :=
  if xs.isEmpty then
    { name := name, ok := false, detail := "expected diagnostics, got none" }
  else
    { name := name, ok := true }

def expectConsFalse (name : String) (accepted : Bool) (clash : Prop)
    (isFalse : Prop) (_same : isFalse = (clash -> False))
    (_proof : isFalse) : Case :=
  expectFalse name accepted

def runCases : List Case :=
  [
    expectEqNat "SSSSS is specification 0004" specNumber 4,
    expectEqString "spec file is 0004_SSSSS.md" specFileName "0004_SSSSS.md",
    expectEqString "product short name is SSSSS" productName "SSSSS",
    expectTrue "SSSSS live module contains spec encodings"
      liveContainsSpecEncodings,
    expectFalse "SSSSS live module does not mash proofs into encodings"
      liveContainsProofsOfThoseEncodings,
    expectEqNat "Systems Lean is specification 0002" systemsLeanSpecNumber 2,
    expectEqNat "beastdb is specification 0003" beastdbSpecNumber 3,
    expectTrue "SSSSS is not specification 0002" (ssssSpecNumber != 2),
    expectTrue "SSSSS is not specification 0003" (ssssSpecNumber != 3),
    expectEqNat "RSI is specification 0006" rsiSpecNumber 6,
    expectEqNat "CATE is specification 0005" cateSpecNumber 5,
    expectTrue "fargo is assigned" fargoAssigned,
    expectEqNat "fargo is specification 0019" fargoSpecNumber 19,
    expectTrue "fargo assigned number is some 19"
      (fargoAssignedNumber == some 19),
    expectFalse "Carbonado is not assigned" carbonadoAssigned,
    expectFalse "this spec does not claim an implementation exists"
      specClaimsImplementationExists,
    expectFalse "SSSSS is not ready for use" sssssReadyForUse,
    expectConsFalse "claiming SSSSS is ready for use is Cons False"
      sssssReadyForUse
      mashSssssReadyForUse
      mashSssssReadyForUseIsFalse
      rfl
      mash_sssss_ready_for_use_is_false,
    expectFalse "SSSSS must not be read as never started" sssssNeverStarted,
    expectConsFalse "claiming SSSSS never started is Cons False"
      sssssNeverStarted
      mashSssssNeverStarted
      mashSssssNeverStartedIsFalse
      rfl
      mash_sssss_never_started_is_false,
    expectFalse "sequential identity is not claimed implemented"
      sequentialIdentityImplemented,
    expectConsFalse "the hashing ban is not proof that an engine already obeys it"
      hashingBanProvesEngineObeys
      mashHashingBanProvesEngineObeys
      mashHashingBanProvesEngineObeysIsFalse
      rfl
      mash_hashing_ban_proves_engine_obeys_is_false,
    expectConsFalse "the neurosymbolic harness is not a shipped product"
      neurosymbolicHarnessShipped
      mashNeurosymbolicHarnessShipped
      mashNeurosymbolicHarnessShippedIsFalse
      rfl
      mash_neurosymbolic_harness_shipped_is_false,
    expectFalse "television canon is not required for conformance"
      televisionCanonRequiredForConformance,
    expectTrue "Lean Machine has numbered specification 0013" leanMachineHasNumberedSpec,
    expectFalse "this spec does not require fargo" fargoRequiredByThisSpec,
    expectTrue "sequential identity is ok"
      (IdentityKind.ok .sequentialInteger),
    expectFalse "hashing as primary identity is not ok"
      (IdentityKind.ok .hashDigest),
    expectTrue "LanguageID below 2^64 is well formed"
      (LanguageId.wellFormed languageIdInRange),
    expectFalse "LanguageID at 2^64 is not well formed"
      (LanguageId.wellFormed languageIdOutOfRange),
    expectTrue "WordID below 2^64 is well formed"
      (WordId.wellFormed wordIdInRange),
    expectFalse "WordID at 2^64 is not well formed"
      (WordId.wellFormed wordIdOutOfRange),
    expectTrue "auxiliary digest index that is not stored identity is ok"
      auxiliaryIndexAllowed.ok,
    expectFalse "auxiliary digest index that replaces sequential stored identity is not ok"
      mashAuxiliaryReplacesSequential.ok,
    expectEqNat "LanguageID bit width is 64" languageIdBitWidth 64,
    expectEqNat "WordID bit width is 64" wordIdBitWidth 64,
    expectEqNat "LanguageID capacity is 2^64" languageIdCapacity (2 ^ 64),
    expectEqNat "WordID capacity is 2^64" wordIdCapacity (2 ^ 64),
    expectTrue "empty runs encode to no tokens" encodeEmptyOk,
    expectTrue "LanguageID prefix omitted when language is unchanged"
      prefixOmittedWhenUnchangedOk,
    expectTrue "LanguageID prefix emitted when language changes"
      prefixEmittedWhenChangedOk,
    expectEqNat "exactly three provenance tags" Provenance.all.length 3,
    expectTrue "canonical Rosetta sequential identity is ok"
      (rosettaCanonical.identityOk .sequentialInteger),
    expectFalse "Rosetta hash identity is not ok"
      (rosettaCanonical.identityOk .hashDigest),
    expectTrue "emit uses inverse WordID lookup" emitUsesRosettaOk,
    expectTrue "missing mapping emits a named hole"
      missingMappingEmitsNamedHoleOk,
    expectTrue "missing mapping may fail the token"
      missingMappingFailsOk,
    expectFalse "named hole does not invent hash identity"
      (EmitOutcome.namedHole ⟨99⟩).inventsHashIdentity,
    expectFalse "fail token does not invent hash identity"
      (EmitOutcome.failToken ⟨99⟩).inventsHashIdentity,
    expectFalse "emit does not use hash identity" emitUsesHashIdentity,
    expectTrue "reduced neural proposal is acceptable" neuralReduced.acceptable,
    expectFalse "unreduced neural proposal is not acceptable"
      neuralNotReduced.acceptable,
    expectFalse "Lean proving a neural proposal is not a MUST conjunct"
      leanProveBeforeAuthoritativeRequiredForConformance,
    expectTrue "provisional natural language translation is ok"
      nlProvisional.ok,
    expectTrue "Lean proven natural language translation is ok" nlProven.ok,
    expectFalse "unmarked natural language translation is not ok"
      nlUnmarked.ok,
    expectFalse "natural language translation is not required"
      naturalLanguageRequiredForConformance,
    expectTrue "correct Systems Lean file name is ok"
      (systemsLeanFileOk "0002_Systems_Lean.md"),
    expectFalse "wrong Systems Lean file name 0003_systems_lean is not ok"
      (systemsLeanFileOk "0003_systems_lean.md"),
    expectTrue "canonical durable beastdb claim is ok" durableCanonical.ok,
    expectFalse "durable state not in beastdb is not ok" durableWrongStore.ok,
    expectTrue "canonical claim for components that are safety critical is ok" safetyCanonical.ok,
    expectFalse "garbage collection on the wire for components that are safety critical is not ok"
      safetyGc.ok,
    expectTrue "missing CompCert is still ok" safetyMissingCompCert.ok,
    expectFalse "missing Slake bootstrap is not ok" safetyMissingBootstrap.ok,
    expectFalse "subset only Slake typecheck is not ok"
      safetySubsetTypecheck.ok,
    expectFalse "named residual does not substitute for CompCert"
      safetyResidualSubstitutes.ok,
    expectTrue "canonical representation is ok" representationCanonical.ok,
    expectFalse "hashed representation is not ok" representationHashed.ok,
    expectTrue "canonical product conforms" canonicalProduct.conforms,
    expectFalse "hashing as primary identity does not conform"
      productHashed.conforms,
    expectFalse "hashing as Rosetta identity does not conform"
      productHashedRosetta.conforms,
    expectFalse "wrong Systems Lean file name does not conform"
      productWrongSystemsLeanFile.conforms,
    expectFalse "unreduced neural proposal does not conform"
      productUnreducedNeural.conforms,
    expectFalse "unmarked natural language translation does not conform"
      productUnmarkedNl.conforms,
    expectTrue "provisional natural language translation still conforms"
      productProvisionalNl.conforms,
    expectTrue "missing CompCert still conforms"
      productMissingCompCert.conforms,
    expectFalse "residual substitute does not conform"
      productResidualSubstitutes.conforms,
    expectFalse "wrong durable store does not conform"
      productWrongStore.conforms,
    expectTrue "canonical claimed integration conforms"
      canonicalIntegration.conformingIntegration,
    expectTrue "mashSpendNeuralWhenSymbolicCanIsFalse"
      (decide mashSpendNeuralWhenSymbolicCanIsFalse),
    expectFalse "mash harness action that spends neural when symbolic can complete is not conforming"
      mashSpendNeuralWhenSymbolicCanAction.conforming,
    expectTrue "canonical harness action does not spend neural when symbolic can complete"
      canonicalHarnessAction.conforming,
    expectTrue "neural spend is conforming when symbolic cannot complete"
      neuralWhenSymbolicCannotAction.conforming,
    expectFalse "claimed integration that does not expose the symbolic interface does not conform"
      mashSymbolicNotExposed.conformingIntegration,
    expectFalse "claimed integration that uses neural while symbolic can complete does not conform"
      mashNeuralWhileSymbolicCan.conformingIntegration,
    expectFalse "translation only without a harness is not a claimed integration"
      translationOnlyNoHarness.conformingIntegration,
    expectFalse "training a model as a substitute does not conform"
      integrationTrainingSubstitutes.conformingIntegration,
    expectFalse "unreduced tool improvement does not conform"
      integrationUnreducedToolImprovement.conformingIntegration,
    expectFalse "nondeterministic symbolic interface does not conform"
      integrationSymbolicNotDeterministic.conformingIntegration,
    expectFalse "claimed neural-gated integration not implemented in Systems Lean does not conform"
      mashClaimedNeuralGatedNotSystemsLean.conformingIntegration,
    expectTrue "canonical product with no integration claim still conforms"
      canonicalProduct.conforms,
    expectFalse "product claiming mash integration not in Systems Lean does not conform"
      productClaimedNotSystemsLean.conforms,
    expectTrue "product claiming canonical integration conforms"
      productCanonicalIntegration.conforms,
    expectTrue "Clause 4.7.2 is informative" clause472IsInformative,
    expectFalse "Clause 4.7.2 adds no requirement" clause472AddsRequirement,
    expectConsFalse "mash that Clause 4.7.2 is required is Cons False"
      clause472AddsRequirement
      mashClause472Required
      mashClause472RequiredIsFalse
      rfl
      mash_clause_472_required_is_false,
    expectTrue "Clause 4.7.2 points at Clause 4.7 item 4"
      clause472PointsAtClause47Item4,
    expectTrue "Clause 4.7.2 points at Clause 4.7 item 6"
      clause472PointsAtClause47Item6,
    expectTrue "Clause 4.7 item 4 remains a requirement of Clause 4.7"
      clause47Item4RemainsRequirement,
    expectTrue "Clause 4.7 item 6 remains a requirement of Clause 4.7"
      clause47Item6RemainsRequirement,
    expectTrue "WordID plus later case operation is a goal"
      wordIdPlusLaterCaseIsGoal,
    expectFalse "WordID plus later case operation is not a result"
      wordIdPlusLaterCaseIsResult,
    expectTrue "identifier translation across naming styles is a goal"
      identifierTranslationAcrossNamingStylesIsGoal,
    expectFalse "identifier translation across naming styles is not a result"
      identifierTranslationAcrossNamingStylesIsResult,
    expectTrue "concept search across case styles is a goal"
      conceptSearchAcrossCaseStylesIsGoal,
    expectFalse "concept search across case styles is not a result"
      conceptSearchAcrossCaseStylesIsResult,
    expectTrue "compact code views are a goal" compactCodeViewsAreGoal,
    expectFalse "compact code views are not a result" compactCodeViewsAreResult,
    expectFalse "a later case operation is not specified"
      laterCaseOperationSpecified,
    expectFalse "Clause 4.7.2 does not claim a harness already does this work"
      clause472ClaimsHarnessAlreadyDoesThisWork,
    expectFalse "Clause 4.7.2 does not claim a shipped harness result"
      clause472ClaimsShippedHarnessResult,
    expectFalse "Clause 4.7.2 is not a conjunct of conforming integration"
      clause472IsConjunctOfConformingIntegration,
    expectFalse "Clause 4.7.2 is not a conjunct of claimed product conforms"
      clause472IsConjunctOfClaimedProductConforms,
    expectTrue "canonical product still conforms when 4.7.2 exists as a goal"
      (canonicalProduct.conforms && wordIdPlusLaterCaseIsGoal &&
        !clause472AddsRequirement),
    expectTrue
      "product claiming canonical integration still conforms when 4.7.2 exists as a goal"
      (productCanonicalIntegration.conforms && wordIdPlusLaterCaseIsGoal &&
        !clause472AddsRequirement),
    expectNonEmpty "stale 0003_SSSSS token fails"
      (scanContent "0002_Systems_Lean.md"
        "planned file name `0003_SSSSS.md` is stale.\n"),
    expectEmpty "published 0004_SSSSS token passes"
      (scanContent "0004_SSSSS.md"
        "This specification is number 0004. File 0004_SSSSS.md.\n"),
    expectNonEmpty "stale 0003_systems_lean token fails"
      (scanContent "0004_SSSSS.md" "see 0003_systems_lean.md for language.\n"),
    expectEmpty "correct 0002_Systems_Lean token passes"
      (scanContent "0004_SSSSS.md"
        "Systems Lean is specified in 0002_Systems_Lean.md.\n"),
    expectNonEmpty "unassigned 0006 filename token fails"
      (scanContent "0004_SSSSS.md" "do not cite 0006_carbonado.md\n"),
    expectNonEmpty "identity sentence with wrong number fails"
      (scanContent "0004_SSSSS.md"
        "This specification is number 0003.\n"),
    expectNonEmpty "missing published 0004 basename fails"
      (findingsForBasenames
        ["0000_spec.md", "0001_DOGE.md", "0002_Systems_Lean.md",
          "0003_beastdb.md"]),
    expectEmpty "all published basenames including 0007 pass"
      (findingsForBasenames publishedBasenames),
    expectNonEmpty "stale 0005_fargo token fails"
      (scanContent "0004_SSSSS.md" "planned file name `0005_fargo.md` is stale.\n"),
    expectEmpty "planned list empty produces no presence findings"
      (findingsForPlannedPresent []),
    expectTrue "registry numbers are unique" (!hasDupNumbers),
    expectTrue "registry file names are unique" (!hasDupFilenames),
    expectTrue "this meaning model requires the science cycle"
      requiresScienceCycle,
    expectFalse "tests without a model do not conform"
      (conformingScience testsWithoutModelFixture),
    expectFalse "model and proofs without corollary experiments do not conform"
      (conformingScience modelAndProofsWithoutExperimentsFixture),
    expectTrue "complete science cycle conforms"
      (conformingScience completeScienceFixture),
    expectFalse "tests alone are not sufficient"
      testsAloneAreSufficient,
    expectFalse "there is not exactly one reference compiler"
      exactlyOneReferenceCompiler,
    expectTrue "ccomp is in the major compiler set"
      (majorCompilerInSet .ccomp),
    expectTrue "CompCertTSO is in the major compiler set"
      (majorCompilerInSet .compCertTso),
    expectTrue "gcc is in the major compiler set" (majorCompilerInSet .gcc),
    expectTrue "LLVM is in the major compiler set" (majorCompilerInSet .llvm),
    expectTrue "cc is in the major compiler set" (majorCompilerInSet .cc),
    expectFalse "the major compiler set is not closed" majorCompilerSetClosed,
    expectFalse "a quirk list is not specified" quirkListSpecified,
    expectFalse "being a reference target does not satisfy Clause 4.2 item 6"
      beingAReferenceTargetSatisfiesClause42Item6,
    expectFalse "specification 0004 does not replace specification 0002"
      spec0004ReplacesSpec0002,
    expectFalse "specification 0006 does not replace specification 0004"
      spec0006ReplacesSpec0004,
    expectTrue "specifications 0002, 0004, 0006, and 0007 complement each other"
      specsComplementEachOther,
    expectFalse "security and performance are not the same priority"
      securityAndPerformanceSamePriority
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
    IO.println s!"All {runCases.length} tests passed."
    return 0
  else
    IO.eprintln s!"{failed} of {runCases.length} tests failed."
    return 1
