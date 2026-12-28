/-
  PROOFS for numbered specification 0018 Surmount App.

  This module is not the specification. It imports SurmountAppSpec
  and establishes the propositions that module states.
  Numbered markdown remains the contract humans read.
  Lean proofs are not the specification. A mash of encodings and
  proofs stays False. A conforming Surmount App is not claimed.
-/

import SurmountAppSpec

namespace Proofs_0018

open SurmountAppSpec

theorem encoding_is_not_proof :
    markedAsSpecEncoding = true ∧ markedAsProof = false :=
  ⟨rfl, rfl⟩

theorem live_split :
    liveContainsSpecEncodings = true ∧
      liveContainsProofsOfThoseEncodings = false :=
  ⟨rfl, rfl⟩

theorem surmount_app_spec_number_is_18 :
    surmountAppSpecNumber = 18 :=
  rfl

theorem spec_number_is_18 : specNumber = 18 := rfl

theorem spec_numbers_agree :
    surmountAppSpecNumber = specNumber :=
  rfl

theorem spec_file_is_0018_surmount_app :
    specFileName = "0018_Surmount_App.md" :=
  rfl

theorem product_name_is_surmount_app :
    productName = "Surmount App" :=
  rfl

theorem spec_version_is_010 : specVersion = "0.1.0" := rfl

theorem spec_version_date : specVersionDate = "20261228" := rfl

theorem first_publication_date :
    firstPublicationDate = "20261225" :=
  rfl

theorem spec_is_not_0017 : specNumber ≠ 17 := by decide

theorem spec_is_not_0015 : specNumber ≠ 15 := by decide

theorem spec_is_not_0007 : specNumber ≠ 7 := by decide

theorem spec_identity_holds : specIdentity :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem proof_module_is_proofs_0018 :
    proofModuleName = "Proofs_0018" :=
  rfl

theorem spec_encoding_module_is_surmount_app_spec :
    specEncodingModuleName = "SurmountAppSpec" :=
  rfl

theorem sibling_encoding_file_name :
    siblingEncodingFileName = "0018_Surmount_App.lean" :=
  rfl

theorem proof_module_distinct :
    proofModuleName ≠ siblingEncodingFileName := by
  decide

theorem gpui_is_030 : gpuiVersion = "0.3.0" := rfl

theorem ui_toolkit_is_gpui : uiToolkit = "GPUI" := rfl

theorem implementation_language_is_rust :
    implementationLanguage = "Rust" :=
  rfl

theorem app_license_is_unlicense : appLicense = "Unlicense" := rfl

theorem not_zed_gpl_fork : isZedGplFork = false := rfl

theorem no_copied_grok_oss : copiesGrokOssSource = false := rfl

theorem conforming_app_not_claimed :
    conformingSurmountAppClaimed = false :=
  rfl

theorem repository_does_not_ship_app :
    repositoryShipsSurmountApp = false :=
  rfl

theorem host_agnostic : hostAgnostic := ⟨rfl, rfl⟩

theorem names_no_builder_host : namesBuilderHost = false := rfl

theorem names_no_laptop : namesLaptop = false := rfl

/-- Clause 4.1 named encoding. -/
theorem clause41_unlicense_gpui_rewrite :
    clause41UnlicenseGpuiRewrite :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause41_holds : clause41Holds = true := rfl

/-- Clause 4.2 named encoding. -/
theorem clause42_linux_first_desktop_shell :
    clause42LinuxFirstDesktopShell :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause42_holds : clause42Holds = true := rfl

theorem switcher_covers_five_surfaces :
    switcherCovers "Chat" = true ∧
      switcherCovers "Code" = true ∧
      switcherCovers "Plan" = true ∧
      switcherCovers "Term" = true ∧
      switcherCovers "Monitor" = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Clause 4.3 named encoding. -/
theorem clause43_doge_rgbcmykw_palette :
    clause43DogeRgbcmykwPalette :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause43_holds : clause43Holds = true := rfl

/-- Clause 4.4 named encoding. -/
theorem clause44_fastflowlm_ryzen_ai_npu_routing :
    clause44FastFlowLmRyzenAiNpuRouting :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause44_holds : clause44Holds = true := rfl

/-- Clause 4.5 named encoding. -/
theorem clause45_three_p_isolation : clause45ThreePIsolation :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause45_holds : clause45Holds = true := rfl

theorem personal_only_conforms :
    IsolationAssignment.conforms fixturePersonalOnly = true :=
  rfl

theorem peer_only_conforms :
    IsolationAssignment.conforms fixturePeerOnly = true :=
  rfl

theorem public_only_conforms :
    IsolationAssignment.conforms fixturePublicOnly = true :=
  rfl

