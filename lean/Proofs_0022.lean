/-
  PROOFS for numbered specification 0022 Draconian Spatial Encoding.

  This module is not the specification. It imports DraconianSpatialSpec
  and establishes the propositions that module states.
  Numbered markdown remains the contract humans read.
  Lean proofs are not the specification. A mash of encodings and
  proofs stays False. A conforming encoder is not claimed.
  Sibling line identities use a take of 1 after a peel.
  This file does not set maxRecDepth.
-/

import DraconianSpatialSpec
import «0022_Draconian_Spatial_Encoding»

namespace Proofs_0022

open DraconianSpatialSpec

theorem encoding_is_not_proof :
    markedAsSpecEncoding = true ∧ markedAsProof = false :=
  ⟨rfl, rfl⟩

theorem live_split :
    liveContainsSpecEncodings = true ∧
      liveContainsProofsOfThoseEncodings = false :=
  ⟨rfl, rfl⟩

theorem draconian_spatial_spec_number_is_22 :
    draconianSpatialSpecNumber = 22 :=
  rfl

theorem spec_number_is_22 : specNumber = 22 := rfl

theorem spec_numbers_agree :
    draconianSpatialSpecNumber = specNumber :=
  rfl

theorem spec_file_is_0022_draconian_spatial_encoding :
    specFileName = "0022_Draconian_Spatial_Encoding.md" :=
  rfl

theorem product_name_is_draconian_spatial_encoding :
    productName = "Draconian Spatial Encoding" :=
  rfl

theorem spec_version_is_010 : specVersion = "0.1.0" := rfl

theorem spec_version_date : specVersionDate = "20261228" := rfl

theorem spec_is_not_0021 : specNumber ≠ 21 := by decide

theorem spec_is_not_0018 : specNumber ≠ 18 := by decide

theorem spec_is_not_0011 : specNumber ≠ 11 := by decide

theorem spec_identity_holds : specIdentity :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem proof_module_is_proofs_0022 :
    proofModuleName = "Proofs_0022" :=
  rfl

theorem spec_encoding_module_is_draconian_spatial_spec :
    specEncodingModuleName = "DraconianSpatialSpec" :=
  rfl

theorem sibling_encoding_file :
    siblingEncodingFileName = "0022_Draconian_Spatial_Encoding.lean" :=
  rfl

theorem tests_executable_is_draconian_spatial_tests :
    testsExecutableName = "draconian_spatial_tests" :=
  rfl

theorem names_no_builder_host : namesBuilderHost = false := rfl

theorem names_no_laptop : namesLaptop = false := rfl

theorem host_agnostic : hostAgnostic := ⟨rfl, rfl⟩

theorem conforming_encoder_not_claimed :
    conformingEncoderClaimed = false :=
  rfl

theorem clause41_intervals_in_one_dimension :
    clause41IntervalsInOneDimension :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause41_holds : clause41Holds = true := rfl

theorem clause42_nested_squares_in_two_dimensions :
    clause42NestedSquaresInTwoDimensions :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause42_holds : clause42Holds = true := rfl

theorem clause43_octree_volumes_in_three_dimensions :
    clause43OctreeVolumesInThreeDimensions :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause43_holds : clause43Holds = true := rfl

theorem clause44_spacetime_and_versioned_hierarchies :
    clause44SpacetimeAndVersionedHierarchies :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause44_holds : clause44Holds = true := rfl

theorem clause45_slix_store_and_derivation_layouts :
    clause45SlixStoreAndDerivationLayouts :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause45_spatial_ok : clause45SpatialOk = true := rfl

theorem clause45_holds : clause45Holds = true := rfl

theorem clause45_cites_0021_slix :
    slixSpecFileName = "0021_Slix.md" :=
  rfl

theorem clause46_nested_square_graphs_tiled_pty_and_tech_dag :
    clause46NestedSquareGraphsTiledPtyAndTechDag :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause46_holds : clause46Holds = true := rfl

theorem clause46_cites_0018 :
    surmountAppSpecFileName = "0018_Surmount_App.md" :=
  rfl

theorem clause46_cites_0011 :
    techTreeSpecFileName = "0011_Surmount_Systems_Tech_Tree.md" :=
  rfl

theorem mashed_is_nonconforming : mashedIsNonconformingThisRepo :=
  rfl

theorem mash_spec_and_proof_is_false : mashSpecAndProofIsFalse := by
  intro h
  cases h

theorem mash_conforming_encoder_claimed_is_false :
    mashConformingEncoderClaimedIsFalse := by
  intro h
  exact Bool.noConfusion h

theorem mash_products_never_started_is_false :
    mashProductsNeverStartedIsFalse := by
  intro h
  exact Bool.noConfusion h

theorem this_repo_separates : thisRepoSeparates :=
  ⟨by decide, by decide, by decide, rfl, rfl, rfl, rfl, rfl⟩

theorem markdown_is_not_the_product :
    markdownIsNotTheProduct = true :=
  rfl

theorem products_not_claimed_never_started :
    productsClaimedNeverStarted = false :=
  rfl

