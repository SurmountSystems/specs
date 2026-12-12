/-
  PROOFS for the sibling line encoding of
  `0014_Anunnaki_Encoding.md`.

  This module is not the specification. It imports
  «0014_Anunnaki_Encoding» and establishes identities of that
  encoding. Meaning proofs live in AnunnakiProofs.lean. Numbered
  markdown remains the contract humans read.
-/

import «0014_Anunnaki_Encoding»
import FormalVibeficationSpec

set_option maxRecDepth 10000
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

theorem encoded_size : encodedLines.size = 360 := by native_decide

theorem line_count : lineCount = 360 := by native_decide

theorem line_count_matches_array : lineCount = encodedLines.size := rfl

theorem first_line :
    encodedLines[0]? =
      some { number := 1, text := "# Anunnaki Encoding" } := by
  native_decide

theorem version_line :
    encodedLines[2]? =
      some { number := 3, text := "> v0.1.0 - 20260920" } := by
  native_decide

theorem last_line :
    encodedLines[359]? =
      some { number := 360, text := "Those pages are research and presentation. They are not external specifications under [0000_spec.md](0000_spec.md) Clause 12. Citations of this work SHALL keep those publisher links (back linking)." } := by
  native_decide

/-- Physical lines for version 0.1.0, WordID ownership, Clause 4.11, Required Conformance items 12 through 14, Residual 6.2 items 9 through 18, Residual 6.3 item 7, and the 0.1.0 changelog sentence. One string per line. -/
def landPhysicalLines : List (Nat × String) :=
  [ (3, "> v0.1.0 - 20260920")
  , (17, "1. Concise American Technical English (CATE) remains [0005_CATE.md](0005_CATE.md). CATE owns LanguageID, the word catalog, and the term WordID as defined in [0005_CATE.md](0005_CATE.md) `W_5`. Sequential assignment of WordID values is specified in [0004_SSSSS.md](0004_SSSSS.md) Clause 3.4. Anunnaki Encoding owns frequency rank pages and the bitstream. Adding a catalog token is a CATE event. Moving a lemma between rank pages is an Anunnaki migration.")
  , (162, "1. A conforming Anunnaki encoder MUST treat WordID as defined in [0005_CATE.md](0005_CATE.md) `W_5` and assigned as specified in [0004_SSSSS.md](0004_SSSSS.md) Clause 3.4, together with LanguageID, as catalog identity.")
  , (243, "### 4.11 Jargon identifiers")
  , (245, "1. A jargon id is a negative integer assigned `-1`, then `-2`, then `-3`, and so on in that order. A jargon id MUST NOT be reused. These facts are specified. A jargon table is not implemented.")
  , (246, "2. A jargon id is not a WordID. This document MUST NOT change sequential WordID assignment as specified in [0004_SSSSS.md](0004_SSSSS.md) Clause 3.4 or Clause 4.1 item 4.")
  , (247, "3. Each jargon id MUST carry a definition that is a list of WordIDs. A definition in this version lists WordIDs only.")
  , (248, "4. Expansion of a jargon id MUST be symbolic. The neural path MUST NOT be required for that expansion, as specified in Clause 4.2 item 4.")
  , (249, "5. Adding a jargon id is an Anunnaki migration under Clause 4.7. Adding a jargon id MUST NOT renumber any WordID, rank, or jargon id.")
  , (250, "6. How a payload item addresses a jargon id, and the on disk table shape of jargon identifiers, remain Residual as recorded in Clause 6.2 item 9. This document does not set a frequency threshold for assigning a jargon id.")
  , (257, "2. WordID as defined in [0005_CATE.md](0005_CATE.md) `W_5` and assigned as specified in [0004_SSSSS.md](0004_SSSSS.md) Clause 3.4, together with LanguageID, remains catalog identity; page index is a rank, not a replacement WordID; one language keeps one LanguageID; a dialect does not get a different LanguageID; two spelling tables for one language are isomorphic at the frequency ranked word number; this document does not replace [0005_CATE.md](0005_CATE.md) (Clause 4.1 and Clause 4.2).")
  , (267, "12. A jargon id is a negative integer assigned `-1`, then `-2`, then `-3`, and so on in that order and never reused; a jargon id is not a WordID and does not change [0004_SSSSS.md](0004_SSSSS.md) Clause 3.4 or Clause 4.1 item 4; each jargon id carries a definition that is a list of WordIDs; expansion is symbolic and the neural path is not required (Clause 4.11 items 1 through 4).")
  , (268, "13. Adding a jargon id is an Anunnaki migration under Clause 4.7 and does not renumber any WordID, rank, or jargon id; how a payload item addresses a jargon id and the on disk table shape of jargon identifiers remain Residual (Clause 4.11 items 5 and 6 and Clause 6.2 item 9).")
  , (269, "14. A conforming encoder is not claimed. A spelling converter program is not claimed.")
  , (294, "4. The on disk join from WordID as defined in [0005_CATE.md](0005_CATE.md) `W_5` and assigned as specified in [0004_SSSSS.md](0004_SSSSS.md) Clause 3.4 to Anunnaki rank is not specified here. Existence of that join is locked. On disk shape is not. The byte layout of a spelling table is not specified here. The isomorphism between those tables and the preference that selects a table at decode are specified in Clause 3.5, Clause 3.11, Clause 4.1, Clause 4.2, and Clause 4.6.")
  , (299, "9. How a payload item addresses a jargon id, and the on disk table shape of jargon identifiers, are not specified here. A jargon table is not implemented. Existence of jargon identifiers as specified in Clause 4.11 is locked. Payload addressing is not.")
  , (300, "10. Whether a jargon id definition may include other jargon identifiers is an idea and is not specified here. This version lists WordIDs only, as specified in Clause 4.11 item 3. Definitions that do not form a cycle remain the open point.")
  , (301, "11. Jargon identifiers do not share page 0 of 256 slots or page 1 of 65536 slots. Whether jargon identifiers get their own rank pages is an idea and is not specified here.")
  , (302, "12. Case styles are an idea and are not specified here. This item names Clause 4.6 item 4 and Clause 3.14, so a later case operation, if any, is placed as the encoding of symbol residual entries, not payload items. A case operation, if any, belongs to the unpublished stack program instruction set (Clause 4.8 item 2). This document does not publish an instruction listing for that program (Clause 4.8 item 2). Named style ideas, not instruction names, include lower, `UPPER`, Capitalized, `lower_snake`, `UPPER_SNAKE`, `camelCase`, `PascalCase`, and string and flag forms such as `lower-kebab-case` in inline code only. Open points include acronym runs (`HTTPServer`), digits (`sha256`), and leading and trailing underscores. Informative examples of identifier surface such as `XMLHttpRequest` remain Residual ideas. Options versus [0005_CATE.md](0005_CATE.md) Clause 3.13 remain open: keep two CATE ids for `Changelog` and `changelog`, or one WordID plus a later case operation. The goal that case styles compose as operations on the Clause 4.8 stack program, so one WordID sequence plus a short operation sequence yields any style, is an idea and is not specified. No MUST attaches to this item.")
  , (303, "13. Length aware page assignment is an idea and is not specified here. Clause 3.9 and Clause 3.10 define pages by frequency today. An item costs its page's byte width plus its width template bits (Clause 3.7), whatever its spelled length. A later ranking by bytes saved, which is frequency times (spelled length minus encoded length), is an idea and is not specified. This is not Huffman coding. Huffman coding stays measurement only, and the lemma spine does not change. Any such ranking stays subject to Clause 4.7 item 2. No MUST attaches to this item.")
  , (304, "14. Abbreviations as a spelling table are an idea and are not specified here. The isomorphism question remains: two spelling tables for one language share the frequency ranked word number as specified in Clause 4.1 item 2. This item is not a design.")
  , (305, "15. An `L_n` heading in [0005_CATE.md](0005_CATE.md) is not a WordID. [0005_CATE.md](0005_CATE.md) `W_5` defines the term WordID. Sequential assignment of WordID values remains [0004_SSSSS.md](0004_SSSSS.md) Clause 3.4. No clause of [0005_CATE.md](0005_CATE.md) says WordID equals an `L_n` id. This distinction is recorded here and is not a fill of the on disk join in item 4.")
  , (306, "16. Encode of a word that is absent from the catalog or from every rank page is not specified. This document has no literal path and no escape path for that word, so the Clause 4.7 item 2 check that re-encoding is not longer is undefined for that word. Adding a token remains a CATE event as specified in Clause 4.1 item 3.")
  , (307, "17. The live size of page 2 and of wider pages is not specified. This document claims no decode of a page 2 item or of a wider item. No MUST attaches to this item.")
  , (308, "18. WordNet is to be rewritten as its own project in Systems Lean as specified in [0002_Systems_Lean.md](0002_Systems_Lean.md): a program with linear types that Slake compiles to C before the program runs, which implements Anunnaki Encoding so that it can become an ergonomic supercompiler toward [0004_SSSSS.md](0004_SSSSS.md). This revision does not modify WordNet, imports no WordNet data, pins nothing in `ref/`, creates no numbered file, and assigns that project no number. A conforming encoder is still not claimed. WordNet omits function words such as articles and prepositions, and it omits inflection, so it seeds the vocabulary and is not the whole vocabulary. The project's name, license, and data source are not specified. No MUST attaches to this item.")
  , (318, "7. No length comparison of pages against `zstd` with a dictionary trained on the same pinned corpus is recorded here.")
  , (338, "### 0.1.0 - 20260920")
  , (340, "First publication of Anunnaki Encoding as numbered specification 0014 with file name `0014_Anunnaki_Encoding.md`. Records ENKI as the index and Anunnaki as the bitstream. Records that this specification does not replace CATE ([0005_CATE.md](0005_CATE.md)), SSSSS ([0004_SSSSS.md](0004_SSSSS.md)), or Majestic Memex ([0012_Majestic_Memex.md](0012_Majestic_Memex.md)). Records width arms `0` / `10` / `110` / `1110`, ones padding that rejects a claimed pad containing a zero, bit 7 first, payload cap of 8 bytes, page 0 of 256 slots, page 1 of 65536 slots with little endian indices, repeat character residual as a plane of (character, count), separate symbol residual, normalize first then encode, decode that rebuilds the original surface, Huffman coding as measurement and not the lemma spine, and migration accepted only when a Lean check shows the new encoding is not longer. Records that a conforming encoder is not claimed. Records unpublished RDPS, FilterScript, and Carbonado Network Protocol. Records that number [0015](0015_Session_Bus.md) is not this specification. Records leftover clashes as Cons False in `lean/AnunnakiProofs.lean` for treating ENKI and Anunnaki Encoding as one object, claiming a conforming encoder, treating number [0015](0015_Session_Bus.md) as this specification, treating Carbonado as numbered, and treating ENKI, RDPS, or FilterScript as assigned a number here. Records that one language keeps one LanguageID, that a dialect does not get a different LanguageID, that variations of spelling are an isomorphism between vocabulary dictionary tables, and that the frequency ranked word number stays the same across those tables. Records that decode uses the user's spelling preference to choose the table, so code and materials on that computer are presented in that preferred spelling. Records that this selection is a requirement of the encoding and is not a claim that a converter program is shipped. Records that the byte layout of a spelling table is not specified. Records that treating a dialect as needing its own LanguageID is Cons False in that same module. Records that ones inside the stored span are pad and that an unterminated run of ones that would pass the 8 byte cap is rejected. Records that the rebuilt surface is the frequency ranked word, shown from the user's spelling table, and that the rank stays the same. Records that claiming a spelling converter program is Cons False in that same module. Records that CATE owns LanguageID, the word catalog, and the term WordID as defined in [0005_CATE.md](0005_CATE.md) `W_5` with sequential assignment as specified in [0004_SSSSS.md](0004_SSSSS.md) Clause 3.4, that Clause 4.11 specifies jargon identifiers and does not claim a jargon table, that Required Conformance now ends at the encoder sentence after those jargon facts, that Residual 6.2 records payload addressing of a jargon id, nesting of jargon definitions, rank pages for jargon identifiers, case styles, length aware page assignment, abbreviations, WordID versus `L_n`, encode of a word absent from the catalog or from every rank page, live size of page 2 and of wider pages, and WordNet as a vocabulary seed, that Residual 6.3 records no `zstd` length comparison, and that number [0015](0015_Session_Bus.md) is Session Bus so this document does not steal 0015, 0016, or 0017.")
  ]

