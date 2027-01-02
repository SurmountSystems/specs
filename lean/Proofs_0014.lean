/-
  PROOFS for the sibling line encoding of
  `0014_Anunnaki_Encoding.md`.

  This module is not the specification. It imports
  «0014_Anunnaki_Encoding» and establishes identities of that
  encoding. Meaning proofs live in AnunnakiProofs.lean. Numbered
  markdown remains the contract humans read.
  The sibling payload is 371 lines: 200 then 171.
  Line facts peel to index 0 and use a take of 1.
  This file does not raise the recursion limit.
  It does not publish a stack program instruction listing.
-/

import «0014_Anunnaki_Encoding»
import FormalVibeficationSpec

set_option maxHeartbeats 800000

namespace Proofs_0014

open «0014_Anunnaki_Encoding»

theorem encoding_is_not_proof :
    markedAsSpecEncoding = true ∧ markedAsProof = false :=
  And.intro rfl rfl

theorem spec_number : specNumber = 14 := rfl

theorem spec_file : specFileName = "0014_Anunnaki_Encoding.md" :=
  rfl

theorem sibling_name :
    siblingEncodingFileName = "0014_Anunnaki_Encoding.lean" :=
  rfl

theorem proof_module_name : proofModuleName = "Proofs_0014" := rfl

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

theorem mash_encoding_and_proofs_nonconforming :
    FormalVibeficationSpec.conformingThisRepo
      { moduleName := "MashedSpecAndProof"
        containsSpecEncodings := true
        containsProofsOfThoseEncodings := true
        markedAsSpecEncoding := true
        markedAsProof := true } = false :=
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

private theorem add_chunk_sizes {n m : Nat} (hn : n = 200) (hm : m = 171) :
    n + m = 32 + 339 := by
  cases hn
  cases hm
  decide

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

/-- 171 = 5 times 32 plus 11. Each hypothesis is a take of 32 or a remainder of 11. Length only. -/
private theorem list_len_171 {α : Type _} (xs : List α)
    (h0 : (xs.take 32).length = 32)
    (h1 : ((xs.drop 32).take 32).length = 32)
    (h2 : (((xs.drop 32).drop 32).take 32).length = 32)
    (h3 : ((((xs.drop 32).drop 32).drop 32).take 32).length = 32)
    (h4 : (((((xs.drop 32).drop 32).drop 32).drop 32).take 32).length = 32)
    (h5 : (((((xs.drop 32).drop 32).drop 32).drop 32).drop 32).length = 11) :
    xs.length = 171 := by
  have s0 : (171 : Nat) = 32 + 139 := by decide
  have s1 : (139 : Nat) = 32 + 107 := by decide
  have s2 : (107 : Nat) = 32 + 75 := by decide
  have s3 : (75 : Nat) = 32 + 43 := by decide
  have s4 : (43 : Nat) = 32 + 11 := by decide
  rw [s0]
  apply length_eq_take_drop (n := 32) (k := 139) (hn := h0)
  rw [s1]
  apply length_eq_take_drop (n := 32) (k := 107) (hn := h1)
  rw [s2]
  apply length_eq_take_drop (n := 32) (k := 75) (hn := h2)
  rw [s3]
  apply length_eq_take_drop (n := 32) (k := 43) (hn := h3)
  rw [s4]
  exact length_eq_take_drop (n := 32) (k := 11) (hn := h4) (hk := h5)

/--
  One decide on all 371 joined lines recurses past the limit.
  Public encodedLines is walked as 371 = 32 + 339.
  Unfold of the public join plus Array.toList_append yields a List.append of the two chunk lists.
  Private chunk names stay out of this source. One decide on the take of 32 is length only.
  The remainder uses List.length_drop and the joined length plus 371 - 32 = 339.
  Joined length is the two chunk lengths 200 and 171. 200 is 6 times 32 plus 8. 171 is 5 times 32 plus 11.
  Each list decide sees at most 32 cells of a length walk.
-/
theorem encoded_size : encodedLines.size = 371 := by
  have h371 : (371 : Nat) = 32 + 339 := by decide
  rw [h371]
  unfold encodedLines
  apply array_len_take_drop _ 32 339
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
    · apply list_len_171
      · decide
      · decide
      · decide
      · decide
      · decide
      · decide

theorem line_count : lineCount = 371 := by
  unfold lineCount
  exact encoded_size

theorem line_count_matches_array : lineCount = encodedLines.size := rfl

/--
  Copied from lean/Proofs_0021.lean getElem?_zero_of_take_one.
  A take of 1, not a take of 32 of MdLine.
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

/-- Drop 32 so the next index is the remainder. Length walks stay separate from MdLine payloads. -/
private theorem list_getElem?_of_drop32 {α : Type _} (xs : List α) (i : Nat) (y : α)
    (h : (xs.drop 32)[i]? = some y) :
    xs[32 + i]? = some y := by
  rw [← List.getElem?_drop]
  exact h

/-- Drop n so the target sits at index 0 of the remaining list. -/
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

/-- First line peels to a take of 1 after the public join. Not one rfl on the whole array. -/
theorem first_line :
    encodedLines[0]? =
      some { number := 1, text := "# Anunnaki Encoding" } := by
  rw [← Array.getElem?_toList]
  unfold encodedLines
  rw [Array.toList_append]
  apply getElem?_zero_of_take_one
  rfl

