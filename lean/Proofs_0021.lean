/-
  PROOFS for numbered specification 0021 Slix.

  This module is not the specification. It imports SlixSpec
  and the sibling line encoding «0021_Slix» and establishes the
  propositions those modules state.
  Numbered markdown remains the contract humans read.
  Lean proofs are not the specification. A mash of encodings and
  proofs stays False. A conforming Slix is not claimed.
  Sibling payloads peel to index 0 and use a take of 1.
  This file does not set maxRecDepth.
-/

import SlixSpec
import «0021_Slix»

namespace Proofs_0021

open SlixSpec

/-- SpecProofs uses `.2` as `«0021_Slix».markedAsProof = false`. -/
theorem encoding_is_not_proof :
    «0021_Slix».markedAsSpecEncoding = true ∧
      «0021_Slix».markedAsProof = false :=
  ⟨rfl, rfl⟩

theorem slix_spec_encoding_is_not_proof :
    markedAsSpecEncoding = true ∧ markedAsProof = false :=
  ⟨rfl, rfl⟩

theorem live_split :
    liveContainsSpecEncodings = true ∧
      liveContainsProofsOfThoseEncodings = false :=
  ⟨rfl, rfl⟩

theorem slix_spec_number_is_21 :
    slixSpecNumber = 21 :=
  rfl

/-- SpecProofs uses this as `«0021_Slix».specNumber = 21`. -/
theorem spec_number_is_21 : «0021_Slix».specNumber = 21 := rfl

theorem slix_spec_number_field : specNumber = 21 := rfl

theorem spec_numbers_agree :
    slixSpecNumber = specNumber :=
  rfl

theorem spec_file_is_0021_slix :
    specFileName = "0021_Slix.md" :=
  rfl

theorem product_name_is_slix :
    productName = "Slix" :=
  rfl

theorem spec_version_is_020 : specVersion = "0.2.0" := rfl

theorem spec_version_date : specVersionDate = "20261230" := rfl

theorem spec_is_not_0020 : specNumber ≠ 20 := by decide

theorem spec_is_not_0018 : specNumber ≠ 18 := by decide

theorem spec_is_not_0022 : specNumber ≠ 22 := by decide

theorem spec_identity_holds : specIdentity :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem proof_module_is_proofs_0021 :
    proofModuleName = "Proofs_0021" :=
  rfl

theorem spec_encoding_module_is_slix_spec :
    specEncodingModuleName = "SlixSpec" :=
  rfl

theorem sibling_encoding_file_name :
    siblingEncodingFileName = "0021_Slix.lean" :=
  rfl

theorem proof_module_distinct :
    proofModuleName ≠ siblingEncodingFileName := by
  decide

theorem conforming_slix_not_claimed :
    conformingSlixClaimed = false :=
  rfl

theorem repository_does_not_ship_slix :
    repositoryShipsSlix = false :=
  rfl

theorem host_agnostic : hostAgnostic := ⟨rfl, rfl⟩

theorem names_no_builder_host : namesBuilderHost = false := rfl

theorem names_no_laptop : namesLaptop = false := rfl

theorem systems_lean_file :
    systemsLeanSpecFileName = "0002_Systems_Lean.md" :=
  rfl

theorem anunnaki_file :
    anunnakiSpecFileName = "0014_Anunnaki_Encoding.md" :=
  rfl

theorem draconian_file :
    draconianSpecFileName = "0022_Draconian_Spatial_Encoding.md" :=
  rfl

theorem surmount_app_file :
    surmountAppSpecFileName = "0018_Surmount_App.md" :=
  rfl

theorem systems_lean_is_type_theory :
    systemsLeanIsTypeTheory = true :=
  rfl

theorem anunnaki_is_frequency_ranked_text_and_metadata_bitstreams :
    anunnakiIsFrequencyRankedTextAndMetadataBitstreams = true :=
  rfl

theorem draconian_clause_41_one_dimensional_intervals :
    draconianClause41OneDimensionalIntervals = true :=
  rfl

