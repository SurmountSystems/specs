/-
  SPEC ENCODINGS for numbered specification 0022 Draconian
  Spatial Encoding.

  This module states what must be true. It is not a proof module.
  Proofs of these propositions live in Proofs_0022.lean.
  Numbered markdown at the repository root is the contract humans read.
  That markdown is not a substitute for these encodings.
  Lean proofs are not the specification.

  Lessons (not a copy of the papers):
  Formal Vibefication:
    https://proofofkeags.com/research/2026-05-12-formal-vibefication.html
  Taking Don't Trust. Verify. Seriously:
    https://proofofkeags.com/research/2026-07-20-taking-dont-trust-verify-seriously.html

  A conforming encoder is not claimed. Clauses 4.1 through 4.4 encode
  binary bisection in one, two, three, and four dimensions. Clause 4.5
  cites 0021_Slix.md. Clause 4.6 cites 0018_Surmount_App.md and
  0011_Surmount_Systems_Tech_Tree.md. This module names no builder
  host and no laptop. There is no DraconianSpatialProofs.lean.

  Comments in this module use the CATE leftover unstack floor. They do
  not claim every comment is a complete American English thought.
-/

namespace DraconianSpatialSpec

/-- This module is a spec encoding, not a proof. -/
def liveContainsSpecEncodings : Bool := true

def liveContainsProofsOfThoseEncodings : Bool := false

def markedAsSpecEncoding : Bool := true

def markedAsProof : Bool := false

/-- Identity of numbered specification 0022. Same shape as slixSpecNumber. -/
def draconianSpatialSpecNumber : Nat := 22

def specNumber : Nat := 22

def specFileName : String := "0022_Draconian_Spatial_Encoding.md"

def productName : String := "Draconian Spatial Encoding"

def specVersion : String := "0.1.0"

def specVersionDate : String := "20261228"

def specEncodingModuleName : String := "DraconianSpatialSpec"

def proofModuleName : String := "Proofs_0022"

def siblingEncodingFileName : String := "0022_Draconian_Spatial_Encoding.lean"

def testsModuleName : String := "DraconianSpatialTests"

def testsExecutableName : String := "draconian_spatial_tests"

def humanMarkdownIsTheHumanContract : Bool := true

def humanMarkdownSubstitutesForLeanSpecEncoding : Bool := false

def leanProofIsTheSpec : Bool := false

/-- Clause 1. A conforming encoder is not claimed. -/
def conformingEncoderClaimed : Bool := false

def repositoryShipsEncoder : Bool := false

def productsClaimedReadyForUse : Bool := false

def productsClaimedNeverStarted : Bool := false

def earlierShippedVersionClaimed : Bool := false

/-- Clause 1. This document names no builder host and no laptop. -/
def namesBuilderHost : Bool := false

def namesLaptop : Bool := false

def hostAgnostic : Prop :=
  namesBuilderHost = false ∧ namesLaptop = false

/-- Clause 1. This document does not claim those other conforming products. -/
def conformingSlixClaimed : Bool := false

def conformingSurmountAppClaimed : Bool := false

def assigns0022ToFargo : Bool := false

def assigns0022ToCarbonado : Bool := false

def carbonadoAssigned : Bool := false

def cateSpecNumber : Nat := 5

def cateIsThisSpecification : Bool := false

def stealsNumbers0005Through0021 : Bool := false

def emptyChildMayBeOmitted : Bool := true

def binaryBisection : Bool := true

def sparseVoxelOctreeNamedPriorArt : Bool := true

def sparseVoxelOctreeIsClause12Pin : Bool := false

/-- Clause 4.1. Intervals in one dimension. Two children. One bit per level. -/
def dimensionCount41 : Nat := 1

def childCount41 : Nat := 2

def bitsPerLevel41 : Nat := 1

