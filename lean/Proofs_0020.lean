/-
  PROOFS for numbered specification 0020 SUDAX.

  This module is not the specification. It imports SudaxSpec
  and the sibling line encoding «0020_SUDAX» and establishes the
  propositions those modules state.
  Numbered markdown remains the contract humans read.
  Lean proofs are not the specification. A mash of encodings and
  proofs stays False. A conforming SUDAX is not claimed.
-/

import SudaxSpec
import «0020_SUDAX»

namespace Proofs_0020

open SudaxSpec

theorem encoding_is_not_proof :
    markedAsSpecEncoding = true ∧ markedAsProof = false :=
  ⟨rfl, rfl⟩

theorem live_split :
    liveContainsSpecEncodings = true ∧
      liveContainsProofsOfThoseEncodings = false :=
  ⟨rfl, rfl⟩

theorem sudax_spec_number_is_20 :
    sudaxSpecNumber = 20 :=
  rfl

theorem spec_number_is_20 : specNumber = 20 := rfl

theorem spec_numbers_agree :
    sudaxSpecNumber = specNumber :=
  rfl

theorem spec_file_is_0020_sudax :
    specFileName = "0020_SUDAX.md" :=
  rfl

theorem product_name_is_sudax :
    productName = "SUDAX" :=
  rfl

theorem spec_version_is_010 : specVersion = "0.1.0" := rfl

theorem spec_version_date : specVersionDate = "20261228" := rfl

theorem spec_is_not_0018 : specNumber ≠ 18 := by decide

theorem spec_is_not_0015 : specNumber ≠ 15 := by decide

theorem spec_is_not_0014 : specNumber ≠ 14 := by decide

theorem spec_identity_holds : specIdentity :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem proof_module_is_proofs_0020 :
    proofModuleName = "Proofs_0020" :=
  rfl

theorem spec_encoding_module_is_sudax_spec :
    specEncodingModuleName = "SudaxSpec" :=
  rfl

theorem sibling_encoding_file_name :
    siblingEncodingFileName = "0020_SUDAX.lean" :=
  rfl

theorem proof_module_distinct :
    proofModuleName ≠ siblingEncodingFileName := by
  decide

theorem conforming_sudax_not_claimed :
    conformingSudaxClaimed = false :=
  rfl

theorem repository_does_not_ship_sudax :
    repositoryShipsSudax = false :=
  rfl

theorem host_agnostic : hostAgnostic := ⟨rfl, rfl⟩

theorem names_no_builder_host : namesBuilderHost = false := rfl

theorem names_no_laptop : namesLaptop = false := rfl

theorem toon_first_envelope : toonFirstEnvelope = true := rfl

theorem toon_is_not_session_socket_wire :
    toonIsSessionSocketWire = false :=
  rfl

theorem cites_session_bus_0015 : citesSessionBus0015 = true := rfl

theorem cites_anunnaki_0014 : citesAnunnaki0014 = true := rfl

theorem mcp_named_boundary_owned_by_0015_residual :
    mcpNamedBoundaryOwnedBy0015Residual = true :=
  rfl

theorem mcp_not_owned_here : mcpOwnedByThisSpecification = false := rfl

theorem restates_no_0015_socket_fields :
    restates0015SocketFields = false :=
  rfl

theorem restates_no_0014_bitstream_must :
    restates0014BitstreamMust = false :=
  rfl

theorem pins_toon_under_ref : pinsToonUnderRef = true := rfl

theorem pins_postcard_under_ref : pinsPostcardUnderRef = true := rfl

theorem pins_mcp_under_ref : pinsMcpUnderRef = true := rfl

theorem rust_is_first_implementation_language :
    rustIsFirstImplementationLanguage = true :=
  rfl

theorem implementation_language_is_rust :
    implementationLanguage = "Rust" :=
  rfl

theorem compact_rust_first : compactRustFirst = true := rfl

theorem catfooding_required : catfoodingRequired = true := rfl

theorem deterministic_replay_required :
    deterministicReplayRequired = true :=
  rfl

theorem evals_required : evalsRequired = true := rfl

theorem clause41_experience_improves_itself :
    clause41ExperienceImprovesItself :=
  ⟨rfl, rfl, rfl, rfl⟩

theorem clause41_holds : clause41Holds = true := rfl

theorem clause42_compact_rust_first : clause42CompactRustFirst :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem clause42_holds : clause42Holds = true := rfl

theorem clause43_toon_first_envelope : clause43ToonFirstEnvelope :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem clause43_holds : clause43Holds = true := rfl

theorem clause44_session_bus_cite : clause44SessionBusCite :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause44_holds : clause44Holds = true := rfl

theorem clause45_mcp_named_boundary : clause45McpNamedBoundary :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem clause45_holds : clause45Holds = true := rfl

theorem clause46_anunnaki_codec_boundary :
    clause46AnunnakiCodecBoundary :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause46_holds : clause46Holds = true := rfl

theorem clause47_deterministic_replay_and_evals :
    clause47DeterministicReplayAndEvals :=
  ⟨rfl, rfl, rfl, rfl⟩

theorem clause47_holds : clause47Holds = true := rfl

theorem clause48_catfooding : clause48Catfooding := ⟨rfl, rfl⟩

theorem clause48_holds : clause48Holds = true := rfl

theorem clause49_host_lock : clause49HostLock := ⟨rfl, rfl⟩

