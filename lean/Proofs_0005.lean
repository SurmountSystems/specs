/-
  PROOFS for the sibling line encoding of `0005_CATE.md`.

  This module is not the specification. It imports «0005_CATE» and
  establishes identities of that encoding. Numbered markdown remains
  the contract humans read.
-/

import «0005_CATE»
import FormalVibeficationSpec

set_option maxRecDepth 10000
set_option maxHeartbeats 800000

namespace Proofs_0005

open «0005_CATE»

theorem encoding_is_not_proof :
    markedAsSpecEncoding = true ∧ markedAsProof = false :=
  And.intro rfl rfl

theorem spec_number : specNumber = 5 := rfl

theorem spec_file : specFileName = "0005_CATE.md" := rfl

theorem sibling_name : siblingEncodingFileName = "0005_CATE.lean" := rfl

theorem proof_module_name : proofModuleName = "Proofs_0005" := rfl

theorem proof_module_distinct :
    proofModuleName ≠ siblingEncodingFileName := by
  decide

theorem mash_hidden_split_is_false :
    FormalVibeficationSpec.hidesSplit
      { moduleName := siblingEncodingFileName
        containsSpecEncodings := markedAsSpecEncoding
        containsProofsOfThoseEncodings := markedAsProof
        markedAsSpecEncoding := markedAsSpecEncoding
        markedAsProof := markedAsProof } = false :=
  rfl

theorem mash_is_false : markedAsProof = false := rfl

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

/-- 21 is at most 32 cells, so one `decide` proves the tail length. -/
private theorem array_size_21 {α : Type _} (xs : Array α)
    (h0 : xs.toList.length = 21) :
    xs.size = 21 := by
  change xs.toList.length = 21
  exact h0

/-- Eleven chunks of 200 and one tail of 21. The sum is numbers only. `rw` closes the goal. -/
private theorem add_twelve_chunk_sizes
    (n0 n1 n2 n3 n4 n5 n6 n7 n8 n9 n10 n11 : Nat)
    (h0 : n0 = 200) (h1 : n1 = 200) (h2 : n2 = 200) (h3 : n3 = 200)
    (h4 : n4 = 200) (h5 : n5 = 200) (h6 : n6 = 200) (h7 : n7 = 200)
    (h8 : n8 = 200) (h9 : n9 = 200) (h10 : n10 = 200) (h11 : n11 = 21) :
    n0 + n1 + n2 + n3 + n4 + n5 + n6 + n7 + n8 + n9 + n10 + n11 = 2221 := by
  rw [h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11]

/--
  One `decide` on all 2221 joined lines recurses past the limit.
  Public `encodedLines` is eleven chunks of 200 and one tail of 21.
  Eleven uses of `Array.size_append` split that sum before any length walk.
  200 is 6 times 32 plus 8. 21 is at most 32.
  Each list `decide` sees at most 32 cells.
  Copied from the chunked size walk in `lean/Proofs_0017.lean`.
-/
theorem encoded_size : encodedLines.size = 2221 := by
  unfold encodedLines
  rw [Array.size_append, Array.size_append, Array.size_append, Array.size_append,
      Array.size_append, Array.size_append, Array.size_append, Array.size_append,
      Array.size_append, Array.size_append, Array.size_append]
  apply add_twelve_chunk_sizes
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
  · apply array_size_200
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
  · apply array_size_21
    decide

theorem line_count_is_size : lineCount = encodedLines.size := rfl

/-- One catalog heading. This def is not an index into `encodedLines`. -/
def headingA1 : MdLine :=
  { number := 549, text := "### A_1 `ABI`" }

theorem heading_a1_text : headingA1.text = "### A_1 `ABI`" := rfl

theorem heading_a1_number : headingA1.number = 549 := rfl

end Proofs_0005
