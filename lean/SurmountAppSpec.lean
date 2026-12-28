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
  This module names no builder host and no laptop. Fargo is
  specification 0019. Carbonado has no assigned number. Personas are
  first class. The inner desktop supersedes surmount-coordinator-gui.
  Fitness F(v) default weights sum to 100.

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

def specVersionDate : String := "20261228"

def firstPublicationDate : String := "20261225"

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

/-- Fargo is specification 0019. This document does not steal 0019. -/
def fargoSpecNumber : Nat := 19

def fargoIsSpecification0019 : Bool := true

def steals0019 : Bool := false

def steals0020 : Bool := false

def steals0021 : Bool := false

def steals0022 : Bool := false

/-- Carbonado has no assigned specification number. -/
def carbonadoAssigned : Bool := false

def carbonadoAssignedNumber : Bool := false

/--
  Residual 6.1 item 10. Fargo is specification 0019. This document
  does not steal 0019. Carbonado stays unnumbered.
-/
def residualItem10FargoCarbonado : Prop :=
  fargoIsSpecification0019 = true ∧
    steals0019 = false ∧
    carbonadoAssigned = false

def residualItem10Holds : Bool :=
  fargoIsSpecification0019 &&
    !steals0019 &&
    !carbonadoAssigned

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

/--
  Clause 4.12. Personas are first class objects in the shell.
  A persona is not a layer. A persona is not L4. There is no L4.
  This encoding does not invent a persona roster. The host rules
  directory had no files at encode time, so the roster is residual.
-/
def personasFirstClass : Bool := true

def personaIsLayer : Bool := false

def personaIsL4 : Bool := false

def thereIsL4 : Bool := false

def inventsPersonaRoster : Bool := false

def foldsHostRulesWhenPresent : Bool := true

def hostRulesDirectoryHadFilesAtEncode : Bool := false

def personaRosterResidual : Bool := true

def clause412FirstClassPersonas : Prop :=
  personasFirstClass = true ∧
    personaIsLayer = false ∧
    personaIsL4 = false ∧
    thereIsL4 = false ∧
    inventsPersonaRoster = false ∧
    foldsHostRulesWhenPresent = true ∧
    hostRulesDirectoryHadFilesAtEncode = false ∧
    personaRosterResidual = true

def clause412Holds : Bool :=
  personasFirstClass &&
    !personaIsLayer &&
    !personaIsL4 &&
    !thereIsL4 &&
    !inventsPersonaRoster &&
    foldsHostRulesWhenPresent &&
    !hostRulesDirectoryHadFilesAtEncode &&
    personaRosterResidual

/--
  Clause 4.13. Shell engine that presents and routes specification 0004
  deltas. Specification 0004 owns supercompiler delta reconciliation.
  This encoding does not restate a MUST or SHALL sentence from 0004.
-/
def deltaEngineCites0004 : Bool := true

def sssssSpecNumber : Nat := 4

def sssssSpecFileName : String := "0004_SSSSS.md"

def restates0004MustOrShall : Bool := false

def deltaEnginePresentsAndRoutes0004Deltas : Bool := true

def clause413DeltaEngineCites0004 : Prop :=
  deltaEngineCites0004 = true ∧
    sssssSpecNumber = 4 ∧
    sssssSpecFileName = "0004_SSSSS.md" ∧
    restates0004MustOrShall = false ∧
    deltaEnginePresentsAndRoutes0004Deltas = true

def clause413Holds : Bool :=
  deltaEngineCites0004 &&
    sssssSpecNumber == 4 &&
    sssssSpecFileName == "0004_SSSSS.md" &&
    !restates0004MustOrShall &&
    deltaEnginePresentsAndRoutes0004Deltas

/--
  Clause 4.14. Inner desktop is L0 on GPUI 0.3.0. Tiling and split
  native PTY terminals bound to specification 0015 L1 sockets, plus
  Dreams, Goals, and an 0011 Tech DAG cockpit.
  surmount-coordinator-gui is superseded. Spatial views cite
  specification 0022 Clause 4.6. This encoding does not restate the
  bisection algorithm.
