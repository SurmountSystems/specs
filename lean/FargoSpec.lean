/-
  SPEC ENCODINGS for numbered specification 0019 Fargo.

  This module states what must be true. It is not a proof module.
  Proofs of these propositions live in Proofs_0019.lean.
  Numbered markdown at the repository root is the contract humans read.
  That markdown is not a substitute for these encodings.
  Lean proofs are not the specification.

  Lessons (not a copy of the papers):
  Formal Vibefication:
    https://proofofkeags.com/research/2026-05-12-formal-vibefication.html
  Taking Don't Trust. Verify. Seriously:
    https://proofofkeags.com/research/2026-07-20-taking-dont-trust-verify-seriously.html

  A conforming Fargo is not claimed. This module names no builder host
  and no laptop. Frozen gate letters A through F are not reassigned.
  AbiCompat is a further conjunct named in specification 0002, not a
  sixth gate letter.

  Comments in this module use the CATE leftover unstack floor. They do
  not claim every comment is a complete American English thought.
-/

namespace FargoSpec

/-- This module is a spec encoding, not a proof. -/
def liveContainsSpecEncodings : Bool := true

def liveContainsProofsOfThoseEncodings : Bool := false

def markedAsSpecEncoding : Bool := true

def markedAsProof : Bool := false

/-- Identity of numbered specification 0019. Same shape as surmountAppSpecNumber. -/
def fargoSpecNumber : Nat := 19

def specNumber : Nat := 19

def specFileName : String := "0019_Fargo.md"

def productName : String := "Fargo"

def cargoPackageName : String := "fargo"

def specVersion : String := "0.1.0"

def specVersionDate : String := "20261228"

def specEncodingModuleName : String := "FargoSpec"

def proofModuleName : String := "Proofs_0019"

def siblingEncodingFileName : String := "0019_Fargo.lean"

def testsModuleName : String := "FargoTests"

def testsExecutableName : String := "fargo_tests"

def humanMarkdownIsTheHumanContract : Bool := true

def humanMarkdownSubstitutesForLeanSpecEncoding : Bool := false

def leanProofIsTheSpec : Bool := false

/-- Clause 4.1. A conforming Fargo is not claimed. -/
def conformingFargoClaimed : Bool := false

def repositoryShipsFargo : Bool := false

def productsClaimedReadyForUse : Bool := false

def productsClaimedNeverStarted : Bool := false

def earlierShippedVersionClaimed : Bool := false

/-- Clause 4.15. This document names no builder host and no laptop. -/
def namesBuilderHost : Bool := false

def namesLaptop : Bool := false

def designatedBuilderUnnamedHere : Bool := true

def hostAgnostic : Prop :=
  namesBuilderHost = false ∧ namesLaptop = false

/-- Clause 1. This document does not steal other specification numbers. -/
def cateSpecNumber : Nat := 5

def cateIsThisSpecification : Bool := false

def rsiSpecNumber : Nat := 6

def rsiIsThisSpecification : Bool := false

def systemsLeanSpecNumber : Nat := 2

def systemsLeanIsThisSpecification : Bool := false

def systemsLeanKeepsGateLetterMeanings : Bool := true

def restatesSafeJudgments : Bool := false

def formalVibeficationSpecNumber : Nat := 8

def pdossSpecNumber : Nat := 9

def pdossSpecFileName : String := "0009_PDOSS.md"

def pdossIsThisSpecification : Bool := false

def ciSpecNumber : Nat := 7

def surmountAppSpecNumber : Nat := 18

def thisSpecificationIsSurmountApp : Bool := false

def stealsNumbers0005Through0018 : Bool := false

def assigns0019ToCarbonado : Bool := false

def carbonadoAssignedNumber : Bool := false

/-- Clause 4.1. Unlicense of important work. Product language is Rust. -/
def implementationLanguage : String := "Rust"

def productLicense : String := "Unlicense"

def clause41IdentityLicenseClaim : Prop :=
  fargoSpecNumber = 19 ∧
    specNumber = 19 ∧
    specFileName = "0019_Fargo.md" ∧
    productName = "Fargo" ∧
    cargoPackageName = "fargo" ∧
    productLicense = "Unlicense" ∧
    pdossSpecNumber = 9 ∧
    repositoryShipsFargo = false ∧
    conformingFargoClaimed = false ∧
    productsClaimedNeverStarted = false

