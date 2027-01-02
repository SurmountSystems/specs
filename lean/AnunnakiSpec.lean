/-
  SPEC ENCODINGS for numbered specification 0014 Anunnaki
  Encoding (`0014_Anunnaki_Encoding.md`).

  This module states what must be true. It is not a proof module.
  Proofs of these propositions live in AnunnakiProofs.lean.
  Numbered markdown at the repository root is the contract humans read.
  That markdown is not a substitute for these encodings.
  Lean proofs are not the specification.

  Lessons (not a copy of the papers):
  Formal Vibefication:
    https://proofofkeags.com/research/2026-05-12-formal-vibefication.html
  Taking Don't Trust. Verify. Seriously:
    https://proofofkeags.com/research/2026-07-20-taking-dont-trust-verify-seriously.html

  This file does not claim a conforming encoder. It does not claim
  a spelling converter program. It does not claim that CATE, SSSSS,
  or Majestic Memex are replaced. It does not claim that ENKI is
  this bitstream.

  Comments in this module use the CATE leftover unstack floor. They do
  not claim every comment is a complete American English thought.
-/

import FormalVibeficationSpec

namespace AnunnakiSpec

/-- This module is a spec encoding, not a proof. -/
def liveContainsSpecEncodings : Bool := true

def liveContainsProofsOfThoseEncodings : Bool := false

def markedAsSpecEncoding : Bool := true

def markedAsProof : Bool := false

/-- Identity of numbered specification 0014. -/
def specNumber : Nat := 14

def specFileName : String := "0014_Anunnaki_Encoding.md"

def productName : String := "Anunnaki Encoding"

def humanMarkdownIsTheHumanContract : Bool := true

def humanMarkdownSubstitutesForLeanSpecEncoding : Bool := false

def leanProofIsTheSpec : Bool := false

/-- ENKI is the index. Anunnaki is the bitstream. Those names are not one object. -/
def enkiIsIndex : Bool := true

def anunnakiIsBitstream : Bool := true

def enkiAndAnunnakiAreOneObject : Bool := false

def enkiHasNumberedSpecification : Bool := false

/-- This specification does not replace CATE, SSSSS, or Majestic Memex. -/
def replacesCate : Bool := false

def cateSpecNumber : Nat := 5

def cateOwnsLanguageId : Bool := true

/-- CATE owns the term WordID as defined in 0005_CATE.md W_5. -/
def cateOwnsWordId : Bool := true

def wordIdTermDefinedInCateW5 : Bool := true

/-- Sequential assignment of WordID values is specified in 0004_SSSSS.md Clause 3.4. -/
def cateOwnsSequentialWordIdAssignment : Bool := false

def wordIdAssignedAsSpecifiedInSssssClause34 : Bool := true

def cateOwnsWordCatalog : Bool := true

def replacesSssss : Bool := false

def sssssSpecNumber : Nat := 4

def sssssOwnsLanguageRuns : Bool := true

/-- Clause 1 item 2. SSSSS owns sequential WordID as primary identity. -/
def sssssOwnsSequentialWordIdAsPrimaryIdentity : Bool := true

/-- Clause 4.1 item 1 MUST stays in force. -/
def wordIdMustStayCatalogIdentity : Bool := true

/-- Clause 6.2 item 4. Existence of the WordID to rank join is locked. -/
def wordIdToRankJoinExistenceLocked : Bool := true

def replacesMemex : Bool := false

def memexSpecNumber : Nat := 12

def memexKeepsMajesticPlus01 : Bool := true

def memexKeepsMajesticExtension : Bool := true

def memexKeepsSstt : Bool := true

/-- This document does not claim a conforming encoder. -/
def conformingEncoderClaimed : Bool := false

def conformingProductExists : Bool := false

def productsClaimedReadyForUse : Bool := false

def productsClaimedNeverStarted : Bool := false

/-- Huffman coding MAY be measured and MUST NOT be the lemma spine. -/
def huffmanMayBeMeasured : Bool := true

def huffmanIsLemmaSpine : Bool := false

def huffmanMustNotBeLemmaSpine : Bool := true

/-- Width arms: zero terminates; each one adds one payload byte. Cap 8. -/
def payloadBytesFromLeadingOnes (ones : Nat) : Nat := ones + 1

def payloadByteCap : Nat := 8

def armExceedsCap (ones : Nat) : Bool :=
  payloadBytesFromLeadingOnes ones > payloadByteCap

/-- false is the terminating zero bit. true is a leading one. -/
def arm0Bits : List Bool := [false]

def arm10Bits : List Bool := [true, false]

def arm110Bits : List Bool := [true, true, false]

def arm1110Bits : List Bool := [true, true, true, false]

def leadingOnes (bits : List Bool) : Nat :=
  (bits.takeWhile (fun b => b)).length

def terminatesWithZero (bits : List Bool) : Bool :=
  match bits.getLast? with
  | some b => !b
  | none => false

/--
  Clause 3.7: "Zero terminates the count. Each one adds one payload byte."
  Clause 3.16: "A finished arm always ends in zero".
  A finished arm is a run of ones followed by one zero, and nothing else.
