/-
  Runtime checks for SUDAX spec encodings and proofs.
  Theorems in Proofs_0020.lean already fail to typecheck if the split
  is mashed. This executable re-checks the decidable facts so a silent
  Bool regression prints FAIL lines.

  TDD named contracts:

  1. sudaxSpecNumber and specNumber are 20.
  2. File name is 0020_SUDAX.md.
  3. A conforming SUDAX is not claimed.
  4. TOON is the first envelope (toonFirstEnvelope is true).
  5. Cites specification 0015 and specification 0014.
  6. This document names no builder host.
  7. MCP is a named boundary owned as residual of specification 0015.
  8. Mash of encodings and proofs is False.
-/

import SudaxSpec

open SudaxSpec

theorem sudax_spec_number_is_20 :
    sudaxSpecNumber = 20 :=
  rfl

theorem spec_file_is_0020_sudax :
    specFileName = "0020_SUDAX.md" :=
  rfl

theorem toon_first_envelope_true : toonFirstEnvelope = true := rfl

theorem mash_spec_and_proof_is_false : mashSpecAndProofIsFalse := by
  intro h
  cases h

theorem clause43_toon_first_envelope :
    clause43ToonFirstEnvelope :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem clause44_session_bus_cite : clause44SessionBusCite :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem clause46_anunnaki_codec_boundary :
    clause46AnunnakiCodecBoundary :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem required_conformance_holds :
    requiredConformanceHolds = true :=
  rfl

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
    expectEqNat "sudaxSpecNumber = 20" sudaxSpecNumber 20,
    expectEqNat "specNumber is 20" specNumber 20,
    expectTrue "sudaxSpecNumber matches specNumber"
      (sudaxSpecNumber == specNumber),
    expectEqString "specFileName = 0020_SUDAX.md"
      specFileName "0020_SUDAX.md",
    expectEqString "product name is SUDAX" productName "SUDAX",
    expectEqString "version is 0.1.0" specVersion "0.1.0",
    expectEqString "version date is 20261228" specVersionDate "20261228",
    expectEqString "implementation language is Rust"
      implementationLanguage "Rust",
    expectTrue "Rust as the first implementation language"
      rustIsFirstImplementationLanguage,
    expectTrue "that first implementation stays compact" compactRustFirst,
    expectFalse "a conforming SUDAX is not claimed"
      conformingSudaxClaimed,
    expectFalse "repository does not ship a SUDAX product"
      repositoryShipsSudax,
    expectFalse "products are not claimed never started"
      productsClaimedNeverStarted,
    expectFalse "namesBuilderHost = false" namesBuilderHost,
    expectFalse "names no laptop" namesLaptop,
    expectTrue "toonFirstEnvelope = true" toonFirstEnvelope,
    expectFalse "TOON is not the session socket MUST"
      toonIsSessionSocketMust,
    expectFalse "TOON is not the session socket wire"
      toonIsSessionSocketWire,
    expectTrue "citesSessionBus0015" citesSessionBus0015,
    expectTrue "citesAnunnaki0014" citesAnunnaki0014,
    expectEqNat "session bus specification is 0015"
      sessionBusSpecNumber 15,
    expectEqString "session bus file is 0015_Session_Bus.md"
      sessionBusSpecFileName "0015_Session_Bus.md",
    expectEqNat "Anunnaki specification is 0014"
      anunnakiSpecNumber 14,
    expectEqString "Anunnaki file is 0014_Anunnaki_Encoding.md"
      anunnakiSpecFileName "0014_Anunnaki_Encoding.md",
    expectTrue "mcpNamedBoundaryOwnedBy0015Residual"
      mcpNamedBoundaryOwnedBy0015Residual,
    expectFalse "this specification does not own MCP"
      mcpOwnedByThisSpecification,
    expectFalse "does not restate 0015 socket fields"
      restates0015SocketFields,
    expectFalse "does not copy 0014 bitstream MUST"
      restates0014BitstreamMust,
    expectTrue "TOON is a Form 1 pin under ref/" pinsToonUnderRef,
    expectTrue "postcard is a Form 1 pin under ref/" pinsPostcardUnderRef,
    expectTrue "MCP is a Form 1 pin under ref/" pinsMcpUnderRef,
    expectTrue "spec encoding module is marked as spec encoding"
      markedAsSpecEncoding,
    expectFalse "spec encoding module is not marked as proof" markedAsProof,
    expectFalse "mashed fixture does not conform"
      (conformingThisRepo mashedFixture),
    expectTrue "mashed fixture hides the split" (hidesSplit mashedFixture),
    expectTrue "separate spec encoding fixture conforms"
      (conformingThisRepo specEncodingFixture),
    expectTrue "separate proof fixture conforms"
      (conformingThisRepo proofFixture),
    expectTrue "clause41 experience that improves itself holds"
      clause41Holds,
    expectTrue "clause42 compact Rust first holds" clause42Holds,
    expectTrue "clause43 TOON as the first envelope holds" clause43Holds,
    expectTrue "clause44 Session Bus cite holds" clause44Holds,
    expectTrue "clause45 MCP named boundary holds" clause45Holds,
    expectTrue "clause46 Anunnaki codec boundary holds" clause46Holds,
    expectTrue "clause47 deterministic replay and evaluations hold"
      clause47Holds,
    expectTrue "clause48 catfooding holds" clause48Holds,
    expectTrue "clause49 host lock holds" clause49Holds,
    expectTrue "clause410 Formal Vibefication split holds"
      clause410Holds,
    expectTrue "clause411 Unlicense holds" clause411Holds,
    expectTrue "clause412 named gate cite holds" clause412Holds,
    expectTrue "deterministic replay is required"
      deterministicReplayRequired,
    expectTrue "evaluations are required" evalsRequired,
    expectTrue "catfooding is required" catfoodingRequired,
    expectTrue "unifies user, developer, and agentic experience"
      unifiesUserDeveloperAgenticExperience,
    expectTrue "required conformance holds" requiredConformanceHolds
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
    IO.println s!"sudax_tests: {runCases.length} passed"
    return 0
  else
    IO.eprintln s!"sudax_tests: {failed} failed"
    return 1