def clause41Holds : Bool :=
  fargoSpecNumber == 19 &&
    specNumber == 19 &&
    specFileName == "0019_Fargo.md" &&
    productName == "Fargo" &&
    cargoPackageName == "fargo" &&
    productLicense == "Unlicense" &&
    pdossSpecNumber == 9 &&
    !repositoryShipsFargo &&
    !conformingFargoClaimed &&
    !productsClaimedNeverStarted

/--
  Clause 4.2. pubtime policy: this specification encodes dependency
  cooldowns keyed on published time.
-/
def pubtimePolicyEncoded : Bool := true

def specifiesDependencyCooldowns : Bool := true

def pubtimeMeansPublishedTimeOnRegistry : Bool := true

def cooldownDurationMustBeGreaterThanZero : Bool := true

def zeroCooldownDoesNotConform : Bool := true

def shippedDefaultDurationInvented : Bool := false

def mustNotFetchLiveCratesIoIndexToSkipWait : Bool := true

def mustNotCopyCratesIoTreeToSkipWaitOrLoosenPin : Bool := true

def yankedCrateVersionRemainsIneligible : Bool := true

def cargoAuditIsStartOfSecurityPassNotEnd : Bool := true

def testAndBuildDependenciesAreSupplyChain : Bool := true

def menheraIsClause12Pin : Bool := false

/-- Clause 4.2 item 11 and Residual 6.1 item 16. Postcard is a Form 1 pin at ref/postcard. -/
def pinsPostcard : Bool := true

/-- This document does not own adding that pin. -/
def thisDocumentOwnsPostcardPin : Bool := false

def clause42PubtimeCooldownPolicy : Prop :=
  pubtimePolicyEncoded = true ∧
    specifiesDependencyCooldowns = true ∧
    pubtimeMeansPublishedTimeOnRegistry = true ∧
    cooldownDurationMustBeGreaterThanZero = true ∧
    zeroCooldownDoesNotConform = true ∧
    shippedDefaultDurationInvented = false ∧
    mustNotFetchLiveCratesIoIndexToSkipWait = true ∧
    mustNotCopyCratesIoTreeToSkipWaitOrLoosenPin = true ∧
    yankedCrateVersionRemainsIneligible = true ∧
    cargoAuditIsStartOfSecurityPassNotEnd = true ∧
    testAndBuildDependenciesAreSupplyChain = true ∧
    menheraIsClause12Pin = false ∧
    pinsPostcard = true ∧
    thisDocumentOwnsPostcardPin = false

def clause42Holds : Bool :=
  pubtimePolicyEncoded &&
    specifiesDependencyCooldowns &&
    pubtimeMeansPublishedTimeOnRegistry &&
    cooldownDurationMustBeGreaterThanZero &&
    zeroCooldownDoesNotConform &&
    !shippedDefaultDurationInvented &&
    mustNotFetchLiveCratesIoIndexToSkipWait &&
    mustNotCopyCratesIoTreeToSkipWaitOrLoosenPin &&
    yankedCrateVersionRemainsIneligible &&
    cargoAuditIsStartOfSecurityPassNotEnd &&
    testAndBuildDependenciesAreSupplyChain &&
    !menheraIsClause12Pin &&
    pinsPostcard &&
    !thisDocumentOwnsPostcardPin

/--
  Clause 4.3. FargoLlvm: elevation of a Rust crate through LLVM IR.
-/
def fargoLlvmEncoded : Bool := true

def fargoLlvmElevatesRustCrateThroughLlvmIr : Bool := true

def fargoLlvmIncludesLayoutCompatibility : Bool := true

def fargoLlvmIncludesRustTraitObjectTables : Bool := true

def fargoLlvmIsNamedProfileOfSystemsLean : Bool := true

def thisDocumentOwnsNumberedSpecificationForFargo : Bool := true

def fargoLlvmElevationClaimedImplemented : Bool := false

def runningCargoIsProofAGateSucceeded : Bool := false

def copiesForm1TreesIntoThisRepositoryRef : Bool := false

def clause43FargoLlvm : Prop :=
  fargoLlvmEncoded = true ∧
    fargoLlvmElevatesRustCrateThroughLlvmIr = true ∧
    fargoLlvmIncludesLayoutCompatibility = true ∧
    fargoLlvmIncludesRustTraitObjectTables = true ∧
    fargoLlvmIsNamedProfileOfSystemsLean = true ∧
    thisDocumentOwnsNumberedSpecificationForFargo = true ∧
    fargoLlvmElevationClaimedImplemented = false ∧
    runningCargoIsProofAGateSucceeded = false ∧
    copiesForm1TreesIntoThisRepositoryRef = false

