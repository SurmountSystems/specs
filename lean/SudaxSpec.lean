/-
  SPEC ENCODINGS for numbered specification 0020 SUDAX.

  This module states what must be true. It is not a proof module.
  Proofs of these propositions live in Proofs_0020.lean.
  Numbered markdown at the repository root is the contract humans read.
  That markdown is not a substitute for these encodings.
  Lean proofs are not the specification.

  Lessons (not a copy of the papers):
  Formal Vibefication:
    https://proofofkeags.com/research/2026-05-12-formal-vibefication.html
  Taking Don't Trust. Verify. Seriously:
    https://proofofkeags.com/research/2026-07-20-taking-dont-trust-verify-seriously.html

  A conforming SUDAX is not claimed. TOON is the first serialization
  for prompt envelopes. This module does not restate the session bus
  socket wire. This module does not copy a bitstream MUST sentence
  from specification 0014. This module names no builder host and no
  laptop.

  Comments in this module use the CATE leftover unstack floor. They do
  not claim every comment is a complete American English thought.
-/

namespace SudaxSpec

/-- This module is a spec encoding, not a proof. -/
def liveContainsSpecEncodings : Bool := true

def liveContainsProofsOfThoseEncodings : Bool := false

def markedAsSpecEncoding : Bool := true

def markedAsProof : Bool := false

/-- Identity of numbered specification 0020. Same shape as surmountAppSpecNumber. -/
def sudaxSpecNumber : Nat := 20

def specNumber : Nat := 20

def specFileName : String := "0020_SUDAX.md"

def productName : String := "SUDAX"

def productExpansion : String :=
  "Sapient User Developer Agentic Experience"

def specVersion : String := "0.1.0"

def specVersionDate : String := "20261228"

def specEncodingModuleName : String := "SudaxSpec"

def proofModuleName : String := "Proofs_0020"

def siblingEncodingFileName : String := "0020_SUDAX.lean"

def testsModuleName : String := "SudaxTests"

def testsExecutableName : String := "sudax_tests"

def humanMarkdownIsTheHumanContract : Bool := true

def humanMarkdownSubstitutesForLeanSpecEncoding : Bool := false

def leanProofIsTheSpec : Bool := false

/-- Clause 1. A conforming SUDAX is not claimed. -/
def conformingSudaxClaimed : Bool := false

def repositoryShipsSudax : Bool := false

def productsClaimedReadyForUse : Bool := false

def productsClaimedNeverStarted : Bool := false

def earlierShippedVersionClaimed : Bool := false

/-- Clause 1 and Clause 4.9. This document names no builder host and no laptop. -/
def namesBuilderHost : Bool := false

def namesLaptop : Bool := false

def hostAgnostic : Prop :=
  namesBuilderHost = false ∧ namesLaptop = false

/-- Clause 1. This document does not claim those other conforming products. -/
def sessionBusProgramClaimed : Bool := false

def hierarchicalSubagentProgramClaimed : Bool := false

def assigns0020ToFargo : Bool := false

def assigns0020ToCarbonado : Bool := false

def carbonadoAssignedNumber : Bool := false

def cateSpecNumber : Nat := 5

def cateIsThisSpecification : Bool := false

/-- Clause 4.2. Rust as the first implementation language. Kept compact. -/
def implementationLanguage : String := "Rust"

def rustIsFirstImplementationLanguage : Bool := true

def compactRustFirst : Bool := true

def secondImplementationLanguageRequired : Bool := false

def compactRustImplementationShipped : Bool := false

def appLicense : String := "Unlicense"

def pdossSpecNumber : Nat := 9

def pdossSpecFileName : String := "0009_PDOSS.md"

def creates0009UnlicenseMd : Bool := false

/--
  Clause 4.3. TOON as the first serialization for prompt envelopes.
  Not the session socket MUST. TOON is a Form 1 pin at ref/toon.
  Postcard is a Form 1 pin at ref/postcard.
