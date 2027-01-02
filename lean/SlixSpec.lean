/-
  SPEC ENCODINGS for numbered specification 0021 Slix.

  This module states what must be true. It is not a proof module.
  Proofs of these propositions live in Proofs_0021.lean.
  Numbered markdown at the repository root is the contract humans read.
  That markdown is not a substitute for these encodings.
  Lean proofs are not the specification.

  Lessons (not a copy of the papers):
  Formal Vibefication:
    https://proofofkeags.com/research/2026-05-12-formal-vibefication.html
  Taking Don't Trust. Verify. Seriously:
    https://proofofkeags.com/research/2026-07-20-taking-dont-trust-verify-seriously.html

  A conforming Slix is not claimed. Systems Lean is the type theory.
  Anunnaki Encoding supplies frequency ranked text and metadata
  bitstreams. Draconian Spatial Encoding is cited by file name for
  Clauses 4.1 through 4.5. Surmount App is the standalone OS bootstrap
  target. That bootstrap is not claimed. This module names no builder
  host and no laptop. lix.systems is named prior art. Lix is a
  Form 1 pin at ref/lix.

  Comments in this module use the CATE leftover unstack floor. They do
  not claim every comment is a complete American English thought.
-/

namespace SlixSpec

/-- This module is a spec encoding, not a proof. -/
def liveContainsSpecEncodings : Bool := true

def liveContainsProofsOfThoseEncodings : Bool := false

def markedAsSpecEncoding : Bool := true

def markedAsProof : Bool := false

/-- Identity of numbered specification 0021. Same shape as sudaxSpecNumber. -/
def slixSpecNumber : Nat := 21

def specNumber : Nat := 21

def specFileName : String := "0021_Slix.md"

def productName : String := "Slix"

def specVersion : String := "0.2.0"

def specVersionDate : String := "20261230"

def specEncodingModuleName : String := "SlixSpec"

def proofModuleName : String := "Proofs_0021"

def siblingEncodingFileName : String := "0021_Slix.lean"

def testsModuleName : String := "SlixTests"

def testsExecutableName : String := "slix_tests"

def humanMarkdownIsTheHumanContract : Bool := true

def humanMarkdownSubstitutesForLeanSpecEncoding : Bool := false

def leanProofIsTheSpec : Bool := false

/-- Clause 1. A conforming Slix is not claimed. -/
def conformingSlixClaimed : Bool := false

def repositoryShipsSlix : Bool := false

def repositoryShipsNixAsSlix : Bool := false

def repositoryShipsLix : Bool := false

def productsClaimedReadyForUse : Bool := false

def productsClaimedNeverStarted : Bool := false

def earlierShippedVersionClaimed : Bool := false

/-- Clause 1 and Clause 4.6. This document names no builder host and no laptop. -/
def namesBuilderHost : Bool := false

def namesLaptop : Bool := false

def hostAgnostic : Prop :=
  namesBuilderHost = false ∧ namesLaptop = false

/-- Clause 1. This document does not claim those other conforming products. -/
def conformingAnunnakiEncoderClaimed : Bool := false

def conformingSurmountAppClaimed : Bool := false

def conformingDraconianEncoderClaimed : Bool := false

def assigns0021ToFargo : Bool := false

def assigns0021ToCarbonado : Bool := false

def carbonadoAssignedNumber : Bool := false

def cateSpecNumber : Nat := 5

def cateIsThisSpecification : Bool := false

def stealsNumbers0005Through0018 : Bool := false

/-- Clause 4.1. Systems Lean is the type theory for Slix. -/
def systemsLeanSpecNumber : Nat := 2

def systemsLeanSpecFileName : String := "0002_Systems_Lean.md"

def systemsLeanIsTypeTheory : Bool := true

def usesDependentTypesOfSystemsLean : Bool := true

def restates0002MultiplicityMust : Bool := false

/-- Clause 4.1. Rust using existing Lix is the first track. That track is not a conforming Slix. -/
def rustLixFirstTrack : Bool := true

def rustTrackClaimsConformingSlix : Bool := false

def systemsLeanElevationClaimedComplete : Bool := false

def differentialConformanceAgainstPinnedLix : Bool := true

/--
  Clause 4.1. Slix is an implementation of existing Lix in Systems Lean.
  A conforming Slix is not claimed.