def clause43Holds : Bool :=
  fargoLlvmEncoded &&
    fargoLlvmElevatesRustCrateThroughLlvmIr &&
    fargoLlvmIncludesLayoutCompatibility &&
    fargoLlvmIncludesRustTraitObjectTables &&
    fargoLlvmIsNamedProfileOfSystemsLean &&
    thisDocumentOwnsNumberedSpecificationForFargo &&
    !fargoLlvmElevationClaimedImplemented &&
    !runningCargoIsProofAGateSucceeded &&
    !copiesForm1TreesIntoThisRepositoryRef

/-- Frozen gate letters A through F. These letters must not be reassigned. -/
def gateALetter : String := "A"

def gateBLetter : String := "B"

def gateCLetter : String := "C"

def gateDLetter : String := "D"

def gateELetter : String := "E"

def gateFLetter : String := "F"

def frozenGateLetters : List String := ["A", "B", "C", "D", "E", "F"]

def frozenLettersMustNotBeReassigned : Bool := true

def gateLettersReassigned : Bool := false

/--
  Clause 4.4. Gate A: no unsafe, or unsafe isolated behind OwnerHandle.
-/
inductive GateACase where
  | noUnsafe
  | isolatedBehindOwnerHandle
  | notIsolated
  deriving DecidableEq, Repr, BEq

def GateACase.meets (c : GateACase) : Bool :=
  match c with
  | GateACase.noUnsafe => true
  | GateACase.isolatedBehindOwnerHandle => true
  | GateACase.notIsolated => false

def gateANoUnsafeOrIsolatedBehindOwnerHandle : Bool := true

def gateA : Prop :=
  GateACase.meets GateACase.noUnsafe = true ∧
    GateACase.meets GateACase.isolatedBehindOwnerHandle = true ∧
    GateACase.meets GateACase.notIsolated = false ∧
    gateANoUnsafeOrIsolatedBehindOwnerHandle = true

def gateAHolds : Bool :=
  GateACase.meets GateACase.noUnsafe &&
    GateACase.meets GateACase.isolatedBehindOwnerHandle &&
    !(GateACase.meets GateACase.notIsolated) &&
    gateANoUnsafeOrIsolatedBehindOwnerHandle

/--
  Clause 4.5. Gate B: rustc types map to Bits, OwnerHandle, LoanHandle,
  or Reject.
-/
inductive RustcImage where
  | bits
  | ownerHandle
  | loanHandle
  | reject
  | noneOfThose
  deriving DecidableEq, Repr, BEq

def RustcImage.meets (i : RustcImage) : Bool :=
  match i with
  | RustcImage.noneOfThose => false
  | _ => true

def gateBImages : List String :=
  ["Bits", "OwnerHandle", "LoanHandle", "Reject"]

def gateBImageCount : Nat := gateBImages.length

def gateBMapsRustcTypesToBitsOwnerHandleLoanHandleOrReject : Bool := true

def namesNotAllOfRustcAsTheBound : Bool := true

def gateB : Prop :=
  RustcImage.meets RustcImage.bits = true ∧
    RustcImage.meets RustcImage.ownerHandle = true ∧
    RustcImage.meets RustcImage.loanHandle = true ∧
    RustcImage.meets RustcImage.reject = true ∧
    RustcImage.meets RustcImage.noneOfThose = false ∧
    gateBImages = ["Bits", "OwnerHandle", "LoanHandle", "Reject"] ∧
    gateBImageCount = 4

def gateBHolds : Bool :=
  RustcImage.meets RustcImage.bits &&
    RustcImage.meets RustcImage.ownerHandle &&
    RustcImage.meets RustcImage.loanHandle &&
    RustcImage.meets RustcImage.reject &&
    !(RustcImage.meets RustcImage.noneOfThose) &&
    gateBImages == ["Bits", "OwnerHandle", "LoanHandle", "Reject"] &&
    gateBImageCount == 4 &&
    gateBMapsRustcTypesToBitsOwnerHandleLoanHandleOrReject &&
    namesNotAllOfRustcAsTheBound

/--
  Clause 4.6. Gate C: passing modes map to the five 0002 modes.
-/
def fivePassingModes : List String :=
  ["CopyBits", "MoveOwner", "LoanShared", "LoanMut", "CopyHandle"]

def passingModeCount : Nat := fivePassingModes.length

def sixthPassingModePermitted : Bool := false

def missingFramingModeIsNamedStash : Bool := true

def missingFramingModeIsSixthPassingMode : Bool := false

