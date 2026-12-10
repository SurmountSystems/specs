/-
  Runtime checks for Structured Hierarchical Subagents spec encodings
  and proofs. Theorems in HierarchicalSubagentsProofs.lean already fail
  to typecheck if the split is mashed. This executable re-checks the
  decidable facts so a silent Bool regression prints FAIL lines.

  TDD named contracts:

  1. hierarchicalSubagentsSpecNumber and specNumber are 16.
  2. File name is 0016_Structured_Hierarchical_Subagents.md.
  3. Product name is Structured Hierarchical Subagents.
  4. `Flock of Shepherds` is an informal name and does not replace
     L1, L2, or L3.
  5. Companion files are present.
  6. A conforming hierarchical subagent program is not claimed.
  7. There is no L4.

  Lake library names stay HierarchicalSubagentsSpec,
  HierarchicalSubagentsProofs, and HierarchicalSubagentsTests.
-/

import HierarchicalSubagentsSpec
import HierarchicalSubagentsProofs

open HierarchicalSubagentsSpec
open HierarchicalSubagentsProofs

structure Case where
  name : String
  ok : Bool
  detail : String := ""
  deriving Repr

def expectTrue (name : String) (b : Bool) : Case :=
  { name := name, ok := b, detail := if b then "" else "expected true" }

def expectFalse (name : String) (b : Bool) : Case :=
  { name := name, ok := !b, detail := if !b then "" else "expected false" }

def expectEqNat (name : String) (got want : Nat) : Case :=
  if got == want then
    { name := name, ok := true }
  else
    { name := name, ok := false, detail := s!"expected {want}, got {got}" }

def expectEqString (name : String) (got want : String) : Case :=
  if got == want then
    { name := name, ok := true }
  else
    { name := name, ok := false, detail := s!"expected {want}, got {got}" }

def runCases : List Case :=
  [
    expectEqNat "Structured Hierarchical Subagents is specification 0016"
      hierarchicalSubagentsSpecNumber 16,
    expectEqNat "specNumber is 16" specNumber 16,
    expectTrue "hierarchicalSubagentsSpecNumber matches specNumber"
      (hierarchicalSubagentsSpecNumber == specNumber),
    expectEqString
      "file is 0016_Structured_Hierarchical_Subagents.md"
      specFileName "0016_Structured_Hierarchical_Subagents.md",
    expectEqString "product name is Structured Hierarchical Subagents"
      productName "Structured Hierarchical Subagents",
    expectTrue "Flock of Shepherds is an informal name"
      flockOfShepherdsIsInformalName,
    expectFalse "Flock of Shepherds does not replace L1, L2, or L3"
      flockOfShepherdsReplacesL1L2OrL3,
    expectTrue "companion files are present" companionFilesPresent,
    expectTrue "companion files claimed already present is true"
      companionFilesClaimedAlreadyPresent,
    expectFalse "a conforming hierarchical subagent program is not claimed"
      conformingProgramClaimed,
    expectFalse "there is no L4" hasL4,
    expectTrue "required conformance holds" requiredConformanceHolds,
    expectTrue "spec encoding module is marked as spec encoding"
      markedAsSpecEncoding,
    expectFalse "spec encoding module is not marked as proof" markedAsProof
  ]

def main (_args : List String) : IO UInt32 := do
  let mut failed : Nat := 0
  for c in runCases do
    if c.ok then
      IO.println s!"PASS {c.name}"
    else
      failed := failed + 1
      if c.detail.isEmpty then
        IO.eprintln s!"FAIL {c.name}"
      else
        IO.eprintln s!"FAIL {c.name}: {c.detail}"
  if failed == 0 then
    IO.println s!"hierarchical_subagents_tests: {runCases.length} passed"
    return 0
  else
    IO.eprintln s!"hierarchical_subagents_tests: {failed} failed"
    return 1
