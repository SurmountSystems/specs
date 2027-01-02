# SUDAX

> v0.1.0 - 20261228
>
> The contract for Sapient User Developer Agentic Experience: a holistic experience that improves itself, unifying user experience, developer experience, and agentic experience

## 1. Scope

This document specifies SUDAX (Sapient User Developer Agentic Experience): a holistic experience that improves itself. It unifies user experience, developer experience, and agentic experience. It is specification 0020. The file name is `0020_SUDAX.md`.

This document is the contract that humans read. It does not contain Lean theorem statements. Selected checkable claims are encoded in Lean under `lean/SudaxSpec.lean` (see Clause 1.2). Proofs of those encodings live under `lean/Proofs_0020.lean`. Every published numbered markdown file at this repository root has a sibling line encoding `NNNN_descriptive_name.lean` at that same root, with proofs in `lean/Proofs_NNNN.lean`. This document's sibling is `0020_SUDAX.lean`. Those encodings are not this specification.

This document names no builder host and no laptop. A conforming SUDAX is not claimed. This repository does not ship a SUDAX product. This document does not claim that a conforming session bus program exists. This document does not claim that a conforming hierarchical subagent program exists.

This document clarifies published specifications. It does not replace them.

1. Session Bus remains [0015_Session_Bus.md](0015_Session_Bus.md). This document consumes that contract. It SHALL NOT restate socket fields, socket path, socket mode, peer checks, or the socket wire from that specification.
2. Anunnaki Encoding remains [0014_Anunnaki_Encoding.md](0014_Anunnaki_Encoding.md). This document cites the codec boundary. It SHALL NOT copy bitstream MUST or SHALL sentences from that specification.
3. Structured Hierarchical Subagents remain [0016_Structured_Hierarchical_Subagents.md](0016_Structured_Hierarchical_Subagents.md). Layer duties remain that specification.
4. Surmount App remains [0018_Surmount_App.md](0018_Surmount_App.md). That specification is a shell that MAY present SUDAX. This document SHALL NOT restate `GPUI` version pins or switcher chords from that specification.
5. Concise American Technical English remains [0005_CATE.md](0005_CATE.md). Leftover unstack remains nonconforming under that specification.
6. Formal Vibefication remains [0008_Formal_Vibefication.md](0008_Formal_Vibefication.md).
7. Public Domain Open Source Software remains [0009_PDOSS.md](0009_PDOSS.md). Unlicense remains the license.
8. `MCP` is a named boundary. Ownership of that named boundary remains residual of [0015_Session_Bus.md](0015_Session_Bus.md). This document does not own `MCP`.

### 1.1 Documents in this repository

The following files in this repository are related and are not this specification:

1. `lean/SudaxSpec.lean` encodes selected claims from this document.
2. `lean/Proofs_0020.lean` proves those encodings.
3. `0020_SUDAX.lean` encodes the physical lines of this markdown file.
4. `lean/SudaxTests.lean` is a runtime check of named Bool and Nat facts.

### 1.2 Lean meaning encodings for this specification

`lean/SudaxSpec.lean` encodes selected claims. `lean/Proofs_0020.lean` proves those claims. `0020_SUDAX.lean` encodes physical lines. Those files are not this specification. Numbered markdown remains the contract humans read.

Selected claims encoded there include:

1. This specification is number 0020 and the file name is `0020_SUDAX.md`.
2. A mash of spec encodings and proofs in one module is nonconforming.
3. A conforming SUDAX is not claimed.
4. `TOON` is the first serialization for prompt envelopes.
5. This document cites specification 0015 and specification 0014.
6. This document names no builder host.

### 1.3 Documents out of scope

The following are out of scope for this specification:

1. Opcode names.
2. Socket path, socket mode, length prefix, and fleet probe field lists (those remain [0015_Session_Bus.md](0015_Session_Bus.md)).
3. Bitstream layout, ones padding, and rank page MUST sentences (those remain [0014_Anunnaki_Encoding.md](0014_Anunnaki_Encoding.md)).
4. Layer coordinator duties (those remain [0016_Structured_Hierarchical_Subagents.md](0016_Structured_Hierarchical_Subagents.md)).
5. `GPUI` crate pins and the `Meta+Alt` switcher (those remain [0018_Surmount_App.md](0018_Surmount_App.md)).
6. Catalog tokens in `aspell_words.txt` (those remain [0005_CATE.md](0005_CATE.md)).
7. Lake, flake, and registry wiring for this specification.

## 2. Normative references