-/
def innerDesktopIsL0 : Bool := true

def innerDesktopProvidesTiling : Bool := true

def innerDesktopProvidesSplitNativePty : Bool := true

def innerDesktopBinds0015L1Sockets : Bool := true

def innerDesktopProvidesDreams : Bool := true

def innerDesktopProvidesGoals : Bool := true

def innerDesktopProvides0011TechDagCockpit : Bool := true

def innerDesktopSupersedesCoordinatorGui : Bool := true

def spatialSpecNumber : Nat := 22

def spatialSpecFileName : String := "0022_Draconian_Spatial_Encoding.md"

def spatialSpecClause : String := "4.6"

def cites0022Clause46 : Bool := true

def restatesBisectionAlgorithm : Bool := false

def clause414InnerDesktop : Prop :=
  innerDesktopIsL0 = true ∧
    uiToolkit = "GPUI" ∧
    gpuiVersion = "0.3.0" ∧
    innerDesktopProvidesTiling = true ∧
    innerDesktopProvidesSplitNativePty = true ∧
    innerDesktopBinds0015L1Sockets = true ∧
    innerDesktopProvidesDreams = true ∧
    innerDesktopProvidesGoals = true ∧
    innerDesktopProvides0011TechDagCockpit = true ∧
    innerDesktopSupersedesCoordinatorGui = true ∧
    cites0022Clause46 = true ∧
    spatialSpecNumber = 22 ∧
    spatialSpecClause = "4.6" ∧
    restatesBisectionAlgorithm = false ∧
    restatesSocketWire = false ∧
    restatesLayerDuties = false

def clause414Holds : Bool :=
  innerDesktopIsL0 &&
    uiToolkit == "GPUI" &&
    gpuiVersion == "0.3.0" &&
    innerDesktopProvidesTiling &&
    innerDesktopProvidesSplitNativePty &&
    innerDesktopBinds0015L1Sockets &&
    innerDesktopProvidesDreams &&
    innerDesktopProvidesGoals &&
    innerDesktopProvides0011TechDagCockpit &&
    innerDesktopSupersedesCoordinatorGui &&
    cites0022Clause46 &&
    spatialSpecNumber == 22 &&
    spatialSpecClause == "4.6" &&
    !restatesBisectionAlgorithm &&
    !restatesSocketWire &&
    !restatesLayerDuties

/--
  Clause 4.15. Transport and storage for more than one device sit
  behind shared traits. Backends include a designated relay host,
  peer to peer with post quantum cryptography, and Carbonado storage
  and sync. Carbonado is unnumbered and is not a Clause 12 pin.
-/
def multiDeviceBehindSharedTraits : Bool := true

def backendDesignatedRelayHost : Bool := true

def backendPeerToPeerPostQuantumCryptography : Bool := true

def backendCarbonadoStorageAndSync : Bool := true

def carbonadoIsTraitBackend : Bool := true

def carbonadoIsClause12Pin : Bool := false

def clause415MultiDeviceTransport : Prop :=
  multiDeviceBehindSharedTraits = true ∧
    backendDesignatedRelayHost = true ∧
    backendPeerToPeerPostQuantumCryptography = true ∧
    backendCarbonadoStorageAndSync = true ∧
    carbonadoIsTraitBackend = true ∧
    carbonadoAssigned = false ∧
    carbonadoIsClause12Pin = false ∧
    namesBuilderHost = false ∧
    namesLaptop = false

def clause415Holds : Bool :=
  multiDeviceBehindSharedTraits &&
    backendDesignatedRelayHost &&
    backendPeerToPeerPostQuantumCryptography &&
    backendCarbonadoStorageAndSync &&
    carbonadoIsTraitBackend &&
    !carbonadoAssigned &&
    !carbonadoIsClause12Pin &&
    !namesBuilderHost &&
    !namesLaptop

/--
  Clause 4.16. When a pinned model is unavailable, the app must not
  pause. It fails loudly or follows deterministic routing that does
  not block.
