# Draconian Spatial Encoding

> v0.1.0 - 20261228
>
> The contract for binary encoding of hierarchical spatial views by bisection in one, two, three, and four dimensions

## 1. Scope

This document specifies Draconian Spatial Encoding. The encoding records relationships among hierarchical spatial views by binary bisection across one, two, three, and four dimensions. It is inspired by sparse occupancy trees of `voxel` cells (`octree`). That prior art is named only as inspiration. This document does not add a Clause 12 pin for it. A conforming encoder is not claimed.

This specification is number 0022. The file name is `0022_Draconian_Spatial_Encoding.md`.

Versioning of this document SHALL follow [0000_spec.md](0000_spec.md) and Semantic Versioning 2.0.0 (SemVer). The local path for SemVer is `ref/semver`. First publication of this specification is version 0.1.0 dated 20261228. No earlier shipped version of this specification is claimed.

A conforming encoder is not claimed. This repository does not claim that it ships a conforming encoder.

This document SHALL NOT name a builder host or a laptop.

This document does not claim a conforming Slix (specification 0021, [0021_Slix.md](0021_Slix.md)). This document does not claim a conforming Surmount App (specification 0018, [0018_Surmount_App.md](0018_Surmount_App.md)). This document does not claim a Surmount product writer of `.sstt` files.

The Carbonado Network Protocol has no assigned number. This document does not assign number 0022 to fargo or to Carbonado, and this document does not create a file for either.

Concise American Technical English is specified in [0005_CATE.md](0005_CATE.md). CATE is specification 0005. CATE is not this specification.

### 1.1 Status of this document

1. This document is normative for intervals in one dimension in Clause 4.1, for nested squares in two dimensions in Clause 4.2, for `octree` volumes in three dimensions in Clause 4.3, for spacetime and hierarchies that keep versions in four dimensions in Clause 4.4, for spatial placement of store objects and derivation graphs in Clause 4.5, and for nested square graphs, tiled `PTY` splits, and spatial Tech `DAG` views in Clause 4.6.
2. Versioning of this document SHALL follow [0000_spec.md](0000_spec.md) (the Surmount spec spec) and Semantic Versioning 2.0.0 (SemVer). Local path for SemVer: `ref/semver`.
3. This specification is number 0022. The file name is `0022_Draconian_Spatial_Encoding.md`. The version line is 0.1.0 dated 20261228. No earlier shipped version of this specification is claimed.
4. Concise American Technical English (CATE) is specified in [0005_CATE.md](0005_CATE.md). CATE is specification 0005. CATE is not this specification.
5. Formal Vibefication is specified in [0008_Formal_Vibefication.md](0008_Formal_Vibefication.md). That document is specification 0008. That document is not this specification.
6. Public Domain Open Source Software is specified in [0009_PDOSS.md](0009_PDOSS.md). That document is specification 0009. That document is not this specification. Unlicense remains the license.
7. This document does not steal specification numbers [0005](0005_CATE.md) through [0021](0021_Slix.md). Number 0022 is this specification.
8. This document SHALL NOT name a builder host or a laptop.

### 1.2 Spec and proof (informative)

This subsection is informative. It records how this specification relates to proofs checked by machine. It is not a form rule under [0000_spec.md](0000_spec.md).

The numbered markdown is the contract humans read. The specification is also encoded in Lean as declarations of what must be true. Proofs live in a separate module. Lean proofs are not the specification. Formal Vibefication, as specified in [0008_Formal_Vibefication.md](0008_Formal_Vibefication.md) and as stated by Keagan McLelland (Proof of Keags), asks for that split. `lean/DraconianSpatialSpec.lean`, the sibling `0022_Draconian_Spatial_Encoding.lean`, `lean/Proofs_0022.lean`, and `lean/DraconianSpatialTests.lean` are not this specification. There is no `DraconianSpatialProofs.lean`.

Canonical pages:

1. Formal Vibefication (2026-05-12) - https://proofofkeags.com/research/2026-05-12-formal-vibefication.html
2. Taking "Don't Trust. Verify." Seriously (2026-07-20) - https://proofofkeags.com/research/2026-07-20-taking-dont-trust-verify-seriously.html

1. The numbered markdown is the contract humans read.
2. `lean/DraconianSpatialSpec.lean` encodes this specification as declarations of what must be true.
3. Proofs live in a separate module.
4. The sibling line encoding is `0022_Draconian_Spatial_Encoding.lean`.
5. `lean/Proofs_0022.lean` is the separate module named for proofs of that sibling line encoding.
6. `lean/DraconianSpatialTests.lean` is the tests executable root named `draconian_spatial_tests`.
7. Lean proofs are not the specification.
8. Those companion files are not this specification.
9. There is no `DraconianSpatialProofs.lean`.

### 1.3 Documents this specification does not replace

1. Form rules remain [0000_spec.md](0000_spec.md). That document points at [0005_CATE.md](0005_CATE.md) for CATE. Clause 11.4 of that document requires markdown path links in this repository to resolve.
2. Concise American Technical English remains [0005_CATE.md](0005_CATE.md).
3. Formal Vibefication remains [0008_Formal_Vibefication.md](0008_Formal_Vibefication.md).
4. Public Domain Open Source Software remains [0009_PDOSS.md](0009_PDOSS.md). Unlicense remains the license.
5. Surmount Systems Tech Tree remains [0011_Surmount_Systems_Tech_Tree.md](0011_Surmount_Systems_Tech_Tree.md). That document remains the owner of `.sstt` magic `SSTECHTREE01`. This document does not define a second magic or a second edge layout.
6. Surmount App remains [0018_Surmount_App.md](0018_Surmount_App.md). This document does not restate that desktop shell contract.
7. Slix remains [0021_Slix.md](0021_Slix.md). This document cites that file for object identity only. This document owns spatial placement, alignment, address mapping, and invalid spatial input. This document does not invent MUST sentences owned by that specification.

## 2. Normative references

The following documents are indispensable for the application of this specification. For undated references, the latest edition applies.

1. RFC 2119, Key words for use in RFCs to Indicate Requirement Levels, March 1997. Local path: `ref/rfc2119`.
2. Semantic Versioning 2.0.0 (SemVer). Local path: `ref/semver`.
3. Surmount specification [0000_spec.md](0000_spec.md).
4. Surmount specification [0005_CATE.md](0005_CATE.md).
5. Surmount specification [0008_Formal_Vibefication.md](0008_Formal_Vibefication.md).
6. Surmount specification [0009_PDOSS.md](0009_PDOSS.md).
7. Surmount specification [0011_Surmount_Systems_Tech_Tree.md](0011_Surmount_Systems_Tech_Tree.md).
8. Surmount specification [0018_Surmount_App.md](0018_Surmount_App.md).
9. Surmount specification [0021_Slix.md](0021_Slix.md).

## 3. Definitions

1. Draconian Spatial Encoding means the encoding specified by this document.
2. A region in n dimensions, with n in the set `{1, 2, 3, 4}`, means an axis aligned box in those dimensions.
3. Binary bisection means splitting every axis of a region at the midpoint of that axis, producing two to the power n children.
4. An address means a bit string of length n times depth. The root address is empty. Bit i of each n bit group names the low half (0) or the high half (1) of axis i.
5. Occupancy means whether a child holds content. Empty children MAY be omitted.
6. A nested square graph means a conversation or layout graph whose cells are nested squares that fill a plane, as [0018_Surmount_App.md](0018_Surmount_App.md) names that view.
7. A tiled `PTY` split means a tiling of native `PTY` terminals as [0018_Surmount_App.md](0018_Surmount_App.md) names those splits.
8. A spatial Tech `DAG` view means a spatial presentation of a Tech Tree directed acyclic graph as [0011_Surmount_Systems_Tech_Tree.md](0011_Surmount_Systems_Tech_Tree.md) MAY present.
9. The key words MUST, MUST NOT, REQUIRED, SHALL, SHALL NOT, SHOULD, SHOULD NOT, RECOMMENDED, MAY, and OPTIONAL in this document are to be interpreted as described in RFC 2119.

