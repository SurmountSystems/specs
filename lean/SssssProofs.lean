/-
  PROOFS for numbered specification 0004 SSSSS.

  This module is not the specification. It imports SssssSpec and
  establishes the propositions that module states.
  Numbered markdown remains the contract humans read.
-/

import SssssSpec
import SystemsLean
import SpecRegistry

namespace Sssss

open SystemsLean

theorem spec_is_0004 : specNumber = 4 := rfl

theorem spec_file_is_0004_sssss : specFileName = "0004_SSSSS.md" := rfl

theorem product_name_is_sssss : productName = "SSSSS" := rfl

theorem systems_lean_is_0002 :
    SpecRegistry.systemsLeanSpecNumber = 2 :=
  SpecRegistry.systems_lean_is_0002

theorem beastdb_is_0003 :
    SpecRegistry.beastdbSpecNumber = 3 :=
  SpecRegistry.beastdb_is_0003

theorem ssss_is_not_0002 :
    SpecRegistry.ssssSpecNumber ≠ 2 :=
  SpecRegistry.ssss_is_not_spec_0002

theorem ssss_is_not_0003 :
    SpecRegistry.ssssSpecNumber ≠ 3 :=
  SpecRegistry.ssss_is_not_spec_0003

theorem rsi_is_0006 :
    SpecRegistry.rsiSpecNumber = 6 :=
  SpecRegistry.rsi_is_0006

theorem cate_is_0005 :
    SpecRegistry.cateSpecNumber = 5 :=
  SpecRegistry.cate_is_0005

theorem fargo_assigned : SpecRegistry.fargoAssigned = true :=
  SpecRegistry.fargo_assigned

theorem fargo_number_some_19 :
    SpecRegistry.fargoAssignedNumber = some 19 :=
  SpecRegistry.fargo_number_some_19

theorem fargo_is_not_spec_0005 :
    SpecRegistry.cateSpecNumber = 5 ∧ SpecRegistry.fargoSpecNumber = 19 :=
  SpecRegistry.fargo_is_not_0005

theorem carbonado_unassigned :
    SpecRegistry.carbonadoAssigned = false :=
  SpecRegistry.carbonado_not_assigned

/-- This specification does not claim a conforming implementation exists. -/
theorem no_implementation_claimed :
    specClaimsImplementationExists = false := rfl

/-- SSSSS is real and incomplete. It is not ready for use. -/
theorem sssss_not_ready_for_use :
    sssssReadyForUse = false := rfl

theorem mash_sssss_ready_for_use_is_false :
    mashSssssReadyForUseIsFalse := by
  intro h
  exact Bool.noConfusion h

theorem sssss_did_start :
    sssssNeverStarted = false := rfl

theorem mash_sssss_never_started_is_false :
    mashSssssNeverStartedIsFalse := by
  intro h
  exact Bool.noConfusion h

/-- Sequential identity is a requirement. Assignment is not claimed implemented. -/
theorem sequential_identity_not_implemented :
    sequentialIdentityImplemented = false := rfl

theorem mash_hashing_ban_proves_engine_obeys_is_false :
    mashHashingBanProvesEngineObeysIsFalse := by
  intro h
  exact Bool.noConfusion h

theorem mash_neurosymbolic_harness_shipped_is_false :
    mashNeurosymbolicHarnessShippedIsFalse := by
  intro h
  exact Bool.noConfusion h

/-- Clause 1.3: television canon is not a conformance item. -/
theorem cultural_marker_not_required :
    televisionCanonRequiredForConformance = false := rfl

/-- Lean Machine is numbered specification 0013. -/
theorem lean_machine_numbered :
    leanMachineHasNumberedSpec = true := rfl

theorem lean_machine_number_is_13 :
    leanMachineAssignedNumber = some 13 := rfl

/-- This specification does not require fargo. -/
theorem fargo_not_required : fargoRequiredByThisSpec = false := rfl

theorem sequential_identity_ok :
    IdentityKind.ok .sequentialInteger = true := rfl

theorem hash_as_primary_identity_not_ok :
    IdentityKind.ok .hashDigest = false := rfl

theorem language_id_well_formed_in_range :
    LanguageId.wellFormed languageIdInRange = true := by
  decide