theorem required_conformance : requiredConformance :=
  ⟨clause41_intervals_in_one_dimension,
    clause42_nested_squares_in_two_dimensions,
    clause43_octree_volumes_in_three_dimensions,
    clause44_spacetime_and_versioned_hierarchies,
    clause45_slix_store_and_derivation_layouts,
    clause45_spatial_ok,
    clause46_nested_square_graphs_tiled_pty_and_tech_dag,
    spec_identity_holds,
    this_repo_separates,
    rfl,
    rfl,
    host_agnostic⟩

theorem required_conformance_holds :
    requiredConformanceHolds = true :=
  rfl

section SiblingLines

open «0022_Draconian_Spatial_Encoding»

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

private theorem add_chunk_sizes {n m : Nat} (hn : n = 200) (hm : m = 64) :
    n + m = 32 + 232 := by
  cases hn
  cases hm
  decide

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

/-- 64 = 2 times 32. Each hypothesis is a take of 32 or a remainder of 0. -/
private theorem list_len_64 {α : Type _} (xs : List α)
    (h0 : (xs.take 32).length = 32)
    (h1 : ((xs.drop 32).take 32).length = 32)
    (h2 : ((xs.drop 32).drop 32).length = 0) :
    xs.length = 64 := by
  have s0 : (64 : Nat) = 32 + 32 := by decide
  have s1 : (32 : Nat) = 32 + 0 := by decide
  rw [s0]
  apply length_eq_take_drop (n := 32) (k := 32) (hn := h0)
  rw [s1]
  exact length_eq_take_drop (n := 32) (k := 0) (hn := h1) (hk := h2)

/--
  One `rfl` or `decide` on all 264 joined lines recurses past the limit.
  Public `encodedLines` is walked as 264 = 32 + 232.
  Unfold of the public join plus `Array.toList_append` yields a `List.append` of the two chunk lists. Private chunk names stay out of this source. One `decide` on the take of 32.
  The remainder uses `List.length_drop` and the joined length (`List.length_append` of the two chunk lists) plus `264 - 32 = 232`.
  Joined length is the two chunk lengths 200 and 64, not one `decide` on 264 cells or 232 cells. 200 is 6 times 32 plus 8. 64 is 2 times 32. Each list `decide` sees at most 32 cells.
-/
theorem encoded_size : encodedLines.size = 264 := by
  have h264 : (264 : Nat) = 32 + 232 := by decide
  rw [h264]
  unfold encodedLines
  apply array_len_take_drop _ 32 232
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
    · apply list_len_64
      · decide
      · decide
      · decide

theorem line_count_matches : lineCount = 264 := by
  unfold lineCount
  exact encoded_size

/--
  Copied from `lean/Proofs_0020.lean` `getElem?_zero_of_take_one`. A take of 1, not a take of 32 of `MdLine`.
-/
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

private theorem array_getElem?_append_left_of_size {α : Type _} {as bs : Array α}
    {n i : Nat} (hsize : as.size = n) (hi : i < n) :
    (as ++ bs)[i]? = as[i]? := by
  have h : i < as.size := by
    rw [hsize]
    exact hi
  exact Array.getElem?_append_left h

private theorem array_getElem?_append_right {α : Type _} {as bs : Array α}
    {n i : Nat} (hsize : as.size = n) :
    (as ++ bs)[n + i]? = bs[i]? := by
  have hle : as.size ≤ n + i := by
    rw [hsize]
    exact Nat.le_add_right n i
  rw [Array.getElem?_append_right hle]
  rw [hsize]
  rw [Nat.add_sub_cancel_left]

/--
  One drop of 32, copied from successive `apply length_eq_take_drop` in `list_len_200`.
  Stdlib is `List.getElem?_drop` with `{xs i j}` : `(xs.drop i)[j]? = xs[i + j]?`.
-/
private theorem list_getElem?_of_drop32 {α : Type _} (xs : List α) (i : Nat) (y : α)
    (h : (xs.drop 32)[i]? = some y) :
    xs[32 + i]? = some y := by
  rw [← List.getElem?_drop]
  exact h

/-- Drop `n` so the target sits at index 0 of the remaining list. -/
private theorem list_getElem?_of_drop_zero {α : Type _} (xs : List α) (n : Nat) (y : α)
    (h : (xs.drop n)[0]? = some y) :
    xs[n]? = some y := by
  have hn : n = n + 0 := (Nat.add_zero n).symm
  rw [hn]
  rw [← List.getElem?_drop]
  exact h

private theorem first_chunk_size {α : Type _} (xs : Array α)
    (h0 : (xs.toList.take 32).length = 32)
    (h1 : ((xs.toList.drop 32).take 32).length = 32)
    (h2 : (((xs.toList.drop 32).drop 32).take 32).length = 32)
    (h3 : ((((xs.toList.drop 32).drop 32).drop 32).take 32).length = 32)
    (h4 : (((((xs.toList.drop 32).drop 32).drop 32).drop 32).take 32).length = 32)
    (h5 : ((((((xs.toList.drop 32).drop 32).drop 32).drop 32).drop 32).take 32).length = 32)
    (h6 : ((((((xs.toList.drop 32).drop 32).drop 32).drop 32).drop 32).drop 32).length = 8) :
    xs.size = 200 := by
  have h200 : (200 : Nat) = 32 + 168 := by decide
  rw [h200]
  apply array_len_take_drop _ 32 168
  · exact h0
  · refine drop_length_of_length xs.toList 32 168 ?_
    exact (list_len_200 xs.toList h0 h1 h2 h3 h4 h5 h6).trans h200