## 4. Core requirements

The keywords MUST, MUST NOT, REQUIRED, SHALL, SHALL NOT, SHOULD, SHOULD NOT, RECOMMENDED, MAY, and OPTIONAL in this document are to be interpreted as described in RFC 2119.

A region in n dimensions, with n in `{1, 2, 3, 4}`, SHALL be an axis aligned box. Binary bisection SHALL split every axis at the midpoint of that axis, producing two to the power n children. The child index SHALL be an n bit word: bit i names the low half (0) or the high half (1) of axis i. Depth d addresses SHALL be n times d bits, with the root address empty. The parent of a nonempty address SHALL be that address without its last n bits. Empty children MAY be omitted. A decoder SHALL treat an omitted child as empty occupancy, not as an error. Authors MUST NOT claim a conforming encoder. Byte packing of addresses outside Clause 4.5 is residual.

### 4.1 Intervals in one dimension

A view in one dimension SHALL be an interval. Binary bisection SHALL split that interval at its midpoint into two children. The child index SHALL be one bit: 0 for the low half, 1 for the high half. Empty children MAY be omitted.

1. The dimension count for this clause SHALL be 1.
2. The child count for this clause SHALL be 2.
3. The bits per level for this clause SHALL be 1.
4. Empty children MAY be omitted.
5. Authors MUST NOT claim a conforming encoder.

### 4.2 Nested squares in two dimensions

A view in two dimensions SHALL be a rectangle. Binary bisection SHALL split both axes at their midpoints into four children. The child index SHALL be two bits. Nested squares that fill a plane SHALL use this clause. Empty children MAY be omitted.

1. The dimension count for this clause SHALL be 2.
2. The child count for this clause SHALL be 4.
3. The bits per level for this clause SHALL be 2.
4. Nested squares that fill a plane SHALL use this clause.
5. Empty children MAY be omitted.
6. Authors MUST NOT claim a conforming encoder.

### 4.3 Volumes in three dimensions

A view in three dimensions SHALL be a rectangular volume. Binary bisection SHALL split three axes at their midpoints into eight children. The child index SHALL be three bits. This clause is inspired by sparse occupancy trees of `voxel` cells (`octree`). Empty children MAY be omitted.

1. The dimension count for this clause SHALL be 3.
2. The child count for this clause SHALL be 8.
3. The bits per level for this clause SHALL be 3.
4. Empty children MAY be omitted.
5. Authors MUST NOT claim a conforming encoder.
6. This document SHALL NOT add a Clause 12 pin for sparse `voxel` `octree` prior art.

### 4.4 Spacetime and versioned hierarchies in four dimensions

A view in four dimensions SHALL add a time or version axis to a volume. Binary bisection SHALL split four axes at their midpoints into sixteen children. The child index SHALL be four bits. Hierarchies that keep versions SHALL use that fourth axis rather than overwrite a prior version in place. Empty children MAY be omitted.

1. The dimension count for this clause SHALL be 4.
2. The child count for this clause SHALL be 16.
3. The bits per level for this clause SHALL be 4.
4. Axis 3 SHALL be the time or version axis.
5. Hierarchies that keep versions SHALL use axis 3 rather than overwrite a prior version in place.
6. Empty children MAY be omitted.
7. Authors MUST NOT claim a conforming encoder.

### 4.5 Spatial placement of store objects and derivation graphs

This clause owns spatial placement. Store objects and derivation graphs SHALL occupy regions whose addresses follow Clauses 4.1 through 4.4. Authors SHALL cite [0021_Slix.md](0021_Slix.md) for object identity only. Object identity is an opaque sequence of bytes. This document does not state how those bytes are produced. Authors SHALL NOT invent a MUST for a hash algorithm, for Bao, for Carbonado integration, or for derivation record fields. Those requirements remain [0021_Slix.md](0021_Slix.md). A conforming Slix is not claimed. A conforming encoder is not claimed. The Carbonado Network Protocol has no assigned number.

