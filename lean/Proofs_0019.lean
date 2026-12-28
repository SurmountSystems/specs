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

theorem proof_module_distinct :
    proofModuleName ≠ siblingEncodingFileName := by
  decide

theorem line_count_matches_array : lineCount = encodedLines.size := by
  unfold lineCount
  rfl

/--
  One `rfl` after `unfold encodedLines` recurses past the limit.
  Public `encodedLines` is walked as a take of 32 after the public join, copied from `lean/Proofs_0017.lean`.
  Unfold of the public join plus `Array.toList_append` yields a `List.append` of the two chunk lists. Private chunk names stay out of this source. One `decide` on the take of 32.
-/
private theorem array_getElem?_eq_toList_take {α : Type _} (xs : Array α) (i n : Nat)
    (h : i < n) :
    xs[i]? = (xs.toList.take n)[i]? := by
  rw [← Array.getElem?_toList]
  rw [← List.getElem?_take_of_lt h]

theorem sibling_first_line :
    encodedLines[0]? =
      some { number := 1, text := "# Fargo" } := by
  have hi : (0 : Nat) < 32 := by decide
  rw [array_getElem?_eq_toList_take encodedLines 0 32 hi]
  unfold encodedLines
  rw [Array.toList_append]
  decide

theorem sibling_second_line :
    encodedLines[1]? =
      some { number := 2, text := "" } := by
  have hi : (1 : Nat) < 32 := by decide
  rw [array_getElem?_eq_toList_take encodedLines 1 32 hi]
  unfold encodedLines
  rw [Array.toList_append]
  decide

theorem sibling_version_line :
    encodedLines[2]? =
      some { number := 3, text := "> v0.1.0 - 20261228" } := by
  have hi : (2 : Nat) < 32 := by decide
  rw [array_getElem?_eq_toList_take encodedLines 2 32 hi]
  unfold encodedLines
  rw [Array.toList_append]
  decide

end Proofs_0019