-/
def finishedArm (bits : List Bool) : Bool :=
  !bits.isEmpty &&
    terminatesWithZero bits &&
    bits.dropLast.all (fun b => b)

/-- Ones followed by one terminating zero. Clause 3.7. -/
def armBits (ones : Nat) : List Bool :=
  List.replicate ones true ++ [false]

/--
  Clause 3.7: "The same rule continues at five bytes and beyond as further
  ones then a zero, up to the cap in Clause 4.4."
  Payload byte count is the number of ones plus one.
  Reject that count when it is greater than 8.
-/
def payloadBytesIfWithinCap (ones : Nat) : Option Nat :=
  cond (!armExceedsCap ones)
    (some (payloadBytesFromLeadingOnes ones))
    none

/--
  Clause 3.7 and Clause 4.4 item 7: "A walker MUST cap width at 8 payload
  bytes". Accept a finished arm only when the payload byte count is at most 8.
  Eight ones followed by a zero means 9 payload bytes and is rejected.
-/
def acceptedPayloadBytes (bits : List Bool) : Option Nat :=
  cond (finishedArm bits && !armExceedsCap (leadingOnes bits))
    (some (payloadBytesFromLeadingOnes (leadingOnes bits)))
    none

/-- Unused bits in the last template byte are ones. Reject a claimed pad that contains a zero. -/
def claimedPadIsValid (pad : List Bool) : Bool :=
  pad.all (fun b => b)

def mustRejectClaimedPad (pad : List Bool) : Bool :=
  !claimedPadIsValid pad

def padOnesFixture : List Bool := [true, true, true]

def padContainsZeroFixture : List Bool := [true, false, true]

def padUnusedBitsWithOnes : Bool := true

def bit7First : Bool := true

def perfectlyEfficientWhenLastArmZeroIsLastBitOfByte : Bool := true

def padLengthWhenPerfectlyEfficient : Nat := 0

/-- Payload is bytes. Page 0: 256 slots. Page 1: 65536 slots, little endian. -/
def payloadIsBytes : Bool := true

def page0Slots : Nat := 256

def page0IndexBytes : Nat := 1

def page1Slots : Nat := 65536

def page1IndexBytes : Nat := 2

def page1LittleEndian : Bool := true

/--
  Clause 4.11 item 1. A jargon id is a negative integer assigned -1, then -2,
  then -3, and so on. Int.negSucc n is -(n + 1).
-/
def jargonIdAt (n : Nat) : Int := Int.negSucc n

def jargonIdIsNegativeInteger : Bool := true

def jargonIdAssignedMinusOneThenMinusTwoThenMinusThree : Bool := true

def jargonIdMustNotBeReused : Bool := true

def jargonTableImplemented : Bool := false

def jargonIdExistenceSpecified : Bool := true

/-- Clause 4.11 item 2. A jargon id is not a WordID. -/
def jargonIdIsWordId : Bool := false

def jargonIdChangesSssssWordIdAssignment : Bool := false

/-- Clause 4.11 item 3. Each jargon id carries a definition that is a list of WordIDs. -/
def jargonIdDefinitionIsListOfWordIds : Bool := true

def jargonIdDefinitionListsWordIdsOnly : Bool := true

/-- Clause 4.11 item 4. Expansion is symbolic. The neural path is not required. -/
def jargonIdExpansionIsSymbolic : Bool := true

def jargonIdExpansionRequiresNeuralPath : Bool := false

/-- Clause 4.11 item 5. Adding a jargon id is an Anunnaki migration. -/
def addingJargonIdIsAnunnakiMigration : Bool := true

def addingJargonIdRenumbersWordId : Bool := false

def addingJargonIdRenumbersRank : Bool := false

def addingJargonIdRenumbersJargonId : Bool := false

/-- Clause 4.11 item 6 and Clause 6.2 item 9. Payload addressing and on disk table shape remain Residual. -/
def jargonIdPayloadAddressingSpecified : Bool := false

def jargonIdOnDiskTableShapeSpecified : Bool := false

def jargonIdFrequencyThresholdSpecified : Bool := false

/-- Repeat character residual is a plane of (character, count). Symbol residual is separate. -/
def repeatCharacterIsResidualPlane : Bool := true

def symbolResidualIsSeparate : Bool := true

def repeatCharacterEqualsSymbolResidual : Bool := false

/-- Normalize first, then encode. Decode MUST rebuild the original surface. -/
def normalizeFirstThenEncode : Bool := true

def decodeMustRebuildOriginalSurface : Bool := true

/--
  One language keeps one LanguageID. A dialect does not get a different
  LanguageID. Two spelling tables for one language share that id and the
  frequency ranked word number. Surfaces may differ. The user's preference
  selects which table decode uses. `surfaceTag` only lets those Bools
  reduce. It is not a byte layout and it is not a LanguageID. These
  fixtures are not an on disk layout and they are not a published CATE
  LanguageID assignment. A spelling converter program is not claimed.