1. Store objects SHALL occupy regions whose addresses follow Clauses 4.1 through 4.4.
2. Derivation graphs SHALL occupy regions whose addresses follow Clauses 4.1 through 4.4.
3. Authors SHALL cite [0021_Slix.md](0021_Slix.md) for object identity only.
4. Authors SHALL NOT invent a MUST for a hash algorithm, for Bao, for Carbonado integration, or for derivation record fields.
5. A placement SHALL name a dimension count n in `{1, 2, 3, 4}` and a depth d. The address bit length SHALL be n times d. Depth 0 SHALL be the empty address.
6. Address bits SHALL be read from the identity bytes most significant bit first. The spatial address SHALL be the leading n times d bits of that sequence. When d is 0, the address is empty and no identity bits are consumed.
7. Address bytes SHALL pack those bits most significant bit first. The stored byte count SHALL be `(n * d + 7) / 8` using integer division. Bits past the address length in the last byte SHALL be 0. That packing is the alignment of a placement address. A placement whose stored bytes differ from that packing is not aligned.
8. When n is 4, axis 3 of each n bit group SHALL be the spatial version axis required by Clause 4.4. This document does not define a store object version field. That field remains [0021_Slix.md](0021_Slix.md).
9. Invalid spatial input SHALL be rejected.
10. A dimension count outside `{1, 2, 3, 4}` is invalid spatial input.
11. An address bit length that is not a multiple of n, when n is in `{1, 2, 3, 4}`, is invalid spatial input.
12. An identity byte sequence shorter than n times d bits, when d is greater than 0, is invalid spatial input.
13. Stored address bytes whose bits past the address length are not 0 are invalid spatial input.
14. A depth of 0 together with a nonempty address is invalid spatial input.
15. A claimed parent bit string that is not the address without its last n bits is invalid spatial input.
16. The following round trip vectors are normative. Identity bytes are inputs. They are not a hash.
17. Dimension 1, depth 8, identity byte `A5` hexadecimal, address byte `A5` hexadecimal.
18. Dimension 2, depth 4, identity byte `A5` hexadecimal, address byte `A5` hexadecimal.
19. Dimension 3, depth 2, identity byte `A5` hexadecimal, address byte `A4` hexadecimal. The leading six bits are `101001`. The last two bits of the stored byte are 0.
20. Dimension 4, depth 2, identity byte `3C` hexadecimal, address byte `3C` hexadecimal. In the first four bit group, axis 3 is 1. In the second four bit group, axis 3 is 0.
21. Dimension 1, depth 0, identity byte `FF` hexadecimal, address empty.
22. The following malformed spatial inputs are normative rejects.
23. Dimension 0 is a malformed spatial input.
24. Dimension 5 is a malformed spatial input.
25. Dimension 2 with address bit length 3 is a malformed spatial input.
26. An empty identity at dimension 1 and depth 8 is a malformed spatial input.
27. Stored address byte `A5` hexadecimal at dimension 3 and depth 2 is a malformed spatial input because the padding bits are not 0.
28. A depth of 0 with stored address byte `00` hexadecimal is a malformed spatial input.
29. Address bits `1010` at dimension 1 with claimed parent bits `111` are a malformed spatial input.
30. This document does not claim a conforming Slix.
31. Authors MUST NOT claim a conforming encoder.
32. Mapping an address does not define object identity. There is no cycle between this clause and [0021_Slix.md](0021_Slix.md).

### 4.6 Nested square graphs, tiled PTY splits, and spatial Tech DAG views