theorem language_id_out_of_range_not_well_formed :
    LanguageId.wellFormed languageIdOutOfRange = false := by
  decide

theorem word_id_well_formed_in_range :
    WordId.wellFormed wordIdInRange = true := by
  decide

theorem word_id_out_of_range_not_well_formed :
    WordId.wellFormed wordIdOutOfRange = false := by
  decide

theorem auxiliary_index_allowed_ok :
    auxiliaryIndexAllowed.ok = true := by
  decide

theorem mash_auxiliary_replaces_sequential_not_ok :
    mashAuxiliaryReplacesSequential.ok = false := by
  decide

theorem mash_auxiliary_replaces_sequential_is_false
    (h : mashAuxiliaryReplacesSequential.ok = true) : False := by
  simp [mash_auxiliary_replaces_sequential_not_ok] at h

theorem language_id_is_64_bit : languageIdBitWidth = 64 := rfl

theorem word_id_is_64_bit : wordIdBitWidth = 64 := rfl

theorem language_capacity_is_2_pow_64 :
    languageIdCapacity = 2 ^ 64 := rfl

theorem word_capacity_is_2_pow_64 : wordIdCapacity = 2 ^ 64 := rfl

theorem combined_capacity :
    languageIdCapacity * wordIdCapacity = (2 ^ 64) * (2 ^ 64) := rfl

/-- Next unused WordID is sequential, not a hash of surface text. -/
theorem assign_word_id_sequential (n : Nat) :
    (assignWordId n).value = n := rfl

theorem exactly_three_provenance_tags : Provenance.all.length = 3 := rfl

theorem rosetta_sequential_ok :
    rosettaCanonical.identityOk .sequentialInteger = true := rfl

theorem rosetta_hash_identity_not_ok :
    rosettaCanonical.identityOk .hashDigest = false := rfl

theorem same_config_same_emit
    (c1 c2 : PipelineConfig) (source : List StreamToken)
    (target : LanguageId) (h : c1 = c2) :
    emit c1 source target = emit c2 source target := by
  subst h
  rfl

theorem emit_does_not_use_hash_identity :
    emitUsesHashIdentity = false := rfl

theorem missing_mapping_emits_named_hole :
    missingMappingEmitsNamedHoleOk = true := by
  decide

theorem missing_mapping_fails :
    missingMappingFailsOk = true := by
  decide

theorem named_hole_does_not_invent_hash :
    (EmitOutcome.namedHole ⟨99⟩).inventsHashIdentity = false := rfl

theorem fail_token_does_not_invent_hash :
    (EmitOutcome.failToken ⟨99⟩).inventsHashIdentity = false := rfl

theorem neural_reduced_acceptable : neuralReduced.acceptable = true := by
  decide

theorem neural_not_reduced_not_acceptable :
    neuralNotReduced.acceptable = false := by
  decide

theorem lean_prove_neural_is_should_not_must :
    leanProveBeforeAuthoritativeRequiredForConformance = false := rfl

theorem nl_provisional_ok : nlProvisional.ok = true := by decide

theorem nl_proven_ok : nlProven.ok = true := by decide

theorem nl_high_confidence_ok : nlHighConfidence.ok = true := by decide

theorem nl_unmarked_not_ok : nlUnmarked.ok = false := by decide

theorem nl_optional :
    naturalLanguageRequiredForConformance = false := rfl

theorem systems_lean_file_correct :
    systemsLeanFileOk systemsLeanFileCorrect = true := rfl

theorem wrong_systems_lean_file_fails :
    systemsLeanFileOk "0003_systems_lean.md" = false := rfl

theorem durable_canonical_ok : durableCanonical.ok = true := by decide

theorem durable_wrong_store_not_ok : durableWrongStore.ok = false := by
  decide

theorem durable_wrong_file_not_ok : durableWrongFile.ok = false := by decide

theorem safety_canonical_ok : safetyCanonical.ok = true := by decide

theorem safety_gc_not_ok : safetyGc.ok = false := by decide

theorem safety_missing_compcert_still_ok :
    safetyMissingCompCert.ok = true := by
  decide