-/
def clause41SystemsLeanTypeTheory : Prop :=
  systemsLeanSpecNumber = 2 ∧
    systemsLeanSpecFileName = "0002_Systems_Lean.md" ∧
    systemsLeanIsTypeTheory = true ∧
    usesDependentTypesOfSystemsLean = true ∧
    restates0002MultiplicityMust = false ∧
    repositoryShipsSlix = false ∧
    repositoryShipsNixAsSlix = false ∧
    repositoryShipsLix = false ∧
    conformingSlixClaimed = false ∧
    rustLixFirstTrack = true ∧
    rustTrackClaimsConformingSlix = false ∧
    systemsLeanElevationClaimedComplete = false ∧
    differentialConformanceAgainstPinnedLix = true

def clause41Holds : Bool :=
  systemsLeanSpecNumber == 2 &&
    systemsLeanSpecFileName == "0002_Systems_Lean.md" &&
    systemsLeanIsTypeTheory &&
    usesDependentTypesOfSystemsLean &&
    !restates0002MultiplicityMust &&
    !repositoryShipsSlix &&
    !repositoryShipsNixAsSlix &&
    !repositoryShipsLix &&
    !conformingSlixClaimed &&
    rustLixFirstTrack &&
    !rustTrackClaimsConformingSlix &&
    !systemsLeanElevationClaimedComplete &&
    differentialConformanceAgainstPinnedLix

/-- Clause 4.2. Anunnaki Encoding of frequency ranked text and metadata bitstreams. -/
def anunnakiSpecNumber : Nat := 14

def anunnakiSpecFileName : String := "0014_Anunnaki_Encoding.md"

def anunnakiIsFrequencyRankedTextAndMetadataBitstreams : Bool := true

def restates0014PayloadPageSizes : Bool := false

def clause42AnunnakiLanguageEncoding : Prop :=
  anunnakiSpecNumber = 14 ∧
    anunnakiSpecFileName = "0014_Anunnaki_Encoding.md" ∧
    anunnakiIsFrequencyRankedTextAndMetadataBitstreams = true ∧
    restates0014PayloadPageSizes = false ∧
    conformingAnunnakiEncoderClaimed = false

def clause42Holds : Bool :=
  anunnakiSpecNumber == 14 &&
    anunnakiSpecFileName == "0014_Anunnaki_Encoding.md" &&
    anunnakiIsFrequencyRankedTextAndMetadataBitstreams &&
    !restates0014PayloadPageSizes &&
    !conformingAnunnakiEncoderClaimed

/--
  Clause 4.3. Cite 0022_Draconian_Spatial_Encoding.md Clauses 4.1 through 4.5
  by name. Do not invent MUST sentences that specification owns.
-/
def draconianSpecNumber : Nat := 22

def draconianSpecFileName : String := "0022_Draconian_Spatial_Encoding.md"

def draconianClause41OneDimensionalIntervals : Bool := true

def draconianClause42TwoDimensionalNestedSquares : Bool := true

def draconianClause43ThreeDimensionalOctreeVolumes : Bool := true

def draconianClause44FourDimensionalSpacetimeAndVersionedHierarchies : Bool := true

def draconianClause45SlixStoreAndDerivationLayouts : Bool := true

def invents0022MustSentences : Bool := false

def clause43DraconianSpatialEncoding : Prop :=
  draconianSpecNumber = 22 ∧
    draconianSpecFileName = "0022_Draconian_Spatial_Encoding.md" ∧
    draconianClause41OneDimensionalIntervals = true ∧
    draconianClause42TwoDimensionalNestedSquares = true ∧
    draconianClause43ThreeDimensionalOctreeVolumes = true ∧
    draconianClause44FourDimensionalSpacetimeAndVersionedHierarchies = true ∧
    draconianClause45SlixStoreAndDerivationLayouts = true ∧
    invents0022MustSentences = false ∧
    conformingDraconianEncoderClaimed = false

def clause43Holds : Bool :=
  draconianSpecNumber == 22 &&
    draconianSpecFileName == "0022_Draconian_Spatial_Encoding.md" &&
    draconianClause41OneDimensionalIntervals &&
    draconianClause42TwoDimensionalNestedSquares &&
    draconianClause43ThreeDimensionalOctreeVolumes &&
    draconianClause44FourDimensionalSpacetimeAndVersionedHierarchies &&
    draconianClause45SlixStoreAndDerivationLayouts &&
    !invents0022MustSentences &&
    !conformingDraconianEncoderClaimed

/--
  Clause 4.4. Surmount App is the standalone OS bootstrap target.
  That bootstrap is not claimed.
-/
def surmountAppSpecNumber : Nat := 18

def surmountAppSpecFileName : String := "0018_Surmount_App.md"