-/
def pauseOnPinnedModelUnavailable : Bool := false

def failLoudlyOrRoutingThatDoesNotBlock : Bool := true

def clause416PinnedModelUnavailability : Prop :=
  pauseOnPinnedModelUnavailable = false ∧
    failLoudlyOrRoutingThatDoesNotBlock = true

def clause416Holds : Bool :=
  !pauseOnPinnedModelUnavailable &&
    failLoudlyOrRoutingThatDoesNotBlock

/--
  Clause 4.17. Local neural inference includes FastFlowLM and Colibri
  on an XDNA NPU. Those names are not Clause 12 pins.
-/
def localInferenceIncludesColibri : Bool := true

def localInferenceOnXdnaNpu : Bool := true

def colibriIsClause12Pin : Bool := false

def xdnaIsClause12Pin : Bool := false

def clause417LocalNpuInference : Prop :=
  localInferenceIncludesFastFlowLm = true ∧
    localInferenceIncludesColibri = true ∧
    localInferenceOnXdnaNpu = true ∧
    fastFlowLmIsClause12Pin = false ∧
    colibriIsClause12Pin = false ∧
    xdnaIsClause12Pin = false ∧
    namesLaptop = false

def clause417Holds : Bool :=
  localInferenceIncludesFastFlowLm &&
    localInferenceIncludesColibri &&
    localInferenceOnXdnaNpu &&
    !fastFlowLmIsClause12Pin &&
    !colibriIsClause12Pin &&
    !xdnaIsClause12Pin &&
    !namesLaptop

/--
  Clause 4.18. The app embeds Majestic Memex as specified in
  0012_Majestic_Memex.md. Specification 0012 owns magic MAJESTIC plus
  byte 0x01. This encoding does not restate a MUST sentence from 0012.
-/
def embedsMemexPer0012 : Bool := true

def memexMagicOwnerIs0012 : Bool := true

def memexMagic : String := "MAJESTIC"

def memexMagicVersionByte : Nat := 1

def restates0012MustOrShall : Bool := false

def clause418EmbeddedMemex : Prop :=
  embedsMemexPer0012 = true ∧
    memexSpecNumber = 12 ∧
    memexSpecFileName = "0012_Majestic_Memex.md" ∧
    memexMagicOwnerIs0012 = true ∧
    memexMagic = "MAJESTIC" ∧
    memexMagicVersionByte = 1 ∧
    restates0012MustOrShall = false

def clause418Holds : Bool :=
  embedsMemexPer0012 &&
    memexSpecNumber == 12 &&
    memexSpecFileName == "0012_Majestic_Memex.md" &&
    memexMagicOwnerIs0012 &&
    memexMagic == "MAJESTIC" &&
    memexMagicVersionByte == 1 &&
    !restates0012MustOrShall

/--
  Clause 4.19. Fitness F(v) uses hard gates H(v) whose values are only
  0 or 1. Default weights are 35 rule compliance, 25 primary source
  accuracy, 15 pollution defense on turns after turn 50, 10 latency,
  5 cost, and 10 operator ground truth. Those six sum to 100.
  Promotion requires a 3 point margin. The exact conflict detector is
  not claimed implemented.
-/
def fitnessWeightRuleCompliance : Nat := 35

def fitnessWeightPrimarySourceAccuracy : Nat := 25

def fitnessWeightAntiPollutionAfterTurn50 : Nat := 15

def fitnessWeightLatency : Nat := 10

def fitnessWeightCost : Nat := 5

def fitnessWeightOperatorGroundTruth : Nat := 10

def fitnessWeightsSum : Nat :=
  fitnessWeightRuleCompliance +
    fitnessWeightPrimarySourceAccuracy +
    fitnessWeightAntiPollutionAfterTurn50 +
    fitnessWeightLatency +
    fitnessWeightCost +
    fitnessWeightOperatorGroundTruth

def fitnessHardGateZero : Nat := 0

def fitnessHardGateOne : Nat := 1

def fitnessHardGateIsBinary (h : Nat) : Bool :=
  h == 0 || h == 1

