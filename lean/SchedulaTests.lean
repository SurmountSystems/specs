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
  9. Live encodedLineCount is 347.
  10. Live structural cost is 359. Node cost estimates match that cost.
  11. Ledger and service host names are the designated server host.
  12. Clause 4.10 item 2: fleet compliance is a view of the stored graph.
  13. The service does not open a network listener.
  14. Fleet probe rows ingest as node evidence links with the frozen fields.
  15. Spec version stays 0.1.0.
  16. Residual 6.1 item 12 names the designated server host.
  17. Residual 6.1 item 13: ingest uses stored rows and opens no listener.
  18. Residual 6.1 item 14: fleet compliance is not a second graph.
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

theorem residual_61_item12 : residual61Item12Fact :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem residual_61_item13 : residual61Item13Fact :=
  ⟨⟨rfl, rfl, rfl⟩, ⟨rfl, rfl, ⟨rfl, rfl, rfl, rfl, by decide⟩⟩, ⟨rfl, rfl⟩⟩

theorem residual_61_item14 : residual61Item14Fact :=
  ⟨⟨rfl, rfl⟩, rfl, rfl, rfl⟩

theorem fixture_node_evidence_is_fleet_probe :
    fixtureNodeEvidenceIsFleetProbe :=
  rfl

theorem ingest_uses_stored_rows_not_socket_fact :
    ingestUsesStoredRowsNotSocketFact :=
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

theorem structural_cost_is_live : structuralCostIsLive :=
  ⟨rfl, rfl, rfl, rfl⟩

theorem spec_version_stays_010 : specVersionStays010 :=
  rfl

theorem designated_server_host_lock : designatedServerHostLock :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem ledger_host_is_designated_server_host :
    ledgerHostName = "the designated server host" :=
  rfl

theorem service_host_is_designated_server_host :
    serviceHostName = "the designated server host" :=
  rfl

theorem no_network_listener_lock : noNetworkListenerLock :=
  ⟨rfl, rfl, rfl⟩

theorem fleet_compliance_view_from_same_stored_graph :
    fleetComplianceViewFromSameStoredGraph :=
  ⟨rfl, rfl⟩

theorem fleet_compliance_view_lock : fleetComplianceViewLock :=
  ⟨⟨rfl, rfl⟩, rfl, rfl, rfl⟩

theorem fleet_probe_kind_is_fleet_probe : fleetProbeKind = "fleet-probe" :=
  rfl

theorem fleet_probe_origin_bound_is_one : fleetProbeOriginBound = 1 :=
  rfl

theorem fleet_probe_frame_prefix_width_is_4 :
    fleetProbeFramePrefixWidthBytes = 4 :=
  rfl

theorem fleet_probe_payload_cap_is_64_kib :
    fleetProbePayloadCapBytes = 64 * 1024 :=
  rfl

theorem fleet_probe_delta_fields_complete : fleetProbeDeltaFieldsComplete :=
  ⟨rfl, rfl, rfl⟩

theorem fleet_probe_seq_increases : fleetProbeSeqIncreases :=
  ⟨rfl, rfl⟩

theorem fleet_probe_ingested_as_node_evidence_links :
    fleetProbeIngestedAsNodeEvidenceLinks :=
  ⟨rfl, rfl, ⟨rfl, rfl, rfl, rfl, by decide⟩⟩

theorem fleet_probe_envelope_lock : fleetProbeEnvelopeLock :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, ⟨rfl, rfl, rfl⟩, ⟨rfl, rfl⟩,
    ⟨rfl, rfl, ⟨rfl, rfl, rfl, rfl, by decide⟩⟩⟩

