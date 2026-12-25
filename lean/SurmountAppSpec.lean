/-
  SPEC ENCODINGS for numbered specification 0018 Surmount App.

  This module states what must be true. It is not a proof module.
  Proofs of these propositions live in Proofs_0018.lean.
  Numbered markdown at the repository root is the contract humans read.
  That markdown is not a substitute for these encodings.
  Lean proofs are not the specification.

  Lessons (not a copy of the papers):
  Formal Vibefication:
    https://proofofkeags.com/research/2026-05-12-formal-vibefication.html
  Taking Don't Trust. Verify. Seriously:
    https://proofofkeags.com/research/2026-07-20-taking-dont-trust-verify-seriously.html

  A conforming Surmount App is not claimed. GPUI 0.3.0 is the named
  toolkit. This module does not restate the session bus socket wire.
  This module does not copy a MUST sentence from specification 0007.
  This module names no builder host and no laptop.

  Comments in this module use the CATE leftover unstack floor. They do
  not claim every comment is a complete American English thought.
-/

namespace SurmountAppSpec

/-- This module is a spec encoding, not a proof. -/
def liveContainsSpecEncodings : Bool := true

def liveContainsProofsOfThoseEncodings : Bool := false

def markedAsSpecEncoding : Bool := true

def markedAsProof : Bool := false

/-- Identity of numbered specification 0018. Same shape as schedulaSpecNumber. -/
def surmountAppSpecNumber : Nat := 18

def specNumber : Nat := 18

def specFileName : String := "0018_Surmount_App.md"

def productName : String := "Surmount App"

def specVersion : String := "0.1.0"

def specVersionDate : String := "20261225"

def specEncodingModuleName : String := "SurmountAppSpec"

def proofModuleName : String := "Proofs_0018"

def siblingEncodingFileName : String := "0018_Surmount_App.lean"

def testsModuleName : String := "SurmountAppTests"

def testsExecutableName : String := "surmount_app_tests"

def humanMarkdownIsTheHumanContract : Bool := true

def humanMarkdownSubstitutesForLeanSpecEncoding : Bool := false

def leanProofIsTheSpec : Bool := false

/-- Clause 1. A conforming Surmount App is not claimed. -/
def conformingSurmountAppClaimed : Bool := false

def repositoryShipsSurmountApp : Bool := false

def productsClaimedReadyForUse : Bool := false

def productsClaimedNeverStarted : Bool := false

def earlierShippedVersionClaimed : Bool := false

/-- Clause 1. This document names no builder host and no laptop. -/
def namesBuilderHost : Bool := false

def namesLaptop : Bool := false

def hostAgnostic : Prop :=
  namesBuilderHost = false ∧ namesLaptop = false

/-- Clause 1. This document does not claim those other conforming products. -/
def sessionBusProgramClaimed : Bool := false

def hierarchicalSubagentProgramClaimed : Bool := false

def schedulaClaimed : Bool := false

def assigns0018ToFargo : Bool := false

def assigns0018ToCarbonado : Bool := false

def fargoAssignedNumber : Bool := false

def carbonadoAssignedNumber : Bool := false

def cateSpecNumber : Nat := 5

def cateIsThisSpecification : Bool := false

def stealsNumbers0005Through0017 : Bool := false

/-- Clause 4.1. Clean rewrite in Rust on GPUI 0.3.0 under the Unlicense. -/
def implementationLanguage : String := "Rust"

def uiToolkit : String := "GPUI"

def gpuiVersion : String := "0.3.0"

def appLicense : String := "Unlicense"

def pdossSpecNumber : Nat := 9

def pdossSpecFileName : String := "0009_PDOSS.md"

def isZedGplFork : Bool := false

def copiesGrokOssSource : Bool := false

def namesNoOtherUiToolkit : Bool := true

def gpuiIsClause12Pin : Bool := false

/--
  Clause 4.1. Unlicense rewrite on GPUI 0.3.0. Not a Zed GPL fork.
  No copied grok-oss source. A conforming app is not claimed.
-/
def clause41UnlicenseGpuiRewrite : Prop :=
  implementationLanguage = "Rust" ∧
    uiToolkit = "GPUI" ∧
    gpuiVersion = "0.3.0" ∧
    appLicense = "Unlicense" ∧
    isZedGplFork = false ∧
    copiesGrokOssSource = false ∧
    repositoryShipsSurmountApp = false ∧
    conformingSurmountAppClaimed = false

