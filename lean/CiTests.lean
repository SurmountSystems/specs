/-
  Runtime checks for the CI meaning model (0007_CI.md).
  Theorems in CiProofs.lean already fail to typecheck if the model is widened
  (CI numbered 0005 or 0006, unsigned without exception treated as
  conforming, unsigned treated as a general skip, this repository claiming
  the unsigned exception, commit on red treated as conforming, layers mashed,
  byte identity claimed true, emit = ELF treated as proved, reality check
  claimed done, this repository requiring cargo, Clause 4.10 or Clause 4.11
  claimed implemented by a product tree).
  This executable re-checks the decidable facts so a silent Bool
  regression prints FAIL lines, matching spec_check_tests style.
-/

import Ci
import CiProofs
import SpecRegistry
import «0007_CI»
import «0002_Systems_Lean»

open Ci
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

def expectHolds (name : String) (p : Prop) (_proof : p) : Case :=
  { name := name, ok := true }

/-
  Positive lock, not a catalog row.
  Index 114 and index 176 are lines of 0007_CI.
  Index 480 is a line of 0002_Systems_Lean.
  The reading is notClaimedTrue only while those lines still say the
  byte identity match is required and is not claimed true.
-/
def liveByteIdentityPositiveLockHolds
    (_lock : readLiveByteIdentityClaim
        «0007_CI».encodedLines[114]!
        «0007_CI».encodedLines[176]!
        «0002_Systems_Lean».encodedLines[480]! =
      some ByteIdentityClaimReading.notClaimedTrue) : Bool :=
  let line114 := «0007_CI».encodedLines[114]!
  let line176 := «0007_CI».encodedLines[176]!
  let line480 := «0002_Systems_Lean».encodedLines[480]!
  line114.number == 115 &&
    line176.number == 177 &&
    line480.number == 481 &&
    readLiveByteIdentityClaim line114 line176 line480 ==
      some ByteIdentityClaimReading.notClaimedTrue &&
    clause310ReadsByteIdentityNotClaimedTrue line114.text &&
    clause47Item2ReadsByteIdentityNotClaimedTrue line176.text &&
    clause63ReadsByteIdentityNotYetTrue line480.text