def surmountAppIsStandaloneOsBootstrapTarget : Bool := true

def standaloneOsBootstrapClaimed : Bool := false

def restates0018GpuiMust : Bool := false

def clause44SurmountAppBootstrap : Prop :=
  surmountAppSpecNumber = 18 ∧
    surmountAppSpecFileName = "0018_Surmount_App.md" ∧
    surmountAppIsStandaloneOsBootstrapTarget = true ∧
    standaloneOsBootstrapClaimed = false ∧
    restates0018GpuiMust = false ∧
    conformingSurmountAppClaimed = false

def clause44Holds : Bool :=
  surmountAppSpecNumber == 18 &&
    surmountAppSpecFileName == "0018_Surmount_App.md" &&
    surmountAppIsStandaloneOsBootstrapTarget &&
    !standaloneOsBootstrapClaimed &&
    !restates0018GpuiMust &&
    !conformingSurmountAppClaimed

/-- Clause 4.5. Unlicense via specification 0009. Mash of encodings and proofs does not conform. -/
def appLicense : String := "Unlicense"

def pdossSpecNumber : Nat := 9

def pdossSpecFileName : String := "0009_PDOSS.md"

def unlicenseViaSpec0009 : Bool := true

def duplicatesUnlicenseText : Bool := false

def mashEncodingsAndProofsConforms : Bool := false

/-- Clause 4.6. Host lock. -/
def clause46HostLock : Prop :=
  namesBuilderHost = false ∧ namesLaptop = false

def clause46Holds : Bool :=
  !namesBuilderHost && !namesLaptop

/-- Residual. lix.systems is named prior art. Lix is a Form 1 pin at ref/lix. -/
def lixSystemsPinned : Bool := true

def lixSystemsNamedPriorArtInResidual : Bool := true

def lixSystemsIsForm1PinUnderRef : Bool := true

/-- Clause 4.7. BLAKE3 content addressing with a class and version domain. -/
def blake3ContentAddressing : Bool := true

def domainSeparatesObjectClasses : Bool := true

def domainIncludesEncodingVersion : Bool := true

def acceptsCrossClassDigest : Bool := false

def acceptsWrongVersionDigest : Bool := false

def publishesFurtherBlake3DomainLayout : Bool := false

def clause47Blake3DomainSeparation : Prop :=
  blake3ContentAddressing = true ∧
    domainSeparatesObjectClasses = true ∧
    domainIncludesEncodingVersion = true ∧
    acceptsCrossClassDigest = false

def clause47Holds : Bool :=
  blake3ContentAddressing &&
    domainSeparatesObjectClasses &&
    domainIncludesEncodingVersion &&
    !acceptsCrossClassDigest &&
    !acceptsWrongVersionDigest &&
    !publishesFurtherBlake3DomainLayout

/-- Clause 4.8. Verify a Bao stream or range against a trusted root before accept. -/
def baoVerifiesBeforeAccept : Bool := true

def rejectsTruncatedBaoBytes : Bool := true

def rejectsAlteredBaoBytes : Bool := true

def rejectsMismatchedBaoRoot : Bool := true

def baoRejectsTruncatedAlteredOrMismatchedRoot : Bool :=
  rejectsTruncatedBaoBytes && rejectsAlteredBaoBytes && rejectsMismatchedBaoRoot

def clause48BaoVerifiedReads : Prop :=
  baoVerifiesBeforeAccept = true ∧
    baoRejectsTruncatedAlteredOrMismatchedRoot = true

def clause48Holds : Bool :=
  baoVerifiesBeforeAccept && baoRejectsTruncatedAlteredOrMismatchedRoot

/-- Clause 4.9. Keyed Bao chunks are 4096 bytes. The chunk key is the Carbonado pin key. -/
def keyedBaoChunkBytes : Nat := 4096

def emptyObjectHasDefinedRootAndNoPayloadChunk : Bool := true

def finalChunkShorterOnlyWhenLengthNotMultiple : Bool := true

def rejectsMisalignedChunkBoundary : Bool := true

def chunkKeyIsCarbonadoKeyedBaoKey : Bool := true

def publishesSecondBaoKeySchedule : Bool := false

def partialReadVerifiesRangeAgainstTrustedRoot : Bool := true

def clause49KeyedBaoTreeChunks : Prop :=
  keyedBaoChunkBytes = 4096 ∧
    emptyObjectHasDefinedRootAndNoPayloadChunk = true ∧
    finalChunkShorterOnlyWhenLengthNotMultiple = true ∧
    rejectsMisalignedChunkBoundary = true