def fitnessHardGateRange : Prop :=
  fitnessHardGateZero = 0 ∧ fitnessHardGateOne = 1

def promotionMargin : Nat := 3

def liveCanaryRollback : Bool := true

def scoringConflictAddsDimension : Bool := true

def conflictDetectorClaimedImplemented : Bool := false

def clause419Fitness : Prop :=
  fitnessHardGateRange ∧
    fitnessWeightRuleCompliance = 35 ∧
    fitnessWeightPrimarySourceAccuracy = 25 ∧
    fitnessWeightAntiPollutionAfterTurn50 = 15 ∧
    fitnessWeightLatency = 10 ∧
    fitnessWeightCost = 5 ∧
    fitnessWeightOperatorGroundTruth = 10 ∧
    fitnessWeightsSum = 100 ∧
    promotionMargin = 3 ∧
    liveCanaryRollback = true ∧
    scoringConflictAddsDimension = true ∧
    conflictDetectorClaimedImplemented = false

def clause419Holds : Bool :=
  (fitnessHardGateZero == 0) &&
    (fitnessHardGateOne == 1) &&
    fitnessHardGateIsBinary 0 &&
    fitnessHardGateIsBinary 1 &&
    !(fitnessHardGateIsBinary 2) &&
    fitnessWeightRuleCompliance == 35 &&
    fitnessWeightPrimarySourceAccuracy == 25 &&
    fitnessWeightAntiPollutionAfterTurn50 == 15 &&
    fitnessWeightLatency == 10 &&
    fitnessWeightCost == 5 &&
    fitnessWeightOperatorGroundTruth == 10 &&
    fitnessWeightsSum == 100 &&
    promotionMargin == 3 &&
    liveCanaryRollback &&
    scoringConflictAddsDimension &&
    !conflictDetectorClaimedImplemented

/-- Clause 5. Identity of this specification. Version line date is 20261228. -/
def specIdentity : Prop :=
  surmountAppSpecNumber = 18 ∧
    specNumber = 18 ∧
    specFileName = "0018_Surmount_App.md" ∧
    productName = "Surmount App" ∧
    specVersion = "0.1.0" ∧
    specVersionDate = "20261228"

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

def personasBuilt : Bool := false

def innerDesktopBuilt : Bool := false

def fitnessEngineBuilt : Bool := false

def opcodeNamesInvented : Bool := false

/-- Residual 6.1 item 11. Specification 0021 is residual OS bootstrap. -/
def slixSpecNumber : Nat := 21

def slixIsResidualOsBootstrap : Bool := true

def slixClaimedAsProduct : Bool := false

/--
  Clause 5. Required conformance holds if and only if the nineteen locked
  Clause 4 encodings plus identity, the encoding and proof split, the
  unclaimed conforming app, and the host lock all hold.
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
    clause412FirstClassPersonas ∧
    clause413DeltaEngineCites0004 ∧
    clause414InnerDesktop ∧
    clause415MultiDeviceTransport ∧
    clause416PinnedModelUnavailability ∧
    clause417LocalNpuInference ∧
    clause418EmbeddedMemex ∧
    clause419Fitness ∧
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
    clause412Holds &&
    clause413Holds &&
    clause414Holds &&
    clause415Holds &&
    clause416Holds &&
    clause417Holds &&
    clause418Holds &&
    clause419Holds &&
    surmountAppSpecNumber == 18 &&
    specNumber == 18 &&
    specFileName == "0018_Surmount_App.md" &&
    specVersionDate == "20261228" &&
    !conformingSurmountAppClaimed &&
    !namesBuilderHost &&
    !namesLaptop &&
    personasFirstClass &&
    innerDesktopSupersedesCoordinatorGui &&
    deltaEngineCites0004 &&
    !carbonadoAssigned &&
    fitnessWeightsSum == 100 &&
    !hidesSplit specEncodingFixture &&
    hidesSplit mashedFixture &&
    conformingThisRepo mashedFixture == false &&
    markdownIsNotTheApp &&
    !productsClaimedNeverStarted

end SurmountAppSpec