def systemsLeanPassingModesClause : String := "3.28"

def gateC : Prop :=
  fivePassingModes =
      ["CopyBits", "MoveOwner", "LoanShared", "LoanMut", "CopyHandle"] ∧
    passingModeCount = 5 ∧
    sixthPassingModePermitted = false ∧
    missingFramingModeIsNamedStash = true ∧
    missingFramingModeIsSixthPassingMode = false

def gateCHolds : Bool :=
  fivePassingModes ==
      ["CopyBits", "MoveOwner", "LoanShared", "LoanMut", "CopyHandle"] &&
    passingModeCount == 5 &&
    !sixthPassingModePermitted &&
    missingFramingModeIsNamedStash &&
    !missingFramingModeIsSixthPassingMode &&
    systemsLeanPassingModesClause == "3.28"

/-- Clause 4.7. Gate D = LayoutCompat. -/
def gateDLayoutCompat : String := "LayoutCompat"

def gateDAppliesToTypesCrossingBinaryInterface : Bool := true

def gateDAppliesToTypesStoredInEmittedStructure : Bool := true

def structurePaddingUsesCRepresentationFirst : Bool := true

def rustRepresentationIsSecondFragmentOnlyWhenTestsExist : Bool := true

def compCertProvesLayoutAgainstRustc : Bool := false

def proofHoleOnGateDIsSuccess : Bool := false

def clause47GateDLayoutCompat : Prop :=
  gateDLayoutCompat = "LayoutCompat" ∧
    gateDLetter = "D" ∧
    gateDAppliesToTypesCrossingBinaryInterface = true ∧
    gateDAppliesToTypesStoredInEmittedStructure = true ∧
    structurePaddingUsesCRepresentationFirst = true ∧
    rustRepresentationIsSecondFragmentOnlyWhenTestsExist = true ∧
    compCertProvesLayoutAgainstRustc = false ∧
    proofHoleOnGateDIsSuccess = false

def clause47Holds : Bool :=
  gateDLayoutCompat == "LayoutCompat" &&
    gateDLetter == "D" &&
    gateDAppliesToTypesCrossingBinaryInterface &&
    gateDAppliesToTypesStoredInEmittedStructure &&
    structurePaddingUsesCRepresentationFirst &&
    rustRepresentationIsSecondFragmentOnlyWhenTestsExist &&
    !compCertProvesLayoutAgainstRustc &&
    !proofHoleOnGateDIsSuccess

/-- Clause 4.8. Gate E = VTableCompat. -/
def gateEVtableCompat : String := "VTableCompat"

def gateEAppliesToEveryTraitObjectFargoEmits : Bool := true

def rustTraitObjectTablesTravelWithFargoLlvm : Bool := true

def defaultFatPointerFieldsAreFinishedIsomorphism : Bool := false

def proofHoleOnGateEIsSuccess : Bool := false

def clause48GateEVtableCompat : Prop :=
  gateEVtableCompat = "VTableCompat" ∧
    gateELetter = "E" ∧
    gateEAppliesToEveryTraitObjectFargoEmits = true ∧
    rustTraitObjectTablesTravelWithFargoLlvm = true ∧
    defaultFatPointerFieldsAreFinishedIsomorphism = false ∧
    proofHoleOnGateEIsSuccess = false

def clause48Holds : Bool :=
  gateEVtableCompat == "VTableCompat" &&
    gateELetter == "E" &&
    gateEAppliesToEveryTraitObjectFargoEmits &&
    rustTraitObjectTablesTravelWithFargoLlvm &&
    !defaultFatPointerFieldsAreFinishedIsomorphism &&
    !proofHoleOnGateEIsSuccess

/--
  Clause 4.9. Gate F: product clean emit as C or LLVM IR contains no
  managed Lean runtime and no managed Idris runtime.
-/
def gateFCleanEmit : Bool := true

def gateFEmitMayBeC : Bool := true

def gateFEmitMayBeLlvmIr : Bool := true

def gateFContainsManagedLeanRuntime : Bool := false

def gateFContainsManagedIdrisRuntime : Bool := false

def productCleanIsHosted : Bool := false

def productCleanIsIsoFreestandingByItself : Bool := false

def productCleanIsBareMetal : Bool := false

def productCleanIsRustNoStd : Bool := false

def proofHoleOnGateFIsSuccess : Bool := false

