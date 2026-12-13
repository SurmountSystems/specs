/-
  Corollary experiments for specification 0017 Schedula meaning
  encodings. Line isomorphism proofs live in Proofs_0017 and are not
  this executable. A conforming Schedula is not claimed. The with and
  without comparison has not been run. A report that does not claim
  that comparison stays conforming.

  TDD named contracts:

  1. Term 8 is symbolic completion share. Undefined when the action
     count is zero, as Clause 4.8 item 3 is for pass rate.
  2. Term 9 is round trip mismatch. It cites specification 0014
     Clause 4.7 item 1.
  3. Clause 4.8 item 4: a with and without report SHALL show those two
     measures. Item 4 applies only to that comparison. The theory is
     the new Terms. A report which does not claim the comparison stays
     conforming.
  4. Clause 4.8 item 5: hypothesis is that with and without is a
     configuration setting. The model lives in SchedulaSpec.
     Comparison only for comparable nodes with the symbolic layer
     named as a model configuration setting.
  5. Clause 4.8 item 6: measured result only from evidence and no
     saving otherwise. Proof lives in Proofs_0017. Corollary
     experiments live in schedula_tests. The comparison has not been
     run.
  6. Residual 6.1 item 10 restates that the comparison has not been
     run and that a report which does not claim it stays conforming.
  7. Residual 6.1 item 11: the source of action counts is not pinned.
  8. conformingSchedulaClaimed stays false.
  9. Live encodedLineCount is 318.
  10. Live structural cost is 330. Node cost estimates match that cost.
-/

import SchedulaSpec

open SchedulaSpec

theorem term8_undefined_at_zero : term8UndefinedAtZero := by
  intro n
  rfl

theorem pass_rate_undefined_at_zero : passRateUndefinedAtZero := by
  intro n
  rfl

theorem term8_matches_pass_rate_undefined_pattern :
    term8MatchesPassRateUndefinedPattern := by
  intro n
  exact ⟨rfl, rfl⟩

theorem term8_share_two_of_four : term8ShareTwoOfFour :=
  rfl

theorem term9_counts_one_mismatch : term9CountsOneMismatch :=
  rfl

theorem term9_empty_is_zero : term9EmptyIsZero :=
  rfl

theorem comparison_has_not_been_run : comparisonHasNotBeenRun :=
  rfl

theorem report_without_comparison_stays_conforming :
    reportWithoutComparisonStaysConforming :=
  ⟨rfl, rfl⟩

theorem clause48_item4_science : clause48Item4Science :=
  ⟨rfl, rfl⟩

theorem clause48_item5_science : clause48Item5Science :=
  ⟨rfl, ⟨rfl, rfl⟩⟩

theorem clause48_item6_science : clause48Item6Science :=
  ⟨rfl, ⟨rfl, ⟨rfl, rfl⟩⟩⟩

theorem residual_61_item10 : residual61Item10Fact :=
  rfl

theorem residual_61_item11 : residual61Item11Fact :=
  ⟨rfl, rfl⟩

theorem conforming_schedula_remains_unclaimed :
    conformingSchedulaRemainsUnclaimed :=
  rfl

theorem omitted_measures_report_conforms :
    omittedMeasuresReportConforms = true :=
  rfl

theorem claimed_without_measures_does_not_conform :
    claimedComparisonWithoutMeasuresConforms = false :=
  rfl

theorem encoded_line_count_is_live : encodedLineCountIsLive :=
  rfl