def clause49Holds : Bool :=
  keyedBaoChunkBytes == 4096 &&
    emptyObjectHasDefinedRootAndNoPayloadChunk &&
    finalChunkShorterOnlyWhenLengthNotMultiple &&
    rejectsMisalignedChunkBoundary &&
    chunkKeyIsCarbonadoKeyedBaoKey &&
    !publishesSecondBaoKeySchedule &&
    partialReadVerifiesRangeAgainstTrustedRoot

/-- Clause 4.10. Carbonado v2 encrypts then authenticates. No CNP bytes and no STARPOPs lock. -/
def carbonadoV2EncryptThenMac : Bool := true

def verifyAuthenticationBeforeDecrypt : Bool := true

def carbonadoPriorArtCommit : String := "9426e79f5dc4d0017d2d2da45644fcb7e713ac18"

def reedSolomonDataShards : Nat := 4

def reedSolomonParityShards : Nat := 4

def publishesCarbonadoShardLayout : Bool := false

def retainsReferencedGenerations : Bool := true

def garbageCollectionDeletesReferencedGeneration : Bool := false

def starpopsProtocolLocked : Bool := false

def inventsCnpProtocolBytes : Bool := false

def clause410CarbonadoV2 : Prop :=
  carbonadoV2EncryptThenMac = true ∧
    verifyAuthenticationBeforeDecrypt = true ∧
    carbonadoPriorArtCommit = "9426e79f5dc4d0017d2d2da45644fcb7e713ac18" ∧
    reedSolomonDataShards = 4 ∧
    reedSolomonParityShards = 4 ∧
    publishesCarbonadoShardLayout = false ∧
    retainsReferencedGenerations = true ∧
    starpopsProtocolLocked = false ∧
    inventsCnpProtocolBytes = false

def clause410Holds : Bool :=
  carbonadoV2EncryptThenMac &&
    verifyAuthenticationBeforeDecrypt &&
    carbonadoPriorArtCommit == "9426e79f5dc4d0017d2d2da45644fcb7e713ac18" &&
    reedSolomonDataShards == 4 &&
    reedSolomonParityShards == 4 &&
    !publishesCarbonadoShardLayout &&
    retainsReferencedGenerations &&
    !garbageCollectionDeletesReferencedGeneration &&
    !starpopsProtocolLocked &&
    !inventsCnpProtocolBytes &&
    !carbonadoAssignedNumber &&
    !assigns0021ToCarbonado

/-- Clause 4.11. Keep the Nix path name and SHA256 hash. A Nix signature is not a BLAKE3 proof. -/
def preservesNixPathNameAndSha256 : Bool := true

def recordsBlake3IdentityOfImportedBytes : Bool := true

def exportReproducesOriginalPathNameAndSha256 : Bool := true

def nixSignatureCountsAsBlake3Proof : Bool := false

def nixSignatureIsNotBlake3Proof : Bool := true

def clause411Sha256NixInterop : Prop :=
  preservesNixPathNameAndSha256 = true ∧
    recordsBlake3IdentityOfImportedBytes = true ∧
    exportReproducesOriginalPathNameAndSha256 = true ∧
    nixSignatureCountsAsBlake3Proof = false

def clause411Holds : Bool :=
  preservesNixPathNameAndSha256 &&
    recordsBlake3IdentityOfImportedBytes &&
    exportReproducesOriginalPathNameAndSha256 &&
    !nixSignatureCountsAsBlake3Proof &&
    nixSignatureIsNotBlake3Proof

/-- Clause 4.12. Verified source and history. git bolt fork notes were not found. -/
def verifiedSourceHistoryLayer : Bool := true

def earlierNameFitMeansVerifiedSourceHistoryLayer : Bool := true

def rejectsRevisionMismatch : Bool := true

def rejectsCommitVerificationMismatch : Bool := true

def rejectsContentHashMismatch : Bool := true

def gitBoltForkNotesFound : Bool := false

def inventsGitBoltForkBehavior : Bool := false

def mapsIntoStoreObjectOnlyAfterVerification : Bool := true

def gitBoltVersionLabelIsBehaviorLock : Bool := false

def clause412VerifiedSourceHistory : Prop :=
  verifiedSourceHistoryLayer = true ∧
    earlierNameFitMeansVerifiedSourceHistoryLayer = true ∧
    rejectsRevisionMismatch = true ∧
    rejectsCommitVerificationMismatch = true ∧
    rejectsContentHashMismatch = true ∧
    gitBoltForkNotesFound = false ∧
    inventsGitBoltForkBehavior = false

