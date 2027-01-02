/-
  PROOFS for numbered specification 0019 Fargo.

  This module is not the specification. It imports «0019_Fargo»
  and establishes identities of that sibling line encoding.
  Numbered markdown remains the contract humans read.
  Lean proofs are not the specification. A mash of encodings and
  proofs stays False. A conforming Fargo is not claimed.
-/

import «0019_Fargo»

namespace Proofs_0019

open «0019_Fargo»

theorem encoding_is_not_proof :
    markedAsSpecEncoding = true /\ markedAsProof = false := by
  constructor
  . unfold markedAsSpecEncoding
    rfl
  . unfold markedAsProof
    rfl

theorem spec_number_is_19 : specNumber = 19 := by
  unfold specNumber
  rfl

theorem spec_file_is_0019_fargo : specFileName = "0019_Fargo.md" := by
  unfold specFileName
  rfl

theorem sibling_encoding_file_name :
    siblingEncodingFileName = "0019_Fargo.lean" := by
  unfold siblingEncodingFileName
  rfl

theorem proof_module_is_proofs_0019 :
    proofModuleName = "Proofs_0019" := by
  unfold proofModuleName
  rfl

theorem spec_identity_names :
    specFileName = "0019_Fargo.md" /\
      siblingEncodingFileName = "0019_Fargo.lean" /\
      proofModuleName = "Proofs_0019" /\
      specNumber = 19 := by
  constructor
  . unfold specFileName
    rfl
  constructor
  . unfold siblingEncodingFileName
    rfl
  constructor
  . unfold proofModuleName
    rfl
  . unfold specNumber
    rfl

theorem spec_is_not_0018 : specNumber ≠ 18 := by decide

theorem spec_is_not_0020 : specNumber ≠ 20 := by decide

theorem spec_is_not_0005 : specNumber ≠ 5 := by decide

theorem spec_is_not_0021 : specNumber ≠ 21 := by decide

theorem proof_module_distinct :
    proofModuleName ≠ siblingEncodingFileName := by
  decide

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

private theorem add_chunk_sizes {n m : Nat} (hn : n = 200) (hm : m = 154) :
    n + m = 32 + 322 := by
  rw [hn, hm]

/-- 200 = 6 times 32 plus 8. Each hypothesis is a take of 32 or a remainder of 8. Length only. -/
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

/-- 154 = 4 times 32 plus 26. Each hypothesis is a take of 32 or a remainder of 26. Length only. -/
private theorem list_len_154 {α : Type _} (xs : List α)
    (h0 : (xs.take 32).length = 32)
    (h1 : ((xs.drop 32).take 32).length = 32)
    (h2 : (((xs.drop 32).drop 32).take 32).length = 32)
    (h3 : ((((xs.drop 32).drop 32).drop 32).take 32).length = 32)
    (h4 : ((((xs.drop 32).drop 32).drop 32).drop 32).length = 26) :
    xs.length = 154 := by
  have s0 : (154 : Nat) = 32 + 122 := by decide
  have s1 : (122 : Nat) = 32 + 90 := by decide
  have s2 : (90 : Nat) = 32 + 58 := by decide
  have s3 : (58 : Nat) = 32 + 26 := by decide
  rw [s0]
  apply length_eq_take_drop (n := 32) (k := 122) (hn := h0)
  rw [s1]
  apply length_eq_take_drop (n := 32) (k := 90) (hn := h1)
  rw [s2]
  apply length_eq_take_drop (n := 32) (k := 58) (hn := h2)
  rw [s3]
  exact length_eq_take_drop (n := 32) (k := 26) (hn := h3) (hk := h4)

/--
  One `rfl` after `unfold encodedLines` recurses past the limit.
  One `decide` on all 354 joined lines recurses past the limit.
  Public `encodedLines` is walked as 354 = 32 + 322.
  Unfold of the public join plus `Array.toList_append` yields a `List.append` of the two chunk lists. Private chunk names stay out of this source. One `decide` on the take of 32 is length only.
  The remainder uses `List.length_drop` and the joined length (`List.length_append` of the two chunk lists) plus `354 - 32 = 322`.
  Joined length is the two chunk lengths 200 and 154, not one `decide` on 354 cells or 322 cells. 200 is 6 times 32 plus 8. 154 is 4 times 32 plus 26. Each list `decide` sees at most 32 cells of a length walk.
  Copied from `lean/Proofs_0017.lean` `encoded_size`.
-/
theorem encoded_size : encodedLines.size = 354 := by
  have h354 : (354 : Nat) = 32 + 322 := by decide
  rw [h354]
  unfold encodedLines
  apply array_len_take_drop _ 32 322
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
    · apply list_len_154
      · decide
      · decide
      · decide
      · decide
      · decide