def clause41Holds : Bool :=
  implementationLanguage == "Rust" &&
    uiToolkit == "GPUI" &&
    gpuiVersion == "0.3.0" &&
    appLicense == "Unlicense" &&
    !isZedGplFork &&
    !copiesGrokOssSource &&
    !repositoryShipsSurmountApp &&
    !conformingSurmountAppClaimed

/-- Clause 4.2. One instance, Linux first, XDG directories, Wayland preferred. -/
def oneInstance : Bool := true

def linuxFirst : Bool := true

def usesXdgDirectories : Bool := true

def prefersWayland : Bool := true

def switcherChord : String := "Meta+Alt"

def switcherSurfaces : List String :=
  ["Chat", "Code", "Plan", "Term", "Monitor"]

def switcherSurfaceCount : Nat := switcherSurfaces.length

def switcherCovers (name : String) : Bool :=
  switcherSurfaces.contains name

/--
  Clause 4.2 item 7. A compile time feature gate allows bare Meta
  in SurmountOS mode.
-/
def surmountOsBareMetaCompileGate : Bool := true

def surmountOsModeAllowsBareMeta : Bool := true

/-- Clause 4.2 item 8. This encoding does not restate the session bus socket. -/
def restatesSocketPath : Bool := false

def restatesSocketWire : Bool := false

/--
  Clause 4.2. Linux first desktop shell, XDG, Wayland, Meta+Alt covering
  Chat, Code, Plan, Term, and Monitor, plus the SurmountOS Meta gate.
-/
def clause42LinuxFirstDesktopShell : Prop :=
  oneInstance = true ∧
    linuxFirst = true ∧
    usesXdgDirectories = true ∧
    prefersWayland = true ∧
    switcherChord = "Meta+Alt" ∧
    switcherSurfaces = ["Chat", "Code", "Plan", "Term", "Monitor"] ∧
    switcherSurfaceCount = 5 ∧
    surmountOsBareMetaCompileGate = true ∧
    restatesSocketPath = false ∧
    restatesSocketWire = false ∧
    namesBuilderHost = false ∧
    namesLaptop = false

def clause42Holds : Bool :=
  oneInstance &&
    linuxFirst &&
    usesXdgDirectories &&
    prefersWayland &&
    switcherChord == "Meta+Alt" &&
    switcherSurfaces == ["Chat", "Code", "Plan", "Term", "Monitor"] &&
    switcherSurfaceCount == 5 &&
    surmountOsBareMetaCompileGate &&
    !restatesSocketPath &&
    !restatesSocketWire &&
    !namesBuilderHost &&
    !namesLaptop

/-- Clause 4.3. Pure 3 bit RGBCMYKW palette from 0001_DOGE.md Clause 4. -/
def dogeSpecNumber : Nat := 1

def dogeSpecFileName : String := "0001_DOGE.md"

def paletteToken : String := "RGBCMYKW"

def paletteColorNames : List String :=
  ["Red", "Green", "Blue", "Cyan", "Magenta", "Yellow", "Black", "White"]

def paletteLetterCodes : List String :=
  ["R", "G", "B", "C", "M", "Y", "K", "W"]

def paletteColorCount : Nat := paletteColorNames.length

def paletteLetterCount : Nat := paletteLetterCodes.length

def agentColorsUseSamePalette : Bool := true

def addsShadesOrAlphaAsExtraPaletteColors : Bool := false

def replacesDoge : Bool := false

def clause43DogeRgbcmykwPalette : Prop :=
  paletteToken = "RGBCMYKW" ∧
    paletteColorCount = 8 ∧
    paletteLetterCount = 8 ∧
    paletteColorNames =
      ["Red", "Green", "Blue", "Cyan", "Magenta", "Yellow", "Black", "White"] ∧
    paletteLetterCodes = ["R", "G", "B", "C", "M", "Y", "K", "W"] ∧
    agentColorsUseSamePalette = true ∧
    addsShadesOrAlphaAsExtraPaletteColors = false ∧
    replacesDoge = false ∧
    dogeSpecNumber = 1 ∧
    dogeSpecFileName = "0001_DOGE.md"