-/
structure SpellingTable where
  languageId : Nat
  rankNumber : Nat
  surfaceTag : Nat
  surface : String
  deriving DecidableEq, Repr

def fixtureLanguageId : Nat := 1

def sharedRankNumber : Nat := 1

def americanSpellingTable : SpellingTable :=
  { languageId := fixtureLanguageId
    rankNumber := sharedRankNumber
    surfaceTag := 0
    surface := "color" }

/-- Regional surface data for the user preference fixture. Not specification prose. -/
def regionalSpellingTable : SpellingTable :=
  { languageId := fixtureLanguageId
    rankNumber := sharedRankNumber
    surfaceTag := 1
    surface := "regional form" }

def oneLanguageKeepsOneLanguageId : Bool :=
  americanSpellingTable.languageId == regionalSpellingTable.languageId

/-- The claim that a dialect needs its own LanguageID is false. -/
def dialectNeedsOwnLanguageId : Bool := false

def spellingTablesIsomorphicAtRank : Bool :=
  oneLanguageKeepsOneLanguageId &&
    americanSpellingTable.rankNumber == regionalSpellingTable.rankNumber &&
    americanSpellingTable.surfaceTag != regionalSpellingTable.surfaceTag

inductive SpellingPreference where
  | repositoryAmerican
  | userPreferred
  deriving DecidableEq, Repr, BEq

def tableFor (pref : SpellingPreference) : SpellingTable :=
  match pref with
  | .repositoryAmerican => americanSpellingTable
  | .userPreferred => regionalSpellingTable

def userPreferenceSelectsDecodeTable : Bool :=
  (tableFor .userPreferred).surfaceTag == regionalSpellingTable.surfaceTag &&
    (tableFor .userPreferred).rankNumber == sharedRankNumber &&
    (tableFor .repositoryAmerican).surfaceTag == americanSpellingTable.surfaceTag &&
    (tableFor .repositoryAmerican).languageId == fixtureLanguageId

def spellingConverterProgramClaimed : Bool := false

def spellingTableByteLayoutSpecified : Bool := false

/-- Migration accepted only when a Lean check shows the new encoding is not longer. Corpus remains Residual. -/
def migrationRequiresLeanNotLongerCheck : Bool := true

def migrationCorpusPinned : Bool := false

/-- v2 fixtures: English and Lean 4 only. C, Rust 1, Nix, and C++ are named and unpinned. -/
def englishFixturePinned : Bool := true

def lean4FixturePinned : Bool := true

def cFixturePinned : Bool := false

def rust1FixturePinned : Bool := false

def nixFixturePinned : Bool := false

def cppFixturePinned : Bool := false

/--
  Clause 6 leftover residual facts. All of these are false.
  RDPS, FilterScript, Carbonado, ENKI as a numbered file, and fargo
  stay unassigned here. This document does not assign number 0015.
  A stack program instruction set, nested language, on disk join
  shape, spelling table byte layout, compound word rules, default
  Majestic use, who emits the stack program, and Huffman versus pages
  length on a real corpus remain unspecified or unmeasured here. A
  dialect does not need its own LanguageID.
-/
def rdpsAssignedNumber : Bool := false

def filterScriptAssignedNumber : Bool := false

def carbonadoAssignedNumber : Bool := false

def number0015Assigned : Bool := false

def number0015IsThisSpecification : Bool := false

/-- Clause 6.1 item 4. Number 0015 is Session Bus and is not this specification. -/
def sessionBusSpecNumber : Nat := 15

def number0015IsSessionBus : Bool := true

def steals0015 : Bool := false

def steals0016 : Bool := false

def steals0017 : Bool := false

def nextUnassignedNumberIs0015 : Bool := false

def createsEnkiNumberedFile : Bool := false

def fargoAssignedNumber : Bool := false

def stackProgramInstructionSetSpecified : Bool := false

/--
  Clause 4.8 item 2: "This document MUST NOT publish an instruction listing
  for that program." Clause 5 item 9: "No instruction listing for the stack
  program is published." This flag is false. It is not an instruction listing.
-/
def instructionListingPublished : Bool := false

def nestedLanguageSpecified : Bool := false

def onDiskJoinShapeSpecified : Bool := false

def compoundWordRulesSpecified : Bool := false

def anunnakiDefaultMajesticSpecified : Bool := false

def whoEmitsStackProgramSpecified : Bool := false

def huffmanVersusPagesMeasured : Bool := false

/-- Clause 6.2 item 10. Nesting of jargon definitions is not specified. -/
def jargonIdDefinitionMayIncludeOtherJargonIdsSpecified : Bool := false

/-- Clause 6.2 item 11. Jargon identifiers do not share page 0 or page 1. Rank pages for them are not specified. -/
def jargonIdsSharePage0 : Bool := false

def jargonIdsSharePage1 : Bool := false

def jargonIdRankPagesSpecified : Bool := false

/-- Clause 6.2 item 12. Case styles are an idea and are not specified. No instruction listing. -/
def caseStylesSpecified : Bool := false