theorem public_only_sets_public_tier :
    fixturePublicOnly.publicTier = true :=
  rfl

theorem personal_only_public_tier_is_false :
    fixturePersonalOnly.publicTier = false :=
  rfl

theorem peer_only_public_tier_is_false :
    fixturePeerOnly.publicTier = false :=
  rfl

theorem mixed_personal_peer_does_not_conform :
    IsolationAssignment.conforms fixtureMixedPersonalPeer = false :=
  rfl

theorem empty_isolation_does_not_conform :
    IsolationAssignment.conforms fixtureEmptyIsolation = false :=
  rfl

/-- Clause 4.6 named encoding. -/
theorem clause46_memex_opentimestamps_ots :
    clause46MemexOpenTimestampsOts :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause46_holds : clause46Holds = true := rfl

/-- Clause 4.7 named encoding. -/
theorem clause47_nested_square_dag_view :
    clause47NestedSquareDagView :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause47_holds : clause47Holds = true := rfl

/-- Clause 4.8 named encoding. -/
theorem clause48_help_me_grok_and_overlays :
    clause48HelpMeGrokAndOverlays :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause48_holds : clause48Holds = true := rfl

/-- Clause 4.9 named encoding. Frozen fleet-probe delta fields. No socket MUST. -/
theorem clause49_monitor_fleet_probe_grid :
    clause49MonitorFleetProbeGrid :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl,
    rfl, rfl, rfl⟩

theorem clause49_holds : clause49Holds = true := rfl

theorem fleet_probe_delta_field_count_is_ten :
    fleetProbeDeltaFieldCount = 10 :=
  rfl

theorem fleet_probe_field_0 :
    (fleetProbeDeltaFieldNames[0]?).getD "" = "repository identifier" :=
  rfl

theorem fleet_probe_field_9 :
    (fleetProbeDeltaFieldNames[9]?).getD "" = "UTC timestamp" :=
  rfl

theorem does_not_copy_socket_wire_must :
    copiesSocketWireMustOrShall = false :=
  rfl

theorem does_not_restate_socket_wire : restatesSocketWire = false :=
  rfl

/-- Clause 4.10 named encoding. -/
theorem clause410_radars_nix_offline_cron :
    clause410RadarsNixOfflineCron :=
  ⟨rfl, rfl, rfl, rfl⟩

theorem clause410_holds : clause410Holds = true := rfl

/-- Clause 4.11 named encoding. Cite 0007 without copying a 0007 MUST. -/
theorem clause411_named_gate_cite : clause411NamedGateCite :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause411_holds : clause411Holds = true := rfl

/-- Clause 4.12 named encoding. Personas are first class. No L4. -/
theorem clause412_first_class_personas :
    clause412FirstClassPersonas :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause412_holds : clause412Holds = true := rfl

theorem personas_first_class : personasFirstClass = true := rfl

theorem persona_is_not_a_layer : personaIsLayer = false := rfl

theorem there_is_no_l4 : thereIsL4 = false := rfl

theorem does_not_invent_persona_roster :
    inventsPersonaRoster = false :=
  rfl

/-- Clause 4.13 named encoding. Shell engine cites specification 0004. -/
theorem clause413_delta_engine_cites_0004 :
    clause413DeltaEngineCites0004 :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem clause413_holds : clause413Holds = true := rfl

theorem delta_engine_cites_0004 : deltaEngineCites0004 = true := rfl

theorem does_not_restate_0004_must :
    restates0004MustOrShall = false :=
  rfl

/-- Clause 4.14 named encoding. Inner desktop supersedes coordinator gui. -/
theorem clause414_inner_desktop : clause414InnerDesktop :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl,
    rfl, rfl, rfl⟩

theorem clause414_holds : clause414Holds = true := rfl

theorem inner_desktop_supersedes_coordinator_gui :
    innerDesktopSupersedesCoordinatorGui = true :=
  rfl

theorem inner_desktop_is_l0 : innerDesktopIsL0 = true := rfl

theorem does_not_restate_bisection :
    restatesBisectionAlgorithm = false :=
  rfl

/-- Clause 4.15 named encoding. Carbonado is unnumbered. -/
theorem clause415_multi_device_transport :
    clause415MultiDeviceTransport :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause415_holds : clause415Holds = true := rfl

theorem carbonado_unnumbered : carbonadoAssigned = false := rfl

theorem carbonado_is_trait_backend :
    carbonadoIsTraitBackend = true :=
  rfl

/-- Clause 4.16 named encoding. Never pause on pinned model unavailability. -/
theorem clause416_pinned_model_unavailability :
    clause416PinnedModelUnavailability :=
  ⟨rfl, rfl⟩

theorem clause416_holds : clause416Holds = true := rfl