def clause412Holds : Bool :=
  verifiedSourceHistoryLayer &&
    earlierNameFitMeansVerifiedSourceHistoryLayer &&
    rejectsRevisionMismatch &&
    rejectsCommitVerificationMismatch &&
    rejectsContentHashMismatch &&
    !gitBoltForkNotesFound &&
    !inventsGitBoltForkBehavior &&
    mapsIntoStoreObjectOnlyAfterVerification &&
    !gitBoltVersionLabelIsBehaviorLock

/-- Clause 4.13. Lix 2.96.0 compatibility matrix at the peeled commit in Clause 3. -/
def lixCompatibilityMatrixPresent : Bool := true

def lixPeeledCommit : String := "f67b34faf17756bac7b30d7946f70d9bea92ae2d"

def lixCompatibilityTag : String := "2.96.0"

def matrixCoversNixLanguage : Bool := true

def matrixCoversBuiltins : Bool := true

def matrixCoversDerivations : Bool := true

def matrixCoversFlakeFilesAndLockFiles : Bool := true

def matrixCoversCommandLineInterface : Bool := true

def matrixCoversDaemonProtocol : Bool := true

def matrixCoversStore : Bool := true

def matrixCoversBinaryCaches : Bool := true

def unversionedSlixExtensionConforms : Bool := false

def unlabeledCompatibilityGapConforms : Bool := false

def sameInputRunsThroughSlixAndPinnedLix : Bool := true

def recordsMatchOrVersionedExtensionOrLabeledGap : Bool := true

def clause413LixCompatibilityMatrix : Prop :=
  lixCompatibilityMatrixPresent = true ∧
    lixPeeledCommit = "f67b34faf17756bac7b30d7946f70d9bea92ae2d" ∧
    lixCompatibilityTag = "2.96.0" ∧
    matrixCoversNixLanguage = true ∧
    matrixCoversBuiltins = true ∧
    matrixCoversDerivations = true ∧
    matrixCoversFlakeFilesAndLockFiles = true ∧
    matrixCoversCommandLineInterface = true ∧
    matrixCoversDaemonProtocol = true ∧
    matrixCoversStore = true ∧
    matrixCoversBinaryCaches = true ∧
    unversionedSlixExtensionConforms = false ∧
    unlabeledCompatibilityGapConforms = false

def clause413Holds : Bool :=
  lixCompatibilityMatrixPresent &&
    lixPeeledCommit == "f67b34faf17756bac7b30d7946f70d9bea92ae2d" &&
    lixCompatibilityTag == "2.96.0" &&
    matrixCoversNixLanguage &&
    matrixCoversBuiltins &&
    matrixCoversDerivations &&
    matrixCoversFlakeFilesAndLockFiles &&
    matrixCoversCommandLineInterface &&
    matrixCoversDaemonProtocol &&
    matrixCoversStore &&
    matrixCoversBinaryCaches &&
    !unversionedSlixExtensionConforms &&
    !unlabeledCompatibilityGapConforms &&
    sameInputRunsThroughSlixAndPinnedLix &&
    recordsMatchOrVersionedExtensionOrLabeledGap

/-- Clause 4.14. Determinate Nix is not adopted for this version. -/
def determinateNixAdopted : Bool := false

def inventsDeterminateNixFeatureInventory : Bool := false

def onboardingAndMultiOsSupportAreConformanceRequirements : Bool := false

def clause414DeterminateNixNotAdopted : Prop :=
  determinateNixAdopted = false ∧
    inventsDeterminateNixFeatureInventory = false

def clause414Holds : Bool :=
  !determinateNixAdopted &&
    !inventsDeterminateNixFeatureInventory &&
    !onboardingAndMultiOsSupportAreConformanceRequirements

/-- Clause 4.15. Cite Fargo. Do not restate gate letters. A conforming Fargo is not claimed. -/
def fargoSpecFileName : String := "0019_Fargo.md"

def citesFargoForRegistryCooldownAndCrateElevation : Bool := true

def refusesDependencyInsideCooldown : Bool := true

def vendoredRustCrateConsumableWhenFargoAllows : Bool := true

def fargoLlvmElevatedCrateConsumableWhenFargoAllows : Bool := true

def restatesFargoGateLetters : Bool := false

def conformingFargoClaimed : Bool := false