theorem draconian_clause_42_two_dimensional_nested_squares :
    draconianClause42TwoDimensionalNestedSquares = true :=
  rfl

theorem draconian_clause_43_three_dimensional_octree_volumes :
    draconianClause43ThreeDimensionalOctreeVolumes = true :=
  rfl

theorem draconian_clause_44_four_dimensional_spacetime_and_versioned_hierarchies :
    draconianClause44FourDimensionalSpacetimeAndVersionedHierarchies = true :=
  rfl

theorem draconian_clause_45_slix_store_and_derivation_layouts :
    draconianClause45SlixStoreAndDerivationLayouts = true :=
  rfl

theorem surmount_app_is_standalone_os_bootstrap_target :
    surmountAppIsStandaloneOsBootstrapTarget = true :=
  rfl

theorem standalone_os_bootstrap_not_claimed :
    standaloneOsBootstrapClaimed = false :=
  rfl

theorem mash_encodings_and_proofs_does_not_conform :
    mashEncodingsAndProofsConforms = false :=
  rfl

theorem unlicense_via_spec_0009 :
    unlicenseViaSpec0009 = true :=
  rfl

theorem lix_systems_pinned : lixSystemsPinned = true := rfl

theorem lix_systems_is_form1_pin_under_ref :
    lixSystemsIsForm1PinUnderRef = true :=
  rfl

theorem lix_systems_named_prior_art_in_residual :
    lixSystemsNamedPriorArtInResidual = true :=
  rfl

theorem clause41_systems_lean_type_theory :
    clause41SystemsLeanTypeTheory :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause41_holds : clause41Holds = true := rfl

theorem clause42_anunnaki_language_encoding :
    clause42AnunnakiLanguageEncoding :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem clause42_holds : clause42Holds = true := rfl

theorem clause43_draconian_spatial_encoding :
    clause43DraconianSpatialEncoding :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause43_holds : clause43Holds = true := rfl

theorem clause44_surmount_app_bootstrap :
    clause44SurmountAppBootstrap :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause44_holds : clause44Holds = true := rfl

theorem mashed_is_nonconforming : mashedIsNonconformingThisRepo :=
  rfl

theorem mashed_hides_split : hidesSplit mashedFixture = true := rfl

theorem separate_spec_encoding_conforms :
    conformingThisRepo specEncodingFixture = true :=
  rfl

theorem separate_proof_conforms :
    conformingThisRepo proofFixture = true :=
  rfl

theorem mash_spec_and_proof_is_false : mashSpecAndProofIsFalse := by
  intro h
  cases h

theorem mash_conforming_slix_claimed_is_false :
    mashConformingSlixClaimedIsFalse := by
  intro h
  exact Bool.noConfusion h

theorem mash_standalone_os_bootstrap_claimed_is_false :
    mashStandaloneOsBootstrapClaimedIsFalse := by
  intro h
  exact Bool.noConfusion h

theorem mash_products_never_started_is_false :
    mashProductsNeverStartedIsFalse := by
  intro h
  exact Bool.noConfusion h

theorem this_repo_separates : thisRepoSeparates :=
  ⟨by decide, by decide, by decide, rfl, rfl, rfl, rfl, rfl⟩

theorem clause45_unlicense_and_formal_vibefication_split :
    clause45UnlicenseAndFormalVibeficationSplit :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, this_repo_separates,
    mashed_is_nonconforming⟩

theorem clause45_holds : clause45Holds = true := rfl

theorem clause46_host_lock : clause46HostLock := ⟨rfl, rfl⟩

theorem clause46_holds : clause46Holds = true := rfl

theorem markdown_is_not_the_product :
    markdownIsNotTheProduct = true :=
  rfl

theorem products_not_claimed_never_started :
    productsClaimedNeverStarted = false :=
  rfl

