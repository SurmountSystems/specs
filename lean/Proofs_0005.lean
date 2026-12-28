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

theorem encoded_size : encodedLines.size = 1912 := by
  native_decide

theorem line_count_is_size : lineCount = encodedLines.size := rfl

theorem encoded_contains_CATE :
    encodedLines[0]? = some
      { number := 1, text := "# Concise American Technical English (CATE)" } := by
  native_decide

theorem first_line_in_array :
    encodedLines[0]? = some
      { number := 1, text := "# Concise American Technical English (CATE)" } :=
  encoded_contains_CATE

/-- True when some encoded line text contains `needle` as a contiguous substring. -/
def mentions (needle : String) : Bool :=
  encodedLines.any fun l => !((l.text.splitOn needle).length == 1)

/-- First encoded-line index whose full text equals `needle`, or `encodedLines.size`. -/
def firstIndexOf (needle : String) : Nat :=
  match encodedLines.findIdx? (fun l => l.text == needle) with
  | some i => i
  | none => encodedLines.size

theorem contains_a1_heading : mentions "### A_1 `ABI`" = true := by
  native_decide

theorem contains_c27_curation : mentions "### C_27 `curation`" = true := by
  native_decide

theorem contains_l6_leaderboards : mentions "### L_6 `leaderboards`" = true := by
  native_decide

theorem contains_n10_npu : mentions "### N_10 `NPU`" = true := by
  native_decide

theorem contains_n11_nul : mentions "### N_11 `NUL`" = true := by
  native_decide

theorem n10_npu_heading_before_n11_nul :
    firstIndexOf "### N_10 `NPU`" < firstIndexOf "### N_11 `NUL`" := by
  native_decide

theorem contains_o5_opentimestamps : mentions "### O_5 `OpenTimeStamps`" = true := by
  native_decide

theorem contains_p9_pluggable : mentions "### P_9 `pluggable`" = true := by
  native_decide

theorem contains_r21_ryzen : mentions "### R_21 `Ryzen`" = true := by
  native_decide

theorem contains_t6_tokelau : mentions "### T_6 `Tokelau`" = true := by
  native_decide

theorem contains_t12_toolchain : mentions "### T_12 `toolchain`" = true := by
  native_decide

theorem contains_u1_ui : mentions "### U_1 `UI`" = true := by
  native_decide

theorem contains_f17_frobenius : mentions "### F_17 `Frobenius`" = true := by
  native_decide

theorem contains_m17_multiplicity : mentions "### M_17 `multiplicity`" = true := by
  native_decide

theorem omits_f18_heading : mentions "### F_18 `" = false := by
  native_decide

theorem omits_m18_heading : mentions "### M_18 `" = false := by
  native_decide

theorem omits_toolchain_second_casing : mentions "### T_12 `Toolchain`" = false := by
  native_decide

theorem omits_iced_heading : mentions "`Iced`" = false := by
  native_decide

theorem omits_vello_heading : mentions "`Vello`" = false := by
  native_decide

theorem omits_wgpu_heading : mentions "`wgpu`" = false := by
  native_decide

theorem omits_samply_heading : mentions "`samply`" = false := by
  native_decide

theorem omits_divan_heading : mentions "`Divan`" = false := by
  native_decide

end Proofs_0005