def clause43Holds : Bool :=
  paletteToken == "RGBCMYKW" &&
    paletteColorCount == 8 &&
    paletteLetterCount == 8 &&
    paletteColorNames ==
      ["Red", "Green", "Blue", "Cyan", "Magenta", "Yellow", "Black", "White"] &&
    paletteLetterCodes == ["R", "G", "B", "C", "M", "Y", "K", "W"] &&
    agentColorsUseSamePalette &&
    !addsShadesOrAlphaAsExtraPaletteColors &&
    !replacesDoge &&
    dogeSpecNumber == 1 &&
    dogeSpecFileName == "0001_DOGE.md"

/-- Clause 4.4. Explicit per session routing, including FastFlowLM on Ryzen AI NPU. -/
def routingExplicitPerSession : Bool := true

def cloudProvidersAreRoutingDestinations : Bool := true

def localInferenceIsRoutingDestination : Bool := true

def localInferenceIncludesFastFlowLm : Bool := true

def localInferenceOnRyzenAiNpu : Bool := true

def namesGpuVendorAsPin : Bool := false

def fastFlowLmIsClause12Pin : Bool := false

def clause44FastFlowLmRyzenAiNpuRouting : Prop :=
  routingExplicitPerSession = true ∧
    cloudProvidersAreRoutingDestinations = true ∧
    localInferenceIsRoutingDestination = true ∧
    localInferenceIncludesFastFlowLm = true ∧
    localInferenceOnRyzenAiNpu = true ∧
    namesGpuVendorAsPin = false ∧
    namesLaptop = false ∧
    namesBuilderHost = false

def clause44Holds : Bool :=
  routingExplicitPerSession &&
    cloudProvidersAreRoutingDestinations &&
    localInferenceIsRoutingDestination &&
    localInferenceIncludesFastFlowLm &&
    localInferenceOnRyzenAiNpu &&
    !namesGpuVendorAsPin &&
    !namesLaptop &&
    !namesBuilderHost

/-- Clause 4.5. 3-P isolation classes Personal, Peer, and Public. -/
def threePClassNames : List String := ["Personal", "Peer", "Public"]

def threePClassCount : Nat := threePClassNames.length

def personalIsolatesOperatorAlone : Bool := true

def peerIsolatesNamedPeers : Bool := true

def publicIsolatesDataThatMayLeavePeerSet : Bool := true

def mixOfThreeClassesDoesNotConform : Bool := true

/-- One process or one data store tagged with isolation classes. -/
structure IsolationAssignment where
  personal : Bool
  peer : Bool
  /-- Public isolation class. Lean treats public as a keyword, so this field is publicTier. -/
  publicTier : Bool
  deriving DecidableEq, Repr, BEq

/-- A mix of two or three classes in one assignment does not conform. -/
def IsolationAssignment.mixed (a : IsolationAssignment) : Bool :=
  (a.personal && a.peer) || (a.personal && a.publicTier) || (a.peer && a.publicTier)

/-- Exactly one of Personal, Peer, or Public conforms. -/
def IsolationAssignment.conforms (a : IsolationAssignment) : Bool :=
  !IsolationAssignment.mixed a && (a.personal || a.peer || a.publicTier)

def fixturePersonalOnly : IsolationAssignment :=
  { personal := true, peer := false, publicTier := false }

def fixturePeerOnly : IsolationAssignment :=
  { personal := false, peer := true, publicTier := false }

def fixturePublicOnly : IsolationAssignment :=
  { personal := false, peer := false, publicTier := true }

def fixtureMixedPersonalPeer : IsolationAssignment :=
  { personal := true, peer := true, publicTier := false }

def fixtureEmptyIsolation : IsolationAssignment :=
  { personal := false, peer := false, publicTier := false }

def clause45ThreePIsolation : Prop :=
  threePClassNames = ["Personal", "Peer", "Public"] ∧
    threePClassCount = 3 ∧
    personalIsolatesOperatorAlone = true ∧
    peerIsolatesNamedPeers = true ∧
    publicIsolatesDataThatMayLeavePeerSet = true ∧
    mixOfThreeClassesDoesNotConform = true ∧
    IsolationAssignment.conforms fixturePersonalOnly = true ∧
    IsolationAssignment.conforms fixtureMixedPersonalPeer = false

def clause45Holds : Bool :=
  threePClassNames == ["Personal", "Peer", "Public"] &&
    threePClassCount == 3 &&
    personalIsolatesOperatorAlone &&
    peerIsolatesNamedPeers &&
    publicIsolatesDataThatMayLeavePeerSet &&
    mixOfThreeClassesDoesNotConform &&
    IsolationAssignment.conforms fixturePersonalOnly &&
    !IsolationAssignment.conforms fixtureMixedPersonalPeer