def clause415FargoCite : Prop :=
  fargoSpecFileName = "0019_Fargo.md" ∧
    citesFargoForRegistryCooldownAndCrateElevation = true ∧
    refusesDependencyInsideCooldown = true ∧
    vendoredRustCrateConsumableWhenFargoAllows = true ∧
    fargoLlvmElevatedCrateConsumableWhenFargoAllows = true ∧
    restatesFargoGateLetters = false ∧
    conformingFargoClaimed = false

def clause415Holds : Bool :=
  fargoSpecFileName == "0019_Fargo.md" &&
    citesFargoForRegistryCooldownAndCrateElevation &&
    refusesDependencyInsideCooldown &&
    vendoredRustCrateConsumableWhenFargoAllows &&
    fargoLlvmElevatedCrateConsumableWhenFargoAllows &&
    !restatesFargoGateLetters &&
    !conformingFargoClaimed

/-- Clause 4.16. This spec owns logical store objects. Spatial MUST sentences stay in 0022. -/
def ownsLogicalStoreObjectsAndDerivationRecords : Bool := true

def cites0022Clause45ForSpatialPlacement : Bool := true

def restates0022IntervalSquareOctreeSpacetimeMust : Bool := false

def rejectsInvalidHashVersionOrRecordField : Bool := true

def clause416LogicalStoreOwnership : Prop :=
  ownsLogicalStoreObjectsAndDerivationRecords = true ∧
    cites0022Clause45ForSpatialPlacement = true ∧
    restates0022IntervalSquareOctreeSpacetimeMust = false ∧
    rejectsInvalidHashVersionOrRecordField = true

def clause416Holds : Bool :=
  ownsLogicalStoreObjectsAndDerivationRecords &&
    cites0022Clause45ForSpatialPlacement &&
    !restates0022IntervalSquareOctreeSpacetimeMust &&
    rejectsInvalidHashVersionOrRecordField

/-- Clause 4.17. SurmountOS is the canonical name. The server image is specified first. -/
def surmountOsIsCanonicalName : Bool := true

def serverImageSpecifiedFirst : Bool := true

def desktopImageFollowsServer : Bool := true

def desktopImageBootsSurmountApp : Bool := true

def desktopUsesSameVerifiedGenerationsAndRollback : Bool := true

def noSeparateUserPackageManager : Bool := true

def packageModelIsOneStore : Bool := true

def nixStorePathsRemainSha256Addressable : Bool := true

def newSlixObjectsUseBlake3 : Bool := true

def garudaIsPackageModel : Bool := false

def archIsPackageModel : Bool := false

def garudaIsTheImage : Bool := false

def archIsTheImage : Bool := false

def loaderVerifiesSelectedGenerationBeforeRun : Bool := true

def generationActivationIsAtomic : Bool := true

def signaturesAndContentVerifiedBeforeActivation : Bool := true

def retainsLastVerifiedGeneration : Bool := true

def persistentDataPreservedAcrossActivation : Bool := true

def failedBootOrHealthCheckRollsBack : Bool := true

def interruptedUpdateReplacesVerifiedGenerationWithPartial : Bool := false

def embeddedBashBanned : Bool := true

def embeddedPythonBanned : Bool := true

def checkRejectsEmbeddedBashOrPython : Bool := true

def operatorCommandsSpecified : Bool := true

def operatorCommandsClaimedShipped : Bool := false

def conformingSurmountOsImageClaimed : Bool := false

def virtualMachineBootClaimed : Bool := false

def clause417SurmountOsServerFirst : Prop :=
  surmountOsIsCanonicalName = true ∧
    serverImageSpecifiedFirst = true ∧
    desktopImageFollowsServer = true ∧
    desktopImageBootsSurmountApp = true ∧
    noSeparateUserPackageManager = true ∧
    garudaIsPackageModel = false ∧
    archIsPackageModel = false ∧
    loaderVerifiesSelectedGenerationBeforeRun = true ∧
    generationActivationIsAtomic = true ∧
    signaturesAndContentVerifiedBeforeActivation = true ∧
    retainsLastVerifiedGeneration = true ∧
    persistentDataPreservedAcrossActivation = true ∧
    failedBootOrHealthCheckRollsBack = true ∧
    interruptedUpdateReplacesVerifiedGenerationWithPartial = false ∧
    embeddedBashBanned = true ∧
    embeddedPythonBanned = true ∧
    checkRejectsEmbeddedBashOrPython = true ∧
    conformingSurmountOsImageClaimed = false