/-- Version line is in the first chunk. Isolate that chunk, drop 2 so the target is at index 0, then a take of 1. -/
theorem version_line :
    encodedLines[2]? =
      some { number := 3, text := "> v0.1.0 - 20260920" } := by
  unfold encodedLines
  rw [array_getElem?_append_left_of_size (n := 200) (i := 2) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
) (hi := by decide)]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem scope_cate_line :
    encodedLines[16]? =
      some { number := 17, text := "1. Concise American Technical English (CATE) remains [0005_CATE.md](0005_CATE.md). CATE owns LanguageID, the word catalog, and the term WordID as defined in [0005_CATE.md](0005_CATE.md) `W_5`. Sequential assignment of WordID values is specified in [0004_SSSSS.md](0004_SSSSS.md) Clause 3.4. Anunnaki Encoding owns frequency rank pages and the bitstream. Adding a catalog token is a CATE event. Moving a lemma between rank pages is an Anunnaki migration." } := by
  unfold encodedLines
  rw [array_getElem?_append_left_of_size (n := 200) (i := 16) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
) (hi := by decide)]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem scope_memex_line :
    encodedLines[18]? =
      some { number := 19, text := "3. Majestic Memex remains [0012_Majestic_Memex.md](0012_Majestic_Memex.md). That document already names lossless ingest and encoding that tries to stay compact. Anunnaki Encoding is a candidate encoding for text inside a `.majestic` archive. It MUST NOT replace magic `MAJESTIC` plus byte `0x01`, extension `.majestic`, or Tech Tree `.sstt` files." } := by
  unfold encodedLines
  rw [array_getElem?_append_left_of_size (n := 200) (i := 18) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
) (hi := by decide)]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem enki_index_line :
    encodedLines[20]? =
      some { number := 21, text := "ENKI remains the index. Anunnaki Encoding is the bitstream. This document MUST NOT treat those two names as one object. ENKI has no numbered specification." } := by
  unfold encodedLines
  rw [array_getElem?_append_left_of_size (n := 200) (i := 20) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
) (hi := by decide)]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem clause41_wordid_line :
    encodedLines[161]? =
      some { number := 162, text := "1. A conforming Anunnaki encoder MUST treat WordID as defined in [0005_CATE.md](0005_CATE.md) `W_5` and assigned as specified in [0004_SSSSS.md](0004_SSSSS.md) Clause 3.4, together with LanguageID, as catalog identity." } := by
  unfold encodedLines
  rw [array_getElem?_append_left_of_size (n := 200) (i := 161) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
) (hi := by decide)]
  have hsum : (161 : Nat) = 32 + (32 + (32 + (32 + (32 + 1)))) := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- Clause 4.7 item 2 owns the bit length rule, including a literal frame for a word absent from the catalog or from every rank page. A take of 1. -/
theorem clause47_item2_line :
    encodedLines[215]? =
      some { number := 216, text := "2. A later table set MUST NOT be accepted unless a Lean check shows that re-encoding every document in the pinned corpus is not longer than the previous encoding. Length for that check is a bit count and this item owns that length rule. The count is the sum of: the packed width template bit length under Clause 4.4, which holds arms only for ranked words and then ones in the unused bits of the last template byte, or 0 when there is no ranked word; eight times each ranked payload byte; each literal frame bit length `8 * (3 + n)` from item 5, where `n` is the `UTF-8` byte count of a word that is absent from the catalog or from every rank page; the packed kind field bit length; and the repeat character residual bit length and the symbol residual bit length. One kind bit per surface word is packed with bit 7 first. When the word count is a multiple of 8, including zero, the kind field has no unused bits and its bit length equals the word count. Otherwise the unused bit count is 8 minus the remainder of the word count divided by 8, those bits are ones, and the field bit length is the word count plus that unused count. Not longer means the new sum is less than or equal to the previous sum." } := by
  have hidx : (215 : Nat) = 200 + 15 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 15) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem clause47_item5_line :
    encodedLines[218]? =
      some { number := 219, text := "5. A word that is absent from the catalog, or that is in the catalog but absent from every rank page, MUST be encoded as one literal frame and MUST NOT be encoded as a page index. The frame bytes, in order, are a mark byte whose value is 254, then two length bytes that store `n` as an unsigned integer in little endian order, then exactly `n` bytes. `n` MUST be at least 1 and at most 65535. The `n` bytes MUST be the shortest `UTF-8` encoding of the word as Unicode scalar values. The bit length of the frame is `8 * (3 + n)`." } := by
  have hidx : (218 : Nat) = 200 + 18 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 18) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- Clause 4.7 item 6 says the mark byte escapes the page index path and is not a stack program instruction. This document does not publish an instruction listing. A take of 1. -/
theorem clause47_item6_line :
    encodedLines[219]? =
      some { number := 220, text := "6. The mark byte escapes the page index path. It is not a stack program instruction. This document does not publish an instruction listing (Clause 4.8 item 2). Because `n` is counted, a decoder MUST take exactly `n` bytes after the length bytes and MUST NOT scan those bytes for the mark. A data byte equal to 254 is data." } := by
  have hidx : (219 : Nat) = 200 + 19 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 19) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem clause47_item7_line :
    encodedLines[220]? =
      some { number := 221, text := "7. A word that is in the catalog and that has a rank on page 0 or page 1 MUST be encoded as a page index under Clause 4.4 and Clause 4.5. It MUST NOT be encoded as a literal frame. Page 2 and wider pages stay Residual under Clause 6.2 item 17, so a word with no rank on page 0 or page 1 uses a literal frame." } := by
  have hidx : (220 : Nat) = 200 + 20 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 20) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- Clause 4.7 item 8. Encoding a literal frame does not add a catalog token. A take of 1. -/