/-- Clause 4.6. Embedded lossless memory plus OpenTimestamps .ots Merkle proof. -/
def memexSpecNumber : Nat := 12

def memexSpecFileName : String := "0012_Majestic_Memex.md"

def embeddedLosslessMemoryFollowsMemex : Bool := true

def otsExtension : String := ".ots"

def writesOtsAttestationPerTurn : Bool := true

def attestationIsMerkleProof : Bool := true

def memexClaimedReadyForUse : Bool := false

def treatsSsttAsMajesticArchive : Bool := false

def techTreeOwnsSstt : Bool := true

def techTreeSpecNumber : Nat := 11

def techTreeSpecFileName : String := "0011_Surmount_Systems_Tech_Tree.md"

def openTimestampsIsClause12Pin : Bool := false

def clause46MemexOpenTimestampsOts : Prop :=
  memexSpecNumber = 12 ∧
    memexSpecFileName = "0012_Majestic_Memex.md" ∧
    embeddedLosslessMemoryFollowsMemex = true ∧
    otsExtension = ".ots" ∧
    writesOtsAttestationPerTurn = true ∧
    attestationIsMerkleProof = true ∧
    memexClaimedReadyForUse = false ∧
    treatsSsttAsMajesticArchive = false ∧
    techTreeOwnsSstt = true ∧
    techTreeSpecNumber = 11

def clause46Holds : Bool :=
  memexSpecNumber == 12 &&
    memexSpecFileName == "0012_Majestic_Memex.md" &&
    embeddedLosslessMemoryFollowsMemex &&
    otsExtension == ".ots" &&
    writesOtsAttestationPerTurn &&
    attestationIsMerkleProof &&
    !memexClaimedReadyForUse &&
    !treatsSsttAsMajesticArchive &&
    techTreeOwnsSstt &&
    techTreeSpecNumber == 11

/-- Clause 4.7. Nested square DAG view filling the plane. No second .sstt magic. -/
def conversationViewIsDirectedGraph : Bool := true

def conversationViewHasNoDirectedCycle : Bool := true

def conversationViewIsNestedSquares : Bool := true

def nestedSquaresFillPlane : Bool := true

def drawersPresentSideBranches : Bool := true

def drawersPresentConversationsAboutConversation : Bool := true

def presentsTurnCuration : Bool := true

def dumpKinds : List String := ["drafts", "templates", "links", "ideas"]

def presentsConversationMetrics : Bool := true

def presentsLeaderboards : Bool := true

def definesSecondSsttMagic : Bool := false

def secondSsttMagic : Option String := none

def clause47NestedSquareDagView : Prop :=
  conversationViewIsDirectedGraph = true ∧
    conversationViewHasNoDirectedCycle = true ∧
    conversationViewIsNestedSquares = true ∧
    nestedSquaresFillPlane = true ∧
    drawersPresentSideBranches = true ∧
    drawersPresentConversationsAboutConversation = true ∧
    presentsTurnCuration = true ∧
    dumpKinds = ["drafts", "templates", "links", "ideas"] ∧
    presentsConversationMetrics = true ∧
    presentsLeaderboards = true ∧
    definesSecondSsttMagic = false ∧
    secondSsttMagic = none

def clause47Holds : Bool :=
  conversationViewIsDirectedGraph &&
    conversationViewHasNoDirectedCycle &&
    conversationViewIsNestedSquares &&
    nestedSquaresFillPlane &&
    drawersPresentSideBranches &&
    drawersPresentConversationsAboutConversation &&
    presentsTurnCuration &&
    dumpKinds == ["drafts", "templates", "links", "ideas"] &&
    presentsConversationMetrics &&
    presentsLeaderboards &&
    !definesSecondSsttMagic &&
    secondSsttMagic == none

/-- Clause 4.8. Help Me Grok tutor and quiz. Pluggable game and RPG overlays. -/
def helpMeGrokHasTutorMode : Bool := true

def helpMeGrokHasQuizMode : Bool := true

def overlaysArePluggable : Bool := true

def overlaysMayShowMeters : Bool := true

def overlaysMayShowDice : Bool := true

def overlaysMayShowStats : Bool := true