theorem safety_missing_bootstrap_not_ok :
    safetyMissingBootstrap.ok = false := by
  decide

theorem safety_subset_typecheck_not_ok :
    safetySubsetTypecheck.ok = false := by
  decide

theorem safety_residual_does_not_substitute :
    safetyResidualSubstitutes.ok = false := by
  decide

theorem representation_canonical_ok :
    representationCanonical.ok = true := by
  decide

theorem representation_hashed_not_ok :
    representationHashed.ok = false := by
  decide

theorem canonical_product_conforms :
    canonicalProduct.conforms = true := by decide

theorem hashing_primary_identity_does_not_conform :
    productHashed.conforms = false := by decide

theorem hashing_rosetta_identity_does_not_conform :
    productHashedRosetta.conforms = false := by decide

theorem wrong_systems_lean_file_does_not_conform :
    productWrongSystemsLeanFile.conforms = false := by decide

theorem unreduced_neural_does_not_conform :
    productUnreducedNeural.conforms = false := by decide

theorem unmarked_nl_does_not_conform :
    productUnmarkedNl.conforms = false := by decide

theorem provisional_nl_still_conforms :
    productProvisionalNl.conforms = true := by decide

theorem missing_compcert_still_conforms :
    productMissingCompCert.conforms = true := by decide

theorem residual_substitute_does_not_conform :
    productResidualSubstitutes.conforms = false := by decide

theorem wrong_store_does_not_conform :
    productWrongStore.conforms = false := by decide

theorem canonical_integration_conforms :
    canonicalIntegration.conformingIntegration = true := by decide

theorem mash_claimed_integration_neural_while_symbolic_is_false :
    mashNeuralWhileSymbolicCan.conformingIntegration = false := by decide

theorem mash_claimed_neural_while_symbolic_can_is_false
    (h : mashNeuralWhileSymbolicCan.conformingIntegration = true) : False := by
  simp [mash_claimed_integration_neural_while_symbolic_is_false] at h

theorem mash_spend_neural_when_symbolic_can_is_false :
    mashSpendNeuralWhenSymbolicCanIsFalse := by
  intro h
  rcases h with ⟨hRep, hConf⟩
  simp [mashSpendNeuralWhenSymbolicCanAction, workIsRepeated,
    HarnessAction.conforming] at hRep hConf

theorem canonical_harness_action_conforms :
    canonicalHarnessAction.conforming = true := by
  decide

theorem neural_when_symbolic_cannot_conforms :
    neuralWhenSymbolicCannotAction.conforming = true := by
  decide

theorem mash_harness_action_does_not_conform :
    mashSpendNeuralWhenSymbolicCanAction.conforming = false := by
  decide

theorem conforming_when_symbolic_can_does_not_spend_neural
    (a : HarnessAction)
    (hConf : a.conforming = true)
    (hSym : a.symbolicCanComplete = true) :
    a.neuralSpend = false := by
  unfold HarnessAction.conforming workIsRepeated at hConf
  rw [hSym] at hConf
  simp at hConf
  exact hConf

theorem mash_symbolic_not_exposed_is_false :
    mashSymbolicNotExposed.conformingIntegration = false := by
  decide

theorem claimed_integration_that_uses_neural_while_symbolic_can
    (c : IntegrationClaim)
    (hClaim : c.integrationClaimed = true)
    (hNeural : c.neuralUsedOnlyWhenSymbolicCannot = false)
    (hConf : c.conformingIntegration = true) : False := by
  simp [IntegrationClaim.conformingIntegration, hClaim, hNeural] at hConf

theorem translation_only_is_not_claimed_integration :
    translationOnlyNoHarness.conformingIntegration = false := by decide

theorem training_substitute_does_not_conform :
    integrationTrainingSubstitutes.conformingIntegration = false := by decide

theorem unreduced_tool_improvement_does_not_conform :
    integrationUnreducedToolImprovement.conformingIntegration = false := by
  decide

theorem symbolic_not_deterministic_does_not_conform :
    integrationSymbolicNotDeterministic.conformingIntegration = false := by
  decide

theorem mash_claimed_not_systems_lean_is_false :
    mashClaimedNeuralGatedNotSystemsLean.conformingIntegration = false := by
  decide