def clause417Holds : Bool :=
  surmountOsIsCanonicalName &&
    serverImageSpecifiedFirst &&
    desktopImageFollowsServer &&
    desktopImageBootsSurmountApp &&
    desktopUsesSameVerifiedGenerationsAndRollback &&
    noSeparateUserPackageManager &&
    packageModelIsOneStore &&
    nixStorePathsRemainSha256Addressable &&
    newSlixObjectsUseBlake3 &&
    !garudaIsPackageModel &&
    !archIsPackageModel &&
    !garudaIsTheImage &&
    !archIsTheImage &&
    loaderVerifiesSelectedGenerationBeforeRun &&
    generationActivationIsAtomic &&
    signaturesAndContentVerifiedBeforeActivation &&
    retainsLastVerifiedGeneration &&
    persistentDataPreservedAcrossActivation &&
    failedBootOrHealthCheckRollsBack &&
    !interruptedUpdateReplacesVerifiedGenerationWithPartial &&
    embeddedBashBanned &&
    embeddedPythonBanned &&
    checkRejectsEmbeddedBashOrPython &&
    operatorCommandsSpecified &&
    !operatorCommandsClaimedShipped &&
    !conformingSurmountOsImageClaimed &&
    !virtualMachineBootClaimed

/-- Clause 4.18. No measured baseline is recorded. No invented duration or byte count. -/
def benchmarkBaselineMeasured : Bool := false

def inventsBenchmarkNumbers : Bool := false

def inventsBenchmarkDuration : Bool := false

def inventsBenchmarkByteCount : Bool := false

def benchmarkComparisonsReproducibleWhenBaselineExists : Bool := true

def benchmarkComparisonsCoverEvaluationBuildingFetchingAndMemory : Bool := true

def clause418BenchmarksUnmeasured : Prop :=
  benchmarkBaselineMeasured = false ∧
    inventsBenchmarkNumbers = false ∧
    benchmarkComparisonsCoverEvaluationBuildingFetchingAndMemory = true

def clause418Holds : Bool :=
  !benchmarkBaselineMeasured &&
    !inventsBenchmarkNumbers &&
    !inventsBenchmarkDuration &&
    !inventsBenchmarkByteCount &&
    benchmarkComparisonsReproducibleWhenBaselineExists &&
    benchmarkComparisonsCoverEvaluationBuildingFetchingAndMemory

/-- Earlier names in the status section map to the names in this document. -/
def earlierNameFixMeansSlix : Bool := true

def earlierNameFixOsMeansSlix : Bool := true

def earlierNameSlixOsMeansSurmountOs : Bool := true

def namingTable : Prop :=
  earlierNameFixMeansSlix = true ∧
    earlierNameFixOsMeansSlix = true ∧
    earlierNameFitMeansVerifiedSourceHistoryLayer = true ∧
    earlierNameSlixOsMeansSurmountOs = true

def namingTableHolds : Bool :=
  earlierNameFixMeansSlix &&
    earlierNameFixOsMeansSlix &&
    earlierNameFitMeansVerifiedSourceHistoryLayer &&
    earlierNameSlixOsMeansSurmountOs

/-- Residual honesty for version 0.2.0. The catalog stays 76 rows. -/
def catalogRowCount : Nat := 76

def addsCatalogRow : Bool := false

def invents0014Opcodes : Bool := false

def radiclePinned : Bool := false

def heartwoodPinned : Bool := false

def residualHonesty020 : Prop :=
  catalogRowCount = 76 ∧
    addsCatalogRow = false ∧
    invents0014Opcodes = false ∧
    radiclePinned = false ∧
    heartwoodPinned = false

def residualHonesty020Holds : Bool :=
  catalogRowCount == 76 &&
    !addsCatalogRow &&
    !invents0014Opcodes &&
    !radiclePinned &&
    !heartwoodPinned

/-- Clause 4.5. Distinct module roles. Mash of encodings and proofs is False. -/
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
  { moduleName := "SlixSpec"
    containsSpecEncodings := true
    containsProofsOfThoseEncodings := false
    markedAsSpecEncoding := true
    markedAsProof := false }