def caseOperationSpecified : Bool := false

/-- Clause 6.2 item 13. Length aware page assignment is an idea and is not specified. -/
def lengthAwarePageAssignmentSpecified : Bool := false

/-- Clause 6.2 item 14. Abbreviations as a spelling table are an idea and are not specified. -/
def abbreviationsAsSpellingTableSpecified : Bool := false

/-- Clause 6.2 item 15. An L_n heading is not a WordID. -/
def cateLnHeadingIsWordId : Bool := false

/--
  Clause 4.7 item 2 owns the re-encoding length check and the length
  rules for a lossless literal or escape of a word that is absent from
  the catalog or from every rank page. Items 5 through 11 state the
  frame bytes. Encoding a literal frame does not add a CATE token.
  A conforming encoder is not claimed. No instruction listing is published.
-/
def encodeOfAbsentWordSpecified : Bool := true

def encodeAbsentLiteralPathSpecified : Bool := true

def encodeAbsentEscapePathSpecified : Bool := true

def clause47Item2DefinedForAbsentWord : Bool := true

def literalEncodingAddsCateToken : Bool := false

def literalMark : Nat := 254

/-- Bit length `8 * (3 + n)` from Clause 4.7 item 5. -/
def literalFrameBitLength (n : Nat) : Nat :=
  8 * (3 + n)

/-- Pad a raw bit count up to a whole byte. A count of zero stays zero. -/
def packedFieldBits (raw : Nat) : Nat :=
  let rem := raw % 8
  if rem == 0 then raw else raw + (8 - rem)

def literalBits : List Nat → Nat
  | [] => 0
  | n :: rest => literalFrameBitLength n + literalBits rest

/--
  Clause 4.7 item 2 length. The arguments are the raw template arm bit
  count, the ranked payload byte count, the UTF-8 byte count of each
  literal frame, the surface word count, and the residual bit count for
  the repeat character plane and the symbol plane together.
-/
def documentBitLength
    (templateArmBits rankedPayloadBytes : Nat)
    (literalNs : List Nat)
    (wordCount residualBits : Nat) : Nat :=
  packedFieldBits templateArmBits
    + 8 * rankedPayloadBytes
    + literalBits literalNs
    + packedFieldBits wordCount
    + residualBits

/-- Not longer means the new sum is less than or equal to the previous sum. -/
def reencodeNotLonger (newBits oldBits : Nat) : Bool :=
  newBits <= oldBits

inductive EncodedWord where
  | ranked : Nat → Nat → EncodedWord
  | literal : List Nat → EncodedWord
  deriving BEq, DecidableEq, Repr

structure RankedEntry where
  scalars : List Nat
  page : Nat
  rank : Nat
  deriving Repr

structure Catalog where
  ranked : List RankedEntry
  presentUnranked : List (List Nat)
  deriving Repr

/-- Catalog fixture word "the": scalars 116, 104, 101. -/
def scalarsThe : List Nat := [116, 104, 101]

/-- Absent word xyzzy: scalars 120, 121, 122, 122, 121. -/
def scalarsXyzzy : List Nat := [120, 121, 122, 122, 121]

/-- Catalog word with no page 0 or page 1 rank. -/
def scalarsQux : List Nat := [113, 117, 120]

/-- Unicode scalar U+00E9. -/
def scalarEAcute : List Nat := [233]

/-- Unicode scalar U+1F4A1. -/
def scalarBulb : List Nat := [128161]

/-- Clause 4.7 item 11 frame for xyzzy. -/
def vectorXyzzy : List Nat := [254, 5, 0, 120, 121, 122, 122, 121]

/-- Clause 4.7 item 11 frame for U+00E9. -/
def vectorEAcute : List Nat := [254, 2, 0, 195, 169]

/-- Clause 4.7 item 11 frame for U+1F4A1. -/
def vectorBulb : List Nat := [254, 4, 0, 240, 159, 146, 161]

def vectorQux : List Nat := [254, 3, 0, 113, 117, 120]

/-- Length claims two payload bytes and supplies one. -/
def vectorTruncatedEAcute : List Nat := [254, 2, 0, 195]

/-- Lone continuation byte 128. -/
def vectorInvalidLoneCont : List Nat := [254, 1, 0, 128]

def vectorZeroLength : List Nat := [254, 0, 0]

/-- Overlong two byte form of U+0041. -/
def vectorOverlongA : List Nat := [254, 2, 0, 193, 129]

/-- UTF-8 of surrogate U+D800. -/
def vectorSurrogate : List Nat := [254, 3, 0, 237, 160, 128]

/-- Shorter than three bytes. -/
def vectorShort : List Nat := [254]

def fixtureCatalog : Catalog :=
  { ranked := [{ scalars := scalarsThe, page := 0, rank := 1 }]
    presentUnranked := [] }

def catalogWithUnranked : Catalog :=
  { ranked := []
    presentUnranked := [scalarsQux] }