theorem mash_claimed_not_systems_lean_is_false_as_false
    (h : mashClaimedNeuralGatedNotSystemsLean.conformingIntegration = true) :
    False := by
  simp [mash_claimed_not_systems_lean_is_false] at h

theorem canonical_product_without_integration_claim_conforms :
    canonicalProduct.conforms = true := by decide

theorem product_claiming_mash_not_systems_lean_does_not_conform :
    productClaimedNotSystemsLean.conforms = false := by decide

theorem product_claiming_canonical_integration_conforms :
    productCanonicalIntegration.conforms = true := by decide

/-- Clause 4.7.2 is informative. -/
theorem clause_472_is_informative :
    clause472IsInformative = true :=
  rfl

/-- Clause 4.7.2 does not add a requirement. -/
theorem clause_472_adds_no_requirement :
    clause472AddsRequirement = false :=
  rfl

/-- Claiming Clause 4.7.2 is a requirement yields False. -/
theorem mash_clause_472_required_is_false :
    mashClause472RequiredIsFalse := by
  intro h
  exact Bool.noConfusion h

theorem clause_472_points_at_clause_47_item_4 :
    clause472PointsAtClause47Item4 = true :=
  rfl

theorem clause_472_points_at_clause_47_item_6 :
    clause472PointsAtClause47Item6 = true :=
  rfl

theorem clause_47_item_4_remains_requirement :
    clause47Item4RemainsRequirement = true :=
  rfl

theorem clause_47_item_6_remains_requirement :
    clause47Item6RemainsRequirement = true :=
  rfl

theorem word_id_plus_later_case_is_goal :
    wordIdPlusLaterCaseIsGoal = true :=
  rfl

theorem word_id_plus_later_case_is_not_result :
    wordIdPlusLaterCaseIsResult = false :=
  rfl

theorem identifier_translation_across_naming_styles_is_goal :
    identifierTranslationAcrossNamingStylesIsGoal = true :=
  rfl

theorem identifier_translation_across_naming_styles_is_not_result :
    identifierTranslationAcrossNamingStylesIsResult = false :=
  rfl

theorem concept_search_across_case_styles_is_goal :
    conceptSearchAcrossCaseStylesIsGoal = true :=
  rfl

theorem concept_search_across_case_styles_is_not_result :
    conceptSearchAcrossCaseStylesIsResult = false :=
  rfl

theorem compact_code_views_are_goal :
    compactCodeViewsAreGoal = true :=
  rfl

theorem compact_code_views_are_not_result :
    compactCodeViewsAreResult = false :=
  rfl

theorem later_case_operation_is_not_specified :
    laterCaseOperationSpecified = false :=
  rfl

theorem clause_472_does_not_claim_harness_already_does_this_work :
    clause472ClaimsHarnessAlreadyDoesThisWork = false :=
  rfl

theorem clause_472_does_not_claim_shipped_harness_result :
    clause472ClaimsShippedHarnessResult = false :=
  rfl

theorem clause_472_is_not_conjunct_of_conforming_integration :
    clause472IsConjunctOfConformingIntegration = false :=
  rfl

theorem clause_472_is_not_conjunct_of_claimed_product_conforms :
    clause472IsConjunctOfClaimedProductConforms = false :=
  rfl

/-- Canonical product still conforms when 4.7.2 exists as a goal. -/
theorem canonical_product_still_conforms_with_clause_472_as_goal :
    canonicalProduct.conforms = true ∧
      productCanonicalIntegration.conforms = true ∧
      wordIdPlusLaterCaseIsGoal = true ∧
      clause472AddsRequirement = false := by
  decide

theorem requires_science_cycle : requiresScienceCycle = true :=
  rfl

theorem tests_alone_are_not_sufficient :
    testsAloneAreSufficient = false :=
  rfl

theorem tests_without_model_does_not_conform :
    testsWithoutModelDoesNotConform :=
  rfl

theorem model_and_proofs_without_experiments_does_not_conform :
    modelAndProofsWithoutExperimentsDoesNotConform :=
  rfl

theorem complete_science_conforms : completeScienceConforms :=
  rfl