theorem clause_410_item2_science : clause410Item2Science :=
  ⟨⟨⟨rfl, rfl⟩, rfl, rfl, rfl⟩, ⟨rfl, rfl, rfl⟩⟩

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
    expectEqNat "live encoded line count is 347"
      schedulaMeasure.encodedLineCount 347,
    expectTrue "live structural cost is 359"
      (decide (structuralCost schedulaMeasure = (359 : Rat))),
    expectTrue "prereq node cost estimate is 359"
      (decide (prereqNode.costEstimate = (359 : Rat))),
    expectTrue "left node cost estimate is 359"
      (decide (leftNode.costEstimate = (359 : Rat))),
    expectTrue "right node cost estimate is 359"
      (decide (rightNode.costEstimate = (359 : Rat))),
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
    expectTrue "Residual 6.1 item 12 holds" residual61Item12,
    expectTrue "Residual 6.1 item 13 holds" residual61Item13,
    expectTrue "Residual 6.1 item 14 holds" residual61Item14,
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
      withWithoutRequiredParts.length 5,
    expectEqString "spec version stays 0.1.0" specVersion "0.1.0",
    expectEqString "ledger host is the designated server host"
      ledgerHostName "the designated server host",
    expectEqString "service host is the designated server host"
      serviceHostName "the designated server host",
    expectEqString "designated server host phrase is English"
      designatedServerHostPhrase "the designated server host",
    expectFalse "there is no network listener" networkListenerPresent,
    expectFalse "the service may not add a network listener"
      serviceMayAddNetworkListener,
    expectFalse "fleet probe ingest does not open a network listener"
      fleetProbeIngestOpensNetworkListener,
    expectFalse "fleet compliance is not a second graph"
      fleetComplianceViewIsSecondGraph,
    expectFalse "fleet probe ingest does not create a second graph"
      fleetProbeIngestCreatesSecondGraph,
    expectEqString "fleet probe kind is fleet-probe"
      fleetProbeKind "fleet-probe",
    expectEqNat "fleet probe origin bound is 1" fleetProbeOriginBound 1,
    expectTrue "first fleet probe origin is allowed"
      (fleetProbeOriginAllowed 0),
    expectFalse "later fleet probe origin is refused"
      (fleetProbeOriginAllowed 1),
    expectEqNat "fleet probe length prefix is 4 bytes"
      fleetProbeFramePrefixWidthBytes 4,
    expectTrue "fleet probe length prefix is unsigned big endian"
      fleetProbeFrameLengthIsUnsignedBigEndian,
    expectEqNat "fleet probe payload cap is 64 KiB"
      fleetProbePayloadCapBytes (64 * 1024),
    expectEqNat "fleet probe envelope owner is specification 0015"
      fleetProbeEnvelopeOwnerSpecNumber 15,
    expectEqNat "fleet probe delta has ten fields"
      fleetProbeDeltaFieldCount 10,
    expectTrue "fleet probe seq increases from 0 to 1"
      (fleetProbeSeqFollows 0 1),
    expectFalse "fleet probe seq does not increase from 1 to 1"
      (fleetProbeSeqFollows 1 1),
    expectEqString "fleet probe ingest is a node evidence link"
      (fleetProbeAsNodeEvidenceLink fixtureFleetProbeEnvelope) fleetProbeKind,
    expectTrue "fixture fleet probe origin is allowed"
      (fleetProbeOriginAllowed fixtureFleetProbeEnvelope.origin),
    expectTrue "ingest uses stored rows and not a socket"
      ingestUsesStoredRowsNotSocket,
    expectTrue "fixture fleet probe payload is within the 64 KiB cap"
      (Nat.ble fixtureFleetProbeEnvelope.payloadBytes
        fleetProbePayloadCapBytes),
    expectEqNat "fixture fleet probe seq starts at 0"
      fixtureFleetProbeEnvelope.seq 0,
    expectEqNat "fixture fleet probe origin is 0"
      fixtureFleetProbeEnvelope.origin 0,
    expectEqNat "fixture length prefix is 4 bytes"
      fixtureFleetProbeEnvelope.lengthPrefixBytes 4,
    expectEqString "delta field 0 is repository identifier"
      ((fleetProbeDeltaFieldNames[0]?).getD "") "repository identifier",
    expectEqString "delta field 1 is git revision"
      ((fleetProbeDeltaFieldNames[1]?).getD "") "git revision",
    expectEqString "delta field 2 is Rust toolchain version"
      ((fleetProbeDeltaFieldNames[2]?).getD "") "Rust toolchain version",
    expectEqString "delta field 3 is Lean toolchain version"
      ((fleetProbeDeltaFieldNames[3]?).getD "") "Lean toolchain version",
    expectEqString "delta field 4 is cargo audit warning count"
      ((fleetProbeDeltaFieldNames[4]?).getD "")
      "cargo audit warning count",
    expectEqString "delta field 5 is cargo audit vulnerability count"
      ((fleetProbeDeltaFieldNames[5]?).getD "")
      "cargo audit vulnerability count",
    expectEqString "delta field 6 is cargo audit yanked count"
      ((fleetProbeDeltaFieldNames[6]?).getD "")
      "cargo audit yanked count",
    expectEqString "delta field 7 is clippy pass status"
      ((fleetProbeDeltaFieldNames[7]?).getD "") "clippy pass status",
    expectEqString "delta field 8 is check pass status"
      ((fleetProbeDeltaFieldNames[8]?).getD "") "check pass status",
    expectEqString "delta field 9 is UTC timestamp"
      ((fleetProbeDeltaFieldNames[9]?).getD "") "UTC timestamp",
    expectEqNat "prereq node evidence has one fleet-probe link"
      prereqNode.evidence.length 1,
    expectEqString "prereq node evidence is fleet-probe"
      ((prereqNode.evidence[0]?).getD "") fleetProbeKind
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