The following documents are indispensable for the application of this specification. For undated references, the latest edition applies.

1. RFC 2119, Key words for use in RFCs to Indicate Requirement Levels, March 1997. Local path: `ref/rfc2119`.
2. Semantic Versioning 2.0.0 (SemVer). Local path: `ref/semver`.
3. Surmount specification [0000_spec.md](0000_spec.md).
4. Surmount specification [0005_CATE.md](0005_CATE.md).
5. Surmount specification [0007_CI.md](0007_CI.md).
6. Surmount specification [0008_Formal_Vibefication.md](0008_Formal_Vibefication.md).
7. Surmount specification [0009_PDOSS.md](0009_PDOSS.md).
8. Surmount specification [0014_Anunnaki_Encoding.md](0014_Anunnaki_Encoding.md).
9. Surmount specification [0015_Session_Bus.md](0015_Session_Bus.md).
10. Surmount specification [0016_Structured_Hierarchical_Subagents.md](0016_Structured_Hierarchical_Subagents.md).
11. Surmount specification [0018_Surmount_App.md](0018_Surmount_App.md).

## 3. Definitions

For the purposes of this document, the following terms apply.

1. SUDAX: Sapient User Developer Agentic Experience. A holistic experience that improves itself. It unifies user experience, developer experience, and agentic experience.
2. Prompt envelope: the serialization that carries a prompt, tool results, and evaluation context for replay.
3. Catfooding: operators using the product to improve the product.
4. Evaluations (`evals`): recorded checks of a replayed prompt envelope against an expected outcome.
5. Compact: a small crate surface in the first implementation language, not a second language runtime beside that language.
6. Named `MCP` boundary: the model context protocol surface named in this document and owned as residual of specification 0015.

## 4. Core requirements

The key words MUST, MUST NOT, REQUIRED, SHALL, SHALL NOT, SHOULD, SHOULD NOT, RECOMMENDED, MAY, and OPTIONAL in this document are to be interpreted as described in RFC 2119.

### 4.1 Experience that improves itself

SUDAX SHALL be a holistic experience that improves itself. SUDAX SHALL unify user experience, developer experience, and agentic experience. This document SHALL treat those three as one contract, not three products.

1. SUDAX SHALL unify user experience, developer experience, and agentic experience.
2. SUDAX SHALL improve itself from operator use, evaluations, and replay.
3. This document SHALL NOT split those three experiences into separate numbered specifications.
4. A conforming SUDAX is not claimed.

### 4.2 Rust as the first implementation language

The first implementation language SHALL be Rust. That first implementation SHALL stay compact: a small crate surface, not a second language runtime beside Rust.

1. The first implementation language SHALL be Rust.
2. That first implementation SHALL stay compact.
3. This document SHALL NOT require a second implementation language.
4. This document SHALL NOT claim that a compact Rust implementation is shipped in this repository.

### 4.3 TOON as the first serialization for prompt envelopes

`TOON` SHALL be the first serialization for prompt envelopes. That discipline SHALL apply across Session Bus, named `MCP` boundaries, and the Anunnaki codec boundary. This document SHALL NOT treat `TOON` as the session socket wire. The session socket wire remains [0015_Session_Bus.md](0015_Session_Bus.md).

1. `TOON` SHALL be the first serialization for prompt envelopes.
2. That first serialization SHALL apply across Session Bus, named `MCP` boundaries, and the Anunnaki codec boundary.
3. This document SHALL NOT treat `TOON` as the session socket MUST.
4. `TOON` is a Form 1 pin at `ref/toon`. This document does not own adding that pin.
5. Postcard is a Form 1 pin at `ref/postcard`. This document does not own adding that pin.

### 4.4 Session Bus

Session Bus remains [0015_Session_Bus.md](0015_Session_Bus.md). This document consumes that contract.

1. Authors SHALL cite [0015_Session_Bus.md](0015_Session_Bus.md) for the session bus.
2. This document SHALL NOT restate socket path, socket mode, peer user id checks, length prefix, payload cap, or fleet probe field lists from that specification.
3. This document SHALL NOT copy a MUST or SHALL sentence from that specification about the socket wire.
4. A conforming session bus program is not claimed.

### 4.5 Named MCP boundary

This document SHALL name `MCP` as a boundary. Ownership of that named boundary remains residual of [0015_Session_Bus.md](0015_Session_Bus.md).