/-- Clause 4.8: the Supercompiler is a symbolic set of rules. -/
theorem supercompiler_is_symbolic_rule_set :
    supercompilerIsSymbolicRuleSet = true :=
  rfl

/-- Clause 4.8: Lean proofs keep the rules and their concepts consistent. -/
theorem lean_proofs_keep_rules_consistent :
    leanProofsKeepRulesConsistent = true :=
  rfl

/-- Clause 4.8: byte identity of emit is not claimed to already hold. -/
theorem delta_loop_byte_identity_not_claimed :
    deltaLoopByteIdentityHolds = false :=
  rfl

/-- Claiming the delta loop has already established byte identity yields False. -/
theorem mash_delta_loop_byte_identity_holds_is_false :
    mashDeltaLoopByteIdentityHoldsIsFalse := by
  intro h
  exact Bool.noConfusion h

/-- Clause 4.8: the neural step does not accept a rule without a Lean consistency proof. -/
theorem neural_does_not_accept_rule_without_lean_proof :
    neuralAcceptsRuleWithoutLeanProof = false :=
  rfl

/-- Claiming the neural step may accept a rule without a Lean consistency proof yields False. -/
theorem mash_neural_accepts_rule_without_lean_proof_is_false :
    mashNeuralAcceptsRuleWithoutLeanProofIsFalse := by
  intro h
  exact Bool.noConfusion h

/-- An objective of both is allowed. -/
theorem objective_both_allowed :
    objectiveAllowed .both = true := by
  decide

/-- An objective of either security or performance is allowed. -/
theorem objective_either_allowed :
    eitherObjectiveAllowed = true := by
  decide

/-- Security alone as the only permitted objective is not accepted. -/
theorem security_alone_is_not_only_permitted_objective :
    securityAloneIsOnlyPermittedObjective = false :=
  rfl

/-- Claiming the objective must be security alone yields False. -/
theorem mash_security_alone_must_is_false :
    mashSecurityAloneMustIsFalse := by
  intro h
  exact Bool.noConfusion h

/-- Performance alone as the only permitted objective is not accepted. -/
theorem performance_alone_is_not_only_permitted_objective :
    performanceAloneIsOnlyPermittedObjective = false :=
  rfl

/-- Claiming the objective must be performance alone yields False. -/
theorem mash_performance_alone_must_is_false :
    mashPerformanceAloneMustIsFalse := by
  intro h
  exact Bool.noConfusion h

theorem exactly_one_reference_compiler_is_not_the_claim :
    exactlyOneReferenceCompiler = false :=
  rfl

/-- Claiming there is exactly one reference compiler yields False. -/
theorem mash_exactly_one_reference_compiler_is_false :
    mashExactlyOneReferenceCompilerIsFalse := by
  intro h
  exact Bool.noConfusion h

theorem five_named_compilers_are_in_the_major_set :
    majorCompilerInSet .ccomp = true ∧
      majorCompilerInSet .compCertTso = true ∧
      majorCompilerInSet .gcc = true ∧
      majorCompilerInSet .llvm = true ∧
      majorCompilerInSet .cc = true :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem major_compiler_set_is_not_closed :
    majorCompilerSetClosed = false :=
  rfl

theorem quirk_list_is_not_specified :
    quirkListSpecified = false :=
  rfl

theorem being_a_reference_target_does_not_satisfy_clause42_item6 :
    beingAReferenceTargetSatisfiesClause42Item6 = false :=
  rfl

theorem specs_complement_each_other :
    specsComplementEachOther = true :=
  rfl

theorem security_and_performance_are_not_the_same_priority :
    securityAndPerformanceSamePriority = false :=
  rfl

/-- Claiming specification 0004 replaces specification 0002 yields False. -/
theorem mash_spec_0004_replaces_spec_0002_is_false :
    mashSpec0004ReplacesSpec0002IsFalse := by
  intro h
  exact Bool.noConfusion h

/-- Claiming specification 0006 replaces specification 0004 yields False. -/
theorem mash_spec_0006_replaces_spec_0004_is_false :
    mashSpec0006ReplacesSpec0004IsFalse := by
  intro h
  exact Bool.noConfusion h

end Sssss