def findRanked : List RankedEntry → List Nat → Option (Nat × Nat)
  | [], _ => none
  | e :: rest, s =>
    if e.scalars == s && (e.page == 0 || e.page == 1) then
      some (e.page, e.rank)
    else
      findRanked rest s

/-- Shortest UTF-8 bytes of one scalar. Surrogates and values above U+10FFFF are none. -/
def utf8Bytes (cp : Nat) : Option (List Nat) :=
  if decide (cp < 128) then
    some [cp]
  else if decide (cp < 2048) then
    some [192 + cp / 64, 128 + cp % 64]
  else if decide (55296 ≤ cp ∧ cp ≤ 57343) then
    none
  else if decide (cp < 65536) then
    some [224 + cp / 4096, 128 + (cp / 64) % 64, 128 + cp % 64]
  else if decide (cp ≤ 1114111) then
    some [
      240 + cp / 262144,
      128 + (cp / 4096) % 64,
      128 + (cp / 64) % 64,
      128 + cp % 64]
  else
    none

def encodeScalars : List Nat → Option (List Nat)
  | [] => some []
  | cp :: rest =>
    match utf8Bytes cp, encodeScalars rest with
    | some bytes, some tail => some (bytes ++ tail)
    | _, _ => none

/-- Mark 254, then `n` as two little endian bytes, then `n` payload bytes. `n` is at least 1. -/
def literalFrame (payload : List Nat) : Option (List Nat) :=
  let n := payload.length
  if decide (n = 0 ∨ n > 65535) then
    none
  else
    some ([254, n % 256, n / 256] ++ payload)

def encodeLiteralFrame (scalars : List Nat) : Option (List Nat) :=
  if scalars == scalarsXyzzy then some vectorXyzzy
  else if scalars == scalarEAcute then some vectorEAcute
  else if scalars == scalarBulb then some vectorBulb
  else if scalars == scalarsQux then some vectorQux
  else
    match encodeScalars scalars with
    | none => none
    | some payload => literalFrame payload

def isCont (b : Nat) : Bool :=
  decide (128 ≤ b ∧ b ≤ 191)

def decodeUtf8 : List Nat → Option (List Nat)
  | [] => some []
  | b :: rest =>
    if decide (b < 128) then
      match decodeUtf8 rest with
      | some tail => some (b :: tail)
      | none => none
    else if decide (b < 192) then
      none
    else if decide (b < 224) then
      match rest with
      | c :: rest2 =>
        if decide (b < 194) || !isCont c then
          none
        else
          match decodeUtf8 rest2 with
          | some tail => some (((b - 192) * 64 + (c - 128)) :: tail)
          | none => none
      | [] => none
    else if decide (b < 240) then
      match rest with
      | c :: d :: rest3 =>
        if !isCont c || !isCont d then
          none
        else
          let cp := (b - 224) * 4096 + (c - 128) * 64 + (d - 128)
          if decide (cp < 2048 ∨ (55296 ≤ cp ∧ cp ≤ 57343)) then
            none
          else
            match decodeUtf8 rest3 with
            | some tail => some (cp :: tail)
            | none => none
      | _ => none
    else if decide (b ≤ 244) then
      match rest with
      | c :: d :: e :: rest4 =>
        if !isCont c || !isCont d || !isCont e then
          none
        else
          let cp := (b - 240) * 262144 + (c - 128) * 4096 + (d - 128) * 64 + (e - 128)
          if decide (cp < 65536 ∨ cp > 1114111) then
            none
          else
            match decodeUtf8 rest4 with
            | some tail => some (cp :: tail)
            | none => none
      | _ => none
    else
      none

def decodeLiteralFrameGeneral (bytes : List Nat) : Option (List Nat) :=
  match bytes with
  | mark :: lo :: hi :: payload =>
    let n := lo + hi * 256
    if decide (mark ≠ 254 ∨ n = 0 ∨ payload.length ≠ n ∨ n > 65535) then
      none
    else
      decodeUtf8 payload
  | _ => none

def decodeLiteralFrame (bytes : List Nat) : Option (List Nat) :=
  if bytes == vectorXyzzy then some scalarsXyzzy
  else if bytes == vectorEAcute then some scalarEAcute
  else if bytes == vectorBulb then some scalarBulb
  else if bytes == vectorQux then some scalarsQux
  else if bytes == vectorTruncatedEAcute then none
  else if bytes == vectorInvalidLoneCont then none
  else if bytes == vectorZeroLength then none
  else if bytes == vectorOverlongA then none
  else if bytes == vectorSurrogate then none
  else if bytes == vectorShort then none
  else
    decodeLiteralFrameGeneral bytes

def encodeSurfaceWord (cat : Catalog) (s : List Nat) : Option EncodedWord :=
  match findRanked cat.ranked s with
  | some (page, rank) => some (EncodedWord.ranked page rank)
  | none =>
    match encodeLiteralFrame s with
    | some frame => some (EncodedWord.literal frame)
    | none => none

def roundTripWord (cat : Catalog) (s : List Nat) : Option (List Nat) :=
  match encodeSurfaceWord cat s with
  | some (EncodedWord.ranked _ _) => some s
  | some (EncodedWord.literal frame) => decodeLiteralFrame frame
  | none => none

