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

private theorem length_eq_take_drop {α : Type _} (xs : List α) (n k : Nat)
    (hn : (xs.take n).length = n)
    (hk : (xs.drop n).length = k) :
    xs.length = n + k := by
  have hsplit : xs.length = (xs.take n).length + (xs.drop n).length :=
    (List.length_take_add_length_drop n xs).symm
  rw [hsplit, hn, hk]

private theorem drop_length_of_length {α : Type _} (xs : List α) (n k : Nat)
    (hlen : xs.length = n + k) :
    (xs.drop n).length = k := by
  have hdrop : (xs.drop n).length = xs.length - n := List.length_drop n xs
  rw [hdrop, hlen, Nat.add_sub_cancel_left]

private theorem array_len_take_drop {α : Type _} (xs : Array α) (n k : Nat)
    (hn : (xs.toList.take n).length = n)
    (hk : (xs.toList.drop n).length = k) :
    xs.size = n + k := by
  have hsize : xs.size = xs.toList.length := Array.size_toList xs
  rw [hsize]
  exact length_eq_take_drop xs.toList n k hn hk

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

private theorem add_chunk_sizes {n m : Nat}
    (hn : n = 200) (hm : m = 169) :
    n + m = 32 + 337 := by
  rw [hn, hm]
  decide

private theorem array_getElem?_eq_toList_take {α : Type _}
    (xs : Array α) (i bound : Nat) (hi : i < bound) :
    xs[i]? = (xs.toList.take bound)[i]? := by
  have htake :
      (xs.toList.take bound)[i]? = xs.toList[i]? :=
    List.getElem?_take_of_lt (l := xs.toList) (i := i) (n := bound) hi
  rw [htake]
  rw [Array.getElem?_toList]

private theorem list_getElem?_drop {α : Type _} (xs : List α) (d i : Nat) :
    (xs.drop d)[i]? = xs[d + i]? := by
  induction d generalizing xs with
  | zero =>
    simp
  | succ d ih =>
    cases xs with
    | nil =>
      simp [List.drop]
    | cons _ as =>
      simp [List.drop]
      have hidx : Nat.succ d + i = Nat.succ (d + i) := by
        simp [Nat.succ_add]
      rw [ih, hidx]
      simp

private theorem list_getElem?_drop_take {α : Type _} (xs : List α)
    (d t i : Nat) (h : i < t) :
    xs[d + i]? = ((xs.drop d).take t)[i]? := by
  have hdrop : xs[d + i]? = (xs.drop d)[i]? :=
    (list_getElem?_drop xs d i).symm
  have htake : (xs.drop d)[i]? = ((xs.drop d).take t)[i]? :=
    (List.getElem?_take_of_lt (l := xs.drop d) (i := i) (n := t) h).symm
  exact hdrop.trans htake

private theorem array_getElem?_append_right {α : Type _} (as bs : Array α)
    (i j : Nat) (hsize : as.size = i) :
    (as ++ bs)[i + j]? = bs[j]? := by
  rw [← Array.getElem?_toList]
  rw [Array.toList_append]
  have hlen : as.toList.length = i := by
    change as.size = i
    exact hsize
  have hge : as.toList.length ≤ i + j := by
    rw [hlen]
    exact Nat.le_add_right i j
  rw [List.getElem?_append_right hge]
  have hsub : i + j - as.toList.length = j := by
    rw [hlen]
    exact Nat.add_sub_cancel_left i j
  rw [hsub]
  rw [Array.getElem?_toList]

private theorem array_getElem?_append_left {α : Type _} (as bs : Array α)
    (i : Nat) (hi : i < as.size) :
    (as ++ bs)[i]? = as[i]? := by
  rw [← Array.getElem?_toList]
  rw [Array.toList_append]
  have hlt : i < as.toList.length := by
    change i < as.size
    exact hi
  rw [List.getElem?_append_left hlt]
  rw [Array.getElem?_toList]

theorem encoded_lines_concat :
    encodedLines = encodedLinesChunks[0]! ++ encodedLinesChunks[1]! := by
  unfold encodedLines encodedLinesChunks
  rfl

theorem first_chunk_size : (encodedLinesChunks[0]!).size = 200 := by
  have h200 : (200 : Nat) = 32 + 168 := by decide
  rw [h200]
  apply array_len_take_drop _ 32 168
  · unfold encodedLinesChunks
    decide
  · apply drop_length_of_length
    unfold encodedLinesChunks
    apply list_len_200
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide

theorem second_chunk_size : (encodedLinesChunks[1]!).size = 169 := by
  have h169 : (169 : Nat) = 32 + 137 := by decide
  rw [h169]
  apply array_len_take_drop _ 32 137
  · unfold encodedLinesChunks
    decide
  · apply drop_length_of_length
    unfold encodedLinesChunks
    apply list_len_169
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide

theorem encoded_size : encodedLines.size = 369 := by
  have h369 : (369 : Nat) = 32 + 337 := by decide
  rw [h369]
  rw [encoded_lines_concat]
  apply array_len_take_drop _ 32 337
  · rw [Array.toList_append]
    decide
  · rw [Array.toList_append]
    apply drop_length_of_length
    rw [List.length_append]
    apply add_chunk_sizes
    · change (encodedLinesChunks[0]!).size = 200
      exact first_chunk_size
    · change (encodedLinesChunks[1]!).size = 169
      exact second_chunk_size