def clause49GateFCleanEmit : Prop :=
  gateFCleanEmit = true ∧
    gateFLetter = "F" ∧
    gateFEmitMayBeC = true ∧
    gateFEmitMayBeLlvmIr = true ∧
    gateFContainsManagedLeanRuntime = false ∧
    gateFContainsManagedIdrisRuntime = false ∧
    productCleanIsHosted = false ∧
    productCleanIsIsoFreestandingByItself = false ∧
    productCleanIsBareMetal = false ∧
    productCleanIsRustNoStd = false ∧
    proofHoleOnGateFIsSuccess = false

def clause49Holds : Bool :=
  gateFCleanEmit &&
    gateFLetter == "F" &&
    gateFEmitMayBeC &&
    gateFEmitMayBeLlvmIr &&
    !gateFContainsManagedLeanRuntime &&
    !gateFContainsManagedIdrisRuntime &&
    !productCleanIsHosted &&
    !productCleanIsIsoFreestandingByItself &&
    !productCleanIsBareMetal &&
    !productCleanIsRustNoStd &&
    !proofHoleOnGateFIsSuccess

/--
  Clause 4.10. AbiCompat is the further conjunct already named in
  specification 0002 Clause 3.13, not a sixth gate letter.
-/
def abiCompat : String := "AbiCompat"

def abiCompatIsFurtherConjunctNamedIn0002 : Bool := true

def abiCompatIsSixthGateLetter : Bool := false

def systemsLeanLayoutVtableAbiClause : String := "3.13"

def irFragCompatClaimedProved : Bool := false

def thisDocumentReassignsGateLetters : Bool := false

def safeLayoutMeansLayoutCompatHolds : Bool := true

def vtableCompatAndAbiCompatAreFurtherConjunctsWhereGateApplies : Bool := true

def clause410AbiCompat : Prop :=
  abiCompat = "AbiCompat" ∧
    abiCompatIsFurtherConjunctNamedIn0002 = true ∧
    abiCompatIsSixthGateLetter = false ∧
    systemsLeanLayoutVtableAbiClause = "3.13" ∧
    irFragCompatClaimedProved = false ∧
    thisDocumentReassignsGateLetters = false ∧
    safeLayoutMeansLayoutCompatHolds = true ∧
    vtableCompatAndAbiCompatAreFurtherConjunctsWhereGateApplies = true

def clause410Holds : Bool :=
  abiCompat == "AbiCompat" &&
    abiCompatIsFurtherConjunctNamedIn0002 &&
    !abiCompatIsSixthGateLetter &&
    systemsLeanLayoutVtableAbiClause == "3.13" &&
    !irFragCompatClaimedProved &&
    !thisDocumentReassignsGateLetters &&
    safeLayoutMeansLayoutCompatHolds &&
    vtableCompatAndAbiCompatAreFurtherConjunctsWhereGateApplies

/--
  Clause 4.11. Linear BorrowOrOwned is the ownership encoding.
-/
def borrowOrOwned : String := "BorrowOrOwned"

def borrowOrOwnedIsLinearOwnershipEncoding : Bool := true

def borrowOrOwnedIsLoanOrOwnedCopy : Bool := true

def rustCowMapsToBorrowOrOwned : Bool := true

def borrowOrOwnedIsObjectCow : Bool := false

def borrowOrOwnedIsPageCow : Bool := false

def posixForkIsBorrowOrOwned : Bool := false

def objectCowPageCowBorrowOrOwnedStayDistinct : Bool := true

def systemsLeanBorrowOrOwnedClause : String := "3.41"

def clause411BorrowOrOwned : Prop :=
  borrowOrOwned = "BorrowOrOwned" ∧
    borrowOrOwnedIsLinearOwnershipEncoding = true ∧
    borrowOrOwnedIsLoanOrOwnedCopy = true ∧
    rustCowMapsToBorrowOrOwned = true ∧
    borrowOrOwnedIsObjectCow = false ∧
    borrowOrOwnedIsPageCow = false ∧
    posixForkIsBorrowOrOwned = false ∧
    objectCowPageCowBorrowOrOwnedStayDistinct = true

def clause411Holds : Bool :=
  borrowOrOwned == "BorrowOrOwned" &&
    borrowOrOwnedIsLinearOwnershipEncoding &&
    borrowOrOwnedIsLoanOrOwnedCopy &&
    rustCowMapsToBorrowOrOwned &&
    !borrowOrOwnedIsObjectCow &&
    !borrowOrOwnedIsPageCow &&
    !posixForkIsBorrowOrOwned &&
    objectCowPageCowBorrowOrOwnedStayDistinct