theorem required_conformance : requiredConformance :=
  ⟨clause41_systems_lean_type_theory,
    clause42_anunnaki_language_encoding,
    clause43_draconian_spatial_encoding,
    clause44_surmount_app_bootstrap,
    clause45_unlicense_and_formal_vibefication_split,
    clause46_host_lock,
    spec_identity_holds,
    this_repo_separates,
    rfl,
    rfl,
    rfl,
    rfl,
    rfl,
    host_agnostic⟩

theorem required_conformance_holds :
    requiredConformanceHolds = true :=
  rfl

private theorem natAddOneAdd (a b : Nat) : a + 1 + b = a + (b + 1) := by
  rw [Nat.add_assoc, Nat.add_comm 1 b, ← Nat.add_assoc]

private theorem length_take_add_drop {α : Type _} (xs : List α) (n : Nat) :
    xs.length = (xs.take n).length + (xs.drop n).length := by
  induction xs generalizing n with
  | nil =>
    cases n <;> rfl
  | cons a xs ih =>
    cases n with
    | zero =>
      simp only [List.take, List.drop]
      rw [List.length_nil]
      exact (Nat.zero_add ((a :: xs).length)).symm
    | succ n =>
      simp only [List.take, List.drop, List.length_cons]
      rw [ih n]
      exact (natAddOneAdd (xs.take n).length (xs.drop n).length).symm

private theorem length_eq_take_drop {α : Type _} (xs : List α) (n k : Nat)
    (hn : (xs.take n).length = n)
    (hk : (xs.drop n).length = k) :
    xs.length = n + k := by
  rw [length_take_add_drop xs n, hn, hk]

private theorem array_len_take_drop {α : Type _} (xs : Array α) (n k : Nat)
    (hn : (xs.toList.take n).length = n)
    (hk : (xs.toList.drop n).length = k) :
    xs.size = n + k := by
  change xs.toList.length = n + k
  exact length_eq_take_drop xs.toList n k hn hk

private theorem drop_length_of_length {α : Type _} (xs : List α) (n k : Nat)
    (h : xs.length = n + k) :
    (xs.drop n).length = k := by
  rw [List.length_drop, h, Nat.add_sub_cancel_left]

private theorem add_three_chunk_sizes {n m k : Nat}
    (hn : n = 200) (hm : m = 200) (hk : k = 14) :
    n + m + k = 200 + 200 + 14 := by
  rw [hn, hm, hk]

/-- 200 = 6 times 32 plus 8. Each hypothesis is a take of 32 or a remainder of 8. -/
private theorem list_len_200 {α : Type _} (xs : List α)
    (h0 : (xs.take 32).length = 32)
    (h1 : ((xs.drop 32).take 32).length = 32)
    (h2 : (((xs.drop 32).drop 32).take 32).length = 32)
    (h3 : ((((xs.drop 32).drop 32).drop 32).take 32).length = 32)
    (h4 : (((((xs.drop 32).drop 32).drop 32).drop 32).take 32).length = 32)
    (h5 : ((((((xs.drop 32).drop 32).drop 32).drop 32).drop 32).take 32).length = 32)
    (h6 : ((((((xs.drop 32).drop 32).drop 32).drop 32).drop 32).drop 32).length = 8) :
    xs.length = 200 := by
  have s0 : (200 : Nat) = 32 + 168 := by decide
  have s1 : (168 : Nat) = 32 + 136 := by decide
  have s2 : (136 : Nat) = 32 + 104 := by decide
  have s3 : (104 : Nat) = 32 + 72 := by decide
  have s4 : (72 : Nat) = 32 + 40 := by decide
  have s5 : (40 : Nat) = 32 + 8 := by decide
  rw [s0]
  apply length_eq_take_drop (n := 32) (k := 168) (hn := h0)
  rw [s1]
  apply length_eq_take_drop (n := 32) (k := 136) (hn := h1)
  rw [s2]
  apply length_eq_take_drop (n := 32) (k := 104) (hn := h2)
  rw [s3]
  apply length_eq_take_drop (n := 32) (k := 72) (hn := h3)
  rw [s4]
  apply length_eq_take_drop (n := 32) (k := 40) (hn := h4)
  rw [s5]
  exact length_eq_take_drop (n := 32) (k := 8) (hn := h5) (hk := h6)