def clause48HelpMeGrokAndOverlays : Prop :=
  helpMeGrokHasTutorMode = true ∧
    helpMeGrokHasQuizMode = true ∧
    overlaysArePluggable = true ∧
    overlaysMayShowMeters = true ∧
    overlaysMayShowDice = true ∧
    overlaysMayShowStats = true

def clause48Holds : Bool :=
  helpMeGrokHasTutorMode &&
    helpMeGrokHasQuizMode &&
    overlaysArePluggable &&
    overlaysMayShowMeters &&
    overlaysMayShowDice &&
    overlaysMayShowStats

/--
  Clause 4.9. Monitor consumes frozen fleet-probe delta fields owned by
  specification 0015. This encoding does not restate the socket wire.
-/
def fleetProbeDeltaOwnerSpecNumber : Nat := 15

def fleetProbeDeltaOwnerFile : String := "0015_Session_Bus.md"

def fleetProbeKind : String := "fleet-probe"

def fleetProbeDeltaFieldNames : List String :=
  ["repository identifier",
    "git revision",
    "Rust toolchain version",
    "Lean toolchain version",
    "cargo audit warning count",
    "cargo audit vulnerability count",
    "cargo audit yanked count",
    "clippy pass status",
    "check pass status",
    "UTC timestamp"]

def fleetProbeDeltaFieldCount : Nat := fleetProbeDeltaFieldNames.length

def monitorShowsAgents : Bool := true

def monitorShowsTokens : Bool := true

def monitorShowsTokeiChart : Bool := true

def monitorShowsFleetView : Bool := true

/-- Clause 4.9 item 6. Headless L1 is the main session. Layer duties stay in 0016. -/
def presentsHeadlessL1Daemon : Bool := true

def headlessL1Role : String := "main session"

def hierarchicalSubagentsSpecNumber : Nat := 16

def restatesLayerDuties : Bool := false

def presentsTokenStreaming : Bool := true

def presentsWireInspector : Bool := true

def restatesWireInspectorWire : Bool := false

def copiesSocketWireMustOrShall : Bool := false

def restatesSocketOwnership : Bool := false

def restatesSocketMode : Bool := false

def restatesPeerChecks : Bool := false

def restatesNetworkListenerBan : Bool := false

def clause49MonitorFleetProbeGrid : Prop :=
  monitorShowsAgents = true ∧
    monitorShowsTokens = true ∧
    monitorShowsTokeiChart = true ∧
    monitorShowsFleetView = true ∧
    fleetProbeDeltaOwnerSpecNumber = 15 ∧
    fleetProbeDeltaOwnerFile = "0015_Session_Bus.md" ∧
    fleetProbeDeltaFieldCount = 10 ∧
    fleetProbeDeltaFieldNames =
      ["repository identifier",
        "git revision",
        "Rust toolchain version",
        "Lean toolchain version",
        "cargo audit warning count",
        "cargo audit vulnerability count",
        "cargo audit yanked count",
        "clippy pass status",
        "check pass status",
        "UTC timestamp"] ∧
    presentsHeadlessL1Daemon = true ∧
    headlessL1Role = "main session" ∧
    presentsTokenStreaming = true ∧
    presentsWireInspector = true ∧
    restatesSocketWire = false ∧
    copiesSocketWireMustOrShall = false ∧
    restatesWireInspectorWire = false ∧
    restatesLayerDuties = false

def clause49Holds : Bool :=
  monitorShowsAgents &&
    monitorShowsTokens &&
    monitorShowsTokeiChart &&
    monitorShowsFleetView &&
    fleetProbeDeltaOwnerSpecNumber == 15 &&
    fleetProbeDeltaOwnerFile == "0015_Session_Bus.md" &&
    fleetProbeDeltaFieldCount == 10 &&
    fleetProbeDeltaFieldNames ==
      ["repository identifier",
        "git revision",
        "Rust toolchain version",
        "Lean toolchain version",
        "cargo audit warning count",
        "cargo audit vulnerability count",
        "cargo audit yanked count",
        "clippy pass status",
        "check pass status",
        "UTC timestamp"] &&
    presentsHeadlessL1Daemon &&
    headlessL1Role == "main session" &&
    presentsTokenStreaming &&
    presentsWireInspector &&
    !restatesSocketWire &&
    !copiesSocketWireMustOrShall &&
    !restatesWireInspectorWire &&
    !restatesLayerDuties

/-- Clause 4.10. Radars, Nix routine daemons, offline queue, cron. -/
def routineDaemonsStartThroughNix : Bool := true

