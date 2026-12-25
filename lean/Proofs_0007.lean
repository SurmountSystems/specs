/-
  PROOFS for the sibling line encoding of `0007_CI.md`.

  This module is not the specification. It imports «0007_CI» and
  establishes identities of that encoding. Numbered markdown remains
  the contract humans read.
-/

import «0007_CI»
import FormalVibeficationSpec

namespace Proofs_0007

open «0007_CI»

theorem encoding_is_not_proof :
    markedAsSpecEncoding = true ∧ markedAsProof = false :=
  And.intro rfl rfl

theorem spec_number : specNumber = 7 := rfl

theorem spec_file : specFileName = "0007_CI.md" := rfl

theorem sibling_name : siblingEncodingFileName = "0007_CI.lean" := rfl

theorem proof_module_name : proofModuleName = "Proofs_0007" := rfl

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

theorem encoded_size : encodedLines.size = 297 := by
  native_decide

theorem line_count : lineCount = 297 := by
  native_decide

/-- Membership: some encoded line contains the phrase Continuous Integration. -/
def containsContinuousIntegration : Bool :=
  encodedLines.any fun l =>
    match l.text.splitOn "Continuous Integration" with
    | _ :: _ :: _ => true
    | _ => false

theorem contains_continuous_integration :
    containsContinuousIntegration = true := by
  native_decide

/-- Some encoded line names the major compilers on the reference side. -/
def containsMajorCompilers : Bool :=
  encodedLines.any fun l =>
    match l.text.splitOn "major compilers" with
    | _ :: _ :: _ => true
    | _ => false

theorem contains_major_compilers :
    containsMajorCompilers = true := by
  native_decide

theorem first_line_is_continuous_integration_title :
    encodedLines[0]? =
      some
        { number := 1
          text := "# Continuous Integration and stack consistency" } := by
  native_decide

/-- Membership: some encoded line contains the Clause 4.10 heading phrase. -/
def containsDependencyAuditAndHygiene : Bool :=
  encodedLines.any fun l =>
    match l.text.splitOn "Dependency audit and hygiene" with
    | _ :: _ :: _ => true
    | _ => false

theorem contains_dependency_audit_and_hygiene :
    containsDependencyAuditAndHygiene = true := by
  native_decide

/-- Membership: some encoded line names cargo audit --deny warnings. -/
def containsCargoAuditDenyWarnings : Bool :=
  encodedLines.any fun l =>
    match l.text.splitOn "cargo audit --deny warnings" with
    | _ :: _ :: _ => true
    | _ => false

theorem contains_cargo_audit_deny_warnings :
    containsCargoAuditDenyWarnings = true := by
  native_decide

/-- Membership: some encoded line names cargo audit --deny yanked. -/
def containsCargoAuditDenyYanked : Bool :=
  encodedLines.any fun l =>
    match l.text.splitOn "cargo audit --deny yanked" with
    | _ :: _ :: _ => true
    | _ => false

theorem contains_cargo_audit_deny_yanked :
    containsCargoAuditDenyYanked = true := by
  native_decide

/-- Membership: some encoded line names the Clause 4.11 heading. -/
def containsToolchainPins : Bool :=
  encodedLines.any fun l =>
    match l.text.splitOn "toolchain" with
    | _ :: _ :: _ => true
    | _ => false

theorem contains_toolchain_pins : containsToolchainPins = true := by
  native_decide

/-- Membership: some encoded line names trim-paths. -/
def containsTrimPaths : Bool :=
  encodedLines.any fun l =>
    match l.text.splitOn "trim-paths" with
    | _ :: _ :: _ => true
    | _ => false

theorem contains_trim_paths : containsTrimPaths = true := by
  native_decide

/-- Membership: some encoded line names remote TDD. -/
def containsRemoteTdd : Bool :=
  encodedLines.any fun l =>
    match l.text.splitOn "Remote `TDD`" with
    | _ :: _ :: _ => true
    | _ => false

theorem contains_remote_tdd : containsRemoteTdd = true := by
  native_decide

theorem clause_410_heading_line :
    encodedLines[195]? =
      some
        { number := 196
          text := "### 4.10 Dependency audit and hygiene" } := by
  native_decide

theorem clause_411_heading_line :
    encodedLines[203]? =
      some
        { number := 204
          text :=
            "### 4.11 `toolchain` pins, build hygiene, and remote `TDD`" } := by
  native_decide

theorem cargo_audit_deny_warnings_line :
    encodedLines[197]? =
      some
        { number := 198
          text :=
            "1. A product tree that claims this specification and that builds Rust with `cargo` (including the fargo fork named in Clause 4.9) SHALL run `cargo audit --deny warnings`. That command MUST be green before commit and before push. This specifications repository's named gate remains Clause 4.1. This clause does not require `cargo` on this specifications repository." } := by
  native_decide

theorem trim_paths_line :
    encodedLines[206]? =
      some
        { number := 207
          text :=
            "2. That product tree SHALL set `trim-paths = \"object\"`. Object files MUST NOT embed host paths." } := by
  native_decide

theorem remote_tdd_line :
    encodedLines[208]? =
      some
        { number := 209
          text :=
            "4. Remote `TDD` in this clause means observed failing tests on the remote builder before the product change, then the same tests passing. That product tree SHALL follow that order. A local pass MUST NOT satisfy this item when that tree already requires the remote builder." } := by
  native_decide

end Proofs_0007