Nested square graphs, tiled `PTY` splits, and spatial Tech `DAG` views SHALL use this encoding. Nested square graphs and tiled `PTY` splits SHALL use Clause 4.2. Spatial Tech `DAG` views SHALL use this encoding and SHALL NOT replace `.sstt` magic `SSTECHTREE01`. Authors SHALL cite [0018_Surmount_App.md](0018_Surmount_App.md) and [0011_Surmount_Systems_Tech_Tree.md](0011_Surmount_Systems_Tech_Tree.md). Authors SHALL NOT restate a `GPUI` MUST from [0018_Surmount_App.md](0018_Surmount_App.md). Authors SHALL NOT restate `.sstt` magic ownership from [0011_Surmount_Systems_Tech_Tree.md](0011_Surmount_Systems_Tech_Tree.md). A conforming Surmount App is not claimed. A conforming encoder is not claimed.

1. Nested square graphs SHALL use Clause 4.2.
2. Tiled `PTY` splits SHALL use Clause 4.2.
3. Spatial Tech `DAG` views SHALL use this encoding.
4. Authors SHALL cite [0018_Surmount_App.md](0018_Surmount_App.md).
5. Authors SHALL cite [0011_Surmount_Systems_Tech_Tree.md](0011_Surmount_Systems_Tech_Tree.md).
6. This document SHALL NOT replace `.sstt` magic `SSTECHTREE01`.
7. Authors SHALL NOT restate a `GPUI` MUST from [0018_Surmount_App.md](0018_Surmount_App.md).
8. Authors SHALL NOT restate `.sstt` magic ownership from [0011_Surmount_Systems_Tech_Tree.md](0011_Surmount_Systems_Tech_Tree.md).
9. This document does not claim a conforming Surmount App.
10. Authors MUST NOT claim a conforming encoder.

## 5. Conformance

A product MAY claim conformance to this specification only if it meets every MUST and SHALL clause in this document. This repository does not claim a conforming encoder.

Required conformance to this specification holds if and only if every item in this list holds.

1. Intervals in one dimension use binary bisection into two children with one bit per level (Clause 4.1).
2. Nested squares in two dimensions use binary bisection into four children with two bits per level (Clause 4.2).
3. Volumes in three dimensions use binary bisection into eight children with three bits per level (Clause 4.3).
4. Spacetime and hierarchies that keep versions in four dimensions use binary bisection into sixteen children with four bits per level, and axis 3 is the time or version axis (Clause 4.4).
5. Store objects and derivation graphs occupy regions whose addresses follow Clauses 4.1 through 4.4. Alignment and address mapping from object identity in [0021_Slix.md](0021_Slix.md) onto those regions are specified. Invalid spatial input is rejected. This document does not invent a MUST for a hash, for Bao, for Carbonado integration, or for derivation record fields (Clause 4.5).
6. Nested square graphs and tiled `PTY` splits use Clause 4.2, spatial Tech `DAG` views use this encoding without replacing `.sstt` magic `SSTECHTREE01`, and this document cites [0018_Surmount_App.md](0018_Surmount_App.md) and [0011_Surmount_Systems_Tech_Tree.md](0011_Surmount_Systems_Tech_Tree.md) (Clause 4.6).
7. This specification is number 0022 and the file name is `0022_Draconian_Spatial_Encoding.md` (Clause 1).
8. Numbered markdown remains the contract humans read. Lean spec encodings and their proofs stay in separate modules (Clause 1.2).
9. A conforming encoder is not claimed (Clause 1).
10. This document names no builder host and no laptop (Clause 1).

This markdown file is not itself a running encoder.

Optional recommendations (SHOULD, RECOMMENDED, MAY, OPTIONAL) are not required for that claim.

## 6. Residual

This section is normative for residual honesty of this document. Silence about an unpublished specification, an unassigned number, an unimplemented requirement, or an out of scope item named in this document is nonconforming for this specification as a document. Naming a file only in Scope is not the residual record. This clause is the residual record for this specification.

### 6.1 What remains unfinished