def clause41IntervalsInOneDimension : Prop :=
  dimensionCount41 = 1 ∧
    childCount41 = 2 ∧
    bitsPerLevel41 = 1 ∧
    binaryBisection = true ∧
    emptyChildMayBeOmitted = true ∧
    conformingEncoderClaimed = false

def clause41Holds : Bool :=
  dimensionCount41 == 1 &&
    childCount41 == 2 &&
    bitsPerLevel41 == 1 &&
    binaryBisection &&
    emptyChildMayBeOmitted &&
    !conformingEncoderClaimed

/-- Clause 4.2. Nested squares in two dimensions. Four children. Two bits per level. -/
def dimensionCount42 : Nat := 2

def childCount42 : Nat := 4

def bitsPerLevel42 : Nat := 2

def nestedSquaresFillPlaneUseClause42 : Bool := true

def clause42NestedSquaresInTwoDimensions : Prop :=
  dimensionCount42 = 2 ∧
    childCount42 = 4 ∧
    bitsPerLevel42 = 2 ∧
    nestedSquaresFillPlaneUseClause42 = true ∧
    binaryBisection = true ∧
    emptyChildMayBeOmitted = true ∧
    conformingEncoderClaimed = false

def clause42Holds : Bool :=
  dimensionCount42 == 2 &&
    childCount42 == 4 &&
    bitsPerLevel42 == 2 &&
    nestedSquaresFillPlaneUseClause42 &&
    binaryBisection &&
    emptyChildMayBeOmitted &&
    !conformingEncoderClaimed

/-- Clause 4.3. Volumes in three dimensions. Eight children. Three bits per level. -/
def dimensionCount43 : Nat := 3

def childCount43 : Nat := 8

def bitsPerLevel43 : Nat := 3

def clause43OctreeVolumesInThreeDimensions : Prop :=
  dimensionCount43 = 3 ∧
    childCount43 = 8 ∧
    bitsPerLevel43 = 3 ∧
    binaryBisection = true ∧
    emptyChildMayBeOmitted = true ∧
    sparseVoxelOctreeNamedPriorArt = true ∧
    sparseVoxelOctreeIsClause12Pin = false ∧
    conformingEncoderClaimed = false

def clause43Holds : Bool :=
  dimensionCount43 == 3 &&
    childCount43 == 8 &&
    bitsPerLevel43 == 3 &&
    binaryBisection &&
    emptyChildMayBeOmitted &&
    sparseVoxelOctreeNamedPriorArt &&
    !sparseVoxelOctreeIsClause12Pin &&
    !conformingEncoderClaimed

/--
  Clause 4.4. Spacetime and hierarchies that keep versions in four
  dimensions. Sixteen children. Four bits per level. Axis 3 is time
  or version.
-/
def dimensionCount44 : Nat := 4

def childCount44 : Nat := 16

def bitsPerLevel44 : Nat := 4

def axis3IsTimeOrVersion : Bool := true

def versionsUseAxis3RatherThanOverwrite : Bool := true

def clause44SpacetimeAndVersionedHierarchies : Prop :=
  dimensionCount44 = 4 ∧
    childCount44 = 16 ∧
    bitsPerLevel44 = 4 ∧
    axis3IsTimeOrVersion = true ∧
    versionsUseAxis3RatherThanOverwrite = true ∧
    binaryBisection = true ∧
    emptyChildMayBeOmitted = true ∧
    conformingEncoderClaimed = false

def clause44Holds : Bool :=
  dimensionCount44 == 4 &&
    childCount44 == 16 &&
    bitsPerLevel44 == 4 &&
    axis3IsTimeOrVersion &&
    versionsUseAxis3RatherThanOverwrite &&
    binaryBisection &&
    emptyChildMayBeOmitted &&
    !conformingEncoderClaimed

/-- Clause 4.5. Cite 0021_Slix.md for store and derivation layouts. -/
def slixSpecNumber : Nat := 21

def slixSpecFileName : String := "0021_Slix.md"

def clause45CitesSlix : Bool := true

def restates0021Must : Bool := false

