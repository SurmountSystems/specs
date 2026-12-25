# Surmount App

> v0.1.0 - 20261225
>
> The contract for a Linux first desktop shell on GPUI 0.3.0

## 1. Scope

This document specifies Surmount App, a Linux first desktop shell for Surmount Systems. The contract covers the Unlicense rewrite on `GPUI` 0.3.0, one instance with `XDG` directories and `Wayland` first, the `Meta+Alt` switcher, the `RGBCMYKW` palette, routing of models for each session, `3-P` isolation, embedded lossless memory with `OpenTimestamps` proofs, the nested square conversation view, `Help Me Grok`, the `Monitor` grid, `Radars`, and the named Nix gate.

This specification is number 0018. The file name is `0018_Surmount_App.md`.

Versioning of this document SHALL follow [0000_spec.md](0000_spec.md) and Semantic Versioning 2.0.0 (SemVer). The local path for SemVer is `ref/semver`. First publication of this specification is version 0.1.0 dated 20261225. No earlier shipped version of this specification is claimed.

A conforming Surmount App is not claimed. This repository does not claim that it ships a Surmount App.

This document SHALL NOT name a builder host or a laptop.

[0011_Surmount_Systems_Tech_Tree.md](0011_Surmount_Systems_Tech_Tree.md) remains the owner of the `.sstt` format. This document does not define a second magic or a second edge layout.

A MUST or SHALL phrase for the socket wire lives only in [0015_Session_Bus.md](0015_Session_Bus.md). This document cites the `fleet-probe` payload that specification owns. This document SHALL NOT restate that socket wire.

This document does not claim a conforming session bus (specification 0015, [0015_Session_Bus.md](0015_Session_Bus.md)), a conforming hierarchical subagent program (specification 0016, [0016_Structured_Hierarchical_Subagents.md](0016_Structured_Hierarchical_Subagents.md)), or a conforming Schedula (specification 0017, [0017_Schedula.md](0017_Schedula.md)).

fargo has no assigned number. The Carbonado Network Protocol has no assigned number. This document does not assign number 0018 to fargo or to Carbonado, and this document does not create a file for either.

Concise American Technical English is specified in [0005_CATE.md](0005_CATE.md). CATE is specification 0005. CATE is not this specification.

### 1.1 Status of this document

1. This document is normative for the identity of Surmount App as specification 0018, for the rewrite in Clause 4.1, for the desktop shell in Clause 4.2, for the palette in Clause 4.3, for routing of models in Clause 4.4, for `3-P` isolation in Clause 4.5, for embedded memory in Clause 4.6, for the conversation view in Clause 4.7, for `Help Me Grok` in Clause 4.8, for the `Monitor` grid in Clause 4.9, for `Radars` in Clause 4.10, and for the named gate cite in Clause 4.11.
2. Versioning of this document SHALL follow [0000_spec.md](0000_spec.md) (the Surmount spec spec) and Semantic Versioning 2.0.0 (SemVer). Local path for SemVer: `ref/semver`.
3. This specification is number 0018. The file name is `0018_Surmount_App.md`. The version line is 0.1.0 dated 20261225. No earlier shipped version of this specification is claimed.
4. Concise American Technical English (CATE) is specified in [0005_CATE.md](0005_CATE.md). CATE is specification 0005. CATE is not this specification.
5. Formal Vibefication is specified in [0008_Formal_Vibefication.md](0008_Formal_Vibefication.md). That document is specification 0008. That document is not this specification.
6. Public Domain Open Source Software is specified in [0009_PDOSS.md](0009_PDOSS.md). That document is specification 0009. That document is not this specification. Unlicense remains the license.
7. This document does not steal specification numbers [0005](0005_CATE.md) through [0017](0017_Schedula.md).
8. This document SHALL NOT name a builder host or a laptop.

### 1.2 Spec and proof (informative)

This subsection is informative. It records how this specification relates to proofs checked by machine. It is not a form rule under [0000_spec.md](0000_spec.md).

The numbered markdown is the contract humans read. The specification is also encoded in Lean as declarations of what must be true. Proofs live in a separate module. Lean proofs are not the specification. Formal Vibefication, as specified in [0008_Formal_Vibefication.md](0008_Formal_Vibefication.md), asks for that split. `lean/SurmountAppSpec.lean`, the sibling `0018_Surmount_App.lean`, `lean/Proofs_0018.lean`, and `lean/SurmountAppTests.lean` are not this specification. Other specialists write those companion files.