/-- 14 is under 32. One take of 14 and an empty drop. -/
private theorem list_len_14 {α : Type _} (xs : List α)
    (h0 : (xs.take 14).length = 14)
    (h1 : (xs.drop 14).length = 0) :
    xs.length = 14 := by
  have s0 : (14 : Nat) = 14 + 0 := by decide
  rw [s0]
  exact length_eq_take_drop (n := 14) (k := 0) (hn := h0) (hk := h1)

private theorem array_size_200 {α : Type _} (xs : Array α)
    (h0 : (xs.toList.take 32).length = 32)
    (h1 : ((xs.toList.drop 32).take 32).length = 32)
    (h2 : (((xs.toList.drop 32).drop 32).take 32).length = 32)
    (h3 : ((((xs.toList.drop 32).drop 32).drop 32).take 32).length = 32)
    (h4 : (((((xs.toList.drop 32).drop 32).drop 32).drop 32).take 32).length = 32)
    (h5 : ((((((xs.toList.drop 32).drop 32).drop 32).drop 32).drop 32).take 32).length = 32)
    (h6 : ((((((xs.toList.drop 32).drop 32).drop 32).drop 32).drop 32).drop 32).length = 8) :
    xs.size = 200 := by
  change xs.toList.length = 200
  exact list_len_200 xs.toList h0 h1 h2 h3 h4 h5 h6

private theorem array_size_14 {α : Type _} (xs : Array α)
    (h0 : (xs.toList.take 14).length = 14)
    (h1 : (xs.toList.drop 14).length = 0) :
    xs.size = 14 := by
  change xs.toList.length = 14
  exact list_len_14 xs.toList h0 h1

/--
  One `decide` on all 414 joined lines recurses past the limit.
  Public `encodedLines` is three chunks, 200 + 200 + 14.
  `Array.size_append` twice yields that sum. Private chunk names stay out of this source.
  200 is 6 times 32 plus 8. 14 is one take of 14. Each list `decide` sees at most 32 cells.
-/
theorem encoded_chunks_200_200_14 :
    «0021_Slix».encodedLines.size = 200 + 200 + 14 := by
  unfold «0021_Slix».encodedLines
  rw [Array.size_append, Array.size_append]
  apply add_three_chunk_sizes
  · apply array_size_200
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
  · apply array_size_200
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
  · apply array_size_14
    · decide
    · decide

theorem encoded_size : «0021_Slix».encodedLines.size = 414 := by
  have hsum : (200 + 200 + 14) = 414 := by decide
  rw [encoded_chunks_200_200_14, hsum]

theorem line_count_matches_array :
    «0021_Slix».lineCount = «0021_Slix».encodedLines.size := by
  unfold «0021_Slix».lineCount
  rfl

theorem line_count_is_414 :
    «0021_Slix».lineCount = 414 := by
  unfold «0021_Slix».lineCount
  exact encoded_size

private theorem getElem?_zero_of_take_one {α : Type _} (xs : List α) (x : α)
    (h : xs.take 1 = [x]) :
    xs[0]? = some x := by
  cases xs with
  | nil =>
    simp [List.take] at h
  | cons a as =>
    have ht : (a :: as).take 1 = [a] := rfl
    have hx : a = x := List.head_eq_of_cons_eq (ht.symm.trans h)
    subst hx
    rfl

/--
  Index 0 peels to a take of 1 after the public join, not one `rfl` on the whole array.
  Not a take of 32 of `MdLine`.
-/
theorem sibling_first_line :
    «0021_Slix».encodedLines[0]? =
      some { number := 1, text := "# Slix" } := by
  rw [← Array.getElem?_toList]
  unfold «0021_Slix».encodedLines
  rw [Array.toList_append, Array.toList_append]
  apply getElem?_zero_of_take_one
  decide

end Proofs_0021