theorem structural_cost_is_live : structuralCostIsLive := by
  unfold structuralCostIsLive
  decide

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
    expectFalse "a conforming Schedula is not claimed"
      conformingSchedulaClaimed,
    expectEqNat "live encoded line count is 318"
      schedulaMeasure.encodedLineCount 318,
    expectTrue "live structural cost is 330"
      (decide (structuralCost schedulaMeasure = (330 : Rat))),
    expectTrue "prereq node cost estimate is 330"
      (decide (prereqNode.costEstimate = (330 : Rat))),
    expectTrue "left node cost estimate is 330"
      (decide (leftNode.costEstimate = (330 : Rat))),
    expectTrue "right node cost estimate is 330"
      (decide (rightNode.costEstimate = (330 : Rat))),
    expectTrue "Term 8 is symbolic completion share"
      term8IsSymbolicCompletionShare,
    expectTrue "Term 8 uses the same undefined pattern as pass rate"
      term8UsesSameUndefinedPatternAsPassRate,
    expectTrue "Term 8 is undefined when the action count is zero"
      (decide (symbolicCompletionShareOf 0 0 = ErrorValue.undefined)),
    expectTrue "Term 8 with a positive numerator is still undefined at zero"
      (decide (symbolicCompletionShareOf 3 0 = ErrorValue.undefined)),
    expectTrue "pass rate is undefined when the count of runs is zero"
      (decide (passRateOf 3 0 = ErrorValue.undefined)),
    expectTrue "Term 8 two of four is the ratio two over four"
      (decide (symbolicCompletionShareOf 2 4 =
        ErrorValue.ratio ((2 : Rat) / 4))),
    expectTrue "Term 9 is round trip mismatch" term9IsRoundTripMismatch,
    expectTrue "Term 9 cites Anunnaki Clause 4.7 item 1"
      term9CitesAnunnakiClause47Item1,
    expectEqNat "Term 9 cites specification 0014"
      term9CitesAnunnakiSpecNumber 14,
    expectTrue "Term 9 counts decode surface difference"
      term9CountsDecodeSurfaceDifference,
    expectEqNat "Term 9 counts one mismatch in the fixture"
      (roundTripMismatchCount fixtureRoundTripCases) 1,
    expectEqNat "Term 9 empty list is zero" (roundTripMismatchCount []) 0,
    expectFalse "matched surfaces are not a mismatch"
      (roundTripCaseMismatches fixtureMatchedSurface),
    expectTrue "different surfaces are a mismatch"
      (roundTripCaseMismatches fixtureMismatchedSurface),
    expectTrue "Clause 4.8 item 4 is encoded" clause48Item4Encoded,
    expectTrue "a with and without report SHALL show those two measures"
      withWithoutReportShallShowTwoMeasures,
    expectTrue "those two measures are share and mismatch"
      thoseTwoMeasuresAreShareAndMismatch,
    expectTrue "item 4 applies only to that comparison"
      item4AppliesOnlyToWithWithoutComparison,
    expectTrue "the theory is the new Terms" theoryIsTheNewTerms,
    expectTrue "a report which does not claim the comparison stays conforming"
      reportWithoutWithWithoutComparisonStaysConforming,
    expectTrue "a previously conforming omitted report stays conforming"
      previouslyConformingOmittedMeasuresStaysConforming,
    expectTrue "omitted measures report conforms"
      omittedMeasuresReportConforms,
    expectFalse "claimed comparison without measures does not conform"
      claimedComparisonWithoutMeasuresConforms,
    expectTrue "Clause 4.8 item 5 is encoded" clause48Item5Encoded,
    expectTrue "comparison only for comparable nodes"
      comparisonOnlyForComparableNodes,
    expectTrue "symbolic layer is a model configuration setting"
      symbolicLayerIsModelConfigurationSetting,
    expectTrue "hypothesis: with and without is a configuration setting"
      hypothesisWithWithoutIsConfigurationSetting,
    expectTrue "the model lives in SchedulaSpec" scienceModelIsSchedulaSpec,
    expectEqString "science model module is SchedulaSpec"
      scienceModelModule "SchedulaSpec",
    expectEqString "hypothesis text names the configuration setting"
      hypothesisText "with and without is a configuration setting",
    expectFalse "claimed comparison on nodes that are not comparable fails"
      claimedComparisonNotComparableConforms,
    expectTrue "complete claimed comparison shape conforms"
      claimedComparisonCompleteConforms,
    expectTrue "Clause 4.8 item 6 is encoded" clause48Item6Encoded,
    expectTrue "measured result only from evidence"
      measuredResultOnlyFromEvidence,
    expectFalse "claims no saving otherwise" claimsSavingOtherwise,
    expectTrue "the proof lives in Proofs_0017" scienceProofIsProofs0017,
    expectEqString "science proof module is Proofs_0017"
      scienceProofModule "Proofs_0017",
    expectTrue "corollary experiments live in schedula_tests"
      scienceCorollaryExperimentsAreSchedulaTests,
    expectEqString "corollary experiments name is schedula_tests"
      scienceCorollaryExperiments "schedula_tests",
    expectFalse "the with and without comparison has not been run"
      withWithoutComparisonHasBeenRun,
    expectFalse "the science cycle does not claim the comparison ran"
      scienceCycleClaimsComparisonRan,
    expectFalse "claimed comparison that claims a saving does not conform"
      claimedComparisonWithSavingConforms,
    expectTrue "Clause 4.8 items 4 through 6 are encoded"
      clause48Items4Through6Encoded,
    expectTrue "Residual 6.1 item 10 holds" residual61Item10,
    expectTrue "Residual 6.1 item 11 holds" residual61Item11,
    expectFalse "the source of action counts is not pinned"
      actionCountSourcePinned,
    expectTrue "Clause 4.6 item 1 ledger row fields are unchanged"
      ledgerRowFieldsUnchanged,
    expectFalse "the ledger row does not record symbolic completion share"
      ledgerRecordsSymbolicCompletionShare,
    expectFalse "the ledger row does not record round trip mismatch"
      ledgerRecordsRoundTripMismatch,
    expectEqString "theory text is Terms 8 and 9" theoryText "Terms 8 and 9",
    expectEqString "model text is SchedulaSpec" modelText "SchedulaSpec",
    expectEqString "proof text is Proofs_0017" proofText "Proofs_0017",
    expectEqString "corollary experiments text is schedula_tests"
      corollaryExperimentsText "schedula_tests",
    expectEqNat "science cycle has five named parts"
      withWithoutRequiredParts.length 5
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
    IO.println s!"schedula_tests: {runCases.length} passed"
    return 0
  else
    IO.eprintln s!"schedula_tests: {failed} failed"
    return 1
