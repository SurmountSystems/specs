/-
  Runtime checks for Anunnaki Encoding spec encodings and proofs.
  Theorems in AnunnakiProofs.lean already fail to typecheck if the
  split is mashed. This executable re-checks the decidable facts so a
  silent Bool regression prints FAIL lines.

  TDD named contracts (observe intended FAIL as comments, then the
  same cases PASS when AnunnakiSpec encodings are correct):

  1. specNumber is 14. FAIL if that Nat is not 14.
  2. File name is 0014_Anunnaki_Encoding.md. FAIL if it is 0015 or another stem.
  3. ENKI is the index and Anunnaki is the bitstream. FAIL if those names are one object.
  4. This specification does not replace CATE 0005, SSSSS 0004, or Majestic Memex 0012.
  5. A conforming encoder is not claimed. FAIL if conformingEncoderClaimed is true.
  6. Ones padding is valid; a claimed pad that contains a zero is rejected.
  7. Science cycle tests alone are not sufficient.
  8. Mash of spec encodings plus proofs in one module is False.
  9. Clause 6 leftover residual Bools stay false.
  10. Clause 6.5 leftover clashes are Cons False. This is not a second mash of spec encodings plus proofs.
  11. A dialect does not need its own LanguageID. Two spelling tables for one language share the frequency ranked word number. The user's preference selects which table decode uses. A spelling converter program is not claimed. Claiming a spelling converter program is Cons False. The byte layout of a spelling table is not specified. FAIL if a dialect is encoded as needing its own LanguageID. FAIL if a spelling converter program is claimed.
  12. Page 0 has 256 slots and a page 0 index is one payload byte, the arm `0`. Page 1 has 65536 slots and a page 1 index is two little endian payload bytes, the arm `10`. FAIL if those widths drift.
  13. Width arms `0`, `10`, `110`, and `1110` mean 1, 2, 3, and 4 payload bytes. The same rule continues through 8 payload bytes. Seven ones then a zero is accepted. Eight ones then a zero is a finished arm of 9 payload bytes and is rejected. FAIL if that 9 payload byte arm is accepted.
  14. No instruction listing for the stack program is published. FAIL if that flag is true. Assuming the flag is true is Cons False.
  15. CATE owns the term WordID as defined in W_5. Sequential assignment is specified in 0004 Clause 3.4. FAIL if CATE is encoded as owning sequential assignment.
  16. Clause 4.11 jargon identifiers are specified as negative integers assigned -1, then -2, then -3. The table is not implemented. Payload addressing remains Residual. FAIL if jargonIdAt 0 is not -1.
  17. Required Conformance items 12, 13, and 14 hold. Item 14 is that a conforming encoder is not claimed. FAIL if requiredConformanceHolds is false.
  18. Residual 6.2 items 9 through 15, 17, and 18, and Residual 6.3 item 7, stay unspecified or not claimed. Item 16 is specified by Clause 4.7: a literal frame has a bit length, so Clause 4.7 item 2 is defined for a word absent from the catalog or from every rank page. Number 0015 is Session Bus. This document does not steal 0015, 0016, or 0017. FAIL if nextUnassignedNumberIs0015 is true. FAIL if page2LiveSizeSpecified is true.
  19. Literal and escape frames. FAIL if a catalog fixture word is encoded as a literal frame. FAIL if an absent word, a word with no page 0 or page 1 rank, mixed text, U+00E9, or U+1F4A1 does not round trip. FAIL if a truncated frame, a lone continuation byte, a zero length, an overlong sequence, or a surrogate decodes. FAIL if encoding a literal adds a CATE token. FAIL if the Clause 4.7 item 2 bit length is not 8 times (3 plus n), or if an equal length is treated as longer.

  Lake roots for AnunnakiSpec, AnunnakiProofs, and anunnaki_tests
  exist in lean/lakefile.toml. This file does not import SpecRegistry
  or the sibling line encoding.
-/

import AnunnakiSpec
import AnunnakiProofs

open AnunnakiSpec
open AnunnakiProofs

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

def expectConsFalse (name : String) (accepted : Bool) (clash : Prop)
    (isFalse : Prop) (_same : isFalse = (clash -> False))
    (_proof : isFalse) : Case :=
  expectFalse name accepted