/-- Clause 4.12. Gate A only is not Safe. -/
def gateAAloneIsSafe : Bool := false

def crateMeetingOnlyGateAIsSafe : Bool := false

def noteMustNameHighestCompletedGate : Bool := true

def clause412GateAOnlyIsNotSafe : Prop :=
  gateAAloneIsSafe = false ∧
    crateMeetingOnlyGateAIsSafe = false ∧
    noteMustNameHighestCompletedGate = true

def clause412Holds : Bool :=
  !gateAAloneIsSafe &&
    !crateMeetingOnlyGateAIsSafe &&
    noteMustNameHighestCompletedGate

/-- Clause 4.13. Correspondence before isomorphism. -/
def correspondenceMustBeStatedBeforeIsomorphism : Bool := true

def rustBoxMapsToUniqueBlock : Bool := true

def rcAndArcMapToSharedOwnerWithHeader : Bool := true

def vecIsUniqueBlockBufferWithLengthAndCapacityBits : Bool := true

def thoseMapsAreFinishedIsomorphism : Bool := false

def clause413CorrespondenceBeforeIsomorphism : Prop :=
  correspondenceMustBeStatedBeforeIsomorphism = true ∧
    rustBoxMapsToUniqueBlock = true ∧
    rcAndArcMapToSharedOwnerWithHeader = true ∧
    vecIsUniqueBlockBufferWithLengthAndCapacityBits = true ∧
    thoseMapsAreFinishedIsomorphism = false ∧
    restatesSafeJudgments = false

def clause413Holds : Bool :=
  correspondenceMustBeStatedBeforeIsomorphism &&
    rustBoxMapsToUniqueBlock &&
    rcAndArcMapToSharedOwnerWithHeader &&
    vecIsUniqueBlockBufferWithLengthAndCapacityBits &&
    !thoseMapsAreFinishedIsomorphism &&
    !restatesSafeJudgments

/--
  Clause 4.14. Cite 0007_CI.md Clause 4.1 and the justfile remote recipe.
  Do not copy a MUST sentence from specification 0007.
-/
def namedGateCiteFile : String := "0007_CI.md"

def namedGateCiteClause : String := "4.1"

def namedGateIsNixFlakeCheck : Bool := true

def justfileRemoteRecipeIsConveniencePath : Bool := true

def restates0007MustOrShall : Bool := false

def clause414NamedGateCite : Prop :=
  namedGateCiteFile = "0007_CI.md" ∧
    namedGateCiteClause = "4.1" ∧
    namedGateIsNixFlakeCheck = true ∧
    justfileRemoteRecipeIsConveniencePath = true ∧
    restates0007MustOrShall = false ∧
    namesBuilderHost = false ∧
    ciSpecNumber = 7

def clause414Holds : Bool :=
  namedGateCiteFile == "0007_CI.md" &&
    namedGateCiteClause == "4.1" &&
    namedGateIsNixFlakeCheck &&
    justfileRemoteRecipeIsConveniencePath &&
    !restates0007MustOrShall &&
    !namesBuilderHost &&
    ciSpecNumber == 7

/-- Clause 4.15. Host lock. -/
def clause415HostLock : Prop :=
  namesBuilderHost = false ∧
    namesLaptop = false ∧
    designatedBuilderUnnamedHere = true

def clause415Holds : Bool :=
  !namesBuilderHost &&
    !namesLaptop &&
    designatedBuilderUnnamedHere

/--
  Clause 4.16. Slix, specification 0021, consumes the Fargo registry
  cooldown contract, vendored Rust crates, crates elevated from Rust
  to Systems Lean through LLVM IR, and mixed Rust and elevated builds.
  This document cites that file and does not edit it. A conforming
  Fargo is not claimed. A conforming Slix is not claimed.
-/
def slixSpecNumber : Nat := 21

def slixSpecFileName : String := "0021_Slix.md"

def fargoCitesSlixAsConsumer : Bool := true

def cooldownRefuseIsFargoContractSlixConsumes : Bool := true

def vendoredRustCratesAreFargoSurfaceSlixConsumes : Bool := true

def elevatedCratesThroughLlvmIrAreFargoSurfaceSlixConsumes : Bool := true

def mixedRustAndElevatedBuildsAreFargoSurfaceSlixConsumes : Bool := true

def thisDocumentEdits0021 : Bool := false

def conformingSlixClaimed : Bool := false