1. The numbered markdown is the contract humans read.
2. `lean/SurmountAppSpec.lean` encodes this specification as declarations of what must be true.
3. Proofs live in a separate module.
4. The sibling line encoding is `0018_Surmount_App.lean`.
5. `lean/Proofs_0018.lean` is the separate module named for proofs of that sibling line encoding.
6. `lean/SurmountAppTests.lean` is the tests executable root named `surmount_app_tests`.
7. Lean proofs are not the specification.
8. Those companion files are not this specification.

### 1.3 Documents this specification does not replace

1. Form rules remain [0000_spec.md](0000_spec.md). That document points at [0005_CATE.md](0005_CATE.md) for CATE. Clause 11.4 of that document requires markdown path links in this repository to resolve.
2. Digital Octal Graphical Emissive remains [0001_DOGE.md](0001_DOGE.md).
3. Concise American Technical English remains [0005_CATE.md](0005_CATE.md).
4. Continuous Integration remains [0007_CI.md](0007_CI.md). This document cites that specification by clause and does not restate a requirement from it.
5. Formal Vibefication remains [0008_Formal_Vibefication.md](0008_Formal_Vibefication.md).
6. Public Domain Open Source Software remains [0009_PDOSS.md](0009_PDOSS.md). Unlicense remains the license.
7. Surmount Systems Tech Tree remains [0011_Surmount_Systems_Tech_Tree.md](0011_Surmount_Systems_Tech_Tree.md). Specification 0011 remains the owner of the `.sstt` format.
8. Majestic `Memex` remains [0012_Majestic_Memex.md](0012_Majestic_Memex.md).
9. The session bus remains [0015_Session_Bus.md](0015_Session_Bus.md). This document does not steal number 0015.
10. Structured Hierarchical Subagents remain [0016_Structured_Hierarchical_Subagents.md](0016_Structured_Hierarchical_Subagents.md). This document does not restate layer duties.
11. Schedula remains [0017_Schedula.md](0017_Schedula.md).

## 2. Normative references

The following documents are indispensable for the application of this specification. For undated references, the latest edition applies.

1. RFC 2119, Key words for use in RFCs to Indicate Requirement Levels, March 1997. Local path: `ref/rfc2119`.
2. Semantic Versioning 2.0.0 (SemVer). Local path: `ref/semver`.
3. Surmount specification [0000_spec.md](0000_spec.md).
4. Surmount specification [0001_DOGE.md](0001_DOGE.md).
5. Surmount specification [0005_CATE.md](0005_CATE.md).
6. Surmount specification [0007_CI.md](0007_CI.md).
7. Surmount specification [0008_Formal_Vibefication.md](0008_Formal_Vibefication.md).
8. Surmount specification [0009_PDOSS.md](0009_PDOSS.md).
9. Surmount specification [0011_Surmount_Systems_Tech_Tree.md](0011_Surmount_Systems_Tech_Tree.md).
10. Surmount specification [0012_Majestic_Memex.md](0012_Majestic_Memex.md).
11. Surmount specification [0015_Session_Bus.md](0015_Session_Bus.md), including the `fleet-probe` payload and the `wire-inspector`.
12. Surmount specification [0016_Structured_Hierarchical_Subagents.md](0016_Structured_Hierarchical_Subagents.md).
13. `GPUI` 0.3.0, the named UI toolkit for this specification. This document does not add a Clause 12 pin for that toolkit.

## 3. Definitions

1. Surmount App means the Linux first desktop shell specified by this document.
2. `GPUI` 0.3.0 means the named UI toolkit. This specification names no other UI toolkit.
3. The switcher means the `Meta+Alt` control that covers `Chat`, `Code`, `Plan`, `Term`, and `Monitor`.
4. `3-P` means the isolation classes `Personal`, `Peer`, and `Public`.
5. `Radars` means the routine and monitoring daemon surface.
6. `Monitor` means the mission control grid in Clause 4.9.
7. `fleet-probe` means the probe envelope that [0015_Session_Bus.md](0015_Session_Bus.md) owns. This document consumes the frozen fields inside `delta` and does not restate the socket wire.
8. `Help Me Grok` means the tutor and quiz mode in Clause 4.8.
9. `SurmountOS` means the product mode in which a feature gate that is set when the program is compiled allows bare `Meta`.
10. The designated builder means the remote builder a product tree names for the gate in [0007_CI.md](0007_CI.md) Clause 4.1. This specification does not name that host.
11. The key words MUST, MUST NOT, REQUIRED, SHALL, SHALL NOT, SHOULD, SHOULD NOT, RECOMMENDED, MAY, and OPTIONAL in this document are to be interpreted as described in RFC 2119.