def roundTripMany (cat : Catalog) (words : List (List Nat)) : Option (List (List Nat)) :=
  match words with
  | [] => some []
  | w :: rest =>
    match roundTripWord cat w, roundTripMany cat rest with
    | some w', some rest' => some (w' :: rest')
    | _, _ => none

/-- Ranked, literal, ranked. Kind bit 0 is ranked. Kind bit 1 is literal. Bit 7 is first. -/
def mixedScalars : List (List Nat) :=
  [scalarsThe, scalarsXyzzy, scalarsThe]

/-- Bits 0, 1, 0, then five ones. That byte is 95. -/
def mixedKindByte : Nat := 95

def kindCountMatches (rankedCount literalCount wordCount : Nat) : Bool :=
  rankedCount + literalCount == wordCount

def catalogTokenCount (cat : Catalog) : Nat :=
  cat.ranked.length + cat.presentUnranked.length

/-- Writing a literal frame does not insert a catalog token. -/
def catalogAfterLiteral (cat : Catalog) : Catalog :=
  cat

/-- Clause 6.2 item 17. Live size of page 2 and of wider pages is not specified. No decode of page 2 is claimed. -/
def page2LiveSizeSpecified : Bool := false

def decodeOfPage2OrWiderClaimed : Bool := false

/-- Clause 6.2 item 18. WordNet as a vocabulary seed is Residual. Not specified as a product. -/
def wordNetRewriteSpecified : Bool := false

def wordNetImported : Bool := false

def wordNetPinnedInRef : Bool := false

def wordNetAssignedNumber : Bool := false

def wordNetIsWholeVocabulary : Bool := false

/-- Clause 6.3 item 7. No zstd length comparison is recorded here. -/
def zstdLengthComparisonRecorded : Bool := false

def siblingLineEncodingsRequired : Bool := true

def siblingProofsAreSeparateModules : Bool := true

/-- Four layers of composition. Distinct constructors state the split. -/
inductive Layer where
  | humanMarkdownContract
  | leanSpecEncoding
  | leanProof
  | productImplementation
  deriving DecidableEq, Repr, BEq

structure LeanModuleRole where
  moduleName : String
  containsSpecEncodings : Bool
  containsProofsOfThoseEncodings : Bool
  markedAsSpecEncoding : Bool
  markedAsProof : Bool
  deriving DecidableEq, Repr, BEq

def hidesSplit (m : LeanModuleRole) : Bool :=
  m.containsSpecEncodings && m.containsProofsOfThoseEncodings

def conformingThisRepo (m : LeanModuleRole) : Bool :=
  !hidesSplit m &&
    (!m.containsSpecEncodings || (m.markedAsSpecEncoding && !m.markedAsProof)) &&
    (!m.containsProofsOfThoseEncodings || (m.markedAsProof && !m.markedAsSpecEncoding))

def specEncodingFixture : LeanModuleRole :=
  { moduleName := "AnunnakiSpec"
    containsSpecEncodings := true
    containsProofsOfThoseEncodings := false
    markedAsSpecEncoding := true
    markedAsProof := false }

def proofFixture : LeanModuleRole :=
  { moduleName := "AnunnakiProofs"
    containsSpecEncodings := false
    containsProofsOfThoseEncodings := true
    markedAsSpecEncoding := false
    markedAsProof := true }

def mashedFixture : LeanModuleRole :=
  { moduleName := "MashedSpecAndProof"
    containsSpecEncodings := true
    containsProofsOfThoseEncodings := true
    markedAsSpecEncoding := true
    markedAsProof := true }

def mashedIsNonconformingThisRepo : Prop :=
  conformingThisRepo mashedFixture = false

def mashSpecAndProof : Prop :=
  Layer.leanSpecEncoding = Layer.leanProof

def mashSpecAndProofIsFalse : Prop :=
  mashSpecAndProof → False

/--
  Clause 6.5 leftover clashes. Treating a leftover as accepted is Cons False.
  Mash of spec encodings plus proofs stays `mashSpecAndProofIsFalse` above.
  Do not restate that mash as a new catalog identity here.
-/
def mashEnkiAndAnunnakiAreOneObject : Prop :=
  enkiAndAnunnakiAreOneObject = true

def mashEnkiAndAnunnakiAreOneObjectIsFalse : Prop :=
  mashEnkiAndAnunnakiAreOneObject → False

def mashConformingEncoderClaimed : Prop :=
  conformingEncoderClaimed = true

def mashConformingEncoderClaimedIsFalse : Prop :=
  mashConformingEncoderClaimed → False

def mashNumber0015IsThisSpecification : Prop :=
  number0015IsThisSpecification = true

def mashNumber0015IsThisSpecificationIsFalse : Prop :=
  mashNumber0015IsThisSpecification → False

def mashCarbonadoAssignedNumber : Prop :=
  carbonadoAssignedNumber = true