def clause416SlixConsumesFargoSurfaces : Prop :=
  slixSpecNumber = 21 ∧
    slixSpecFileName = "0021_Slix.md" ∧
    fargoCitesSlixAsConsumer = true ∧
    cooldownRefuseIsFargoContractSlixConsumes = true ∧
    vendoredRustCratesAreFargoSurfaceSlixConsumes = true ∧
    elevatedCratesThroughLlvmIrAreFargoSurfaceSlixConsumes = true ∧
    mixedRustAndElevatedBuildsAreFargoSurfaceSlixConsumes = true ∧
    thisDocumentEdits0021 = false ∧
    conformingFargoClaimed = false ∧
    conformingSlixClaimed = false ∧
    assigns0019ToCarbonado = false

def clause416Holds : Bool :=
  slixSpecNumber == 21 &&
    slixSpecFileName == "0021_Slix.md" &&
    fargoCitesSlixAsConsumer &&
    cooldownRefuseIsFargoContractSlixConsumes &&
    vendoredRustCratesAreFargoSurfaceSlixConsumes &&
    elevatedCratesThroughLlvmIrAreFargoSurfaceSlixConsumes &&
    mixedRustAndElevatedBuildsAreFargoSurfaceSlixConsumes &&
    !thisDocumentEdits0021 &&
    !conformingFargoClaimed &&
    !conformingSlixClaimed &&
    !assigns0019ToCarbonado

def frozenLettersAThroughF : Prop :=
  frozenGateLetters = ["A", "B", "C", "D", "E", "F"] ∧
    frozenLettersMustNotBeReassigned = true ∧
    gateLettersReassigned = false ∧
    gateALetter = "A" ∧
    gateBLetter = "B" ∧
    gateCLetter = "C" ∧
    gateDLetter = "D" ∧
    gateELetter = "E" ∧
    gateFLetter = "F" ∧
    gateDLayoutCompat = "LayoutCompat" ∧
    gateEVtableCompat = "VTableCompat" ∧
    abiCompatIsSixthGateLetter = false

def frozenLettersHolds : Bool :=
  frozenGateLetters == ["A", "B", "C", "D", "E", "F"] &&
    frozenLettersMustNotBeReassigned &&
    !gateLettersReassigned &&
    gateALetter == "A" &&
    gateBLetter == "B" &&
    gateCLetter == "C" &&
    gateDLetter == "D" &&
    gateELetter == "E" &&
    gateFLetter == "F" &&
    gateDLayoutCompat == "LayoutCompat" &&
    gateEVtableCompat == "VTableCompat" &&
    !abiCompatIsSixthGateLetter

/-- Clause 5 item 1. Identity of this specification. -/
def specIdentity : Prop :=
  fargoSpecNumber = 19 ∧
    specNumber = 19 ∧
    specFileName = "0019_Fargo.md" ∧
    productName = "Fargo" ∧
    specVersion = "0.1.0" ∧
    specVersionDate = "20261228"

/-- Clause 5. This markdown file is not itself a running Fargo. -/
inductive ArtifactKind where
  | humanMarkdownContract
  | leanSpecEncoding
  | leanProof
  | productImplementation
  deriving DecidableEq, Repr, BEq

def markdownIsNotTheApp : Bool :=
  !(ArtifactKind.humanMarkdownContract == ArtifactKind.productImplementation)

/-- Clause 1.2. Distinct module roles. Mash of encodings and proofs is False. -/
structure LeanModuleRole where
  moduleName : String
  containsSpecEncodings : Bool
  containsProofsOfThoseEncodings : Bool
  markedAsSpecEncoding : Bool
  markedAsProof : Bool
  deriving DecidableEq, Repr, BEq

def hidesSplit (m : LeanModuleRole) : Bool :=
  m.containsSpecEncodings && m.containsProofsOfThoseEncodings

def conformingThisRepo (m : LeanModuleRole) : Bool :=
  !hidesSplit m &&
    (!m.containsSpecEncodings || (m.markedAsSpecEncoding && !m.markedAsProof)) &&
    (!m.containsProofsOfThoseEncodings || (m.markedAsProof && !m.markedAsSpecEncoding))

def specEncodingFixture : LeanModuleRole :=
  { moduleName := "FargoSpec"
    containsSpecEncodings := true
    containsProofsOfThoseEncodings := false
    markedAsSpecEncoding := true
    markedAsProof := false }

def proofFixture : LeanModuleRole :=
  { moduleName := "Proofs_0019"
    containsSpecEncodings := false
    containsProofsOfThoseEncodings := true
    markedAsSpecEncoding := false
    markedAsProof := true }