theorem clause49_holds : clause49Holds = true := rfl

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

theorem mash_conforming_sudax_claimed_is_false :
    mashConformingSudaxClaimedIsFalse := by
  intro h
  exact Bool.noConfusion h

theorem this_repo_separates : thisRepoSeparates :=
  ⟨by decide, by decide, by decide, rfl, rfl, rfl, rfl⟩

theorem clause410_formal_vibefication_split :
    clause410FormalVibeficationSplit :=
  ⟨this_repo_separates, mashed_is_nonconforming⟩

theorem clause410_holds : clause410Holds = true := rfl

theorem clause411_license : clause411License :=
  ⟨rfl, rfl, rfl, rfl⟩

theorem clause411_holds : clause411Holds = true := rfl

theorem clause412_named_gate_cite : clause412NamedGateCite :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause412_holds : clause412Holds = true := rfl

theorem markdown_is_not_the_product :
    markdownIsNotTheProduct = true :=
  rfl

theorem products_not_claimed_never_started :
    productsClaimedNeverStarted = false :=
  rfl

theorem required_conformance : requiredConformance :=
  ⟨clause41_experience_improves_itself,
    clause42_compact_rust_first,
    clause43_toon_first_envelope,
    clause44_session_bus_cite,
    clause45_mcp_named_boundary,
    clause46_anunnaki_codec_boundary,
    clause47_deterministic_replay_and_evals,
    clause48_catfooding,
    clause49_host_lock,
    clause410_formal_vibefication_split,
    clause411_license,
    clause412_named_gate_cite,
    spec_identity_holds,
    this_repo_separates,
    rfl,
    host_agnostic⟩

theorem required_conformance_holds :
    requiredConformanceHolds = true :=
  rfl

theorem sibling_marked_encoding :
    «0020_SUDAX».markedAsSpecEncoding = true :=
  rfl

theorem sibling_not_proof : «0020_SUDAX».markedAsProof = false := rfl

theorem sibling_spec_number : «0020_SUDAX».specNumber = 20 := rfl

theorem sibling_file :
    «0020_SUDAX».specFileName = "0020_SUDAX.md" :=
  rfl

theorem sibling_encoding_name :
    «0020_SUDAX».siblingEncodingFileName = "0020_SUDAX.lean" :=
  rfl

theorem sibling_proof_module :
    «0020_SUDAX».proofModuleName = "Proofs_0020" :=
  rfl

theorem spec_and_sibling_file_agree :
    specFileName = «0020_SUDAX».specFileName :=
  rfl

theorem spec_and_sibling_number_agree :
    specNumber = «0020_SUDAX».specNumber :=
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

private theorem add_chunk_sizes {n m : Nat} (hn : n = 200) (hm : m = 59) :
    n + m = 32 + 227 := by
  rw [hn, hm]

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

/-- 59 = 1 times 32 plus 27. Each hypothesis is a take of 32 or a remainder of 27. -/
private theorem list_len_59 {α : Type _} (xs : List α)
    (h0 : (xs.take 32).length = 32)
    (h1 : (xs.drop 32).length = 27) :
    xs.length = 59 := by
  have s0 : (59 : Nat) = 32 + 27 := by decide
  rw [s0]
  exact length_eq_take_drop (n := 32) (k := 27) (hn := h0) (hk := h1)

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
  One `rfl` or `decide` on all 259 joined lines recurses past the limit.
  Public `encodedLines` is walked as 259 = 32 + 227.
  Unfold of the public join plus `Array.toList_append` yields a `List.append` of the two chunk lists. Private chunk names stay out of this source. One `decide` on the take of 32.
  The remainder uses `List.length_drop` and the joined length (`List.length_append` of the two chunk lists) plus `259 - 32 = 227`.
  Joined length is the two chunk lengths 200 and 59, not one `decide` on 259 cells or 227 cells. 200 is 6 times 32 plus 8. 59 is 1 times 32 plus 27. Each list `decide` sees at most 32 cells.
-/
theorem encoded_size : «0020_SUDAX».encodedLines.size = 259 := by
  have h259 : (259 : Nat) = 32 + 227 := by decide
  rw [h259]
  unfold «0020_SUDAX».encodedLines
  apply array_len_take_drop _ 32 227
  · rw [Array.toList_append]
    decide
  · rw [Array.toList_append]
    apply drop_length_of_length
    rw [List.length_append]
    apply add_chunk_sizes
    · apply list_len_200
      · decide
      · decide
      · decide
      · decide
      · decide
      · decide
      · decide
    · apply list_len_59
      · decide
      · decide

theorem line_count_matches_array :
    «0020_SUDAX».lineCount = «0020_SUDAX».encodedLines.size := by
  unfold «0020_SUDAX».lineCount
  rfl

theorem line_count_is_259 :
    «0020_SUDAX».lineCount = 259 := by
  unfold «0020_SUDAX».lineCount
  exact encoded_size

/--
  First line is the take of 1 after the public join, not one `rfl` on the whole array.
-/
theorem sibling_first_line :
    «0020_SUDAX».encodedLines[0]? =
      some { number := 1, text := "# SUDAX" } := by
  rw [← Array.getElem?_toList]
  unfold «0020_SUDAX».encodedLines
  rw [Array.toList_append]
  apply getElem?_zero_of_take_one
  decide

end Proofs_0020