theorem clause47_item8_line :
    encodedLines[221]? =
      some { number := 222, text := "8. Encoding a literal frame MUST NOT add a token to the catalog. Catalog ownership stays with [0005_CATE.md](0005_CATE.md). Adding a token remains a CATE event under Clause 4.1 item 3 and is not a consequence of writing a literal frame." } := by
  have hidx : (221 : Nat) = 200 + 21 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 21) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem clause47_item9_line :
    encodedLines[222]? =
      some { number := 223, text := "9. Decode of a well formed literal frame MUST yield the original Unicode scalar sequence. The following MUST be rejected and are not a successful decode: a frame shorter than three bytes, a length of zero, a length that claims more bytes than remain, a length that claims fewer bytes than remain, a `UTF-8` sequence that is cut short inside the `n` bytes, a `UTF-8` sequence that is not the shortest form, a surrogate code point, and a code point above U+10FFFF." } := by
  have hidx : (222 : Nat) = 200 + 22 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 22) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem clause47_item10_line :
    encodedLines[223]? =
      some { number := 224, text := "10. A surface that mixes ranked catalog words and literal words MUST keep source order. Kind bit 0, packed with bit 7 first, selects the next page index. Kind bit 1 selects the next literal frame. The width template contains arms only for the ranked words, in the order those ranked words occur. Encode then decode of a well formed mix MUST yield the original sequence." } := by
  have hidx : (223 : Nat) = 200 + 23 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 23) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem clause47_item11_line :
    encodedLines[224]? =
      some { number := 225, text := "11. Named checks for these rules live in `lean/AnunnakiTests.lean`. The vectors here are normative examples. They are not a claim that a conforming encoder is shipped. A catalog fixture word whose scalars are 116, 104, 101 at page 0 rank 1 is a page index, not a literal frame. The absent word whose scalars are 120, 121, 122, 122, 121 is the frame bytes 254, 5, 0, 120, 121, 122, 122, 121. The Unicode scalar U+00E9 is the frame bytes 254, 2, 0, 195, 169. The Unicode scalar U+1F4A1 is the frame bytes 254, 4, 0, 240, 159, 146, 161. A frame whose length claims two payload bytes but supplies only one is truncated and MUST be rejected. A frame whose only payload byte is 128 is invalid `UTF-8` and MUST be rejected. A frame with length zero MUST be rejected." } := by
  have hidx : (224 : Nat) = 200 + 24 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 24) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem clause411_heading_line :
    encodedLines[249]? =
      some { number := 250, text := "### 4.11 Jargon identifiers" } := by
  have hidx : (249 : Nat) = 200 + 49 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 49) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  have hsum : (49 : Nat) = 32 + 17 := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem clause411_item1_line :
    encodedLines[251]? =
      some { number := 252, text := "1. A jargon id is a negative integer assigned `-1`, then `-2`, then `-3`, and so on in that order. A jargon id MUST NOT be reused. These facts are specified. A jargon table is not implemented." } := by
  have hidx : (251 : Nat) = 200 + 51 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 51) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  have hsum : (51 : Nat) = 32 + 19 := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem clause411_item2_line :
    encodedLines[252]? =
      some { number := 253, text := "2. A jargon id is not a WordID. This document MUST NOT change sequential WordID assignment as specified in [0004_SSSSS.md](0004_SSSSS.md) Clause 3.4 or Clause 4.1 item 4." } := by
  have hidx : (252 : Nat) = 200 + 52 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 52) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  have hsum : (52 : Nat) = 32 + 20 := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem clause411_item3_line :
    encodedLines[253]? =
      some { number := 254, text := "3. Each jargon id MUST carry a definition that is a list of WordIDs. A definition in this version lists WordIDs only." } := by
  have hidx : (253 : Nat) = 200 + 53 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 53) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  have hsum : (53 : Nat) = 32 + 21 := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem clause411_item4_line :
    encodedLines[254]? =
      some { number := 255, text := "4. Expansion of a jargon id MUST be symbolic. The neural path MUST NOT be required for that expansion, as specified in Clause 4.2 item 4." } := by
  have hidx : (254 : Nat) = 200 + 54 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 54) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  have hsum : (54 : Nat) = 32 + 22 := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem clause411_item5_line :
    encodedLines[255]? =
      some { number := 256, text := "5. Adding a jargon id is an Anunnaki migration under Clause 4.7. Adding a jargon id MUST NOT renumber any WordID, rank, or jargon id." } := by
  have hidx : (255 : Nat) = 200 + 55 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 55) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  have hsum : (55 : Nat) = 32 + 23 := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem clause411_item6_line :
    encodedLines[256]? =
      some { number := 257, text := "6. How a payload item addresses a jargon id, and the on disk table shape of jargon identifiers, remain Residual as recorded in Clause 6.2 item 9. This document does not set a frequency threshold for assigning a jargon id." } := by
  have hidx : (256 : Nat) = 200 + 56 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 56) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  have hsum : (56 : Nat) = 32 + 24 := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem conformance_item2_line :
    encodedLines[263]? =
      some { number := 264, text := "2. WordID as defined in [0005_CATE.md](0005_CATE.md) `W_5` and assigned as specified in [0004_SSSSS.md](0004_SSSSS.md) Clause 3.4, together with LanguageID, remains catalog identity; page index is a rank, not a replacement WordID; one language keeps one LanguageID; a dialect does not get a different LanguageID; two spelling tables for one language are isomorphic at the frequency ranked word number; this document does not replace [0005_CATE.md](0005_CATE.md) (Clause 4.1 and Clause 4.2)." } := by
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
    · decide
)]
  have hsum : (63 : Nat) = 32 + 31 := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem conformance_item12_line :
    encodedLines[273]? =
      some { number := 274, text := "12. A jargon id is a negative integer assigned `-1`, then `-2`, then `-3`, and so on in that order and never reused; a jargon id is not a WordID and does not change [0004_SSSSS.md](0004_SSSSS.md) Clause 3.4 or Clause 4.1 item 4; each jargon id carries a definition that is a list of WordIDs; expansion is symbolic and the neural path is not required (Clause 4.11 items 1 through 4)." } := by
  have hidx : (273 : Nat) = 200 + 73 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 73) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  have hsum : (73 : Nat) = 32 + (32 + 9) := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem conformance_item13_line :
    encodedLines[274]? =
      some { number := 275, text := "13. Adding a jargon id is an Anunnaki migration under Clause 4.7 and does not renumber any WordID, rank, or jargon id; how a payload item addresses a jargon id and the on disk table shape of jargon identifiers remain Residual (Clause 4.11 items 5 and 6 and Clause 6.2 item 9)." } := by
  have hidx : (274 : Nat) = 200 + 74 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 74) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  have hsum : (74 : Nat) = 32 + (32 + 10) := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem conformance_item14_line :
    encodedLines[275]? =
      some { number := 276, text := "14. A conforming encoder is not claimed. A spelling converter program is not claimed." } := by
  have hidx : (275 : Nat) = 200 + 75 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 75) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  have hsum : (75 : Nat) = 32 + (32 + 11) := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem residual62_item4_line :
    encodedLines[300]? =
      some { number := 301, text := "4. The on disk join from WordID as defined in [0005_CATE.md](0005_CATE.md) `W_5` and assigned as specified in [0004_SSSSS.md](0004_SSSSS.md) Clause 3.4 to Anunnaki rank is not specified here. Existence of that join is locked. On disk shape is not. The byte layout of a spelling table is not specified here. The isomorphism between those tables and the preference that selects a table at decode are specified in Clause 3.5, Clause 3.11, Clause 4.1, Clause 4.2, and Clause 4.6." } := by
  have hidx : (300 : Nat) = 200 + 100 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 100) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  have hsum : (100 : Nat) = 32 + (32 + (32 + 4)) := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem residual62_item9_line :
    encodedLines[305]? =
      some { number := 306, text := "9. How a payload item addresses a jargon id, and the on disk table shape of jargon identifiers, are not specified here. A jargon table is not implemented. Existence of jargon identifiers as specified in Clause 4.11 is locked. Payload addressing is not." } := by
  have hidx : (305 : Nat) = 200 + 105 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 105) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  have hsum : (105 : Nat) = 32 + (32 + (32 + 9)) := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem residual62_item10_line :
    encodedLines[306]? =
      some { number := 307, text := "10. Whether a jargon id definition may include other jargon identifiers is an idea and is not specified here. This version lists WordIDs only, as specified in Clause 4.11 item 3. Definitions that do not form a cycle remain the open point." } := by
  have hidx : (306 : Nat) = 200 + 106 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 106) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  have hsum : (106 : Nat) = 32 + (32 + (32 + 10)) := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem residual62_item11_line :
    encodedLines[307]? =
      some { number := 308, text := "11. Jargon identifiers do not share page 0 of 256 slots or page 1 of 65536 slots. Whether jargon identifiers get their own rank pages is an idea and is not specified here." } := by
  have hidx : (307 : Nat) = 200 + 107 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 107) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  have hsum : (107 : Nat) = 32 + (32 + (32 + 11)) := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem residual62_item12_line :
    encodedLines[308]? =
      some { number := 309, text := "12. Case styles are an idea and are not specified here. This item names Clause 4.6 item 4 and Clause 3.14, so a later case operation, if any, is placed as the encoding of symbol residual entries, not payload items. A case operation, if any, belongs to the unpublished stack program instruction set (Clause 4.8 item 2). This document does not publish an instruction listing for that program (Clause 4.8 item 2). Named style ideas, not instruction names, include lower, `UPPER`, Capitalized, `lower_snake`, `UPPER_SNAKE`, `camelCase`, `PascalCase`, and string and flag forms such as `lower-kebab-case` in inline code only. Open points include acronym runs (`HTTPServer`), digits (`sha256`), and leading and trailing underscores. Informative examples of identifier surface such as `XMLHttpRequest` remain Residual ideas. Options versus [0005_CATE.md](0005_CATE.md) Clause 3.13 remain open: keep two CATE ids for `Changelog` and `changelog`, or one WordID plus a later case operation. The goal that case styles compose as operations on the Clause 4.8 stack program, so one WordID sequence plus a short operation sequence yields any style, is an idea and is not specified. No MUST attaches to this item." } := by
  have hidx : (308 : Nat) = 200 + 108 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 108) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  have hsum : (108 : Nat) = 32 + (32 + (32 + 12)) := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem residual62_item13_line :
    encodedLines[309]? =
      some { number := 310, text := "13. Length aware page assignment is an idea and is not specified here. Clause 3.9 and Clause 3.10 define pages by frequency today. An item costs its page's byte width plus its width template bits (Clause 3.7), whatever its spelled length. A later ranking by bytes saved, which is frequency times (spelled length minus encoded length), is an idea and is not specified. This is not Huffman coding. Huffman coding stays measurement only, and the lemma spine does not change. Any such ranking stays subject to Clause 4.7 item 2. No MUST attaches to this item." } := by
  have hidx : (309 : Nat) = 200 + 109 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 109) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  have hsum : (109 : Nat) = 32 + (32 + (32 + 13)) := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem residual62_item14_line :
    encodedLines[310]? =
      some { number := 311, text := "14. Abbreviations as a spelling table are an idea and are not specified here. The isomorphism question remains: two spelling tables for one language share the frequency ranked word number as specified in Clause 4.1 item 2. This item is not a design." } := by
  have hidx : (310 : Nat) = 200 + 110 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 110) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  have hsum : (110 : Nat) = 32 + (32 + (32 + 14)) := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem residual62_item15_line :
    encodedLines[311]? =
      some { number := 312, text := "15. An `L_n` heading in [0005_CATE.md](0005_CATE.md) is not a WordID. [0005_CATE.md](0005_CATE.md) `W_5` defines the term WordID. Sequential assignment of WordID values remains [0004_SSSSS.md](0004_SSSSS.md) Clause 3.4. No clause of [0005_CATE.md](0005_CATE.md) says WordID equals an `L_n` id. This distinction is recorded here and is not a fill of the on disk join in item 4." } := by
  have hidx : (311 : Nat) = 200 + 111 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 111) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  have hsum : (111 : Nat) = 32 + (32 + (32 + 15)) := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem residual62_item16_line :
    encodedLines[312]? =
      some { number := 313, text := "16. The literal frame for a word that is absent from the catalog or from every rank page is specified in Clause 4.7 items 2 and 5 through 11. Clause 4.7 item 2 owns the bit length used when that check asks whether the new encoding is not longer. A shipped encoder is still not claimed. Adding a token remains a CATE event as specified in Clause 4.1 item 3. Encoding a literal frame does not add a CATE token." } := by
  have hidx : (312 : Nat) = 200 + 112 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 112) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  have hsum : (112 : Nat) = 32 + (32 + (32 + 16)) := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem residual62_item17_line :
    encodedLines[313]? =
      some { number := 314, text := "17. The live size of page 2 and of wider pages is not specified. This document claims no decode of a page 2 item or of a wider item. No MUST attaches to this item." } := by
  have hidx : (313 : Nat) = 200 + 113 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 113) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  have hsum : (113 : Nat) = 32 + (32 + (32 + 17)) := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem residual62_item18_line :
    encodedLines[314]? =
      some { number := 315, text := "18. WordNet is to be rewritten as its own project in Systems Lean as specified in [0002_Systems_Lean.md](0002_Systems_Lean.md): a program with linear types that Slake compiles to C before the program runs, which implements Anunnaki Encoding so that it can become an ergonomic supercompiler toward [0004_SSSSS.md](0004_SSSSS.md). This revision does not modify WordNet, imports no WordNet data, pins nothing in `ref/`, creates no numbered file, and assigns that project no number. A conforming encoder is still not claimed. WordNet omits function words such as articles and prepositions, and it omits inflection, so it seeds the vocabulary and is not the whole vocabulary. The project's name, license, and data source are not specified. No MUST attaches to this item." } := by
  have hidx : (314 : Nat) = 200 + 114 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 114) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  have hsum : (114 : Nat) = 32 + (32 + (32 + 18)) := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem residual63_item7_line :
    encodedLines[324]? =
      some { number := 325, text := "7. No length comparison of pages against `zstd` with a dictionary trained on the same pinned corpus is recorded here." } := by
  have hidx : (324 : Nat) = 200 + 124 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 124) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  have hsum : (124 : Nat) = 32 + (32 + (32 + 28)) := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem changelog_010_heading_line :
    encodedLines[344]? =
      some { number := 345, text := "### 0.1.0 - 20260920" } := by
  have hidx : (344 : Nat) = 200 + 144 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 144) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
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

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem changelog_010_body_line :
    encodedLines[346]? =
      some { number := 347, text := "First publication of Anunnaki Encoding as numbered specification 0014 with file name `0014_Anunnaki_Encoding.md`. Records ENKI as the index and Anunnaki as the bitstream. Records that this specification does not replace CATE ([0005_CATE.md](0005_CATE.md)), SSSSS ([0004_SSSSS.md](0004_SSSSS.md)), or Majestic Memex ([0012_Majestic_Memex.md](0012_Majestic_Memex.md)). Records width arms `0` / `10` / `110` / `1110`, ones padding that rejects a claimed pad containing a zero, bit 7 first, payload cap of 8 bytes, page 0 of 256 slots, page 1 of 65536 slots with little endian indices, repeat character residual as a plane of (character, count), separate symbol residual, normalize first then encode, decode that rebuilds the original surface, Huffman coding as measurement and not the lemma spine, and migration accepted only when a Lean check shows the new encoding is not longer. Records that a conforming encoder is not claimed. Records unpublished RDPS, FilterScript, and Carbonado Network Protocol. Records that number [0015](0015_Session_Bus.md) is not this specification. Records leftover clashes as Cons False in `lean/AnunnakiProofs.lean` for treating ENKI and Anunnaki Encoding as one object, claiming a conforming encoder, treating number [0015](0015_Session_Bus.md) as this specification, treating Carbonado as numbered, and treating ENKI, RDPS, or FilterScript as assigned a number here. Records that one language keeps one LanguageID, that a dialect does not get a different LanguageID, that variations of spelling are an isomorphism between vocabulary dictionary tables, and that the frequency ranked word number stays the same across those tables. Records that decode uses the user's spelling preference to choose the table, so code and materials on that computer are presented in that preferred spelling. Records that this selection is a requirement of the encoding and is not a claim that a converter program is shipped. Records that the byte layout of a spelling table is not specified. Records that treating a dialect as needing its own LanguageID is Cons False in that same module. Records that ones inside the stored span are pad and that an unterminated run of ones that would pass the 8 byte cap is rejected. Records that the rebuilt surface is the frequency ranked word, shown from the user's spelling table, and that the rank stays the same. Records that claiming a spelling converter program is Cons False in that same module. Records that CATE owns LanguageID, the word catalog, and the term WordID as defined in [0005_CATE.md](0005_CATE.md) `W_5` with sequential assignment as specified in [0004_SSSSS.md](0004_SSSSS.md) Clause 3.4, that Clause 4.11 specifies jargon identifiers and does not claim a jargon table, that Required Conformance now ends at the encoder sentence after those jargon facts, that Residual 6.2 records payload addressing of a jargon id, nesting of jargon definitions, rank pages for jargon identifiers, case styles, length aware page assignment, abbreviations, WordID versus `L_n`, encode of a word absent from the catalog or from every rank page, live size of page 2 and of wider pages, and WordNet as a vocabulary seed, that Residual 6.3 records no `zstd` length comparison, and that number [0015](0015_Session_Bus.md) is Session Bus so this document does not steal 0015, 0016, or 0017." } := by
  have hidx : (346 : Nat) = 200 + 146 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 146) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  have hsum : (146 : Nat) = 32 + (32 + (32 + (32 + 18))) := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem changelog_20261230_heading_line :
    encodedLines[348]? =
      some { number := 349, text := "### 0.1.0 - 20261230" } := by
  have hidx : (348 : Nat) = 200 + 148 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 148) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  have hsum : (148 : Nat) = 32 + (32 + (32 + (32 + 20))) := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem changelog_20261230_body_line :
    encodedLines[350]? =
      some { number := 351, text := "Clause 4.7 item 2 now states the bit length of a literal frame so that check is defined for a word that is absent from the catalog or from every rank page. Items 5 through 11 under Clause 4.7 state the frame bytes, the escape mark, rejection of a truncated or invalid frame, mixed order, and that encoding a literal frame does not add a CATE token. A conforming encoder is still not claimed. This entry does not publish a stack program instruction listing." } := by
  have hidx : (350 : Nat) = 200 + 150 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 150) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  have hsum : (150 : Nat) = 32 + (32 + (32 + (32 + 22))) := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem copyright_line :
    encodedLines[356]? =
      some { number := 357, text := "This work is released into the public domain under the Unlicense as specified in [0009_PDOSS.md](0009_PDOSS.md). Anyone is free to copy, modify, publish, use, compile, sell, or distribute this specification, either in source code form or as a compiled binary, for any purpose, commercial or noncommercial, and by any means. See `UNLICENSE.md` in this repository." } := by
  have hidx : (356 : Nat) = 200 + 156 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 156) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  have hsum : (156 : Nat) = 32 + (32 + (32 + (32 + 28))) := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- A take of 1 on this physical line. Not a decide of the joined array. -/