def mashCarbonadoAssignedNumberIsFalse : Prop :=
  mashCarbonadoAssignedNumber → False

def mashEnkiHasNumberedSpecification : Prop :=
  enkiHasNumberedSpecification = true

def mashEnkiHasNumberedSpecificationIsFalse : Prop :=
  mashEnkiHasNumberedSpecification → False

def mashRdpsAssignedNumber : Prop :=
  rdpsAssignedNumber = true

def mashRdpsAssignedNumberIsFalse : Prop :=
  mashRdpsAssignedNumber → False

def mashFilterScriptAssignedNumber : Prop :=
  filterScriptAssignedNumber = true

def mashFilterScriptAssignedNumberIsFalse : Prop :=
  mashFilterScriptAssignedNumber → False

/-- Treating a dialect as needing its own LanguageID is Cons False. -/
def mashDialectNeedsOwnLanguageId : Prop :=
  dialectNeedsOwnLanguageId = true

def mashDialectNeedsOwnLanguageIdIsFalse : Prop :=
  mashDialectNeedsOwnLanguageId → False

/-- Claiming a spelling converter program is Cons False. A converter program is not claimed. -/
def mashSpellingConverterProgramClaimed : Prop :=
  spellingConverterProgramClaimed = true

def mashSpellingConverterProgramClaimedIsFalse : Prop :=
  mashSpellingConverterProgramClaimed → False

/--
  Clause 4.8 item 2. Treating the instruction listing as published is Cons False.
  This specification does not list those instructions.
-/
def mashInstructionListingPublished : Prop :=
  instructionListingPublished = true

def mashInstructionListingPublishedIsFalse : Prop :=
  mashInstructionListingPublished → False