theorem line_count_matches : lineCount = 354 := by
  unfold lineCount
  exact encoded_size

/--
  Copied from `lean/Proofs_0023.lean` `getElem?_zero_of_take_one`. A take of 1, not a take of 32 of `MdLine`.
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

/-- Drop `n` so the target sits at index 0 of the remaining list. -/
private theorem list_getElem?_of_drop_zero {α : Type _} (xs : List α) (n : Nat) (y : α)
    (h : (xs.drop n)[0]? = some y) :
    xs[n]? = some y := by
  have hn : n = n + 0 := (Nat.add_zero n).symm
  rw [hn]
  rw [← List.getElem?_drop]
  exact h

/--
  First line is the take of 1 after the public join, copied from `lean/Proofs_0023.lean` `sibling_title`.
  Not one `rfl` on the whole array. Not a take of 32 of `MdLine`.
-/
theorem sibling_first_line :
    encodedLines[0]? =
      some { number := 1, text := "# Fargo" } := by
  rw [← Array.getElem?_toList]
  unfold encodedLines
  rw [Array.toList_append]
  apply getElem?_zero_of_take_one
  decide

/--
  Second line is in the first chunk. Isolate that chunk with `Array.getElem?_append_left`, drop 1 so the target is at index 0, then a take of 1.
  The take of 32 inside the size proof is length only. Do not `decide` a take of 32 of the join.
-/
theorem sibling_second_line :
    encodedLines[1]? =
      some { number := 2, text := "" } := by
  unfold encodedLines
  rw [array_getElem?_append_left_of_size (n := 200) (i := 1) (hsize := by
    have h200 : (200 : Nat) = 32 + 168 := by decide
    rw [h200]
    apply array_len_take_drop _ 32 168
    · decide
    · apply drop_length_of_length
      apply list_len_200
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

/--
  Version line is in the first chunk. Isolate that chunk with `Array.getElem?_append_left`, drop 2 so the target is at index 0, then a take of 1, copied from `lean/Proofs_0023.lean` `sibling_version`.
  The take of 32 inside the size proof is length only. Do not `decide` a take of 32 of the join.
-/
theorem sibling_version_line :
    encodedLines[2]? =
      some { number := 3, text := "> v0.1.0 - 20261228" } := by
  unfold encodedLines
  rw [array_getElem?_append_left_of_size (n := 200) (i := 2) (hsize := by
    have h200 : (200 : Nat) = 32 + 168 := by decide
    rw [h200]
    apply array_len_take_drop _ 32 168
    · decide
    · apply drop_length_of_length
      apply list_len_200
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

/-- One constructor for physical line 11. Payload proofs close on this singleton. -/
private def slixCiteLine : MdLine :=
  { number := 11, text := "This document cites [0021_Slix.md](0021_Slix.md) as the consumer of the Fargo registry cooldown contract, vendored Rust crates, and crates elevated from Rust to Systems Lean through LLVM IR, including mixed Rust and elevated builds. That file is specification 0021. This document does not edit that file. A conforming Slix is not claimed." }

private theorem slixCiteLine_eq :
    slixCiteLine =
      { number := 11, text := "This document cites [0021_Slix.md](0021_Slix.md) as the consumer of the Fargo registry cooldown contract, vendored Rust crates, and crates elevated from Rust to Systems Lean through LLVM IR, including mixed Rust and elevated builds. That file is specification 0021. This document does not edit that file. A conforming Slix is not claimed." } :=
  rfl

/--
  Line 11 cites specification 0021 as the consumer of the Fargo surfaces.
  Isolate the first chunk with `Array.getElem?_append_left`, drop 10 so the target is at index 0, then a take of 1.
  A take of 1, not a take of 32 of `MdLine`. The take of 32 inside the size proof is length only.
-/
theorem sibling_slix_cite_line :
    encodedLines[10]? =
      some { number := 11, text := "This document cites [0021_Slix.md](0021_Slix.md) as the consumer of the Fargo registry cooldown contract, vendored Rust crates, and crates elevated from Rust to Systems Lean through LLVM IR, including mixed Rust and elevated builds. That file is specification 0021. This document does not edit that file. A conforming Slix is not claimed." } := by
  rw [← slixCiteLine_eq]
  unfold encodedLines
  rw [array_getElem?_append_left_of_size (n := 200) (i := 10) (hsize := by
    have h200 : (200 : Nat) = 32 + 168 := by decide
    rw [h200]
    apply array_len_take_drop _ 32 168
    · decide
    · apply drop_length_of_length
      apply list_len_200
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
  rfl

end Proofs_0019