def storeLayoutUsesThisEncoding : Bool := true

def derivationLayoutUsesThisEncoding : Bool := true

def clause45SlixStoreAndDerivationLayouts : Prop :=
  slixSpecNumber = 21 ∧
    slixSpecFileName = "0021_Slix.md" ∧
    clause45CitesSlix = true ∧
    storeLayoutUsesThisEncoding = true ∧
    derivationLayoutUsesThisEncoding = true ∧
    restates0021Must = false ∧
    conformingSlixClaimed = false

def clause45Holds : Bool :=
  slixSpecNumber == 21 &&
    slixSpecFileName == "0021_Slix.md" &&
    clause45CitesSlix &&
    storeLayoutUsesThisEncoding &&
    derivationLayoutUsesThisEncoding &&
    !restates0021Must &&
    !conformingSlixClaimed

/--
  Clause 4.6. Cite 0018_Surmount_App.md and
  0011_Surmount_Systems_Tech_Tree.md. Nested square graphs and tiled
  PTY splits use Clause 4.2. Spatial Tech DAG views use this encoding
  and do not replace sstt magic.
-/
def surmountAppSpecNumber : Nat := 18

def surmountAppSpecFileName : String := "0018_Surmount_App.md"

def techTreeSpecNumber : Nat := 11

def techTreeSpecFileName : String := "0011_Surmount_Systems_Tech_Tree.md"

def clause46Cites0018 : Bool := true

def clause46Cites0011 : Bool := true

def nestedSquareGraphsUseClause42 : Bool := true

def tiledPtySplitsUseClause42 : Bool := true

def spatialTechDagViewsUseThisEncoding : Bool := true

def restates0018GpuiMust : Bool := false

def replacesSsttMagic : Bool := false

def ssttMagic : String := "SSTECHTREE01"

def clause46NestedSquareGraphsTiledPtyAndTechDag : Prop :=
  surmountAppSpecNumber = 18 ∧
    surmountAppSpecFileName = "0018_Surmount_App.md" ∧
    techTreeSpecNumber = 11 ∧
    techTreeSpecFileName = "0011_Surmount_Systems_Tech_Tree.md" ∧
    clause46Cites0018 = true ∧
    clause46Cites0011 = true ∧
    nestedSquareGraphsUseClause42 = true ∧
    tiledPtySplitsUseClause42 = true ∧
    spatialTechDagViewsUseThisEncoding = true ∧
    restates0018GpuiMust = false ∧
    replacesSsttMagic = false ∧
    ssttMagic = "SSTECHTREE01" ∧
    conformingSurmountAppClaimed = false ∧
    conformingEncoderClaimed = false

def clause46Holds : Bool :=
  surmountAppSpecNumber == 18 &&
    surmountAppSpecFileName == "0018_Surmount_App.md" &&
    techTreeSpecNumber == 11 &&
    techTreeSpecFileName == "0011_Surmount_Systems_Tech_Tree.md" &&
    clause46Cites0018 &&
    clause46Cites0011 &&
    nestedSquareGraphsUseClause42 &&
    tiledPtySplitsUseClause42 &&
    spatialTechDagViewsUseThisEncoding &&
    !restates0018GpuiMust &&
    !replacesSsttMagic &&
    ssttMagic == "SSTECHTREE01" &&
    !conformingSurmountAppClaimed &&
    !conformingEncoderClaimed

/-- Unlicense via specification 0009. Mash of encodings and proofs does not conform. -/
def appLicense : String := "Unlicense"

def pdossSpecNumber : Nat := 9

def pdossSpecFileName : String := "0009_PDOSS.md"

def unlicenseViaSpec0009 : Bool := true

def duplicatesUnlicenseText : Bool := false

def mashEncodingsAndProofsConforms : Bool := false

/-- Distinct module roles. Mash of encodings and proofs is False. -/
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
  { moduleName := "DraconianSpatialSpec"
    containsSpecEncodings := true
    containsProofsOfThoseEncodings := false
    markedAsSpecEncoding := true
    markedAsProof := false }