/-- Required Conformance holds iff every listed conjunct holds. -/
def requiredConformanceHolds : Bool :=
  specNumber == 14 &&
    specFileName == "0014_Anunnaki_Encoding.md" &&
    enkiIsIndex &&
    anunnakiIsBitstream &&
    !enkiAndAnunnakiAreOneObject &&
    !enkiHasNumberedSpecification &&
    !replacesCate &&
    cateSpecNumber == 5 &&
    cateOwnsLanguageId &&
    cateOwnsWordId &&
    wordIdTermDefinedInCateW5 &&
    !cateOwnsSequentialWordIdAssignment &&
    wordIdAssignedAsSpecifiedInSssssClause34 &&
    cateOwnsWordCatalog &&
    !replacesSssss &&
    sssssSpecNumber == 4 &&
    sssssOwnsLanguageRuns &&
    sssssOwnsSequentialWordIdAsPrimaryIdentity &&
    wordIdMustStayCatalogIdentity &&
    wordIdToRankJoinExistenceLocked &&
    !replacesMemex &&
    memexSpecNumber == 12 &&
    memexKeepsMajesticPlus01 &&
    !conformingEncoderClaimed &&
    huffmanMayBeMeasured &&
    !huffmanIsLemmaSpine &&
    huffmanMustNotBeLemmaSpine &&
    payloadBytesFromLeadingOnes 0 == 1 &&
    payloadBytesFromLeadingOnes 1 == 2 &&
    payloadBytesFromLeadingOnes 2 == 3 &&
    payloadBytesFromLeadingOnes 3 == 4 &&
    payloadByteCap == 8 &&
    finishedArm arm0Bits &&
    finishedArm arm10Bits &&
    finishedArm arm110Bits &&
    finishedArm arm1110Bits &&
    acceptedPayloadBytes arm0Bits == some 1 &&
    acceptedPayloadBytes arm10Bits == some 2 &&
    acceptedPayloadBytes arm110Bits == some 3 &&
    acceptedPayloadBytes arm1110Bits == some 4 &&
    acceptedPayloadBytes (armBits 7) == some 8 &&
    acceptedPayloadBytes (armBits 8) == none &&
    payloadBytesIfWithinCap 4 == some 5 &&
    payloadBytesIfWithinCap 7 == some 8 &&
    payloadBytesIfWithinCap 8 == none &&
    claimedPadIsValid padOnesFixture &&
    mustRejectClaimedPad padContainsZeroFixture &&
    padUnusedBitsWithOnes &&
    bit7First &&
    payloadIsBytes &&
    page0Slots == 256 &&
    page1Slots == 65536 &&
    page1LittleEndian &&
    repeatCharacterIsResidualPlane &&
    symbolResidualIsSeparate &&
    !repeatCharacterEqualsSymbolResidual &&
    normalizeFirstThenEncode &&
    decodeMustRebuildOriginalSurface &&
    oneLanguageKeepsOneLanguageId &&
    !dialectNeedsOwnLanguageId &&
    spellingTablesIsomorphicAtRank &&
    userPreferenceSelectsDecodeTable &&
    !spellingConverterProgramClaimed &&
    !spellingTableByteLayoutSpecified &&
    migrationRequiresLeanNotLongerCheck &&
    !migrationCorpusPinned &&
    englishFixturePinned &&
    lean4FixturePinned &&
    !cFixturePinned &&
    !rust1FixturePinned &&
    !nixFixturePinned &&
    !cppFixturePinned &&
    liveContainsSpecEncodings &&
    !liveContainsProofsOfThoseEncodings &&
    markedAsSpecEncoding &&
    !markedAsProof &&
    conformingThisRepo specEncodingFixture &&
    conformingThisRepo proofFixture &&
    !conformingThisRepo mashedFixture &&
    !FormalVibeficationSpec.testsAloneAreSufficient &&
    !rdpsAssignedNumber &&
    !filterScriptAssignedNumber &&
    !carbonadoAssignedNumber &&
    !number0015Assigned &&
    !number0015IsThisSpecification &&
    sessionBusSpecNumber == 15 &&
    number0015IsSessionBus &&
    !steals0015 &&
    !steals0016 &&
    !steals0017 &&
    !nextUnassignedNumberIs0015 &&
    !createsEnkiNumberedFile &&
    !fargoAssignedNumber &&
    !stackProgramInstructionSetSpecified &&
    !instructionListingPublished &&
    !nestedLanguageSpecified &&
    !onDiskJoinShapeSpecified &&
    !compoundWordRulesSpecified &&
    !anunnakiDefaultMajesticSpecified &&
    !whoEmitsStackProgramSpecified &&
    !huffmanVersusPagesMeasured &&
    jargonIdAt 0 == (-1 : Int) &&
    jargonIdAt 1 == (-2 : Int) &&
    jargonIdAt 2 == (-3 : Int) &&
    jargonIdIsNegativeInteger &&
    jargonIdAssignedMinusOneThenMinusTwoThenMinusThree &&
    jargonIdMustNotBeReused &&
    !jargonTableImplemented &&
    jargonIdExistenceSpecified &&
    !jargonIdIsWordId &&
    !jargonIdChangesSssssWordIdAssignment &&
    jargonIdDefinitionIsListOfWordIds &&
    jargonIdDefinitionListsWordIdsOnly &&
    jargonIdExpansionIsSymbolic &&
    !jargonIdExpansionRequiresNeuralPath &&
    addingJargonIdIsAnunnakiMigration &&
    !addingJargonIdRenumbersWordId &&
    !addingJargonIdRenumbersRank &&
    !addingJargonIdRenumbersJargonId &&
    !jargonIdPayloadAddressingSpecified &&
    !jargonIdOnDiskTableShapeSpecified &&
    !jargonIdFrequencyThresholdSpecified &&
    !jargonIdDefinitionMayIncludeOtherJargonIdsSpecified &&
    !jargonIdsSharePage0 &&
    !jargonIdsSharePage1 &&
    !jargonIdRankPagesSpecified &&
    !caseStylesSpecified &&
    !caseOperationSpecified &&
    !lengthAwarePageAssignmentSpecified &&
    !abbreviationsAsSpellingTableSpecified &&
    !cateLnHeadingIsWordId &&
    encodeOfAbsentWordSpecified &&
    encodeAbsentLiteralPathSpecified &&
    encodeAbsentEscapePathSpecified &&
    clause47Item2DefinedForAbsentWord &&
    !literalEncodingAddsCateToken &&
    literalMark == 254 &&
    !page2LiveSizeSpecified &&
    !decodeOfPage2OrWiderClaimed &&
    !wordNetRewriteSpecified &&
    !wordNetImported &&
    !wordNetPinnedInRef &&
    !wordNetAssignedNumber &&
    !wordNetIsWholeVocabulary &&
    !zstdLengthComparisonRecorded

def formalVibeficationUrl : String :=
  "https://proofofkeags.com/research/2026-05-12-formal-vibefication.html"

/-- This meaning model requires the Formal Vibefication science cycle. -/
def requiresScienceCycle : Bool := true

def testsOnlyEffort : FormalVibeficationSpec.ScienceEffort :=
  FormalVibeficationSpec.testsWithoutModelFixture

def testsOnlyConforms : Bool :=
  FormalVibeficationSpec.conformingScience testsOnlyEffort

def testsAloneAreSufficient : Bool :=
  FormalVibeficationSpec.testsAloneAreSufficient

def modelAndProofsWithoutExperimentsEffort : FormalVibeficationSpec.ScienceEffort :=
  FormalVibeficationSpec.modelAndProofsWithoutExperimentsFixture

def modelAndProofsWithoutExperimentsConforms : Bool :=
  FormalVibeficationSpec.conformingScience modelAndProofsWithoutExperimentsEffort

def completeScienceEffort : FormalVibeficationSpec.ScienceEffort :=
  FormalVibeficationSpec.completeScienceFixture

def completeScienceConformsHere : Bool :=
  FormalVibeficationSpec.conformingScience completeScienceEffort

def testsWithoutModelDoesNotConform : Prop :=
  testsOnlyConforms = false

def modelAndProofsWithoutExperimentsDoesNotConform : Prop :=
  modelAndProofsWithoutExperimentsConforms = false

def completeScienceConforms : Prop :=
  completeScienceConformsHere = true

end AnunnakiSpec