def proofFixture : LeanModuleRole :=
  { moduleName := "Proofs_0021"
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

inductive ArtifactKind where
  | humanMarkdownContract
  | leanSpecEncoding
  | leanProof
  | productImplementation
  deriving DecidableEq, Repr, BEq

def markdownIsNotTheProduct : Bool :=
  !(ArtifactKind.humanMarkdownContract == ArtifactKind.productImplementation)

def mashSpecAndProof : Prop :=
  ArtifactKind.leanSpecEncoding = ArtifactKind.leanProof

def mashSpecAndProofIsFalse : Prop :=
  mashSpecAndProof → False

def mashConformingSlixClaimed : Prop :=
  conformingSlixClaimed = true

def mashConformingSlixClaimedIsFalse : Prop :=
  mashConformingSlixClaimed → False

def mashStandaloneOsBootstrapClaimed : Prop :=
  standaloneOsBootstrapClaimed = true

def mashStandaloneOsBootstrapClaimedIsFalse : Prop :=
  mashStandaloneOsBootstrapClaimed → False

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
    markedAsProof = false ∧
    mashEncodingsAndProofsConforms = false

def clause45UnlicenseAndFormalVibeficationSplit : Prop :=
  appLicense = "Unlicense" ∧
    pdossSpecNumber = 9 ∧
    pdossSpecFileName = "0009_PDOSS.md" ∧
    unlicenseViaSpec0009 = true ∧
    duplicatesUnlicenseText = false ∧
    mashEncodingsAndProofsConforms = false ∧
    thisRepoSeparates ∧
    mashedIsNonconformingThisRepo

def clause45Holds : Bool :=
  appLicense == "Unlicense" &&
    pdossSpecNumber == 9 &&
    pdossSpecFileName == "0009_PDOSS.md" &&
    unlicenseViaSpec0009 &&
    !duplicatesUnlicenseText &&
    !mashEncodingsAndProofsConforms &&
    !hidesSplit specEncodingFixture &&
    hidesSplit mashedFixture &&
    conformingThisRepo mashedFixture == false &&
    conformingThisRepo specEncodingFixture &&
    conformingThisRepo proofFixture &&
    markdownIsNotTheProduct

def specIdentity : Prop :=
  slixSpecNumber = 21 ∧
    specNumber = 21 ∧
    specFileName = "0021_Slix.md" ∧
    productName = "Slix" ∧
    specVersion = "0.2.0" ∧
    specVersionDate = "20261230"

/--
  Clause 5. Required conformance holds if and only if the six locked
  Clause 4 encodings plus identity, the encoding and proof split, the
  unclaimed conforming Slix, and the host lock all hold.
-/
def requiredConformance : Prop :=
  clause41SystemsLeanTypeTheory ∧
    clause42AnunnakiLanguageEncoding ∧
    clause43DraconianSpatialEncoding ∧
    clause44SurmountAppBootstrap ∧
    clause45UnlicenseAndFormalVibeficationSplit ∧
    clause46HostLock ∧
    specIdentity ∧
    thisRepoSeparates ∧
    conformingSlixClaimed = false ∧
    standaloneOsBootstrapClaimed = false ∧
    lixSystemsPinned = true ∧
    lixSystemsIsForm1PinUnderRef = true ∧
    lixSystemsNamedPriorArtInResidual = true ∧
    hostAgnostic

def requiredConformanceHolds : Bool :=
  clause41Holds &&
    clause42Holds &&
    clause43Holds &&
    clause44Holds &&
    clause45Holds &&
    clause46Holds &&
    slixSpecNumber == 21 &&
    specNumber == 21 &&
    specFileName == "0021_Slix.md" &&
    !conformingSlixClaimed &&
    !namesBuilderHost &&
    !namesLaptop &&
    !standaloneOsBootstrapClaimed &&
    lixSystemsPinned &&
    lixSystemsIsForm1PinUnderRef &&
    lixSystemsNamedPriorArtInResidual &&
    unlicenseViaSpec0009 &&
    !mashEncodingsAndProofsConforms &&
    systemsLeanIsTypeTheory &&
    anunnakiIsFrequencyRankedTextAndMetadataBitstreams &&
    draconianClause41OneDimensionalIntervals &&
    draconianClause42TwoDimensionalNestedSquares &&
    draconianClause43ThreeDimensionalOctreeVolumes &&
    draconianClause44FourDimensionalSpacetimeAndVersionedHierarchies &&
    draconianClause45SlixStoreAndDerivationLayouts &&
    surmountAppIsStandaloneOsBootstrapTarget &&
    !hidesSplit specEncodingFixture &&
    hidesSplit mashedFixture &&
    conformingThisRepo mashedFixture == false &&
    markdownIsNotTheProduct &&
    !productsClaimedNeverStarted &&
    rustLixFirstTrack &&
    !rustTrackClaimsConformingSlix &&
    !systemsLeanElevationClaimedComplete &&
    differentialConformanceAgainstPinnedLix &&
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
    clause417Holds &&
    clause418Holds &&
    namingTableHolds &&
    residualHonesty020Holds

end SlixSpec