def mashedFixture : LeanModuleRole :=
  { moduleName := "MashedSpecAndProof"
    containsSpecEncodings := true
    containsProofsOfThoseEncodings := true
    markedAsSpecEncoding := true
    markedAsProof := true }

def mashedIsNonconformingThisRepo : Prop :=
  conformingThisRepo mashedFixture = false

/-- Clause 4.5 of specification 0008. A mash of spec encoding and proof is False. -/
def mashSpecAndProof : Prop :=
  ArtifactKind.leanSpecEncoding = ArtifactKind.leanProof

def mashSpecAndProofIsFalse : Prop :=
  mashSpecAndProof → False

def mashConformingFargoClaimed : Prop :=
  conformingFargoClaimed = true

def mashConformingFargoClaimedIsFalse : Prop :=
  mashConformingFargoClaimed → False

def mashProductsClaimedReady : Prop :=
  productsClaimedReadyForUse = true

def mashProductsClaimedReadyIsFalse : Prop :=
  mashProductsClaimedReady → False

def mashProductsNeverStarted : Prop :=
  productsClaimedNeverStarted = true

def mashProductsNeverStartedIsFalse : Prop :=
  mashProductsNeverStarted → False

def thisRepoSeparates : Prop :=
  ArtifactKind.leanSpecEncoding ≠ ArtifactKind.leanProof ∧
    ArtifactKind.humanMarkdownContract ≠ ArtifactKind.leanSpecEncoding ∧
    ArtifactKind.humanMarkdownContract ≠ ArtifactKind.leanProof ∧
    liveContainsSpecEncodings = true ∧
    liveContainsProofsOfThoseEncodings = false ∧
    markedAsSpecEncoding = true ∧
    markedAsProof = false

/-- Residual 6.1. Elevation of Gates A through F is not claimed implemented. -/
def gatesAThroughFClaimedImplementedInFargoFork : Bool := false

def opcodeNamesInvented : Bool := false

def unixFileLockOnBuilderWaitPathInScope : Bool := false

/--
  Clause 5. Required conformance holds if and only if the locked
  requirements plus identity, the encoding and proof split, the unclaimed
  conforming product, frozen letters, and the host lock all hold.
-/
def requiredConformance : Prop :=
  clause41IdentityLicenseClaim ∧
    clause42PubtimeCooldownPolicy ∧
    clause43FargoLlvm ∧
    gateA ∧
    gateB ∧
    gateC ∧
    clause47GateDLayoutCompat ∧
    clause48GateEVtableCompat ∧
    clause49GateFCleanEmit ∧
    clause410AbiCompat ∧
    clause411BorrowOrOwned ∧
    clause412GateAOnlyIsNotSafe ∧
    clause413CorrespondenceBeforeIsomorphism ∧
    clause414NamedGateCite ∧
    clause415HostLock ∧
    clause416SlixConsumesFargoSurfaces ∧
    frozenLettersAThroughF ∧
    specIdentity ∧
    thisRepoSeparates ∧
    conformingFargoClaimed = false ∧
    hostAgnostic

def requiredConformanceHolds : Bool :=
  clause41Holds &&
    clause42Holds &&
    clause43Holds &&
    gateAHolds &&
    gateBHolds &&
    gateCHolds &&
    clause47Holds &&
    clause48Holds &&
    clause49Holds &&
    clause410Holds &&
    clause411Holds &&
    clause412Holds &&
    clause413Holds &&
    clause414Holds &&
    clause415Holds &&
    clause416Holds &&
    frozenLettersHolds &&
    fargoSpecNumber == 19 &&
    specNumber == 19 &&
    specFileName == "0019_Fargo.md" &&
    !conformingFargoClaimed &&
    !namesBuilderHost &&
    !namesLaptop &&
    !hidesSplit specEncodingFixture &&
    hidesSplit mashedFixture &&
    conformingThisRepo mashedFixture == false &&
    markdownIsNotTheApp &&
    !productsClaimedNeverStarted &&
    frozenLettersMustNotBeReassigned &&
    !abiCompatIsSixthGateLetter &&
    !gateLettersReassigned &&
    !gatesAThroughFClaimedImplementedInFargoFork &&
    !opcodeNamesInvented &&
    !unixFileLockOnBuilderWaitPathInScope &&
    !stealsNumbers0005Through0018 &&
    !assigns0019ToCarbonado &&
    !carbonadoAssignedNumber &&
    systemsLeanKeepsGateLetterMeanings &&
    !thisDocumentReassignsGateLetters

end FargoSpec