## 4. Core requirements

The keywords MUST, MUST NOT, REQUIRED, SHALL, SHALL NOT, SHOULD, SHOULD NOT, RECOMMENDED, MAY, and OPTIONAL in this document are to be interpreted as described in RFC 2119.

### 4.1 Rewrite on GPUI 0.3.0

A Surmount App SHALL be a clean rewrite in Rust on `GPUI` 0.3.0, dedicated under the Unlicense as specified in [0009_PDOSS.md](0009_PDOSS.md).

1. The implementation language SHALL be Rust.
2. The UI toolkit SHALL be `GPUI` 0.3.0.
3. The license of the app SHALL be the Unlicense.
4. The app MUST NOT be a `Zed` GPL fork.
5. The app MUST NOT copy `grok-oss` source.
6. Authors MUST NOT claim this repository ships a Surmount App.
7. A conforming Surmount App is not claimed.

### 4.2 Desktop shell and switcher

The desktop shell SHALL run as one instance, SHALL target Linux first, SHALL use `XDG` directories, and SHALL prefer `Wayland`.

1. The desktop shell SHALL run as one instance.
2. The desktop shell SHALL target Linux first.
3. The desktop shell SHALL use `XDG` directories.
4. The desktop shell SHALL prefer `Wayland`.
5. The switcher SHALL use `Meta+Alt`.
6. The switcher SHALL cover `Chat`, `Code`, `Plan`, `Term`, and `Monitor`.
7. A feature gate that is set when the program is compiled SHALL allow bare `Meta` when the product is in `SurmountOS` mode.
8. This clause does not restate the socket path or the socket wire of [0015_Session_Bus.md](0015_Session_Bus.md).

### 4.3 DOGE palette

UI colors and agent colors SHALL use the pure 3 bit `RGBCMYKW` palette specified in [0001_DOGE.md](0001_DOGE.md) Clause 4 and Clause 3.2.

1. Palette colors for the shell SHALL be the eight colors in [0001_DOGE.md](0001_DOGE.md) Clause 4.
2. Agent colors SHALL use that same `RGBCMYKW` set.
3. Authors SHALL NOT add shades or an alpha channel as extra palette colors, as [0001_DOGE.md](0001_DOGE.md) Clause 4 item 2 states for a conforming DOGE implementation.
4. This document does not replace [0001_DOGE.md](0001_DOGE.md).

### 4.4 Routing of models

The app SHALL route models for each session across cloud providers and local inference.

1. Routing SHALL be explicit for each session.
2. Cloud providers and local inference SHALL both be available as destinations of that routing.
3. Local inference SHALL include `FastFlowLM` on a local `Ryzen` AI `NPU`.
4. This clause names a class of local neural processing unit. It does not name a laptop or a builder host.

### 4.5 Three class isolation

Process isolation and data isolation SHALL follow the `3-P` classes `Personal`, `Peer`, and `Public`.

1. `Personal` SHALL isolate process and data for the operator alone.
2. `Peer` SHALL isolate process and data shared with named peers.
3. `Public` SHALL isolate process and data that may leave the peer set.
4. A mix of those three classes in one process or one data store does not conform.

### 4.6 Embedded memory and attestation

The app SHALL embed lossless memory as specified in [0012_Majestic_Memex.md](0012_Majestic_Memex.md). For each turn the app SHALL record an `OpenTimestamps` `Merkle` attestation in a `.ots` file.

1. Embedded lossless memory SHALL follow [0012_Majestic_Memex.md](0012_Majestic_Memex.md).
2. For each turn the app SHALL write an `OpenTimestamps` attestation whose file name uses extension `.ots`.
3. That attestation SHALL be a `Merkle` proof for that turn.
4. This document does not claim that Majestic `Memex` is ready for use.
5. This document SHALL NOT treat a `.sstt` file as a `.majestic` archive. Specification 0011 remains the owner of `.sstt` as Clause 4.2 of [0011_Surmount_Systems_Tech_Tree.md](0011_Surmount_Systems_Tech_Tree.md) states.

### 4.7 Conversation view

The conversation view SHALL be a directed graph with no directed cycle drawn as nested squares that fill the plane of the view.