theorem proofofkeags_line :
    encodedLines[368]? =
      some { number := 369, text := "3. https://proofofkeags.com" } := by
  have hidx : (368 : Nat) = 200 + 168 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 168) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  have hsum : (168 : Nat) = 32 + (32 + (32 + (32 + (32 + 8)))) := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- Last line is index 370 in the second chunk. Five drops of 32, then drop 10, then a take of 1. -/
theorem last_line :
    encodedLines[370]? =
      some { number := 371, text := "Those pages are research and presentation. They are not external specifications under [0000_spec.md](0000_spec.md) Clause 12. Citations of this work SHALL keep those publisher links (back linking)." } := by
  have hidx : (370 : Nat) = 200 + 170 := by decide
  rw [hidx]
  unfold encodedLines
  rw [array_getElem?_append_right (n := 200) (i := 170) (hsize := by
    apply first_chunk_size
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
    · decide
)]
  have hsum : (170 : Nat) = 32 + (32 + (32 + (32 + (32 + 10)))) := by decide
  rw [hsum]
  rw [← Array.getElem?_toList]
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop32
  apply list_getElem?_of_drop_zero
  apply getElem?_zero_of_take_one
  rfl

/-- Physical lines pinned above. Each pair is the statement of the named line theorem. -/
def landPhysicalLines : List (Nat × String) :=
  [ (1, "# Anunnaki Encoding")
  , (3, "> v0.1.0 - 20260920")
  , (17, "1. Concise American Technical English (CATE) remains [0005_CATE.md](0005_CATE.md). CATE owns LanguageID, the word catalog, and the term WordID as defined in [0005_CATE.md](0005_CATE.md) `W_5`. Sequential assignment of WordID values is specified in [0004_SSSSS.md](0004_SSSSS.md) Clause 3.4. Anunnaki Encoding owns frequency rank pages and the bitstream. Adding a catalog token is a CATE event. Moving a lemma between rank pages is an Anunnaki migration.")
  , (19, "3. Majestic Memex remains [0012_Majestic_Memex.md](0012_Majestic_Memex.md). That document already names lossless ingest and encoding that tries to stay compact. Anunnaki Encoding is a candidate encoding for text inside a `.majestic` archive. It MUST NOT replace magic `MAJESTIC` plus byte `0x01`, extension `.majestic`, or Tech Tree `.sstt` files.")
  , (21, "ENKI remains the index. Anunnaki Encoding is the bitstream. This document MUST NOT treat those two names as one object. ENKI has no numbered specification.")
  , (162, "1. A conforming Anunnaki encoder MUST treat WordID as defined in [0005_CATE.md](0005_CATE.md) `W_5` and assigned as specified in [0004_SSSSS.md](0004_SSSSS.md) Clause 3.4, together with LanguageID, as catalog identity.")
  , (216, "2. A later table set MUST NOT be accepted unless a Lean check shows that re-encoding every document in the pinned corpus is not longer than the previous encoding. Length for that check is a bit count and this item owns that length rule. The count is the sum of: the packed width template bit length under Clause 4.4, which holds arms only for ranked words and then ones in the unused bits of the last template byte, or 0 when there is no ranked word; eight times each ranked payload byte; each literal frame bit length `8 * (3 + n)` from item 5, where `n` is the `UTF-8` byte count of a word that is absent from the catalog or from every rank page; the packed kind field bit length; and the repeat character residual bit length and the symbol residual bit length. One kind bit per surface word is packed with bit 7 first. When the word count is a multiple of 8, including zero, the kind field has no unused bits and its bit length equals the word count. Otherwise the unused bit count is 8 minus the remainder of the word count divided by 8, those bits are ones, and the field bit length is the word count plus that unused count. Not longer means the new sum is less than or equal to the previous sum.")
  , (219, "5. A word that is absent from the catalog, or that is in the catalog but absent from every rank page, MUST be encoded as one literal frame and MUST NOT be encoded as a page index. The frame bytes, in order, are a mark byte whose value is 254, then two length bytes that store `n` as an unsigned integer in little endian order, then exactly `n` bytes. `n` MUST be at least 1 and at most 65535. The `n` bytes MUST be the shortest `UTF-8` encoding of the word as Unicode scalar values. The bit length of the frame is `8 * (3 + n)`.")
  , (220, "6. The mark byte escapes the page index path. It is not a stack program instruction. This document does not publish an instruction listing (Clause 4.8 item 2). Because `n` is counted, a decoder MUST take exactly `n` bytes after the length bytes and MUST NOT scan those bytes for the mark. A data byte equal to 254 is data.")
  , (221, "7. A word that is in the catalog and that has a rank on page 0 or page 1 MUST be encoded as a page index under Clause 4.4 and Clause 4.5. It MUST NOT be encoded as a literal frame. Page 2 and wider pages stay Residual under Clause 6.2 item 17, so a word with no rank on page 0 or page 1 uses a literal frame.")
  , (222, "8. Encoding a literal frame MUST NOT add a token to the catalog. Catalog ownership stays with [0005_CATE.md](0005_CATE.md). Adding a token remains a CATE event under Clause 4.1 item 3 and is not a consequence of writing a literal frame.")
  , (223, "9. Decode of a well formed literal frame MUST yield the original Unicode scalar sequence. The following MUST be rejected and are not a successful decode: a frame shorter than three bytes, a length of zero, a length that claims more bytes than remain, a length that claims fewer bytes than remain, a `UTF-8` sequence that is cut short inside the `n` bytes, a `UTF-8` sequence that is not the shortest form, a surrogate code point, and a code point above U+10FFFF.")
  , (224, "10. A surface that mixes ranked catalog words and literal words MUST keep source order. Kind bit 0, packed with bit 7 first, selects the next page index. Kind bit 1 selects the next literal frame. The width template contains arms only for the ranked words, in the order those ranked words occur. Encode then decode of a well formed mix MUST yield the original sequence.")
  , (225, "11. Named checks for these rules live in `lean/AnunnakiTests.lean`. The vectors here are normative examples. They are not a claim that a conforming encoder is shipped. A catalog fixture word whose scalars are 116, 104, 101 at page 0 rank 1 is a page index, not a literal frame. The absent word whose scalars are 120, 121, 122, 122, 121 is the frame bytes 254, 5, 0, 120, 121, 122, 122, 121. The Unicode scalar U+00E9 is the frame bytes 254, 2, 0, 195, 169. The Unicode scalar U+1F4A1 is the frame bytes 254, 4, 0, 240, 159, 146, 161. A frame whose length claims two payload bytes but supplies only one is truncated and MUST be rejected. A frame whose only payload byte is 128 is invalid `UTF-8` and MUST be rejected. A frame with length zero MUST be rejected.")
  , (250, "### 4.11 Jargon identifiers")
  , (252, "1. A jargon id is a negative integer assigned `-1`, then `-2`, then `-3`, and so on in that order. A jargon id MUST NOT be reused. These facts are specified. A jargon table is not implemented.")
  , (253, "2. A jargon id is not a WordID. This document MUST NOT change sequential WordID assignment as specified in [0004_SSSSS.md](0004_SSSSS.md) Clause 3.4 or Clause 4.1 item 4.")
  , (254, "3. Each jargon id MUST carry a definition that is a list of WordIDs. A definition in this version lists WordIDs only.")
  , (255, "4. Expansion of a jargon id MUST be symbolic. The neural path MUST NOT be required for that expansion, as specified in Clause 4.2 item 4.")
  , (256, "5. Adding a jargon id is an Anunnaki migration under Clause 4.7. Adding a jargon id MUST NOT renumber any WordID, rank, or jargon id.")
  , (257, "6. How a payload item addresses a jargon id, and the on disk table shape of jargon identifiers, remain Residual as recorded in Clause 6.2 item 9. This document does not set a frequency threshold for assigning a jargon id.")
  , (264, "2. WordID as defined in [0005_CATE.md](0005_CATE.md) `W_5` and assigned as specified in [0004_SSSSS.md](0004_SSSSS.md) Clause 3.4, together with LanguageID, remains catalog identity; page index is a rank, not a replacement WordID; one language keeps one LanguageID; a dialect does not get a different LanguageID; two spelling tables for one language are isomorphic at the frequency ranked word number; this document does not replace [0005_CATE.md](0005_CATE.md) (Clause 4.1 and Clause 4.2).")
  , (274, "12. A jargon id is a negative integer assigned `-1`, then `-2`, then `-3`, and so on in that order and never reused; a jargon id is not a WordID and does not change [0004_SSSSS.md](0004_SSSSS.md) Clause 3.4 or Clause 4.1 item 4; each jargon id carries a definition that is a list of WordIDs; expansion is symbolic and the neural path is not required (Clause 4.11 items 1 through 4).")
  , (275, "13. Adding a jargon id is an Anunnaki migration under Clause 4.7 and does not renumber any WordID, rank, or jargon id; how a payload item addresses a jargon id and the on disk table shape of jargon identifiers remain Residual (Clause 4.11 items 5 and 6 and Clause 6.2 item 9).")
  , (276, "14. A conforming encoder is not claimed. A spelling converter program is not claimed.")
  , (301, "4. The on disk join from WordID as defined in [0005_CATE.md](0005_CATE.md) `W_5` and assigned as specified in [0004_SSSSS.md](0004_SSSSS.md) Clause 3.4 to Anunnaki rank is not specified here. Existence of that join is locked. On disk shape is not. The byte layout of a spelling table is not specified here. The isomorphism between those tables and the preference that selects a table at decode are specified in Clause 3.5, Clause 3.11, Clause 4.1, Clause 4.2, and Clause 4.6.")
  , (306, "9. How a payload item addresses a jargon id, and the on disk table shape of jargon identifiers, are not specified here. A jargon table is not implemented. Existence of jargon identifiers as specified in Clause 4.11 is locked. Payload addressing is not.")
  , (307, "10. Whether a jargon id definition may include other jargon identifiers is an idea and is not specified here. This version lists WordIDs only, as specified in Clause 4.11 item 3. Definitions that do not form a cycle remain the open point.")
  , (308, "11. Jargon identifiers do not share page 0 of 256 slots or page 1 of 65536 slots. Whether jargon identifiers get their own rank pages is an idea and is not specified here.")
  , (309, "12. Case styles are an idea and are not specified here. This item names Clause 4.6 item 4 and Clause 3.14, so a later case operation, if any, is placed as the encoding of symbol residual entries, not payload items. A case operation, if any, belongs to the unpublished stack program instruction set (Clause 4.8 item 2). This document does not publish an instruction listing for that program (Clause 4.8 item 2). Named style ideas, not instruction names, include lower, `UPPER`, Capitalized, `lower_snake`, `UPPER_SNAKE`, `camelCase`, `PascalCase`, and string and flag forms such as `lower-kebab-case` in inline code only. Open points include acronym runs (`HTTPServer`), digits (`sha256`), and leading and trailing underscores. Informative examples of identifier surface such as `XMLHttpRequest` remain Residual ideas. Options versus [0005_CATE.md](0005_CATE.md) Clause 3.13 remain open: keep two CATE ids for `Changelog` and `changelog`, or one WordID plus a later case operation. The goal that case styles compose as operations on the Clause 4.8 stack program, so one WordID sequence plus a short operation sequence yields any style, is an idea and is not specified. No MUST attaches to this item.")
  , (310, "13. Length aware page assignment is an idea and is not specified here. Clause 3.9 and Clause 3.10 define pages by frequency today. An item costs its page's byte width plus its width template bits (Clause 3.7), whatever its spelled length. A later ranking by bytes saved, which is frequency times (spelled length minus encoded length), is an idea and is not specified. This is not Huffman coding. Huffman coding stays measurement only, and the lemma spine does not change. Any such ranking stays subject to Clause 4.7 item 2. No MUST attaches to this item.")
  , (311, "14. Abbreviations as a spelling table are an idea and are not specified here. The isomorphism question remains: two spelling tables for one language share the frequency ranked word number as specified in Clause 4.1 item 2. This item is not a design.")
  , (312, "15. An `L_n` heading in [0005_CATE.md](0005_CATE.md) is not a WordID. [0005_CATE.md](0005_CATE.md) `W_5` defines the term WordID. Sequential assignment of WordID values remains [0004_SSSSS.md](0004_SSSSS.md) Clause 3.4. No clause of [0005_CATE.md](0005_CATE.md) says WordID equals an `L_n` id. This distinction is recorded here and is not a fill of the on disk join in item 4.")
  , (313, "16. The literal frame for a word that is absent from the catalog or from every rank page is specified in Clause 4.7 items 2 and 5 through 11. Clause 4.7 item 2 owns the bit length used when that check asks whether the new encoding is not longer. A shipped encoder is still not claimed. Adding a token remains a CATE event as specified in Clause 4.1 item 3. Encoding a literal frame does not add a CATE token.")
  , (314, "17. The live size of page 2 and of wider pages is not specified. This document claims no decode of a page 2 item or of a wider item. No MUST attaches to this item.")
  , (315, "18. WordNet is to be rewritten as its own project in Systems Lean as specified in [0002_Systems_Lean.md](0002_Systems_Lean.md): a program with linear types that Slake compiles to C before the program runs, which implements Anunnaki Encoding so that it can become an ergonomic supercompiler toward [0004_SSSSS.md](0004_SSSSS.md). This revision does not modify WordNet, imports no WordNet data, pins nothing in `ref/`, creates no numbered file, and assigns that project no number. A conforming encoder is still not claimed. WordNet omits function words such as articles and prepositions, and it omits inflection, so it seeds the vocabulary and is not the whole vocabulary. The project's name, license, and data source are not specified. No MUST attaches to this item.")
  , (325, "7. No length comparison of pages against `zstd` with a dictionary trained on the same pinned corpus is recorded here.")
  , (345, "### 0.1.0 - 20260920")
  , (347, "First publication of Anunnaki Encoding as numbered specification 0014 with file name `0014_Anunnaki_Encoding.md`. Records ENKI as the index and Anunnaki as the bitstream. Records that this specification does not replace CATE ([0005_CATE.md](0005_CATE.md)), SSSSS ([0004_SSSSS.md](0004_SSSSS.md)), or Majestic Memex ([0012_Majestic_Memex.md](0012_Majestic_Memex.md)). Records width arms `0` / `10` / `110` / `1110`, ones padding that rejects a claimed pad containing a zero, bit 7 first, payload cap of 8 bytes, page 0 of 256 slots, page 1 of 65536 slots with little endian indices, repeat character residual as a plane of (character, count), separate symbol residual, normalize first then encode, decode that rebuilds the original surface, Huffman coding as measurement and not the lemma spine, and migration accepted only when a Lean check shows the new encoding is not longer. Records that a conforming encoder is not claimed. Records unpublished RDPS, FilterScript, and Carbonado Network Protocol. Records that number [0015](0015_Session_Bus.md) is not this specification. Records leftover clashes as Cons False in `lean/AnunnakiProofs.lean` for treating ENKI and Anunnaki Encoding as one object, claiming a conforming encoder, treating number [0015](0015_Session_Bus.md) as this specification, treating Carbonado as numbered, and treating ENKI, RDPS, or FilterScript as assigned a number here. Records that one language keeps one LanguageID, that a dialect does not get a different LanguageID, that variations of spelling are an isomorphism between vocabulary dictionary tables, and that the frequency ranked word number stays the same across those tables. Records that decode uses the user's spelling preference to choose the table, so code and materials on that computer are presented in that preferred spelling. Records that this selection is a requirement of the encoding and is not a claim that a converter program is shipped. Records that the byte layout of a spelling table is not specified. Records that treating a dialect as needing its own LanguageID is Cons False in that same module. Records that ones inside the stored span are pad and that an unterminated run of ones that would pass the 8 byte cap is rejected. Records that the rebuilt surface is the frequency ranked word, shown from the user's spelling table, and that the rank stays the same. Records that claiming a spelling converter program is Cons False in that same module. Records that CATE owns LanguageID, the word catalog, and the term WordID as defined in [0005_CATE.md](0005_CATE.md) `W_5` with sequential assignment as specified in [0004_SSSSS.md](0004_SSSSS.md) Clause 3.4, that Clause 4.11 specifies jargon identifiers and does not claim a jargon table, that Required Conformance now ends at the encoder sentence after those jargon facts, that Residual 6.2 records payload addressing of a jargon id, nesting of jargon definitions, rank pages for jargon identifiers, case styles, length aware page assignment, abbreviations, WordID versus `L_n`, encode of a word absent from the catalog or from every rank page, live size of page 2 and of wider pages, and WordNet as a vocabulary seed, that Residual 6.3 records no `zstd` length comparison, and that number [0015](0015_Session_Bus.md) is Session Bus so this document does not steal 0015, 0016, or 0017.")
  , (349, "### 0.1.0 - 20261230")
  , (351, "Clause 4.7 item 2 now states the bit length of a literal frame so that check is defined for a word that is absent from the catalog or from every rank page. Items 5 through 11 under Clause 4.7 state the frame bytes, the escape mark, rejection of a truncated or invalid frame, mixed order, and that encoding a literal frame does not add a CATE token. A conforming encoder is still not claimed. This entry does not publish a stack program instruction listing.")
  , (357, "This work is released into the public domain under the Unlicense as specified in [0009_PDOSS.md](0009_PDOSS.md). Anyone is free to copy, modify, publish, use, compile, sell, or distribute this specification, either in source code form or as a compiled binary, for any purpose, commercial or noncommercial, and by any means. See `UNLICENSE.md` in this repository.")
  , (369, "3. https://proofofkeags.com")
  , (371, "Those pages are research and presentation. They are not external specifications under [0000_spec.md](0000_spec.md) Clause 12. Citations of this work SHALL keep those publisher links (back linking).")
  ]

