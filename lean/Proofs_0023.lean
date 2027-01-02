/-
  PROOFS for the sibling line encoding of
  `0023_Analytical_Engine.md`.

  This module is not the specification. It imports
  «0023_Analytical_Engine» and establishes identities of that
  encoding. There is no meaning model. A conforming Analytical Engine
  is not claimed. Numbered markdown remains the contract humans read.
  Lean proofs are not the specification.
-/

import «0023_Analytical_Engine»

namespace Proofs_0023

open «0023_Analytical_Engine»

theorem encoding_is_not_proof :
    markedAsSpecEncoding = true ∧ markedAsProof = false :=
  ⟨rfl, rfl⟩

theorem spec_number_is_23 : specNumber = 23 := rfl

theorem spec_file_is_0023_analytical_engine :
    specFileName = "0023_Analytical_Engine.md" :=
  rfl

theorem sibling_encoding_file :
    siblingEncodingFileName = "0023_Analytical_Engine.lean" :=
  rfl

theorem proof_module_is_proofs_0023 :
    proofModuleName = "Proofs_0023" :=
  rfl

theorem spec_is_not_0022 : specNumber ≠ 22 := by decide

theorem spec_is_not_0018 : specNumber ≠ 18 := by decide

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

private theorem add_chunk_sizes {n m : Nat} (hn : n = 200) (hm : m = 169) :
    n + m = 32 + 337 := by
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

/-- 169 = 5 times 32 plus 9. Each hypothesis is a take of 32 or a remainder of 9. -/
private theorem list_len_169 {α : Type _} (xs : List α)
    (h0 : (xs.take 32).length = 32)
    (h1 : ((xs.drop 32).take 32).length = 32)
    (h2 : (((xs.drop 32).drop 32).take 32).length = 32)
    (h3 : ((((xs.drop 32).drop 32).drop 32).take 32).length = 32)
    (h4 : (((((xs.drop 32).drop 32).drop 32).drop 32).take 32).length = 32)
    (h5 : (((((xs.drop 32).drop 32).drop 32).drop 32).drop 32).length = 9) :
    xs.length = 169 := by
  have s0 : (169 : Nat) = 32 + 137 := by decide
  have s1 : (137 : Nat) = 32 + 105 := by decide
  have s2 : (105 : Nat) = 32 + 73 := by decide
  have s3 : (73 : Nat) = 32 + 41 := by decide
  have s4 : (41 : Nat) = 32 + 9 := by decide
  rw [s0]
  apply length_eq_take_drop (n := 32) (k := 137) (hn := h0)
  rw [s1]
  apply length_eq_take_drop (n := 32) (k := 105) (hn := h1)
  rw [s2]
  apply length_eq_take_drop (n := 32) (k := 73) (hn := h2)
  rw [s3]
  apply length_eq_take_drop (n := 32) (k := 41) (hn := h3)
  rw [s4]
  exact length_eq_take_drop (n := 32) (k := 9) (hn := h4) (hk := h5)

/--
  One `rfl` or `decide` on all 369 joined lines recurses past the limit.
  Public `encodedLines` is walked as 369 = 32 + 337.
  Unfold of the public join plus `Array.toList_append` yields a `List.append` of the two chunk lists. Private chunk names stay out of this source. One `decide` on the take of 32.
  The remainder uses `List.length_drop` and the joined length (`List.length_append` of the two chunk lists) plus `369 - 32 = 337`.
  Joined length is the two chunk lengths 200 and 169, not one `decide` on 369 cells or 337 cells. 200 is 6 times 32 plus 8. 169 is 5 times 32 plus 9. Each list `decide` sees at most 32 cells.
-/
theorem encoded_size : encodedLines.size = 369 := by
  have h369 : (369 : Nat) = 32 + 337 := by decide
  rw [h369]
  unfold encodedLines
  apply array_len_take_drop _ 32 337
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
    · apply list_len_169
      · decide
      · decide
      · decide
      · decide
      · decide
      · decide

theorem line_count_matches : lineCount = 369 := by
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

/-- Drop `n` so the target sits at index 0 of the remaining list. -/
private theorem list_getElem?_of_drop_zero {α : Type _} (xs : List α) (n : Nat) (y : α)
    (h : (xs.drop n)[0]? = some y) :
    xs[n]? = some y := by
  have hn : n = n + 0 := (Nat.add_zero n).symm
  rw [hn]
  rw [← List.getElem?_drop]
  exact h

/--
  First line is the take of 1 after the public join, copied from `lean/Proofs_0020.lean` `sibling_first_line`.
  Not one `rfl` on the whole array. Not a take of 32 of `MdLine`.
-/
theorem sibling_title :
    encodedLines[0]? =
      some { number := 1, text := "# Analytical Engine" } := by
  rw [← Array.getElem?_toList]
  unfold encodedLines
  rw [Array.toList_append]
  apply getElem?_zero_of_take_one
  decide

/--
  Version line is in the first chunk. Isolate that chunk with `Array.getElem?_append_left`, drop 2 so the target is at index 0, then a take of 1, copied from `lean/Proofs_0020.lean` `sibling_first_line`.
  Do not `decide` a take of 32 of the join.
-/
theorem sibling_version :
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

/-
  Line 325 and the closing Unlicense line are not proved here.
  `decide` on those long `MdLine` texts exceeds recursion depth.
  `encoded_size` still proves `encodedLines.size = 369`.
-/

end Proofs_0023