1. The view SHALL present nested squares so the conversation graph fills a two dimensional plane.
2. Drawers SHALL present branches that leave the main path.
3. Drawers SHALL present conversations about the conversation.
4. The app SHALL present a turn curation surface.
5. The app SHALL present dumps for drafts, templates, links, and ideas.
6. The app SHALL present conversation metrics, including leaderboards.
7. This document SHALL NOT define a second `.sstt` magic. The encoded Tech Tree remains Clause 4.2 of [0011_Surmount_Systems_Tech_Tree.md](0011_Surmount_Systems_Tech_Tree.md).

### 4.8 Help Me Grok and overlays

The app SHALL present a `Help Me Grok` tutor and quiz mode. The app SHALL accept pluggable game overlays and `RPG` overlays.

1. `Help Me Grok` SHALL include a tutor mode and a quiz mode.
2. Overlays SHALL be pluggable.
3. Game overlays and `RPG` overlays SHALL be able to show meters, dice, and stats.

### 4.9 Monitor grid

`Monitor` SHALL be a mission control grid. It SHALL consume the frozen `fleet-probe` payload that [0015_Session_Bus.md](0015_Session_Bus.md) owns inside `delta`. This document SHALL NOT restate the socket wire.

1. The grid SHALL show agents.
2. The grid SHALL show tokens.
3. The grid SHALL show a `tokei` line of code chart.
4. The grid SHALL show a fleet view of cloned repositories.
5. The structured fields this surface consumes from `fleet-probe` `delta` SHALL be repository identifier, `git` revision, Rust toolchain version, Lean toolchain version, `cargo audit` warning count, `cargo audit` vulnerability count, `cargo audit` yanked count, `clippy` pass status, check pass status, and UTC timestamp.
6. The grid SHALL present a headless `L1` daemon. `L1` means the main session as [0016_Structured_Hierarchical_Subagents.md](0016_Structured_Hierarchical_Subagents.md) Clause 3 item 3 names `L1`. This document does not restate layer duties.
7. The grid SHALL present streaming of tokens.
8. The grid SHALL present the `wire-inspector` that specification 0015 names. This document does not restate that inspector's wire.
9. Authors SHALL NOT copy a socket wire MUST or SHALL sentence from [0015_Session_Bus.md](0015_Session_Bus.md) into this document.

### 4.10 Radars and the offline queue

The app SHALL start routine daemons through Nix and SHALL keep a queue that works while offline. `Radars` is the routine and monitoring daemon surface.

1. Routine daemons SHALL start through Nix.
2. The app SHALL keep a queue that works while offline.
3. `Radars` SHALL be the routine and monitoring daemon surface.
4. `Radars` SHALL wake on `cron`.

### 4.11 Named gate cite

The named gate for this specifications repository is the Nix flake check in [0007_CI.md](0007_CI.md) Clause 4.1. The `justfile` remote recipe is the convenience path that runs that same gate on the designated builder. This document does not restate a requirement from specification 0007.

1. Authors SHALL cite [0007_CI.md](0007_CI.md) Clause 4.1 for the named Nix flake check.
2. Authors SHALL treat the `justfile` remote recipe as the convenience path for that same gate on the designated builder.
3. This document SHALL NOT restate a MUST or SHALL sentence from [0007_CI.md](0007_CI.md).
4. This document SHALL NOT name the builder host.

## 5. Conformance

A product MAY claim conformance to this specification only if it meets every MUST and SHALL clause in this document. This repository does not claim a conforming Surmount App.

Required conformance to this specification holds if and only if every item in this list holds.

1. The app is a clean Unlicense rewrite in Rust on `GPUI` 0.3.0, is not a `Zed` GPL fork, and does not copy `grok-oss` source (Clause 4.1).
2. The desktop shell runs as one instance, targets Linux first, uses `XDG` directories, prefers `Wayland`, uses the `Meta+Alt` switcher covering `Chat`, `Code`, `Plan`, `Term`, and `Monitor`, and gates bare `Meta` in `SurmountOS` mode when the program is compiled (Clause 4.2).
3. UI colors and agent colors use the pure 3 bit `RGBCMYKW` palette in [0001_DOGE.md](0001_DOGE.md) Clause 4 (Clause 4.3).
4. Routing of models is explicit for each session across cloud providers and local inference, including `FastFlowLM` on a local `Ryzen` AI `NPU` (Clause 4.4).
5. Process isolation and data isolation follow `Personal`, `Peer`, and `Public` (Clause 4.5).
6. Embedded lossless memory follows [0012_Majestic_Memex.md](0012_Majestic_Memex.md), and each turn records an `OpenTimestamps` `.ots` `Merkle` attestation (Clause 4.6).
7. The conversation view is nested squares that fill the plane, with drawers for side branches and for conversations about the conversation, turn curation, dumps, and metrics including leaderboards (Clause 4.7).
8. `Help Me Grok` presents tutor and quiz modes, and overlays may show meters, dice, and stats (Clause 4.8).
9. `Monitor` presents agents, tokens, a `tokei` line of code chart, the fleet view, the frozen `fleet-probe` `delta` fields, a headless `L1` daemon, streaming of tokens, and the 0015 `wire-inspector`, without restating the socket wire (Clause 4.9).
10. Routine daemons start through Nix, a queue works while offline, and `Radars` is the daemon surface that wakes on `cron` (Clause 4.10).
11. The named gate cite is [0007_CI.md](0007_CI.md) Clause 4.1 plus the `justfile` remote recipe, without restating a requirement from specification 0007 (Clause 4.11).
12. This specification is number 0018 and the file name is `0018_Surmount_App.md` (Clause 1).
13. Numbered markdown remains the contract humans read. Lean spec encodings and their proofs stay in separate modules (Clause 1.2).
14. A conforming Surmount App is not claimed (Clause 1).
15. This document names no builder host and no laptop (Clause 1).