1. A conforming encoder is not claimed.
2. Sparse occupancy trees of `voxel` cells (`octree`) are named prior art. This document does not add a Clause 12 pin for that prior art. That prior art is not a Form 1 pin under `ref/`.
3. Byte packing of addresses outside Clause 4.5 is residual. This document locks bit order of each n bit group. Clause 4.5 locks placement address bytes: most significant bit first, zero pad in the last byte, and stored byte count `(n * d + 7) / 8` using integer division. This document does not lock a byte layout for views outside that clause.
4. This landing includes the sibling encoding `0022_Draconian_Spatial_Encoding.lean`, `lean/DraconianSpatialSpec.lean`, `lean/Proofs_0022.lean`, and `lean/DraconianSpatialTests.lean`. Companion Lean encodings and proofs are not this specification. There is no `DraconianSpatialProofs.lean`.
5. Lakefile, flake, SpecRegistry, README, and AGENTS wiring remain out of this write set. Another specialist owns those files.
6. This document does not edit the spelling list. Another specialist owns that file.
7. File [0021_Slix.md](0021_Slix.md) is cited by that exact name. That file is on disk. This document does not claim a conforming Slix.
8. This specification names no builder host and no laptop.
9. This document does not say that a named product never started.
10. The catalog of proven logical inconsistency stays at 76 rows. This specification does not add a catalog row.
11. A conforming Slix is not claimed here.
12. A conforming Surmount App is not claimed here.
13. This document does not claim publication the operator has not declared.
14. The Carbonado Network Protocol has no assigned number. A Form 1 pin at `ref/carbonado` exists at commit `9426e79f5dc4d0017d2d2da45644fcb7e713ac18` on named default branch `main`. This document does not assign number 0022 to Carbonado.
15. This document names `GPUI` only to forbid restating a MUST from [0018_Surmount_App.md](0018_Surmount_App.md). A Form 1 pin at `ref/gpui` exists at tag `v0.3.0`, commit `531fd5df2f7fb9c6f8406f885c5254dfa5755ba9`. This document SHALL NOT restate a `GPUI` MUST from that specification.
16. Hash algorithms, Bao, Carbonado integration, and derivation record fields remain [0021_Slix.md](0021_Slix.md). This document cites that file for object identity only. This document does not publish hash bytes.
17. The spatial vectors in Clause 4.5 are specification vectors. A conforming encoder is not claimed.

### 6.2 Out of scope

1. Opcode names are out of scope. This document does not invent them.
2. `.sstt` magic `SSTECHTREE01` remains [0011_Surmount_Systems_Tech_Tree.md](0011_Surmount_Systems_Tech_Tree.md). This document does not define a second magic.
3. The desktop shell contract remains [0018_Surmount_App.md](0018_Surmount_App.md).
4. MUST sentences owned by [0021_Slix.md](0021_Slix.md) remain that specification.
5. A Form 1 pin of sparse `voxel` `octree` prior art is out of scope.
6. A second file extension for this encoding is out of scope.
7. Hash algorithms, Bao, Carbonado integration, and derivation record fields remain [0021_Slix.md](0021_Slix.md). This document does not assign a number to Carbonado.

## 7. Changelog

### 0.1.0 - 20261228

First encoding of specification 0022 with file name `0022_Draconian_Spatial_Encoding.md`. Records binary bisection of hierarchical spatial views in one, two, three, and four dimensions, Slix store and derivation layouts, and nested square graphs, tiled `PTY` splits, and spatial Tech `DAG` views. A conforming encoder is not claimed.

No prior public release of this specification exists.

### 20261230

Clause 4.5 now owns spatial placement. Store objects and derivation graphs occupy regions whose addresses follow Clauses 4.1 through 4.4. Alignment, address mapping from object identity in [0021_Slix.md](0021_Slix.md), and invalid spatial input are specified here. Published round trip vectors and malformed spatial inputs are part of that clause. This document does not invent a MUST for a hash, for Bao, for Carbonado integration, or for derivation record fields. First publication remains version 0.1.0 dated 20261228. A conforming encoder is not claimed.

## 8. Copyright

This work is released into the public domain under the Unlicense as specified in [0009_PDOSS.md](0009_PDOSS.md). Anyone is free to copy, modify, publish, use, compile, sell, or distribute this specification, either in source code form or as a compiled binary, for any purpose, commercial or noncommercial, and by any means. See [UNLICENSE.md](UNLICENSE.md) in this repository.