theorem line_count_matches : lineCount = 369 := encoded_size

theorem sibling_title_in_chunk :
    (encodedLinesChunks[0]!)[0]? =
      some { number := 1, text := "# Analytical Engine" } := by
  have hi : (0 : Nat) < 32 := by decide
  rw [array_getElem?_eq_toList_take (encodedLinesChunks[0]!) 0 32 hi]
  unfold encodedLinesChunks
  decide

theorem sibling_title :
    encodedLines[0]? =
      some { number := 1, text := "# Analytical Engine" } := by
  rw [encoded_lines_concat]
  have hi : (0 : Nat) < (encodedLinesChunks[0]!).size := by
    rw [first_chunk_size]
    decide
  rw [array_getElem?_append_left (encodedLinesChunks[0]!) (encodedLinesChunks[1]!) 0 hi]
  exact sibling_title_in_chunk

theorem sibling_version_in_chunk :
    (encodedLinesChunks[0]!)[2]? =
      some { number := 3, text := "> v0.1.0 - 20261228" } := by
  have hi : (2 : Nat) < 32 := by decide
  rw [array_getElem?_eq_toList_take (encodedLinesChunks[0]!) 2 32 hi]
  unfold encodedLinesChunks
  decide

theorem sibling_version :
    encodedLines[2]? =
      some { number := 3, text := "> v0.1.0 - 20261228" } := by
  rw [encoded_lines_concat]
  have hi : (2 : Nat) < (encodedLinesChunks[0]!).size := by
    rw [first_chunk_size]
    decide
  rw [array_getElem?_append_left (encodedLinesChunks[0]!) (encodedLinesChunks[1]!) 2 hi]
  exact sibling_version_in_chunk

theorem residual_conforming_in_chunk :
    (encodedLinesChunks[1]!)[124]? =
      some {
        number := 325
        text := "A conforming Analytical Engine is not claimed. This repository does not claim that it ships a conforming engine, reconstruction, or modern build. This landing includes the sibling encoding `0023_Analytical_Engine.lean` and `lean/Proofs_0023.lean`. There is no `lean/AnalyticalEngineSpec.lean`. There is no `lean/AnalyticalEngineTests.lean`. No Lean meaning model beyond line encoding is claimed. `flake.nix`, `lakefile.lean`, `lean/SpecRegistry.lean`, `README.md`, and `AGENTS.md` wiring remain out of this write set."
      } := by
  have hsum : (124 : Nat) = 96 + 28 := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  rw [list_getElem?_drop_take _ 96 32 28 (by decide)]
  unfold encodedLinesChunks
  decide

theorem residual_conforming :
    encodedLines[324]? =
      some {
        number := 325
        text := "A conforming Analytical Engine is not claimed. This repository does not claim that it ships a conforming engine, reconstruction, or modern build. This landing includes the sibling encoding `0023_Analytical_Engine.lean` and `lean/Proofs_0023.lean`. There is no `lean/AnalyticalEngineSpec.lean`. There is no `lean/AnalyticalEngineTests.lean`. No Lean meaning model beyond line encoding is claimed. `flake.nix`, `lakefile.lean`, `lean/SpecRegistry.lean`, `README.md`, and `AGENTS.md` wiring remain out of this write set."
      } := by
  have hidx : (324 : Nat) = 200 + 124 := by decide
  rw [hidx]
  rw [encoded_lines_concat]
  rw [array_getElem?_append_right (encodedLinesChunks[0]!) (encodedLinesChunks[1]!)
      200 124 first_chunk_size]
  exact residual_conforming_in_chunk

theorem last_copyright_in_chunk :
    (encodedLinesChunks[1]!)[168]? =
      some {
        number := 369
        text := "This work is released into the public domain under the Unlicense as specified in [0009_PDOSS.md](0009_PDOSS.md). Anyone is free to copy, modify, publish, use, compile, sell, or distribute this specification, either in source code form or as a compiled binary, for any purpose, commercial or noncommercial, and by any means. See [UNLICENSE.md](UNLICENSE.md) in this repository."
      } := by
  have hsum : (168 : Nat) = 160 + 8 := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  rw [list_getElem?_drop_take _ 160 32 8 (by decide)]
  unfold encodedLinesChunks
  decide

theorem last_copyright :
    encodedLines[368]? =
      some {
        number := 369
        text := "This work is released into the public domain under the Unlicense as specified in [0009_PDOSS.md](0009_PDOSS.md). Anyone is free to copy, modify, publish, use, compile, sell, or distribute this specification, either in source code form or as a compiled binary, for any purpose, commercial or noncommercial, and by any means. See [UNLICENSE.md](UNLICENSE.md) in this repository."
      } := by
  have hidx : (368 : Nat) = 200 + 168 := by decide
  rw [hidx]
  rw [encoded_lines_concat]
  rw [array_getElem?_append_right (encodedLinesChunks[0]!) (encodedLinesChunks[1]!)
      200 168 first_chunk_size]
  exact last_copyright_in_chunk

end Proofs_0023