theorem land_physical_lines_match_encoding :
    landPhysicalLines.all (fun p =>
      (encodedLines[p.fst - 1]!).number == p.fst &&
        (encodedLines[p.fst - 1]!).text == p.snd) = true := by
  native_decide

/-- True when some encoded line text contains `needle` as a contiguous substring. -/
def mentions (needle : String) : Bool :=
  encodedLines.any fun l => !((l.text.splitOn needle).length == 1)

theorem contains_anunnaki : mentions "Anunnaki Encoding" = true := by
  native_decide

theorem mentions_enki : mentions "ENKI" = true := by
  native_decide

theorem mentions_cate : mentions "0005_CATE.md" = true := by
  native_decide

theorem mentions_sssss : mentions "0004_SSSSS.md" = true := by
  native_decide

theorem mentions_memex : mentions "0012_Majestic_Memex.md" = true := by
  native_decide

theorem mentions_proofofkeags : mentions "proofofkeags.com" = true := by
  native_decide

theorem mentions_unlicense : mentions "0009_PDOSS.md" = true := by
  native_decide

theorem mentions_version_0_1_0 : mentions "> v0.1.0 - 20260920" = true := by
  native_decide

theorem mentions_clause_411 : mentions "### 4.11 Jargon identifiers" = true := by
  native_decide

theorem mentions_conformance_14 :
    mentions "A conforming encoder is not claimed. A spelling converter program is not claimed." = true := by
  native_decide

theorem mentions_word_id_w5 :
    mentions "the term WordID as defined in [0005_CATE.md](0005_CATE.md) `W_5`" = true := by
  native_decide

theorem mentions_residual_62_item_16 :
    mentions "Encode of a word that is absent from the catalog or from every rank page is not specified." = true := by
  native_decide

theorem mentions_residual_62_item_17 :
    mentions "The live size of page 2 and of wider pages is not specified." = true := by
  native_decide

theorem mentions_residual_62_item_18 :
    mentions "WordNet is to be rewritten as its own project in Systems Lean" = true := by
  native_decide

theorem mentions_residual_63_item_7 :
    mentions "No length comparison of pages against `zstd`" = true := by
  native_decide

theorem mentions_changelog_does_not_steal :
    mentions "this document does not steal 0015, 0016, or 0017" = true := by
  native_decide

end Proofs_0014