theorem does_not_pause_on_pinned_model_unavailable :
    pauseOnPinnedModelUnavailable = false :=
  rfl

/-- Clause 4.17 named encoding. FastFlowLM and Colibri on an XDNA NPU. -/
theorem clause417_local_npu_inference :
    clause417LocalNpuInference :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause417_holds : clause417Holds = true := rfl

/-- Clause 4.18 named encoding. Embeds Memex. Magic owned by 0012. -/
theorem clause418_embedded_memex : clause418EmbeddedMemex :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause418_holds : clause418Holds = true := rfl

theorem memex_magic_is_majestic : memexMagic = "MAJESTIC" := rfl

theorem memex_magic_version_byte_is_one :
    memexMagicVersionByte = 1 :=
  rfl

/-- Clause 4.19 named encoding. F(v) weights sum to 100. H(v) in {0, 1}. -/
theorem fitness_hard_gate_range : fitnessHardGateRange :=
  ⟨rfl, rfl⟩

theorem fitness_weights_sum_is_100 : fitnessWeightsSum = 100 := rfl

theorem promotion_margin_is_3 : promotionMargin = 3 := rfl

theorem clause419_fitness : clause419Fitness :=
  ⟨fitness_hard_gate_range, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl,
    rfl, rfl, rfl⟩

theorem clause419_holds : clause419Holds = true := rfl

theorem fargo_is_specification_0019 :
    fargoIsSpecification0019 = true :=
  rfl

theorem does_not_steal_0019 : steals0019 = false := rfl

/-- Residual 6.1 item 10. Fargo is 0019. Carbonado stays unnumbered. -/
theorem residual_item_10_fargo_carbonado :
    residualItem10FargoCarbonado :=
  ⟨rfl, rfl, rfl⟩

theorem residual_item_10_holds : residualItem10Holds = true := rfl

theorem slix_is_residual_os_bootstrap :
    slixIsResidualOsBootstrap = true :=
  rfl

theorem slix_not_claimed_as_product :
    slixClaimedAsProduct = false :=
  rfl

theorem named_gate_cite_is_0007_ci_clause_41 :
    namedGateCiteFile = "0007_CI.md" ∧ namedGateCiteClause = "4.1" :=
  ⟨rfl, rfl⟩

theorem does_not_restate_0007_must :
    restates0007MustOrShall = false :=
  rfl

theorem mash_spec_and_proof_is_false : mashSpecAndProofIsFalse := by
  intro h
  cases h

theorem mashed_is_nonconforming : mashedIsNonconformingThisRepo :=
  rfl

theorem mashed_hides_split : hidesSplit mashedFixture = true := rfl

theorem separate_spec_encoding_conforms :
    conformingThisRepo specEncodingFixture = true :=
  rfl

theorem separate_proof_conforms :
    conformingThisRepo proofFixture = true :=
  rfl

theorem mash_conforming_app_claimed_is_false :
    mashConformingSurmountAppClaimedIsFalse := by
  intro h
  exact Bool.noConfusion h

theorem mash_products_claimed_ready_is_false :
    mashProductsClaimedReadyIsFalse := by
  intro h
  exact Bool.noConfusion h

theorem mash_products_never_started_is_false :
    mashProductsNeverStartedIsFalse := by
  intro h
  exact Bool.noConfusion h

theorem this_repo_separates : thisRepoSeparates :=
  ⟨by decide, by decide, by decide, rfl, rfl, rfl, rfl⟩

theorem markdown_is_not_the_app : markdownIsNotTheApp = true := rfl

theorem products_not_claimed_never_started :
    productsClaimedNeverStarted = false :=
  rfl

theorem required_conformance : requiredConformance :=
  ⟨clause41_unlicense_gpui_rewrite,
    clause42_linux_first_desktop_shell,
    clause43_doge_rgbcmykw_palette,
    clause44_fastflowlm_ryzen_ai_npu_routing,
    clause45_three_p_isolation,
    clause46_memex_opentimestamps_ots,
    clause47_nested_square_dag_view,
    clause48_help_me_grok_and_overlays,
    clause49_monitor_fleet_probe_grid,
    clause410_radars_nix_offline_cron,
    clause411_named_gate_cite,
    clause412_first_class_personas,
    clause413_delta_engine_cites_0004,
    clause414_inner_desktop,
    clause415_multi_device_transport,
    clause416_pinned_model_unavailability,
    clause417_local_npu_inference,
    clause418_embedded_memex,
    clause419_fitness,
    spec_identity_holds,
    this_repo_separates,
    rfl,
    host_agnostic⟩

theorem required_conformance_holds :
    requiredConformanceHolds = true :=
  rfl

end Proofs_0018