This markdown file is not itself a running app.

Optional recommendations (SHOULD, RECOMMENDED) do not break conformance when unmet.

## 6. Residual

This section is normative for residual honesty of this document. Silence about an unpublished specification, an unassigned number, an unimplemented requirement, or an out of scope item named in this document is nonconforming for this specification as a document. Naming a file only in Scope is not the residual record. This clause is the residual record for this specification.

### 6.1 What remains unfinished

1. A conforming Surmount App is not claimed.
2. The desktop shell, the `Monitor` grid, and `Radars` are not built.
3. Companion Lean encodings and proofs are not this specification. Other specialists write `lean/SurmountAppSpec.lean`, `0018_Surmount_App.lean`, `lean/Proofs_0018.lean`, and `lean/SurmountAppTests.lean` in this landing.
4. The flake check named `surmount_app_tests` is named by the Toolchain lane. This document does not edit `flake.nix`.
5. This document does not invent cited pairs for specification 0018 in `SpecInteractions`. Other specialists inspect that trio.
6. `GPUI` 0.3.0 is the named UI toolkit. This document does not add a Clause 12 pin for that toolkit.
7. `OpenTimestamps` and `FastFlowLM` are named here and are not Clause 12 pins.
8. The `fleet-probe` payload and the `wire-inspector` are owned by specification 0015. This document consumes the frozen `delta` fields and does not restate the socket wire.
9. Specification 0011 remains the owner of `.sstt` as Clause 4.2 of [0011_Surmount_Systems_Tech_Tree.md](0011_Surmount_Systems_Tech_Tree.md) states.
10. fargo has no assigned number. Carbonado has no assigned number. This document does not create a file for either.
11. This specification names no builder host and no laptop.
12. This document does not edit `AGENTS.md`, `README.md`, or the spelling list. Another specialist owns those files.
13. This document does not say that a named product never started.

### 6.2 Out of scope

1. Socket ownership, socket mode, peer checks, and the ban on a network listener remain [0015_Session_Bus.md](0015_Session_Bus.md). This document does not restate those sentences.
2. Layer duties remain [0016_Structured_Hierarchical_Subagents.md](0016_Structured_Hierarchical_Subagents.md).
3. The named gate sentences in [0007_CI.md](0007_CI.md) remain that specification. This document cites Clause 4.1 and does not copy them.
4. Opcode names are out of scope. This document does not invent them.

## 7. Changelog

### 0.1.0 - 20261225

First encoding of specification 0018 with file name `0018_Surmount_App.md`. Records the Unlicense rewrite on `GPUI` 0.3.0, one instance with `XDG` directories and `Wayland` first, the `Meta+Alt` switcher, the `RGBCMYKW` palette, routing of models for each session, `3-P` isolation, embedded lossless memory with `OpenTimestamps` proofs, the nested square conversation view, `Help Me Grok`, the `Monitor` grid that consumes `fleet-probe` `delta` fields, `Radars`, and the named gate cite. A conforming Surmount App is not claimed.

No prior public release of this specification exists.

## 8. Copyright

This work is released into the public domain under the Unlicense as specified in [0009_PDOSS.md](0009_PDOSS.md). Anyone is free to copy, modify, publish, use, compile, sell, or distribute this specification, either in source code form or as a compiled binary, for any purpose, commercial or noncommercial, and by any means. See [UNLICENSE.md](UNLICENSE.md) in this repository.