1. This document SHALL name `MCP` as a boundary.
2. This document SHALL NOT own `MCP`.
3. `MCP` is a Form 1 pin at `ref/mcp`. This document does not own adding that pin.
4. Prompt envelopes that cross that named boundary SHALL use `TOON` as the first serialization under Clause 4.3.

### 4.6 Anunnaki codec boundary

The codec boundary remains [0014_Anunnaki_Encoding.md](0014_Anunnaki_Encoding.md). Prompt envelopes MAY later wear Anunnaki encoding. This document does not replace that specification.

1. Authors SHALL cite [0014_Anunnaki_Encoding.md](0014_Anunnaki_Encoding.md) for the codec boundary.
2. This document SHALL NOT copy bitstream MUST or SHALL sentences from that specification.
3. This document does not claim a conforming Anunnaki encoder.
4. This document SHALL NOT treat prompt envelopes as a replacement for that bitstream.

### 4.7 Deterministic replay and evaluations

A prompt envelope SHALL replay deterministically given the same envelope bytes and the same model pin. SUDAX SHALL record evaluations of those replays.

1. Replay of a prompt envelope SHALL be deterministic given the same envelope bytes and the same model pin.
2. SUDAX SHALL record evaluations (`evals`) of those replays.
3. This document SHALL NOT treat a live model call without a recorded envelope as a replay.
4. This document SHALL NOT claim that those evaluations are shipped in this repository.

### 4.8 Catfooding

Catfooding is operators using the product to improve the product. SUDAX SHALL include that feedback loop.

1. Operators using the product SHALL be able to improve the product.
2. That feedback SHALL feed evaluations under Clause 4.7.
3. This document SHALL NOT treat catfooding as a claim that a conforming product is ready for use.

### 4.9 Host lock

This document names no builder host and no laptop.

1. This document SHALL NOT name a builder host.
2. This document SHALL NOT name a laptop.
3. This document SHALL NOT name the designated builder.

### 4.10 Formal Vibefication split

Numbered markdown is the contract humans read. Lean encodings are not that contract. Lean proofs are not that contract. A mash of encodings and proofs in one module is nonconforming.

1. Numbered markdown SHALL remain the contract humans read.
2. `lean/SudaxSpec.lean` SHALL encode selected claims and SHALL NOT contain proofs of those claims.
3. `lean/Proofs_0020.lean` SHALL prove those encodings and SHALL NOT be the specification.
4. A mash of spec encodings and proofs in one module SHALL be nonconforming.

### 4.11 License

This work SHALL be released into the public domain under the Unlicense as specified in [0009_PDOSS.md](0009_PDOSS.md). This document SHALL NOT create the Unlicense numbered markdown file for specification 0009.

### 4.12 Named gate cite

The named gate for this specifications repository is the Nix flake check in [0007_CI.md](0007_CI.md) Clause 4.1. This document does not restate a requirement from specification 0007.

1. Authors SHALL cite [0007_CI.md](0007_CI.md) Clause 4.1 for the named Nix flake check.
2. This document SHALL NOT restate a MUST or SHALL sentence from [0007_CI.md](0007_CI.md).
3. This document SHALL NOT name the builder host.

## 5. Conformance

A product MAY claim conformance to this specification only if it meets every MUST and SHALL clause in this document. This repository does not claim a conforming SUDAX.

Required conformance to this specification holds if and only if every item in this list holds.

1. SUDAX is a holistic experience that improves itself and unifies user experience, developer experience, and agentic experience (Clause 4.1).
2. Rust is the first implementation language and that first implementation stays compact (Clause 4.2).
3. `TOON` is the first serialization for prompt envelopes and is not the session socket MUST (Clause 4.3).
4. Session Bus remains specification 0015 and this document does not restate socket fields (Clause 4.4).
5. `MCP` is a named boundary owned as residual of specification 0015 (Clause 4.5).
6. The codec boundary remains specification 0014 and this document does not copy bitstream MUST sentences (Clause 4.6).
7. Replay is deterministic and evaluations are recorded (Clause 4.7).
8. Catfooding feeds those evaluations (Clause 4.8).
9. This document names no builder host and no laptop (Clause 4.9).
10. The Formal Vibefication split holds (Clause 4.10).
11. Unlicense remains the license via specification 0009 (Clause 4.11).
12. Authors cite [0007_CI.md](0007_CI.md) Clause 4.1 and do not copy that specification (Clause 4.12).
13. A conforming SUDAX is not claimed.

## 6. Residual

### 6.1 Residual honesty of this document