def proofFixture : LeanModuleRole :=
  { moduleName := "Proofs_0022"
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

inductive ArtifactKind where
  | humanMarkdownContract
  | leanSpecEncoding
  | leanProof
  | productImplementation
  deriving DecidableEq, Repr, BEq

def markdownIsNotTheProduct : Bool :=
  !(ArtifactKind.humanMarkdownContract == ArtifactKind.productImplementation)

def mashSpecAndProof : Prop :=
  ArtifactKind.leanSpecEncoding = ArtifactKind.leanProof

def mashSpecAndProofIsFalse : Prop :=
  mashSpecAndProof → False

def mashConformingEncoderClaimed : Prop :=
  conformingEncoderClaimed = true

def mashConformingEncoderClaimedIsFalse : Prop :=
  mashConformingEncoderClaimed → False

def mashProductsNeverStarted : Prop :=
  productsClaimedNeverStarted = true

def mashProductsNeverStartedIsFalse : Prop :=
  mashProductsNeverStarted → False

def thisRepoSeparates : Prop :=
  ArtifactKind.leanSpecEncoding ≠ ArtifactKind.leanProof ∧
    ArtifactKind.humanMarkdownContract ≠ ArtifactKind.leanSpecEncoding ∧
    ArtifactKind.humanMarkdownContract ≠ ArtifactKind.leanProof ∧
    liveContainsSpecEncodings = true ∧
    liveContainsProofsOfThoseEncodings = false ∧
    markedAsSpecEncoding = true ∧
    markedAsProof = false ∧
    mashEncodingsAndProofsConforms = false

def specIdentity : Prop :=
  draconianSpatialSpecNumber = 22 ∧
    specNumber = 22 ∧
    specFileName = "0022_Draconian_Spatial_Encoding.md" ∧
    productName = "Draconian Spatial Encoding" ∧
    specVersion = "0.1.0" ∧
    specVersionDate = "20261228"

/--
  Clause 5. Required conformance holds if and only if the six locked
  Clause 4 encodings plus identity, the encoding and proof split, the
  unclaimed conforming encoder, and the host lock all hold.
-/
def requiredConformance : Prop :=
  clause41IntervalsInOneDimension ∧
    clause42NestedSquaresInTwoDimensions ∧
    clause43OctreeVolumesInThreeDimensions ∧
    clause44SpacetimeAndVersionedHierarchies ∧
    clause45SlixStoreAndDerivationLayouts ∧
    clause46NestedSquareGraphsTiledPtyAndTechDag ∧
    specIdentity ∧
    thisRepoSeparates ∧
    conformingEncoderClaimed = false ∧
    namesBuilderHost = false ∧
    hostAgnostic

def requiredConformanceHolds : Bool :=
  clause41Holds &&
    clause42Holds &&
    clause43Holds &&
    clause44Holds &&
    clause45Holds &&
    clause46Holds &&
    draconianSpatialSpecNumber == 22 &&
    specNumber == 22 &&
    specFileName == "0022_Draconian_Spatial_Encoding.md" &&
    !conformingEncoderClaimed &&
    !namesBuilderHost &&
    !namesLaptop &&
    clause45CitesSlix &&
    slixSpecFileName == "0021_Slix.md" &&
    clause46Cites0018 &&
    surmountAppSpecFileName == "0018_Surmount_App.md" &&
    clause46Cites0011 &&
    techTreeSpecFileName == "0011_Surmount_Systems_Tech_Tree.md" &&
    unlicenseViaSpec0009 &&
    !mashEncodingsAndProofsConforms &&
    !hidesSplit specEncodingFixture &&
    hidesSplit mashedFixture &&
    conformingThisRepo mashedFixture == false &&
    markdownIsNotTheProduct &&
    !productsClaimedNeverStarted

end DraconianSpatialSpec