def expectCitedEq (name : String) (got want : Option Nat)
    (_proof : got = want) : Case :=
  if got == want then
    { name := name, ok := true }
  else
    { name := name, ok := false, detail := "width arm mismatch" }

def citeBoolEq (name : String) (got want : Bool) (_proof : got = want) : Case :=
  if got == want then
    { name := name, ok := true }
  else
    { name := name, ok := false, detail := "bool mismatch" }

def citeNamedArmBits
    (_proof : armBits 0 = arm0Bits ∧
      armBits 1 = arm10Bits ∧
      armBits 2 = arm110Bits ∧
      armBits 3 = arm1110Bits) : Case :=
  expectTrue "named arm bits are ones followed by a zero"
    (armBits 0 == arm0Bits &&
      armBits 1 == arm10Bits &&
      armBits 2 == arm110Bits &&
      armBits 3 == arm1110Bits)

/-- Cites the accepted arm specification. The proof arguments must be well typed. -/
def citeAccepted (name : String) (bits : List Bool) (n : Nat)
    (_h : acceptedPayloadBytes bits = some n)
    (_spec : finishedArm bits = true ∧
      armExceedsCap (leadingOnes bits) = false ∧
      n = payloadBytesFromLeadingOnes (leadingOnes bits))
    (_within : n ≤ payloadByteCap) : Case :=
  expectTrue name
    (finishedArm bits &&
      !armExceedsCap (leadingOnes bits) &&
      payloadBytesFromLeadingOnes (leadingOnes bits) == n &&
      acceptedPayloadBytes bits == some n)