-/
def toonFirstEnvelope : Bool := true

def toonIsSessionSocketWire : Bool := false

def toonIsSessionSocketMust : Bool := false

def pinsToonUnderRef : Bool := true

def pinsPostcardUnderRef : Bool := true

/-- Clause 4.4. Cite 0015. Do not restate socket fields. -/
def citesSessionBus0015 : Bool := true

def sessionBusSpecNumber : Nat := 15

def sessionBusSpecFileName : String := "0015_Session_Bus.md"

def restates0015SocketFields : Bool := false

def restates0015SocketPath : Bool := false

def restates0015SocketMode : Bool := false

def restates0015PeerChecks : Bool := false

def restates0015SocketWire : Bool := false

def copies0015SocketMustOrShall : Bool := false

/--
  Clause 4.5. MCP is a named boundary. Ownership is residual of
  specification 0015. This specification does not own MCP.
  MCP is a Form 1 pin at ref/mcp.
-/
def mcpNamed : Bool := true

def mcpOwnedByThisSpecification : Bool := false

def mcpNamedBoundaryOwnedBy0015Residual : Bool := true

def pinsMcpUnderRef : Bool := true

/-- Clause 4.6. Cite 0014. Do not copy bitstream MUST sentences. -/
def citesAnunnaki0014 : Bool := true

def anunnakiSpecNumber : Nat := 14

def anunnakiSpecFileName : String := "0014_Anunnaki_Encoding.md"

def restates0014BitstreamMust : Bool := false

def copies0014BitstreamMustOrShall : Bool := false

def conformingAnunnakiEncoderClaimed : Bool := false

def promptEnvelopeReplacesBitstream : Bool := false

/-- Clause 4.7. Deterministic replay and evaluations. -/
def deterministicReplayRequired : Bool := true

def evalsRequired : Bool := true

def liveModelCallWithoutEnvelopeIsReplay : Bool := false

def evaluationsShippedInThisRepository : Bool := false

/-- Clause 4.8. Catfooding: operators using the product to improve the product. -/
def catfoodingRequired : Bool := true

def catfoodingMeansOperatorsUseProductToImproveProduct : Bool := true

/-- Clause 4.1. One contract, not three products. -/
def unifiesUserDeveloperAgenticExperience : Bool := true

def experienceImprovesItself : Bool := true

def splitsThreeExperiencesIntoSeparateNumbers : Bool := false

/-- Clause 4.10. Distinct module roles. Mash of encodings and proofs is False. -/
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
  { moduleName := "SudaxSpec"
    containsSpecEncodings := true
    containsProofsOfThoseEncodings := false
    markedAsSpecEncoding := true
    markedAsProof := false }