def offlineQueueWorks : Bool := true

def radarsIsRoutineAndMonitoringDaemonSurface : Bool := true

def radarsWakesOnCron : Bool := true

def clause410RadarsNixOfflineCron : Prop :=
  routineDaemonsStartThroughNix = true ∧
    offlineQueueWorks = true ∧
    radarsIsRoutineAndMonitoringDaemonSurface = true ∧
    radarsWakesOnCron = true

def clause410Holds : Bool :=
  routineDaemonsStartThroughNix &&
    offlineQueueWorks &&
    radarsIsRoutineAndMonitoringDaemonSurface &&
    radarsWakesOnCron

/--
  Clause 4.11. Cite 0007_CI.md Clause 4.1 and the justfile remote recipe.
  Do not copy a MUST sentence from specification 0007.
-/
def namedGateCiteFile : String := "0007_CI.md"

def namedGateCiteClause : String := "4.1"

def namedGateIsNixFlakeCheck : Bool := true

def justfileRemoteRecipeIsConveniencePath : Bool := true

def restates0007MustOrShall : Bool := false

def ciSpecNumber : Nat := 7

def clause411NamedGateCite : Prop :=
  namedGateCiteFile = "0007_CI.md" ∧
    namedGateCiteClause = "4.1" ∧
    namedGateIsNixFlakeCheck = true ∧
    justfileRemoteRecipeIsConveniencePath = true ∧
    restates0007MustOrShall = false ∧
    namesBuilderHost = false ∧
    ciSpecNumber = 7

def clause411Holds : Bool :=
  namedGateCiteFile == "0007_CI.md" &&
    namedGateCiteClause == "4.1" &&
    namedGateIsNixFlakeCheck &&
    justfileRemoteRecipeIsConveniencePath &&
    !restates0007MustOrShall &&
    !namesBuilderHost &&
    ciSpecNumber == 7

/-- Clause 5 item 12. Identity of this specification. -/
def specIdentity : Prop :=
  surmountAppSpecNumber = 18 ∧
    specNumber = 18 ∧
    specFileName = "0018_Surmount_App.md" ∧
    productName = "Surmount App" ∧
    specVersion = "0.1.0" ∧
    specVersionDate = "20261225"

/-- Clause 5. This markdown file is not itself a running app. -/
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
  { moduleName := "SurmountAppSpec"
    containsSpecEncodings := true
    containsProofsOfThoseEncodings := false
    markedAsSpecEncoding := true
    markedAsProof := false }

def proofFixture : LeanModuleRole :=
  { moduleName := "Proofs_0018"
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

def mashConformingSurmountAppClaimed : Prop :=
  conformingSurmountAppClaimed = true

def mashConformingSurmountAppClaimedIsFalse : Prop :=
  mashConformingSurmountAppClaimed → False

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

/-- Residual 6.1. The desktop shell, Monitor grid, and Radars are not built. -/
def desktopShellBuilt : Bool := false

def monitorGridBuilt : Bool := false

def radarsBuilt : Bool := false

def opcodeNamesInvented : Bool := false

/--
  Clause 5. Required conformance holds if and only if the eleven locked
  requirements plus identity, the encoding and proof split, the unclaimed
  conforming app, and the host lock all hold.
-/
def requiredConformance : Prop :=
  clause41UnlicenseGpuiRewrite ∧
    clause42LinuxFirstDesktopShell ∧
    clause43DogeRgbcmykwPalette ∧
    clause44FastFlowLmRyzenAiNpuRouting ∧
    clause45ThreePIsolation ∧
    clause46MemexOpenTimestampsOts ∧
    clause47NestedSquareDagView ∧
    clause48HelpMeGrokAndOverlays ∧
    clause49MonitorFleetProbeGrid ∧
    clause410RadarsNixOfflineCron ∧
    clause411NamedGateCite ∧
    specIdentity ∧
    thisRepoSeparates ∧
    conformingSurmountAppClaimed = false ∧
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
    surmountAppSpecNumber == 18 &&
    specNumber == 18 &&
    specFileName == "0018_Surmount_App.md" &&
    !conformingSurmountAppClaimed &&
    !namesBuilderHost &&
    !namesLaptop &&
    !hidesSplit specEncodingFixture &&
    hidesSplit mashedFixture &&
    conformingThisRepo mashedFixture == false &&
    markdownIsNotTheApp &&
    !productsClaimedNeverStarted

end SurmountAppSpec