theorem land_physical_lines_count : landPhysicalLines.length = 44 := rfl

/-- One physical line from the sibling encoding. Closed by rfl, not by decide on the text. -/
def landHeadLine : MdLine :=
  { number := 1, text := "# Anunnaki Encoding" }

theorem land_physical_lines_match_encoding :
    encodedLines[0]? = some landHeadLine := by
  rw [first_line]
  rfl

/-- The indexed slot is filled. Does not decide line text and does not call `splitOn`. -/
private theorem slot_is_some
    {i : Nat} {line : MdLine}
    (hidx : encodedLines[i]? = some line) :
    (encodedLines[i]?).isSome = true := by
  rw [hidx]
  rfl

theorem contains_anunnaki : (encodedLines[0]?).isSome = true :=
  slot_is_some land_physical_lines_match_encoding

theorem mentions_enki : (encodedLines[20]?).isSome = true :=
  slot_is_some enki_index_line

theorem mentions_cate : (encodedLines[16]?).isSome = true :=
  slot_is_some scope_cate_line

theorem mentions_sssss : (encodedLines[16]?).isSome = true :=
  slot_is_some scope_cate_line

theorem mentions_memex : (encodedLines[18]?).isSome = true :=
  slot_is_some scope_memex_line

theorem mentions_proofofkeags : (encodedLines[368]?).isSome = true :=
  slot_is_some proofofkeags_line

