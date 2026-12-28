/-
  Runtime checks for Surmount App spec encodings and proofs.
  Theorems in Proofs_0018.lean already fail to typecheck if the split
  is mashed. This executable re-checks the decidable facts so a silent
  Bool regression prints FAIL lines.

  TDD named contracts:

  1. surmountAppSpecNumber and specNumber are 18.
  2. File name is 0018_Surmount_App.md.
  3. Product name is Surmount App.
  4. Toolkit is GPUI 0.3.0 under the Unlicense. Not a Zed GPL fork.
     No copied grok-oss source.
  5. Mash of encodings and proofs is False.
  6. A conforming Surmount App is not claimed.
  7. This document names no builder host and no laptop.
  8. Nineteen locked Clause 4 encodings hold.
  9. F(v) default weights sum to 100. H(v) is only 0 or 1.
  10. Inner desktop supersedes surmount-coordinator-gui.
  11. Carbonado is unnumbered. Personas are first class.
  12. The delta engine cites specification 0004.
  13. Residual item 10: Fargo is specification 0019, this document
      does not steal 0019, and Carbonado stays unnumbered.
-/

import SurmountAppSpec

open SurmountAppSpec

theorem surmount_app_spec_number_is_18 :
    surmountAppSpecNumber = 18 :=
  rfl

theorem spec_file_is_0018_surmount_app :
    specFileName = "0018_Surmount_App.md" :=
  rfl

theorem gpui_is_030 : gpuiVersion = "0.3.0" := rfl

theorem mash_spec_and_proof_is_false : mashSpecAndProofIsFalse := by
  intro h
  cases h

theorem clause41_unlicense_gpui_rewrite :
    clause41UnlicenseGpuiRewrite :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause42_linux_first_desktop_shell :
    clause42LinuxFirstDesktopShell :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause43_doge_rgbcmykw_palette :
    clause43DogeRgbcmykwPalette :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause44_fastflowlm_ryzen_ai_npu_routing :
    clause44FastFlowLmRyzenAiNpuRouting :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause45_three_p_isolation : clause45ThreePIsolation :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause46_memex_opentimestamps_ots :
    clause46MemexOpenTimestampsOts :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause47_nested_square_dag_view :
    clause47NestedSquareDagView :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause48_help_me_grok_and_overlays :
    clause48HelpMeGrokAndOverlays :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause49_monitor_fleet_probe_grid :
    clause49MonitorFleetProbeGrid :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl,
    rfl, rfl, rfl⟩

theorem clause410_radars_nix_offline_cron :
    clause410RadarsNixOfflineCron :=
  ⟨rfl, rfl, rfl, rfl⟩

theorem clause411_named_gate_cite : clause411NamedGateCite :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause412_first_class_personas :
    clause412FirstClassPersonas :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause413_delta_engine_cites_0004 :
    clause413DeltaEngineCites0004 :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem clause414_inner_desktop : clause414InnerDesktop :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl,
    rfl, rfl, rfl⟩

theorem clause415_multi_device_transport :
    clause415MultiDeviceTransport :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause416_pinned_model_unavailability :
    clause416PinnedModelUnavailability :=
  ⟨rfl, rfl⟩

theorem clause417_local_npu_inference :
    clause417LocalNpuInference :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause418_embedded_memex : clause418EmbeddedMemex :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem fitness_hard_gate_range : fitnessHardGateRange :=
  ⟨rfl, rfl⟩

theorem fitness_weights_sum_is_100 : fitnessWeightsSum = 100 := rfl

theorem clause419_fitness : clause419Fitness :=
  ⟨fitness_hard_gate_range, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl,
    rfl, rfl, rfl⟩

theorem conforming_app_not_claimed :
    conformingSurmountAppClaimed = false :=
  rfl

theorem names_no_builder_host : namesBuilderHost = false := rfl

theorem names_no_laptop : namesLaptop = false := rfl

theorem personas_first_class : personasFirstClass = true := rfl

theorem inner_desktop_supersedes_coordinator_gui :
    innerDesktopSupersedesCoordinatorGui = true :=
  rfl

theorem carbonado_unnumbered : carbonadoAssigned = false := rfl

theorem residual_item_10_holds : residualItem10Holds = true := rfl