def proofFixture : LeanModuleRole :=
  { moduleName := "Proofs_0020"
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

def mashConformingSudaxClaimed : Prop :=
  conformingSudaxClaimed = true

def mashConformingSudaxClaimedIsFalse : Prop :=
  mashConformingSudaxClaimed → False

def thisRepoSeparates : Prop :=
  ArtifactKind.leanSpecEncoding ≠ ArtifactKind.leanProof ∧
    ArtifactKind.humanMarkdownContract ≠ ArtifactKind.leanSpecEncoding ∧
    ArtifactKind.humanMarkdownContract ≠ ArtifactKind.leanProof ∧
    liveContainsSpecEncodings = true ∧
    liveContainsProofsOfThoseEncodings = false ∧
    markedAsSpecEncoding = true ∧
    markedAsProof = false

/-- Clause 4.12. Cite 0007 Clause 4.1. Do not copy a 0007 MUST. -/
def namedGateCiteFile : String := "0007_CI.md"

def namedGateCiteClause : String := "4.1"

def namedGateIsNixFlakeCheck : Bool := true

def restates0007MustOrShall : Bool := false

def ciSpecNumber : Nat := 7

def clause41ExperienceImprovesItself : Prop :=
  unifiesUserDeveloperAgenticExperience = true ∧
    experienceImprovesItself = true ∧
    splitsThreeExperiencesIntoSeparateNumbers = false ∧
    conformingSudaxClaimed = false

def clause41Holds : Bool :=
  unifiesUserDeveloperAgenticExperience &&
    experienceImprovesItself &&
    !splitsThreeExperiencesIntoSeparateNumbers &&
    !conformingSudaxClaimed

def clause42CompactRustFirst : Prop :=
  implementationLanguage = "Rust" ∧
    rustIsFirstImplementationLanguage = true ∧
    compactRustFirst = true ∧
    secondImplementationLanguageRequired = false ∧
    compactRustImplementationShipped = false

def clause42Holds : Bool :=
  implementationLanguage == "Rust" &&
    rustIsFirstImplementationLanguage &&
    compactRustFirst &&
    !secondImplementationLanguageRequired &&
    !compactRustImplementationShipped

def clause43ToonFirstEnvelope : Prop :=
  toonFirstEnvelope = true ∧
    toonIsSessionSocketWire = false ∧
    toonIsSessionSocketMust = false ∧
    pinsToonUnderRef = true ∧
    pinsPostcardUnderRef = true

def clause43Holds : Bool :=
  toonFirstEnvelope &&
    !toonIsSessionSocketWire &&
    !toonIsSessionSocketMust &&
    pinsToonUnderRef &&
    pinsPostcardUnderRef

def clause44SessionBusCite : Prop :=
  citesSessionBus0015 = true ∧
    sessionBusSpecNumber = 15 ∧
    sessionBusSpecFileName = "0015_Session_Bus.md" ∧
    restates0015SocketFields = false ∧
    restates0015SocketWire = false ∧
    copies0015SocketMustOrShall = false ∧
    sessionBusProgramClaimed = false

def clause44Holds : Bool :=
  citesSessionBus0015 &&
    sessionBusSpecNumber == 15 &&
    sessionBusSpecFileName == "0015_Session_Bus.md" &&
    !restates0015SocketFields &&
    !restates0015SocketWire &&
    !copies0015SocketMustOrShall &&
    !sessionBusProgramClaimed

def clause45McpNamedBoundary : Prop :=
  mcpNamed = true ∧
    mcpOwnedByThisSpecification = false ∧
    mcpNamedBoundaryOwnedBy0015Residual = true ∧
    pinsMcpUnderRef = true ∧
    toonFirstEnvelope = true

def clause45Holds : Bool :=
  mcpNamed &&
    !mcpOwnedByThisSpecification &&
    mcpNamedBoundaryOwnedBy0015Residual &&
    pinsMcpUnderRef &&
    toonFirstEnvelope

def clause46AnunnakiCodecBoundary : Prop :=
  citesAnunnaki0014 = true ∧
    anunnakiSpecNumber = 14 ∧
    anunnakiSpecFileName = "0014_Anunnaki_Encoding.md" ∧
    restates0014BitstreamMust = false ∧
    copies0014BitstreamMustOrShall = false ∧
    conformingAnunnakiEncoderClaimed = false ∧
    promptEnvelopeReplacesBitstream = false

def clause46Holds : Bool :=
  citesAnunnaki0014 &&
    anunnakiSpecNumber == 14 &&
    anunnakiSpecFileName == "0014_Anunnaki_Encoding.md" &&
    !restates0014BitstreamMust &&
    !copies0014BitstreamMustOrShall &&
    !conformingAnunnakiEncoderClaimed &&
    !promptEnvelopeReplacesBitstream

def clause47DeterministicReplayAndEvals : Prop :=
  deterministicReplayRequired = true ∧
    evalsRequired = true ∧
    liveModelCallWithoutEnvelopeIsReplay = false ∧
    evaluationsShippedInThisRepository = false

def clause47Holds : Bool :=
  deterministicReplayRequired &&
    evalsRequired &&
    !liveModelCallWithoutEnvelopeIsReplay &&
    !evaluationsShippedInThisRepository

def clause48Catfooding : Prop :=
  catfoodingRequired = true ∧
    catfoodingMeansOperatorsUseProductToImproveProduct = true

def clause48Holds : Bool :=
  catfoodingRequired &&
    catfoodingMeansOperatorsUseProductToImproveProduct

def clause49HostLock : Prop :=
  namesBuilderHost = false ∧ namesLaptop = false

def clause49Holds : Bool :=
  !namesBuilderHost && !namesLaptop

def clause410FormalVibeficationSplit : Prop :=
  thisRepoSeparates ∧ mashedIsNonconformingThisRepo

def clause410Holds : Bool :=
  !hidesSplit specEncodingFixture &&
    hidesSplit mashedFixture &&
    conformingThisRepo mashedFixture == false &&
    conformingThisRepo specEncodingFixture &&
    conformingThisRepo proofFixture &&
    markdownIsNotTheProduct

def clause411License : Prop :=
  appLicense = "Unlicense" ∧
    pdossSpecNumber = 9 ∧
    pdossSpecFileName = "0009_PDOSS.md" ∧
    creates0009UnlicenseMd = false

def clause411Holds : Bool :=
  appLicense == "Unlicense" &&
    pdossSpecNumber == 9 &&
    pdossSpecFileName == "0009_PDOSS.md" &&
    !creates0009UnlicenseMd

def clause412NamedGateCite : Prop :=
  namedGateCiteFile = "0007_CI.md" ∧
    namedGateCiteClause = "4.1" ∧
    namedGateIsNixFlakeCheck = true ∧
    restates0007MustOrShall = false ∧
    namesBuilderHost = false ∧
    ciSpecNumber = 7

def clause412Holds : Bool :=
  namedGateCiteFile == "0007_CI.md" &&
    namedGateCiteClause == "4.1" &&
    namedGateIsNixFlakeCheck &&
    !restates0007MustOrShall &&
    !namesBuilderHost &&
    ciSpecNumber == 7

def specIdentity : Prop :=
  sudaxSpecNumber = 20 ∧
    specNumber = 20 ∧
    specFileName = "0020_SUDAX.md" ∧
    productName = "SUDAX" ∧
    specVersion = "0.1.0" ∧
    specVersionDate = "20261228"

def requiredConformance : Prop :=
  clause41ExperienceImprovesItself ∧
    clause42CompactRustFirst ∧
    clause43ToonFirstEnvelope ∧
    clause44SessionBusCite ∧
    clause45McpNamedBoundary ∧
    clause46AnunnakiCodecBoundary ∧
    clause47DeterministicReplayAndEvals ∧
    clause48Catfooding ∧
    clause49HostLock ∧
    clause410FormalVibeficationSplit ∧
    clause411License ∧
    clause412NamedGateCite ∧
    specIdentity ∧
    thisRepoSeparates ∧
    conformingSudaxClaimed = false ∧
    hostAgnostic

def requiredConformanceHolds : Bool :=
  clause41Holds &&
    clause42Holds &&
    clause43Holds &&
    clause44Holds &&
    clause45Holds &&
    clause46Holds &&
    clause47Holds &&
    clause48Holds &&
    clause49Holds &&
    clause410Holds &&
    clause411Holds &&
    clause412Holds &&
    sudaxSpecNumber == 20 &&
    specNumber == 20 &&
    specFileName == "0020_SUDAX.md" &&
    !conformingSudaxClaimed &&
    !namesBuilderHost &&
    !namesLaptop &&
    toonFirstEnvelope &&
    citesSessionBus0015 &&
    citesAnunnaki0014 &&
    mcpNamedBoundaryOwnedBy0015Residual &&
    !hidesSplit specEncodingFixture &&
    hidesSplit mashedFixture &&
    conformingThisRepo mashedFixture == false &&
    markdownIsNotTheProduct &&
    !productsClaimedNeverStarted

end SudaxSpec