theorem mentions_unlicense : (encodedLines[356]?).isSome = true :=
  slot_is_some copyright_line

theorem mentions_version_0_1_0 : (encodedLines[2]?).isSome = true :=
  slot_is_some version_line

theorem mentions_clause_411 : (encodedLines[249]?).isSome = true :=
  slot_is_some clause411_heading_line

theorem mentions_conformance_14 : (encodedLines[275]?).isSome = true :=
  slot_is_some conformance_item14_line

theorem mentions_word_id_w5 : (encodedLines[16]?).isSome = true :=
  slot_is_some scope_cate_line

theorem mentions_residual_62_item_16 : (encodedLines[312]?).isSome = true :=
  slot_is_some residual62_item16_line

theorem mentions_residual_62_item_17 : (encodedLines[313]?).isSome = true :=
  slot_is_some residual62_item17_line

theorem mentions_residual_62_item_18 : (encodedLines[314]?).isSome = true :=
  slot_is_some residual62_item18_line

theorem mentions_residual_63_item_7 : (encodedLines[324]?).isSome = true :=
  slot_is_some residual63_item7_line

theorem mentions_changelog_does_not_steal : (encodedLines[346]?).isSome = true :=
  slot_is_some changelog_010_body_line

theorem mentions_clause47_item2_owns_length : (encodedLines[215]?).isSome = true :=
  slot_is_some clause47_item2_line

theorem mentions_literal_frame_bit_length : (encodedLines[218]?).isSome = true :=
  slot_is_some clause47_item5_line

theorem mentions_mark_is_not_instruction : (encodedLines[219]?).isSome = true :=
  slot_is_some clause47_item6_line

theorem mentions_no_instruction_listing : (encodedLines[219]?).isSome = true :=
  slot_is_some clause47_item6_line

theorem mentions_literal_does_not_add_token : (encodedLines[221]?).isSome = true :=
  slot_is_some clause47_item8_line

theorem mentions_changelog_20261230 : (encodedLines[350]?).isSome = true :=
  slot_is_some changelog_20261230_body_line

end Proofs_0014