def runCases : List Case :=
  [
    expectEqNat "CI is specification 0007" specNumber 7,
    expectEqString "spec file is 0007_CI.md" specFileName "0007_CI.md",
    expectEqString "product short name is CI" productName "CI",
    expectTrue "CI live module contains spec encodings"
      liveContainsSpecEncodings,
    expectFalse "CI live module does not mash proofs into encodings"
      liveContainsProofsOfThoseEncodings,
    expectTrue "CI is not specification 0005" (specNumber != cateSpecNumber),
    expectTrue "CI is not specification 0006" (specNumber != rsiSpecNumber),
    expectEqNat "CATE is specification 0005" cateSpecNumber 5,
    expectFalse "CATE is not specification 0006" (cateSpecNumber == 6),
    expectEqNat "RSI is specification 0006" rsiSpecNumber 6,
    expectTrue "fargo is assigned" fargoAssigned,
    expectEqNat "fargo is specification 0019" fargoSpecNumber 19,
    expectTrue "fargo assigned number is some 19"
      (fargoAssignedNumber == some 19),
    expectTrue "fargo is not specification 0007"
      (fargoSpecNumber != 7 && specNumber == 7),
    expectFalse "fargo is not specified here" fargoSpecifiedHere,
    expectFalse "SSSP is not specified" ssspSpecified,
    expectEqString "this repository named gate"
      thisRepoNamedGate
      "nix flake check \"path:$PWD\" --print-build-logs",
    expectFalse "commit on red does not conform" commitOnRed.conforming,
    expectTrue "commit on green conforms" commitOnGreen.conforming,
    expectFalse "residual does not replace a red gate"
      residualInsteadOfGreen.conforming,
    expectTrue "naming residual on red is the forbidden substitute"
      (residualReplacesRedGate residualInsteadOfGreen),
    expectFalse "unsigned without exception does not conform"
      (unsignedConforming .unsigned noException),
    expectTrue "operator signed conforms"
      (unsignedConforming .operatorSigned noException),
    expectTrue "named two tree exception allows unsigned"
      (unsignedConforming .unsigned namedException),
    expectFalse "treating the exception as a general skip does not apply"
      (DualTreeException.applies generalSkip),
    expectFalse "unsigned as a general skip does not conform"
      (unsignedConforming .unsigned generalSkip),
    expectFalse "agents must not create commit objects"
      agentsMayCreateCommitObjects,
    expectFalse "pre-commit is not the operator signature"
      preCommitSubstitutesForOperatorSignature,
    expectFalse "this repository does not claim the unsigned exception"
      thisRepoClaimsUnsignedException,
    expectTrue "this repository keeps layers separate"
      specsRepoKeepsLayersSeparate,
    expectTrue "numbered markdown is not the meaning model"
      (StackLayer.numberedMarkdown != StackLayer.meaningModel),
    expectTrue "numbered markdown is not product implementation"
      (StackLayer.numberedMarkdown != StackLayer.productImplementation),
    expectTrue "meaning model is not product implementation"
      (StackLayer.meaningModel != StackLayer.productImplementation),
    expectTrue "spec markdown is the contract" specMarkdownIsContract,
    expectFalse "meaning proofs are not a second form checker"
      meaningProofsAreSecondFormChecker,
    expectTrue "Lean 4 surfaces logical inconsistency"
      lean4SurfacesLogicalInconsistency,
    expectFalse "this specifications repository does not unify the three layers"
      ProductHome.thisSpecificationsRepo.unifiesSpecProofImpl,
    expectTrue "Systems Lean product path unifies the three layers"
      ProductHome.systemsLeanProductTree.unifiesSpecProofImpl,
    expectFalse "theorems are not dumped into numbered markdown"
      dumpTheoremsIntoNumberedMarkdown,
    expectTrue "byte identity is required for the product"
      byteIdentity.requiredForSystemsLeanSlakeProduct,
    expectFalse "byte identity is not claimed true" byteIdentity.claimedTrue,
    expectTrue "the reference side is the major compilers"
      referenceSideIsMajorCompilers,
    expectTrue "ccomp is in the CI major compiler set"
      (ciMajorCompilerInSet .ccomp),
    expectTrue "CompCertTSO is in the CI major compiler set"
      (ciMajorCompilerInSet .compCertTso),
    expectTrue "gcc is in the CI major compiler set" (ciMajorCompilerInSet .gcc),
    expectTrue "LLVM is in the CI major compiler set" (ciMajorCompilerInSet .llvm),
    expectTrue "cc is in the CI major compiler set" (ciMajorCompilerInSet .cc),
    expectFalse "a reference target does not satisfy Clause 4.2 item 6"
      ciReferenceTargetSatisfiesClause42Item6,
    expectTrue "byte identity residual is honest" byteIdentity.honest,
    expectFalse "emit equal to ELF is not a proved identity"
      emitEqualsElfProved,
    expectTrue "SSSSS and beastdb reality check is required"
      sssssBeastDbReality.requiredForSssssBeastDbStack,
    expectFalse "reality check is not claimed done"
      sssssBeastDbReality.claimedDone,
    expectTrue "reality check residual is honest" sssssBeastDbReality.honest,
    expectFalse "Rust elevation process is not specified here"
      rustElevationProcessSpecifiedHere,
    expectFalse "a conforming CI product is not claimed"
      conformingCiProductClaimed,
    expectEmpty "correct 0007_CI token passes"
      (scanContent "0007_CI.md"
        "This specification is number 0007. File 0007_CI.md.\n"),
    expectNonEmpty "identity sentence with wrong number fails"
      (scanContent "0007_CI.md"
        "This specification is number 0006.\n"),
    expectNonEmpty "missing published 0007 basename fails"
      (findingsForBasenames
        ["0000_spec.md", "0001_DOGE.md", "0002_Systems_Lean.md",
          "0003_beastdb.md", "0004_SSSSS.md", "0005_CATE.md",
          "0006_RSI.md"]),
    expectEmpty "all published basenames including 0007 pass"
      (findingsForBasenames publishedBasenames),
    expectTrue "CI meaning model requires the science cycle"
      requiresScienceCycle,
    expectFalse "tests without a model do not conform"
      testsOnlyConforms,
    expectFalse "model and proofs without corollary experiments do not conform"
      modelAndProofsWithoutExperimentsConforms,
    expectTrue "complete science cycle conforms"
      completeScienceCycleConforms,
    expectFalse "tests alone are not sufficient"
      testsAloneAreSufficient,
    expectTrue "human markdown is the contract humans read"
      humanMarkdownIsTheHumanContract,
    expectFalse "human markdown does not substitute for Lean spec encodings"
      humanMarkdownSubstitutesForLeanSpecEncoding,
    expectFalse "Lean proofs are not the specification"
      leanProofIsTheSpec,
    expectTrue "spec encodings state what must be true"
      specEncodingsStateWhatMustBeTrue,
    expectTrue "proofs live in a separate module"
      proofsLiveInSeparateModule,
    expectTrue "spec encoding fixture conforms"
      (conformingThisRepo specEncodingFixture),
    expectTrue "proof fixture conforms"
      (conformingThisRepo proofFixture),
    expectFalse "mashed spec and proof module does not conform"
      (conformingThisRepo mashedFixture),
    expectTrue "spec encoding module is not the proof module"
      (specEncodingFixture.moduleName != proofFixture.moduleName),
    expectTrue "human markdown is not a Lean spec encoding"
      (Layer.humanMarkdownContract != Layer.leanSpecEncoding),
    expectTrue "human markdown is not a Lean proof"
      (Layer.humanMarkdownContract != Layer.leanProof),
    expectTrue "human markdown is not product implementation"
      (Layer.humanMarkdownContract != Layer.productImplementation),
    expectTrue "Lean spec encoding is not a Lean proof"
      (Layer.leanSpecEncoding != Layer.leanProof),
    expectTrue "Lean spec encoding is not product implementation"
      (Layer.leanSpecEncoding != Layer.productImplementation),
    expectTrue "Lean proof is not product implementation"
      (Layer.leanProof != Layer.productImplementation),
    expectTrue "flake check is product implementation"
      (ImplementationKind.flakeCheck.isProductImplementation),
    expectTrue "Lake tests are product implementation"
      (ImplementationKind.lakeTest.isProductImplementation),
    expectTrue "GitHub Actions workflow is product implementation"
      (ImplementationKind.githubActionsWorkflow.isProductImplementation),
    expectFalse "flake check is not a second markdown linter"
      (ImplementationKind.flakeCheck.isSecondMarkdownLinter),
    expectFalse "Lake tests are not a second markdown linter"
      (ImplementationKind.lakeTest.isSecondMarkdownLinter),
    expectFalse "GitHub Actions workflow is not a second markdown linter"
      (ImplementationKind.githubActionsWorkflow.isSecondMarkdownLinter),
    expectTrue "product implementation is a third layer after encodings and proofs"
      implementationIsThirdLayer,
    expectFalse "product implementation is not a second markdown linter"
      implementationIsSecondMarkdownLinter,
    expectTrue "named gate is Nix flake check"
      namedGateIsNixFlakeCheck,
    expectFalse "writeShellApplication checkers are not allowed"
      writeShellApplicationCheckersAllowed,
    expectFalse "writeShellApplication is not the named gate"
      writeShellApplicationIsNamedGate,
    expectTrue "Lean spec_check is numbered markdown form"
      specCheckIsMarkdownForm,
    expectFalse "Lean spec_check is not a meaning encoding"
      specCheckIsMeaningSpecEncoding,
    expectTrue "pure Nix whitespace is form across the tree"
      (FormAuthority.pureNixWhitespace.isForm),
    expectTrue "Lean spec_check is form on numbered specifications"
      (FormAuthority.leanSpecCheck.isForm),
    expectFalse "pure Nix whitespace is not a meaning encoding"
      (FormAuthority.pureNixWhitespace.isMeaningEncoding),
    expectFalse "Lean spec_check is not a meaning encoding as form authority"
      (FormAuthority.leanSpecCheck.isMeaningEncoding),
    expectTrue "Lean spec_check is not pure Nix whitespace"
      (FormAuthority.leanSpecCheck != FormAuthority.pureNixWhitespace),
    expectTrue "dual whitespace coverage is required"
      dualWhitespaceCoverageRequired,
    expectFalse "push on red does not conform" pushOnRed.conforming,
    expectTrue "push on green conforms" pushOnGreen.conforming,
    expectEqNat "PDOSS is specification 0009" Ci.pdossSpecNumber 9,
    expectTrue "Unlicense remains the license"
      unlicenseRemainsTheLicense,
    expectTrue "CI is not specification 0009" (specNumber != Ci.pdossSpecNumber),
    expectTrue
      "sibling indexes 114, 176, and 480 read the byte identity match as required and not claimed true"
      (liveByteIdentityPositiveLockHolds
        read_live_byte_identity_claim_is_not_claimed_true),
    expectConsFalse "unsigned as a general skip is not accepted"
      (DualTreeException.applies generalSkip)
      mashUnsignedAsGeneralSkip
      mashUnsignedAsGeneralSkipIsFalse
      rfl
      mash_unsigned_as_general_skip_is_false,
    expectConsFalse "this repository claiming the unsigned exception is not accepted"
      thisRepoClaimsUnsignedException
      mashThisRepoClaimsUnsignedException
      mashThisRepoClaimsUnsignedExceptionIsFalse
      rfl
      mash_this_repo_claims_unsigned_exception_is_false,
    expectConsFalse "reality check claimed done is not accepted"
      sssssBeastDbReality.claimedDone
      mashRealityCheckClaimedDone
      mashRealityCheckClaimedDoneIsFalse
      rfl
      mash_reality_check_claimed_done_is_false,
    expectTrue "Clause 4.10 applies to cargo product trees"
      clause410AppliesToCargoProductTrees,
    expectTrue "Clause 4.10 named gate remains Clause 4.1"
      clause410ThisRepoNamedGateRemainsClause41,
    expectTrue "this repository does not require cargo for Clause 4.10"
      clause410ThisRepoDoesNotRequireCargo,
    expectEqString "cargo audit deny warnings command"
      cargoAuditDenyWarningsCommand
      "cargo audit --deny warnings",
    expectEqString "cargo audit deny yanked command"
      cargoAuditDenyYankedCommand
      "cargo audit --deny yanked",
    expectEqString "cargo deny command" cargoDenyCommand "cargo deny",
    expectTrue "cargo audit deny warnings is required"
      cargoAuditDenyWarningsRequired,
    expectTrue "cargo audit deny yanked is allowed as the operational form"
      cargoAuditDenyYankedAllowedAsOperationalForm,
    expectTrue "cargo deny is required" cargoDenyRequired,
    expectTrue "yanked crate checks are enabled" yankedCrateChecksEnabled,
    expectTrue "yanked.enabled = false is forbidden"
      yankedEnabledFalseForbidden,
    expectEqString "forbid yanked.enabled = false phrase"
      forbidYankedEnabledFalsePhrase
      "forbid yanked.enabled = false",
    expectTrue "clippy deny warnings is required"
      clippyDenyWarningsRequired,
    expectTrue "clippy deny all is required" clippyDenyAllRequired,
    expectTrue "clippy deny flags are -D warnings and -D clippy::all"
      (clippyDenyFlags == ["-D warnings", "-D clippy::all"]),
    expectFalse "clippy deny flags do not include pedantic"
      (clippyDenyFlags.contains "-D clippy::pedantic"),
    expectFalse "clippy deny flags do not include nursery"
      (clippyDenyFlags.contains "-D clippy::nursery"),
    expectTrue "unused crate dependencies are pruned"
      unusedCrateDependenciesPruned,
    expectTrue "duplicate crate dependencies are pruned"
      duplicateCrateDependenciesPruned,
    expectHolds "Clause 4.10 locked conjunction holds" clause410 clause_410,
    expectHolds "Clause 4.10 markdown items hold" clause410Items
      clause_410_items,
    expectTrue "Clause 4.11 applies to cargo or rustc product trees"
      clause411AppliesToCargoOrRustcProductTrees,
    expectTrue "Clause 4.11 named gate remains Clause 4.1"
      clause411ThisRepoNamedGateRemainsClause41,
    expectTrue "this repository does not require cargo or rustc for Clause 4.11"
      clause411ThisRepoDoesNotRequireCargoOrRustc,
    expectTrue "Rust pin is aligned with the remote builder"
      rustToolchainPinAlignedWithRemoteBuilder,
    expectTrue "Lean pin is aligned with the remote builder"
      leanToolchainPinAlignedWithRemoteBuilder,
    expectTrue "Mathlib pin is aligned with the remote builder"
      mathlibPinAlignedWithRemoteBuilder,
    expectTrue "object files must not embed host paths"
      objectFilesMustNotEmbedHostPaths,
    expectTrue "trim-paths is required" trimPathsRequired,
    expectEqString "trim-paths value is object" trimPathsValue "object",
    expectEqString "optimize attribute"
      optimizeAttribute "#[optimize(...)]",
    expectTrue "optimize attribute is benchmark verified"
      optimizeAttributeBenchmarkVerified,
    expectTrue "remote TDD requires observed red then green"
      remoteTddRequiresObservedRedThenGreen,
    expectFalse "a local pass does not satisfy remote TDD when remote is required"
      localPassSatisfiesRemoteTddWhenRemoteRequired,
    expectHolds "Clause 4.11 locked conjunction holds" clause411 clause_411,
    expectHolds "Clause 4.11 markdown items hold" clause411Items
      clause_411_items,
    expectTrue "Clause 4.10 and Clause 4.11 are specified in this version"
      clause410And411SpecifiedInThisVersion,
    expectFalse "Clause 4.10 is not claimed implemented by a product tree"
      clause410ProductTreeClaimedImplemented,
    expectFalse "Clause 4.11 is not claimed implemented by a product tree"
      clause411ProductTreeClaimedImplemented,
    expectFalse "Clause 4.10 encodings are not claimed complete"
      clause410EncodingsClaimedComplete,
    expectFalse "Clause 4.11 encodings are not claimed complete"
      clause411EncodingsClaimedComplete,
    expectFalse "a conforming CI product is still not claimed"
      conformingCiProductClaimed,
    expectConsFalse "this repository requiring cargo is not accepted"
      (!clause410ThisRepoDoesNotRequireCargo)
      mashThisRepoRequiresCargo
      mashThisRepoRequiresCargoIsFalse
      rfl
      mash_this_repo_requires_cargo_is_false,
    expectConsFalse "Clause 4.10 claimed implemented is not accepted"
      clause410ProductTreeClaimedImplemented
      mashClause410ClaimedImplemented
      mashClause410ClaimedImplementedIsFalse
      rfl
      mash_clause_410_claimed_implemented_is_false,
    expectConsFalse "Clause 4.11 claimed implemented is not accepted"
      clause411ProductTreeClaimedImplemented
      mashClause411ClaimedImplemented
      mashClause411ClaimedImplementedIsFalse
      rfl
      mash_clause_411_claimed_implemented_is_false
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
