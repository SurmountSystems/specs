/-
  PROOFS for the sibling line encoding of
  `0011_Surmount_Systems_Tech_Tree.md`.

  This module is not the specification. It imports
  «0011_Surmount_Systems_Tech_Tree» and establishes identities of that
  encoding. Meaning proofs live in TechTreeProofs.lean. Numbered
  markdown remains the contract humans read.
-/

import «0011_Surmount_Systems_Tech_Tree»
import FormalVibeficationSpec
import SpecRegistry

set_option maxRecDepth 10000
set_option maxHeartbeats 400000

namespace Proofs_0011

open «0011_Surmount_Systems_Tech_Tree»

theorem encoding_is_not_proof :
    markedAsSpecEncoding = true ∧ markedAsProof = false :=
  And.intro rfl rfl

theorem spec_number : specNumber = 11 := rfl

theorem spec_file : specFileName = "0011_Surmount_Systems_Tech_Tree.md" :=
  rfl

theorem sibling_name :
    siblingEncodingFileName = "0011_Surmount_Systems_Tech_Tree.lean" :=
  rfl

theorem proof_module_name : proofModuleName = "Proofs_0011" := rfl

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

theorem encoded_size : encodedLines.size = 328 := by native_decide

theorem line_count : lineCount = 328 := by native_decide

theorem line_count_matches_array : lineCount = encodedLines.size := rfl

theorem first_line :
    encodedLines[0]? =
      some { number := 1, text := "# Surmount Systems Tech Tree" } := by
  native_decide

theorem residual_line_296 :
    encodedLines[295]? =
      some { number := 296, text := "4. Companion encodings in `lean/TechTreeSpec.lean` include `Node.metadata`, node kind codes 7 through 9 (`repo`, `toolchain`, `upgradeWave`), and edge kind codes 5 through 7 (`usesToolchain`, `tracksUpgrade`, `blocks`). Encode writes identity, kind, path, then metadata. The Lake writer in `lean/Sstt.lean` uses that record and writes empty ASCII metadata. The sibling line encoding `0011_Surmount_Systems_Tech_Tree.lean` and proofs in `lean/Proofs_0011.lean` encode the physical lines of this markdown. A conforming Surmount product writer is still not claimed shipped." } := by
  native_decide

/-- True when some encoded line text contains `needle` as a contiguous substring. -/
def mentions (needle : String) : Bool :=
  encodedLines.any fun l => !((l.text.splitOn needle).length == 1)

theorem contains_tech_tree : mentions "Surmount Systems Tech Tree" = true := by
  native_decide

theorem mentions_sstt : mentions ".sstt" = true := by native_decide

theorem mentions_magic : mentions "SSTECHTREE01" = true := by native_decide

theorem mentions_upgradeWave : mentions "upgradeWave" = true := by native_decide

theorem mentions_usesToolchain : mentions "usesToolchain" = true := by native_decide

theorem mentions_tracksUpgrade : mentions "tracksUpgrade" = true := by native_decide

theorem mentions_blocks : mentions "`blocks`" = true := by native_decide

theorem mentions_metadata_length : mentions "metadata length" = true := by native_decide

theorem mentions_compact_size : mentions "CompactSize" = true := by
  native_decide

theorem mentions_proofofkeags : mentions "proofofkeags.com" = true := by
  native_decide

end Proofs_0011