1. A conforming SUDAX is not claimed.
2. This repository does not ship a SUDAX product.
3. A conforming session bus program is not claimed.
4. A conforming hierarchical subagent program is not claimed.
5. This document does not claim that those products never started.
6. Catalog tokens such as `SUDAX`, `catfooding`, and `agentic` remain [0005_CATE.md](0005_CATE.md). This write set does not edit `aspell_words.txt`.
7. Lake, flake, and registry wiring for this specification are out of this write set.
8. Postcard is a Form 1 pin at `ref/postcard` (tag `postcard/v1.2.0`, peeled commit `f02e1047fb7fcab023000aa63ffca06fea44836e`). `TOON` is a Form 1 pin at `ref/toon` (tag `v4.4.0`, peeled commit `d09c3d33e37389345a74bd96981eb96dd9be6c5e`). `MCP` is a Form 1 pin at `ref/mcp` (tag `2026-07-28`, peeled commit `5f5440bb26a62e2cf3440b92da5a667efa03b267`). Specification 0015 already names that `MCP` pin. `ACP` is a Form 1 pin at `ref/acp` (tag `v1.23.1`, peeled commit `791a6153d3299e40d4e86e3a92e2e336c0ea7e77`). `GPUI` is a Form 1 pin at `ref/gpui` (tag `v0.3.0`, peeled commit `531fd5df2f7fb9c6f8406f885c5254dfa5755ba9`). This specification does not own those pins. They are not unpinned residual of specification 0015.
9. Fargo is specification 0019 in this wave. This document does not steal that number. This document does not edit that file.
10. Slix is specification 0021 in this wave. This document does not steal that number.
11. Draconian, Colibri, XDNA, and FastFlowLM remain later numbers in this wave. This document does not steal those numbers. Colibri is a Form 1 pin at `ref/colibri` (main HEAD, peeled commit `e0db083cdc9e563e0766cc6fc661ef23c32298e0`). FastFlowLM is a Form 1 pin at `ref/fastflowlm` (tag `v1.0.17`, peeled commit `4ea2b6c71d697e6b8514b27a2c655684e220766f`). Those pins do not assign specification numbers.
12. The Unlicense numbered markdown file for specification 0009 MUST NOT exist. Unlicense remains [0009_PDOSS.md](0009_PDOSS.md).
13. Carbonado is a Form 1 pin at `ref/carbonado` (main HEAD, peeled commit `9426e79f5dc4d0017d2d2da45644fcb7e713ac18`). Carbonado has no assigned specification number.
14. Companion Lean files named in Clause 1.1 are part of this write set. Wiring them into Lake and the flake is not.
15. Line isomorphism at the named gate is `line_encodings_check` once wiring adds this sibling. This write set does not edit that checker.

### 6.2 Sentences in other numbered specifications

This document does not edit those files. Each quote is the live sentence.

1. Socket fields, socket path, and the socket wire remain [0015_Session_Bus.md](0015_Session_Bus.md). This document does not restate those sentences.
2. Bitstream MUST sentences remain [0014_Anunnaki_Encoding.md](0014_Anunnaki_Encoding.md). This document does not copy them.
3. Layer duties remain [0016_Structured_Hierarchical_Subagents.md](0016_Structured_Hierarchical_Subagents.md).
4. Surmount App shell sentences remain [0018_Surmount_App.md](0018_Surmount_App.md).
5. Named gate sentences in [0007_CI.md](0007_CI.md) remain that specification. This document cites Clause 4.1 and does not copy them.

### 6.3 Draft points this specification resolved

1. SUDAX means Sapient User Developer Agentic Experience (Clause 3).
2. `TOON` is the first serialization for prompt envelopes, not the session socket MUST (Clause 4.3).
3. `MCP` is named and not owned here (Clause 4.5).
4. Catfooding is operators using the product to improve the product (Clause 4.8).

## 7. Changelog

### 0.1.0 - 20261228

First encoding of specification 0020 with file name `0020_SUDAX.md`. Records Sapient User Developer Agentic Experience as a holistic experience that improves itself, Rust as the first implementation language, `TOON` as the first serialization for prompt envelopes, deterministic replay, evaluations, and catfooding. A conforming SUDAX is not claimed.

No prior public release of this specification exists.

## 8. Copyright

This work is released into the public domain under the Unlicense as specified in [0009_PDOSS.md](0009_PDOSS.md). Anyone is free to copy, modify, publish, use, compile, sell, or distribute this specification, either in source code form or as a compiled binary, for any purpose, commercial or noncommercial, and by any means. See [UNLICENSE.md](UNLICENSE.md) in this repository.