/--
  First line is the take of 1 after the public join, copied from `lean/Proofs_0020.lean` `sibling_first_line`.
  Not one `rfl` on the whole array. Not a take of 32 of `MdLine`.
-/
theorem sibling_title :
    encodedLines[0]? =
      some { number := 1, text := "# Draconian Spatial Encoding" } := by
  rw [← Array.getElem?_toList]
  unfold encodedLines
  rw [Array.toList_append]
  apply getElem?_zero_of_take_one
  decide

/--
  Version line is in the first chunk. Isolate that chunk with `Array.getElem?_append_left`, drop 2 so the target is at index 0, then a take of 1.
  Do not `decide` a take of 32 of the join.
-/
theorem sibling_version :
    encodedLines[2]? =
      some { number := 3, text := "> v0.1.0 - 20261228" } := by
  unfold encodedLines
  rw [array_getElem?_append_left_of_size (n := 200) (i := 2) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide) (hi := by decide)]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  decide

/-- Line 145. One physical line from the sibling encoding. Closed by `rfl`, not by `decide` on the text. -/
private def clause45SpatialPlacementLine : MdLine := {
  number := 145
  text := "This clause owns spatial placement. Store objects and derivation graphs SHALL occupy regions whose addresses follow Clauses 4.1 through 4.4. Authors SHALL cite [0021_Slix.md](0021_Slix.md) for object identity only. Object identity is an opaque sequence of bytes. This document does not state how those bytes are produced. Authors SHALL NOT invent a MUST for a hash algorithm, for Bao, for Carbonado integration, or for derivation record fields. Those requirements remain [0021_Slix.md](0021_Slix.md). A conforming Slix is not claimed. A conforming encoder is not claimed. The Carbonado Network Protocol has no assigned number."
}

/-- Changelog line 260. One physical line from the sibling encoding. Closed by `rfl`, not by `decide` on the text. -/
private def changelog20261230Line : MdLine := {
  number := 260
  text := "Clause 4.5 now owns spatial placement. Store objects and derivation graphs occupy regions whose addresses follow Clauses 4.1 through 4.4. Alignment, address mapping from object identity in [0021_Slix.md](0021_Slix.md), and invalid spatial input are specified here. Published round trip vectors and malformed spatial inputs are part of that clause. This document does not invent a MUST for a hash, for Bao, for Carbonado integration, or for derivation record fields. First publication remains version 0.1.0 dated 20261228. A conforming encoder is not claimed."
}

/-- Copyright line 264. One physical line from the sibling encoding. Closed by `rfl`, not by `decide` on the text. -/
private def lastCopyrightLine : MdLine := {
  number := 264
  text := "This work is released into the public domain under the Unlicense as specified in [0009_PDOSS.md](0009_PDOSS.md). Anyone is free to copy, modify, publish, use, compile, sell, or distribute this specification, either in source code form or as a compiled binary, for any purpose, commercial or noncommercial, and by any means. See [UNLICENSE.md](UNLICENSE.md) in this repository."
}

/--
  Clause 4.5 ownership sentence is line 145, index 144, in the first chunk.
  Four successive drop-32 steps, then drop 16 so the target is at index 0, then a take of 1 closed by `rfl` on `clause45SpatialPlacementLine`.
  Length `decide` stays on a take of 32. Do not `decide` this line text. Do not unfold private chunk names.
-/
theorem clause45_spatial_placement_line :
    encodedLines[144]? = some clause45SpatialPlacementLine := by
  unfold encodedLines
  rw [array_getElem?_append_left_of_size (n := 200) (i := 144) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide) (hi := by decide)]
  have hsum : (144 : Nat) = 32 + (32 + (32 + (32 + 16))) := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/--
  Changelog line 260 is in the second chunk at index 59.
  One drop of 32, then drop 27 so the target is at index 0, then a take of 1 closed by `rfl` on `changelog20261230Line`.
  Length `decide` stays on a take of 32. Do not `decide` this line text.
-/
theorem changelog_20261230 :
    encodedLines[259]? = some changelog20261230Line := by
  have hidx : (259 : Nat) = 200 + 59 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 59) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide)]
  have hsum : (59 : Nat) = 32 + 27 := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/--
  Last line is in the second chunk. One drop of 32, then drop 31 so the target is at index 0, then a take of 1 closed by `rfl` on `lastCopyrightLine`.
  Length `decide` stays on a take of 32. Do not `decide` this line text. Do not unfold private chunk names.
-/
theorem last_copyright :
    encodedLines[263]? = some lastCopyrightLine := by
  have hidx : (263 : Nat) = 200 + 63 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 63) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide)]
  have hsum : (63 : Nat) = 32 + 31 := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

end SiblingLines

end Proofs_0022