def runCases : List Case :=
  [
    -- Intended FAIL if specNumber is not 14.
    expectEqNat "Anunnaki Encoding is specification 0014" specNumber 14,
    -- Intended FAIL if the file name is 0015_Anunnaki_Encoding.md or another stem.
    expectEqString "Anunnaki Encoding file is 0014_Anunnaki_Encoding.md"
      specFileName "0014_Anunnaki_Encoding.md",
    expectEqString "product name is Anunnaki Encoding"
      productName "Anunnaki Encoding",
    expectTrue "spec encoding module is marked as spec encoding"
      markedAsSpecEncoding,
    expectFalse "spec encoding module is not marked as proof" markedAsProof,
    expectTrue "AnunnakiSpec live module contains spec encodings"
      liveContainsSpecEncodings,
    expectFalse "AnunnakiSpec live module does not mash proofs into encodings"
      liveContainsProofsOfThoseEncodings,
    expectTrue "ENKI is the index" enkiIsIndex,
    expectTrue "Anunnaki is the bitstream" anunnakiIsBitstream,
    expectFalse "ENKI and Anunnaki are not one object"
      enkiAndAnunnakiAreOneObject,
    expectFalse "ENKI has no numbered specification"
      enkiHasNumberedSpecification,
    expectFalse "this specification does not replace CATE" replacesCate,
    expectEqNat "CATE is specification 0005" cateSpecNumber 5,
    expectFalse "this specification does not replace SSSSS" replacesSssss,
    expectEqNat "SSSSS is specification 0004" sssssSpecNumber 4,
    expectTrue "CATE owns LanguageID" cateOwnsLanguageId,
    expectTrue "CATE owns the term WordID" cateOwnsWordId,
    expectTrue "WordID term is defined in CATE W_5" wordIdTermDefinedInCateW5,
    expectFalse "CATE does not own sequential WordID assignment"
      cateOwnsSequentialWordIdAssignment,
    expectTrue "WordID assignment is specified in SSSSS Clause 3.4"
      wordIdAssignedAsSpecifiedInSssssClause34,
    expectTrue "CATE owns the word catalog" cateOwnsWordCatalog,
    expectTrue "SSSSS owns language runs" sssssOwnsLanguageRuns,
    expectTrue "SSSSS owns sequential WordID as primary identity"
      sssssOwnsSequentialWordIdAsPrimaryIdentity,
    expectTrue "WordID MUST stay catalog identity"
      wordIdMustStayCatalogIdentity,
    expectTrue "WordID to rank join existence is locked"
      wordIdToRankJoinExistenceLocked,
    expectFalse "this specification does not replace Majestic Memex"
      replacesMemex,
    expectEqNat "Majestic Memex is specification 0012" memexSpecNumber 12,
    expectTrue "Memex keeps MAJESTIC plus 0x01" memexKeepsMajesticPlus01,
    expectFalse "a conforming encoder is not claimed"
      conformingEncoderClaimed,
    expectTrue "Huffman coding MAY be measured" huffmanMayBeMeasured,
    expectFalse "Huffman coding is not the lemma spine" huffmanIsLemmaSpine,
    expectTrue "Huffman coding MUST NOT be the lemma spine"
      huffmanMustNotBeLemmaSpine,
    expectEqNat "arm 0 payload is one byte" (payloadBytesFromLeadingOnes 0) 1,
    expectEqNat "arm 10 payload is two bytes" (payloadBytesFromLeadingOnes 1) 2,
    expectEqNat "arm 110 payload is three bytes"
      (payloadBytesFromLeadingOnes 2) 3,
    expectEqNat "arm 1110 payload is four bytes"
      (payloadBytesFromLeadingOnes 3) 4,
    expectEqNat "payload byte cap is 8" payloadByteCap 8,
    citeBoolEq "arm 0 is a finished arm" (finishedArm arm0Bits) true
      (arm0_means_one_payload_byte).1,
    expectCitedEq "arm 0 means 1 payload byte"
      (acceptedPayloadBytes arm0Bits) (some 1)
      (arm0_means_one_payload_byte).2,
    citeBoolEq "arm 10 is a finished arm" (finishedArm arm10Bits) true
      (arm10_means_two_payload_bytes).1,
    expectCitedEq "arm 10 means 2 payload bytes"
      (acceptedPayloadBytes arm10Bits) (some 2)
      (arm10_means_two_payload_bytes).2,
    citeBoolEq "arm 110 is a finished arm" (finishedArm arm110Bits) true
      (arm110_means_three_payload_bytes).1,
    expectCitedEq "arm 110 means 3 payload bytes"
      (acceptedPayloadBytes arm110Bits) (some 3)
      (arm110_means_three_payload_bytes).2,
    citeBoolEq "arm 1110 is a finished arm" (finishedArm arm1110Bits) true
      (arm1110_means_four_payload_bytes).1,
    expectCitedEq "arm 1110 means 4 payload bytes"
      (acceptedPayloadBytes arm1110Bits) (some 4)
      (arm1110_means_four_payload_bytes).2,
    citeNamedArmBits named_arm_bits,
    citeAccepted "accepted arm 0 stays inside the cap" arm0Bits 1
      (arm0_means_one_payload_byte).2
      (accepted_payload_bytes_spec arm0Bits 1 (arm0_means_one_payload_byte).2)
      (accepted_payload_within_cap arm0Bits 1 (arm0_means_one_payload_byte).2),
    citeAccepted "accepted arm 10 stays inside the cap" arm10Bits 2
      (arm10_means_two_payload_bytes).2
      (accepted_payload_bytes_spec arm10Bits 2 (arm10_means_two_payload_bytes).2)
      (accepted_payload_within_cap arm10Bits 2 (arm10_means_two_payload_bytes).2),
    citeAccepted "longest accepted arm is 8 payload bytes" (armBits 7) 8
      (longest_accepted_arm).1
      (accepted_payload_bytes_spec (armBits 7) 8 (longest_accepted_arm).1)
      (accepted_payload_within_cap (armBits 7) 8 (longest_accepted_arm).1),
    expectCitedEq "eight ones then a zero is rejected"
      (acceptedPayloadBytes (armBits 8)) none
      (nine_payload_arm_rejected).1,
    citeBoolEq "nine payload byte arm is still a finished shape"
      (finishedArm (armBits 8)) true
      (nine_payload_arm_rejected).2.2.2,
    citeBoolEq "eight leading ones exceed the cap" (armExceedsCap 8) true
      (nine_payload_arm_rejected).2.2.1,
    citeBoolEq "seven leading ones do not exceed the cap" (armExceedsCap 7) false
      (longest_accepted_arm).2.2.1,
    expectCitedEq "width rule reaches five payload bytes"
      (payloadBytesIfWithinCap 4) (some 5)
      (width_rule_continues_to_cap).2.2.2.2.1,
    expectCitedEq "width rule rejects nine payload bytes"
      (payloadBytesIfWithinCap 8) none
      (width_rule_continues_to_cap).2.2.2.2.2.2.2.2,
    citeBoolEq "an empty list is not a finished arm" (finishedArm []) false
      empty_is_not_a_finished_arm,
    citeBoolEq "ones padding is not a finished arm" (finishedArm padOnesFixture) false
      pad_ones_are_not_a_finished_arm,
    expectCitedEq "page 0 index width is arm 0"
      (acceptedPayloadBytes arm0Bits) (some page0IndexBytes)
      page0_index_width_is_arm0,
    expectCitedEq "page 1 index width is arm 10"
      (acceptedPayloadBytes arm10Bits) (some page1IndexBytes)
      (page1_index_width_is_arm10).1,
    citeBoolEq "page 1 index width proof keeps little endian" page1LittleEndian true
      (page1_index_width_is_arm10).2,
    expectTrue "ones padding fixture is valid"
      (claimedPadIsValid padOnesFixture),
    expectTrue "claimed pad that contains a zero is rejected"
      (mustRejectClaimedPad padContainsZeroFixture),
    expectFalse "claimed pad that contains a zero is not valid"
      (claimedPadIsValid padContainsZeroFixture),
    expectEqNat "perfectly efficient pad length is zero"
      padLengthWhenPerfectlyEfficient 0,
    expectTrue "bit 7 is consumed first" bit7First,
    expectEqNat "page 0 has 256 slots" page0Slots 256,
    expectEqNat "page 0 index is one byte" page0IndexBytes 1,
    expectEqNat "page 1 has 65536 slots" page1Slots 65536,
    expectEqNat "page 1 index is two bytes" page1IndexBytes 2,
    expectTrue "page 1 index is little endian" page1LittleEndian,
    expectTrue "first jargon id is -1" (jargonIdAt 0 == (-1 : Int)),
    expectTrue "second jargon id is -2" (jargonIdAt 1 == (-2 : Int)),
    expectTrue "third jargon id is -3" (jargonIdAt 2 == (-3 : Int)),
    expectTrue "a jargon id is a negative integer" jargonIdIsNegativeInteger,
    expectTrue "jargon ids are assigned -1, then -2, then -3"
      jargonIdAssignedMinusOneThenMinusTwoThenMinusThree,
    expectTrue "a jargon id MUST NOT be reused" jargonIdMustNotBeReused,
    expectFalse "the jargon table is not implemented" jargonTableImplemented,
    expectTrue "existence of jargon identifiers is specified"
      jargonIdExistenceSpecified,
    expectFalse "a jargon id is not a WordID" jargonIdIsWordId,
    expectFalse "a jargon id does not change SSSSS WordID assignment"
      jargonIdChangesSssssWordIdAssignment,
    expectTrue "a jargon id definition is a list of WordIDs"
      jargonIdDefinitionIsListOfWordIds,
    expectTrue "this version lists WordIDs only"
      jargonIdDefinitionListsWordIdsOnly,
    expectTrue "jargon expansion is symbolic" jargonIdExpansionIsSymbolic,
    expectFalse "jargon expansion does not require the neural path"
      jargonIdExpansionRequiresNeuralPath,
    expectTrue "adding a jargon id is an Anunnaki migration"
      addingJargonIdIsAnunnakiMigration,
    expectFalse "adding a jargon id does not renumber a WordID"
      addingJargonIdRenumbersWordId,
    expectFalse "adding a jargon id does not renumber a rank"
      addingJargonIdRenumbersRank,
    expectFalse "adding a jargon id does not renumber a jargon id"
      addingJargonIdRenumbersJargonId,
    expectFalse "jargon payload addressing is Residual"
      jargonIdPayloadAddressingSpecified,
    expectFalse "jargon on disk table shape is Residual"
      jargonIdOnDiskTableShapeSpecified,
    expectFalse "jargon frequency threshold is Residual"
      jargonIdFrequencyThresholdSpecified,
    expectTrue "payload is bytes" payloadIsBytes,
    expectTrue "repeat character residual is a plane"
      repeatCharacterIsResidualPlane,
    expectTrue "symbol residual is separate" symbolResidualIsSeparate,
    expectFalse "repeat character residual is not the symbol residual"
      repeatCharacterEqualsSymbolResidual,
    expectTrue "normalize first then encode" normalizeFirstThenEncode,
    expectTrue "decode MUST rebuild the original surface"
      decodeMustRebuildOriginalSurface,
    expectTrue "one language keeps one LanguageID"
      oneLanguageKeepsOneLanguageId,
    expectFalse "a dialect does not need its own LanguageID"
      dialectNeedsOwnLanguageId,
    expectTrue "spelling tables are isomorphic at the frequency ranked word number"
      spellingTablesIsomorphicAtRank,
    expectEqNat "frequency ranked word number stays the same"
      americanSpellingTable.rankNumber regionalSpellingTable.rankNumber,
    expectEqNat "spelling tables share one LanguageID"
      americanSpellingTable.languageId regionalSpellingTable.languageId,
    expectTrue "the user's preference selects the decode table"
      userPreferenceSelectsDecodeTable,
    expectEqString "user preference presents the regional surface"
      (tableFor .userPreferred).surface "regional form",
    expectEqString "repository preference presents the American surface"
      (tableFor .repositoryAmerican).surface "color",
    expectFalse "a spelling converter program is not claimed"
      spellingConverterProgramClaimed,
    expectFalse "spelling table byte layout is not specified"
      spellingTableByteLayoutSpecified,
    expectFalse "migration corpus is not pinned" migrationCorpusPinned,
    expectTrue "English fixture is in the v2 slice" englishFixturePinned,
    expectTrue "Lean 4 fixture is in the v2 slice" lean4FixturePinned,
    expectFalse "C fixture is unpinned" cFixturePinned,
    expectFalse "Rust 1 fixture is unpinned" rust1FixturePinned,
    expectFalse "Nix fixture is unpinned" nixFixturePinned,
    expectFalse "C++ fixture is unpinned" cppFixturePinned,
    expectTrue "human markdown is the contract humans read"
      humanMarkdownIsTheHumanContract,
    expectFalse "human markdown does not substitute for Lean spec encodings"
      humanMarkdownSubstitutesForLeanSpecEncoding,
    expectFalse "Lean proof is not the spec" leanProofIsTheSpec,
    expectTrue "separate spec encoding fixture conforms"
      (conformingThisRepo specEncodingFixture),
    expectTrue "separate proof fixture conforms"
      (conformingThisRepo proofFixture),
    expectFalse "mashed spec and proof fixture does not conform"
      (conformingThisRepo mashedFixture),
    expectTrue "mashed fixture hides the split" (hidesSplit mashedFixture),
    expectFalse "tests without a model do not conform" testsOnlyConforms,
    expectFalse "model and proofs without corollary experiments do not conform"
      modelAndProofsWithoutExperimentsConforms,
    expectTrue "complete science cycle conforms" completeScienceConformsHere,
    expectFalse "tests alone are not sufficient" testsAloneAreSufficient,
    expectTrue "required conformance holds iff every listed item holds"
      requiredConformanceHolds,
    expectFalse "products are not claimed ready for use"
      productsClaimedReadyForUse,
    expectFalse "products are not claimed never started"
      productsClaimedNeverStarted,
    expectFalse "RDPS is not assigned a number here" rdpsAssignedNumber,
    expectFalse "FilterScript is not assigned a number here"
      filterScriptAssignedNumber,
    expectFalse "Carbonado is not assigned a number here"
      carbonadoAssignedNumber,
    expectFalse "number 0015 is not assigned here" number0015Assigned,
    expectFalse "number 0015 is not this specification"
      number0015IsThisSpecification,
    expectEqNat "Session Bus is specification 0015" sessionBusSpecNumber 15,
    expectTrue "number 0015 is Session Bus" number0015IsSessionBus,
    expectFalse "this document does not steal 0015" steals0015,
    expectFalse "this document does not steal 0016" steals0016,
    expectFalse "this document does not steal 0017" steals0017,
    expectFalse "the next unassigned number is not 0015"
      nextUnassignedNumberIs0015,
    expectFalse "this specification does not create an ENKI numbered file"
      createsEnkiNumberedFile,
    expectFalse "fargo is not assigned a number here" fargoAssignedNumber,
    expectFalse "a stack program instruction set is not specified"
      stackProgramInstructionSetSpecified,
    expectFalse "an instruction listing is not published"
      instructionListingPublished,
    citeBoolEq "listing flag matches the unspecified instruction set"
      instructionListingPublished stackProgramInstructionSetSpecified
      listing_matches_unspecified_instruction_set,
    expectFalse "nested language is not specified here"
      nestedLanguageSpecified,
    expectFalse "on disk join shape is not specified here"
      onDiskJoinShapeSpecified,
    expectFalse "compound word rules are not specified here"
      compoundWordRulesSpecified,
    expectFalse "default Majestic use is not specified here"
      anunnakiDefaultMajesticSpecified,
    expectFalse "who emits the stack program is not specified here"
      whoEmitsStackProgramSpecified,
    expectFalse "Huffman versus pages length is not measured here"
      huffmanVersusPagesMeasured,
    expectFalse "nested jargon definitions are not specified"
      jargonIdDefinitionMayIncludeOtherJargonIdsSpecified,
    expectFalse "jargon identifiers do not share page 0" jargonIdsSharePage0,
    expectFalse "jargon identifiers do not share page 1" jargonIdsSharePage1,
    expectFalse "jargon rank pages are not specified"
      jargonIdRankPagesSpecified,
    expectFalse "case styles are Residual" caseStylesSpecified,
    expectFalse "a case operation is Residual" caseOperationSpecified,
    expectFalse "length aware page assignment is Residual"
      lengthAwarePageAssignmentSpecified,
    expectFalse "abbreviations as a spelling table are Residual"
      abbreviationsAsSpellingTableSpecified,
    expectFalse "an L_n heading is not a WordID" cateLnHeadingIsWordId,
    expectTrue "encode of an absent word is specified"
      encodeOfAbsentWordSpecified,
    expectTrue "a literal path is specified for an absent word"
      encodeAbsentLiteralPathSpecified,
    expectTrue "an escape path is specified for an absent word"
      encodeAbsentEscapePathSpecified,
    expectTrue "Clause 4.7 item 2 is defined for an absent word"
      clause47Item2DefinedForAbsentWord,
    expectFalse "encoding a literal does not add a CATE token"
      literalEncodingAddsCateToken,
    expectTrue "catalog word the encodes as page 0 rank 1"
      (encodeSurfaceWord fixtureCatalog scalarsThe ==
        some (EncodedWord.ranked 0 1)),
    expectTrue "out of catalog word xyzzy encodes as the literal frame"
      (encodeSurfaceWord fixtureCatalog scalarsXyzzy ==
        some (EncodedWord.literal vectorXyzzy)),
    expectTrue "a catalog word with no page 0 or page 1 rank uses a literal frame"
      (encodeSurfaceWord catalogWithUnranked scalarsQux ==
        some (EncodedWord.literal vectorQux)),
    expectTrue "xyzzy literal frame matches the published bytes"
      (encodeLiteralFrame scalarsXyzzy == some vectorXyzzy),
    expectTrue "round trip of xyzzy is lossless"
      (roundTripWord fixtureCatalog scalarsXyzzy == some scalarsXyzzy),
    expectTrue "Unicode scalar U+00E9 round trips"
      (roundTripWord fixtureCatalog scalarEAcute == some scalarEAcute),
    expectTrue "Unicode scalar U+1F4A1 round trips"
      (roundTripWord fixtureCatalog scalarBulb == some scalarBulb),
    expectTrue "U+00E9 frame matches the published bytes"
      (encodeLiteralFrame scalarEAcute == some vectorEAcute),
    expectTrue "U+1F4A1 frame matches the published bytes"
      (encodeLiteralFrame scalarBulb == some vectorBulb),
    expectTrue "mixed text round trip keeps catalog and literal order"
      (roundTripMany fixtureCatalog mixedScalars == some mixedScalars),
    expectTrue "truncated literal frame is rejected"
      (decodeLiteralFrame vectorTruncatedEAcute == none),
    expectTrue "invalid UTF-8 literal frame is rejected"
      (decodeLiteralFrame vectorInvalidLoneCont == none),
    expectTrue "zero length literal frame is rejected"
      (decodeLiteralFrame vectorZeroLength == none),
    expectTrue "overlong UTF-8 literal frame is rejected"
      (decodeLiteralFrame vectorOverlongA == none),
    expectTrue "surrogate literal frame is rejected"
      (decodeLiteralFrame vectorSurrogate == none),
    expectTrue "a short frame is rejected"
      (decodeLiteralFrame vectorShort == none),
    expectEqNat "literal frame bit length for xyzzy is 64"
      (literalFrameBitLength 5) 64,
    expectEqNat "Clause 4.7 item 2 mixed document bit length is 72"
      (documentBitLength 2 2 [2] 3 0) 72,
    expectTrue "Clause 4.7 item 2 treats an equal length as not longer"
      (reencodeNotLonger 72 72),
    expectFalse "Clause 4.7 item 2 rejects a longer encoding"
      (reencodeNotLonger 73 72),
    expectEqNat "kind field for three mixed words packs to byte 95"
      mixedKindByte 95,
    expectTrue "kind bit count matches ranked words plus literal words"
      (kindCountMatches 2 1 3),
    expectEqNat "catalog token count is unchanged after a literal frame"
      (catalogTokenCount (catalogAfterLiteral fixtureCatalog))
      (catalogTokenCount fixtureCatalog),
    expectFalse "page 2 live size is Residual" page2LiveSizeSpecified,
    expectFalse "decode of page 2 or wider is not claimed"
      decodeOfPage2OrWiderClaimed,
    expectFalse "WordNet rewrite is Residual" wordNetRewriteSpecified,
    expectFalse "WordNet is not imported" wordNetImported,
    expectFalse "WordNet is not pinned in ref" wordNetPinnedInRef,
    expectFalse "WordNet has no assigned number" wordNetAssignedNumber,
    expectFalse "WordNet is not the whole vocabulary"
      wordNetIsWholeVocabulary,
    expectFalse "no zstd length comparison is recorded"
      zstdLengthComparisonRecorded,
    expectConsFalse "treating ENKI and Anunnaki as one object is Cons False"
      enkiAndAnunnakiAreOneObject
      mashEnkiAndAnunnakiAreOneObject
      mashEnkiAndAnunnakiAreOneObjectIsFalse
      rfl
      mash_enki_and_anunnaki_are_one_object_is_false,
    expectConsFalse "claiming a conforming encoder is Cons False"
      conformingEncoderClaimed
      mashConformingEncoderClaimed
      mashConformingEncoderClaimedIsFalse
      rfl
      mash_conforming_encoder_claimed_is_false,
    expectConsFalse "treating number 0015 as this specification is Cons False"
      number0015IsThisSpecification
      mashNumber0015IsThisSpecification
      mashNumber0015IsThisSpecificationIsFalse
      rfl
      mash_number_0015_is_this_specification_is_false,
    expectConsFalse "treating Carbonado as assigned a number here is Cons False"
      carbonadoAssignedNumber
      mashCarbonadoAssignedNumber
      mashCarbonadoAssignedNumberIsFalse
      rfl
      mash_carbonado_assigned_number_is_false,
    expectConsFalse "treating ENKI as having a numbered specification is Cons False"
      enkiHasNumberedSpecification
      mashEnkiHasNumberedSpecification
      mashEnkiHasNumberedSpecificationIsFalse
      rfl
      mash_enki_has_numbered_specification_is_false,
    expectConsFalse "treating RDPS as assigned a number here is Cons False"
      rdpsAssignedNumber
      mashRdpsAssignedNumber
      mashRdpsAssignedNumberIsFalse
      rfl
      mash_rdps_assigned_number_is_false,
    expectConsFalse "treating FilterScript as assigned a number here is Cons False"
      filterScriptAssignedNumber
      mashFilterScriptAssignedNumber
      mashFilterScriptAssignedNumberIsFalse
      rfl
      mash_filter_script_assigned_number_is_false,
    expectConsFalse "treating a dialect as needing its own LanguageID is Cons False"
      dialectNeedsOwnLanguageId
      mashDialectNeedsOwnLanguageId
      mashDialectNeedsOwnLanguageIdIsFalse
      rfl
      mash_dialect_needs_own_language_id_is_false,
    expectConsFalse "claiming a spelling converter program is Cons False"
      spellingConverterProgramClaimed
      mashSpellingConverterProgramClaimed
      mashSpellingConverterProgramClaimedIsFalse
      rfl
      mash_spelling_converter_claimed_is_false,
    expectConsFalse "publishing an instruction listing is Cons False"
      instructionListingPublished
      mashInstructionListingPublished
      mashInstructionListingPublishedIsFalse
      rfl
      mash_instruction_listing_published_is_false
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
    IO.println s!"anunnaki_tests: {runCases.length} passed"
    return 0
  else
    IO.eprintln s!"anunnaki_tests: {failed} failed"
    return 1
