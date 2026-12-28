/-
  Elaborates SpecInteractionsProofs so those proofs typecheck.
  This file does not copy theorems.
  Specification 0017 is not an edge.
  Specification 0018 is likewise not an invented edge.
  Numbers 0019 through 0022 are assigned and are not invented citedPairs edges.
  This file does not invent cited pairs for specification 0017 or specification 0018.
  This file does not claim that the gate passed.
-/

import SpecInteractions
import SpecInteractionsProofs

open SpecInteractions
open SpecInteractionsProofs

def main (_args : List String) : IO UInt32 := do
  let mut failed : Nat := 0
  if !numberNineteenAssigned then
    failed := failed + 1
    IO.eprintln "FAIL number 0019 is assigned"
  if !numberTwentyAssigned then
    failed := failed + 1
    IO.eprintln "FAIL number 0020 is assigned"
  if !numberTwentyOneAssigned then
    failed := failed + 1
    IO.eprintln "FAIL number 0021 is assigned"
  if !numberTwentyTwoAssigned then
    failed := failed + 1
    IO.eprintln "FAIL number 0022 is assigned"
  if citedPairs.length != 162 then
    failed := failed + 1
    IO.eprintln s!"FAIL citedPairs.length is 162, got {citedPairs.length}"
  if citedPairs.any pairTouchesSeventeen then
    failed := failed + 1
    IO.eprintln "FAIL specification 0017 is not an edge"
  if failed != 0 then
    IO.eprintln s!"spec_interactions_tests: {failed} FAIL"
    return 1
  IO.println "spec_interactions_tests: proofs elaborated"
  IO.println "PASS number 0019 is assigned"
  IO.println "PASS number 0020 is assigned"
  IO.println "PASS number 0021 is assigned"
  IO.println "PASS number 0022 is assigned"
  IO.println "PASS citedPairs.length is 162"
  IO.println "PASS specification 0017 is not an edge"
  return 0