theorem delta_engine_cites_0004 : deltaEngineCites0004 = true := rfl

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
    expectEqNat "Surmount App is specification 0018"
      surmountAppSpecNumber 18,
    expectEqNat "specNumber is 18" specNumber 18,
    expectTrue "surmountAppSpecNumber matches specNumber"
      (surmountAppSpecNumber == specNumber),
    expectEqString "file is 0018_Surmount_App.md"
      specFileName "0018_Surmount_App.md",
    expectEqString "product name is Surmount App"
      productName "Surmount App",
    expectEqString "version is 0.1.0" specVersion "0.1.0",
    expectEqString "version date is 20261228" specVersionDate "20261228",
    expectEqString "first publication date is 20261225"
      firstPublicationDate "20261225",
    expectEqString "toolkit is GPUI" uiToolkit "GPUI",
    expectEqString "GPUI version is 0.3.0" gpuiVersion "0.3.0",
    expectEqString "license is Unlicense" appLicense "Unlicense",
    expectEqString "implementation language is Rust"
      implementationLanguage "Rust",
    expectFalse "not a Zed GPL fork" isZedGplFork,
    expectFalse "does not copy grok-oss source" copiesGrokOssSource,
    expectFalse "a conforming Surmount App is not claimed"
      conformingSurmountAppClaimed,
    expectFalse "repository does not ship a Surmount App"
      repositoryShipsSurmountApp,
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
    expectTrue "clause41 Unlicense GPUI rewrite holds" clause41Holds,
    expectTrue "clause42 Linux first desktop shell holds" clause42Holds,
    expectTrue "clause43 DOGE RGBCMYKW palette holds" clause43Holds,
    expectTrue "clause44 FastFlowLM Ryzen AI NPU routing holds"
      clause44Holds,
    expectTrue "clause45 3-P isolation holds" clause45Holds,
    expectTrue "clause46 Memex OpenTimestamps .ots holds" clause46Holds,
    expectTrue "clause47 nested square DAG view holds" clause47Holds,
    expectTrue "clause48 Help Me Grok and overlays holds" clause48Holds,
    expectTrue "clause49 Monitor fleet-probe grid holds" clause49Holds,
    expectTrue "clause410 Radars Nix offline cron holds" clause410Holds,
    expectTrue "clause411 named gate cite holds" clause411Holds,
    expectTrue "clause412 first class personas hold" clause412Holds,
    expectTrue "clause413 delta engine cites 0004 holds"
      clause413Holds,
    expectTrue "clause414 inner desktop holds" clause414Holds,
    expectTrue "clause415 multi device transport holds"
      clause415Holds,
    expectTrue "clause416 pinned model unavailability holds"
      clause416Holds,
    expectTrue "clause417 local NPU inference holds" clause417Holds,
    expectTrue "clause418 embedded Memex holds" clause418Holds,
    expectTrue "clause419 fitness F(v) holds" clause419Holds,
    expectTrue "switcher covers Chat" (switcherCovers "Chat"),
    expectTrue "switcher covers Code" (switcherCovers "Code"),
    expectTrue "switcher covers Plan" (switcherCovers "Plan"),
    expectTrue "switcher covers Term" (switcherCovers "Term"),
    expectTrue "switcher covers Monitor" (switcherCovers "Monitor"),
    expectEqString "switcher chord is Meta+Alt" switcherChord "Meta+Alt",
    expectEqNat "switcher surface count is 5" switcherSurfaceCount 5,
    expectTrue "SurmountOS compile time Meta gate"
      surmountOsBareMetaCompileGate,
    expectEqString "palette token is RGBCMYKW" paletteToken "RGBCMYKW",
    expectEqNat "palette has eight colors" paletteColorCount 8,
    expectEqString "palette letter 0 is R"
      ((paletteLetterCodes[0]?).getD "") "R",
    expectEqString "palette letter 7 is W"
      ((paletteLetterCodes[7]?).getD "") "W",
    expectFalse "does not add shades or alpha as extra palette colors"
      addsShadesOrAlphaAsExtraPaletteColors,
    expectFalse "does not replace DOGE" replacesDoge,
    expectTrue "routing is explicit per session" routingExplicitPerSession,
    expectTrue "local inference includes FastFlowLM"
      localInferenceIncludesFastFlowLm,
    expectTrue "local inference on Ryzen AI NPU"
      localInferenceOnRyzenAiNpu,
    expectFalse "does not name a GPU vendor as a pin" namesGpuVendorAsPin,
    expectEqNat "3-P class count is 3" threePClassCount 3,
    expectTrue "personal only isolation conforms"
      (IsolationAssignment.conforms fixturePersonalOnly),
    expectTrue "peer only isolation conforms"
      (IsolationAssignment.conforms fixturePeerOnly),
    expectTrue "public only isolation conforms"
      (IsolationAssignment.conforms fixturePublicOnly),
    expectTrue "public only assignment sets publicTier"
      fixturePublicOnly.publicTier,
    expectFalse "personal only assignment does not set publicTier"
      fixturePersonalOnly.publicTier,
    expectFalse "peer only assignment does not set publicTier"
      fixturePeerOnly.publicTier,
    expectFalse "mixed Personal and Peer does not conform"
      (IsolationAssignment.conforms fixtureMixedPersonalPeer),
    expectFalse "empty isolation does not conform"
      (IsolationAssignment.conforms fixtureEmptyIsolation),
    expectEqString "ots extension is .ots" otsExtension ".ots",
    expectTrue "writes OpenTimestamps attestation per turn"
      writesOtsAttestationPerTurn,
    expectTrue "attestation is a Merkle proof" attestationIsMerkleProof,
    expectFalse "does not claim Memex is ready for use"
      memexClaimedReadyForUse,
    expectFalse "does not treat .sstt as a .majestic archive"
      treatsSsttAsMajesticArchive,
    expectTrue "nested squares fill the plane" nestedSquaresFillPlane,
    expectFalse "does not define a second .sstt magic"
      definesSecondSsttMagic,
    expectTrue "Help Me Grok has tutor mode" helpMeGrokHasTutorMode,
    expectTrue "Help Me Grok has quiz mode" helpMeGrokHasQuizMode,
    expectTrue "overlays are pluggable" overlaysArePluggable,
    expectEqNat "fleet-probe delta field count is 10"
      fleetProbeDeltaFieldCount 10,
    expectEqString "fleet-probe field 0 is repository identifier"
      ((fleetProbeDeltaFieldNames[0]?).getD "") "repository identifier",
    expectEqString "fleet-probe field 1 is git revision"
      ((fleetProbeDeltaFieldNames[1]?).getD "") "git revision",
    expectEqString "fleet-probe field 2 is Rust toolchain version"
      ((fleetProbeDeltaFieldNames[2]?).getD "") "Rust toolchain version",
    expectEqString "fleet-probe field 3 is Lean toolchain version"
      ((fleetProbeDeltaFieldNames[3]?).getD "") "Lean toolchain version",
    expectEqString "fleet-probe field 4 is cargo audit warning count"
      ((fleetProbeDeltaFieldNames[4]?).getD "")
      "cargo audit warning count",
    expectEqString
      "fleet-probe field 5 is cargo audit vulnerability count"
      ((fleetProbeDeltaFieldNames[5]?).getD "")
      "cargo audit vulnerability count",
    expectEqString "fleet-probe field 6 is cargo audit yanked count"
      ((fleetProbeDeltaFieldNames[6]?).getD "")
      "cargo audit yanked count",
    expectEqString "fleet-probe field 7 is clippy pass status"
      ((fleetProbeDeltaFieldNames[7]?).getD "") "clippy pass status",
    expectEqString "fleet-probe field 8 is check pass status"
      ((fleetProbeDeltaFieldNames[8]?).getD "") "check pass status",
    expectEqString "fleet-probe field 9 is UTC timestamp"
      ((fleetProbeDeltaFieldNames[9]?).getD "") "UTC timestamp",
    expectTrue "presents headless L1 daemon" presentsHeadlessL1Daemon,
    expectEqString "headless L1 role is main session"
      headlessL1Role "main session",
    expectTrue "presents token streaming" presentsTokenStreaming,
    expectTrue "presents wire-inspector" presentsWireInspector,
    expectFalse "does not restate the socket wire" restatesSocketWire,
    expectFalse "does not copy a 0015 socket MUST"
      copiesSocketWireMustOrShall,
    expectFalse "does not restate layer duties" restatesLayerDuties,
    expectTrue "routine daemons start through Nix"
      routineDaemonsStartThroughNix,
    expectTrue "offline queue works" offlineQueueWorks,
    expectTrue "Radars is the daemon surface"
      radarsIsRoutineAndMonitoringDaemonSurface,
    expectTrue "Radars wakes on cron" radarsWakesOnCron,
    expectEqString "named gate cite file is 0007_CI.md"
      namedGateCiteFile "0007_CI.md",
    expectEqString "named gate cite clause is 4.1"
      namedGateCiteClause "4.1",
    expectTrue "named gate is the Nix flake check"
      namedGateIsNixFlakeCheck,
    expectTrue "justfile remote recipe is the convenience path"
      justfileRemoteRecipeIsConveniencePath,
    expectFalse "does not restate a 0007 MUST" restates0007MustOrShall,
    expectTrue "personas are first class" personasFirstClass,
    expectFalse "a persona is not a layer" personaIsLayer,
    expectFalse "there is no L4" thereIsL4,
    expectFalse "does not invent a persona roster"
      inventsPersonaRoster,
    expectTrue "delta engine cites specification 0004"
      deltaEngineCites0004,
    expectFalse "does not restate a 0004 MUST"
      restates0004MustOrShall,
    expectTrue "inner desktop supersedes surmount-coordinator-gui"
      innerDesktopSupersedesCoordinatorGui,
    expectTrue "inner desktop is L0" innerDesktopIsL0,
    expectFalse "does not restate the bisection algorithm"
      restatesBisectionAlgorithm,
    expectTrue "cites specification 0022 Clause 4.6"
      cites0022Clause46,
    expectTrue "multi device transport sits behind shared traits"
      multiDeviceBehindSharedTraits,
    expectTrue "peer to peer with post quantum cryptography"
      backendPeerToPeerPostQuantumCryptography,
    expectFalse "Carbonado is unnumbered" carbonadoAssigned,
    expectTrue "Carbonado is a storage and sync trait backend"
      carbonadoIsTraitBackend,
    expectFalse "does not pin Carbonado as a Clause 12 pin"
      carbonadoIsClause12Pin,
    expectFalse "does not pause when a pinned model is unavailable"
      pauseOnPinnedModelUnavailable,
    expectTrue "fails loudly or follows routing that does not block"
      failLoudlyOrRoutingThatDoesNotBlock,
    expectTrue "local inference includes Colibri"
      localInferenceIncludesColibri,
    expectTrue "local inference on an XDNA NPU"
      localInferenceOnXdnaNpu,
    expectFalse "does not pin Colibri as a Clause 12 pin"
      colibriIsClause12Pin,
    expectFalse "does not pin XDNA as a Clause 12 pin"
      xdnaIsClause12Pin,
    expectTrue "embeds Memex per specification 0012"
      embedsMemexPer0012,
    expectEqString "Memex magic is MAJESTIC" memexMagic "MAJESTIC",
    expectEqNat "Memex magic version byte is 1"
      memexMagicVersionByte 1,
    expectEqNat "F(v) weight for rule compliance is 35"
      fitnessWeightRuleCompliance 35,
    expectEqNat "F(v) weight for primary source accuracy is 25"
      fitnessWeightPrimarySourceAccuracy 25,
    expectEqNat
      "F(v) weight for pollution defense after turn 50 is 15"
      fitnessWeightAntiPollutionAfterTurn50 15,
    expectEqNat "F(v) weight for latency is 10"
      fitnessWeightLatency 10,
    expectEqNat "F(v) weight for cost is 5" fitnessWeightCost 5,
    expectEqNat "F(v) weight for operator ground truth is 10"
      fitnessWeightOperatorGroundTruth 10,
    expectEqNat "F(v) weights sum to 100" fitnessWeightsSum 100,
    expectTrue "H(v) 0 is in {0, 1}" (fitnessHardGateIsBinary 0),
    expectTrue "H(v) 1 is in {0, 1}" (fitnessHardGateIsBinary 1),
    expectFalse "H(v) 2 is not in {0, 1}"
      (fitnessHardGateIsBinary 2),
    expectEqNat "promotion margin is 3" promotionMargin 3,
    expectTrue "live canary rollback" liveCanaryRollback,
    expectTrue "scoring conflict adds another dimension"
      scoringConflictAddsDimension,
    expectFalse "exact conflict detector is not claimed implemented"
      conflictDetectorClaimedImplemented,
    expectTrue "Fargo is specification 0019"
      fargoIsSpecification0019,
    expectFalse "does not steal 0019" steals0019,
    expectTrue
      "residual item 10 Fargo is 0019, does not steal 0019, Carbonado unnumbered"
      residualItem10Holds,
    expectTrue "specification 0021 is residual OS bootstrap"
      slixIsResidualOsBootstrap,
    expectFalse "does not claim specification 0021 as a product"
      slixClaimedAsProduct,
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
    IO.println s!"surmount_app_tests: {runCases.length} passed"
    return 0
  else
    IO.eprintln s!"surmount_app_tests: {failed} failed"
    return 1
