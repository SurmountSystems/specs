# Surmount App

> v0.1.0 - 20261228
>
> The contract for a Linux first desktop shell on GPUI 0.3.0

## 1. Scope

This document specifies Surmount App, a Linux first desktop shell for Surmount Systems. The contract covers the Unlicense rewrite on `GPUI` 0.3.0, one instance with `XDG` directories and `Wayland` first, the `Meta+Alt` switcher, the `RGBCMYKW` palette, routing of models for each session, `3-P` isolation, embedded lossless memory with `OpenTimestamps` proofs, the nested square conversation view, `Help Me Grok`, the `Monitor` grid, `Radars`, the named Nix gate, first class personas, the shell engine that presents and routes specification 0004 deltas, the inner desktop that supersedes `surmount-coordinator-gui`, transport and storage for more than one device behind shared traits, pinned model unavailability that never pauses, local `NPU` inference with `FastFlowLM` and `Colibri` on an `XDNA` `NPU`, embedded specification 0012 `Memex`, and fitness `F(v)`.

This specification is number 0018. The file name is `0018_Surmount_App.md`.

Versioning of this document SHALL follow [0000_spec.md](0000_spec.md) and Semantic Versioning 2.0.0 (SemVer). The local path for SemVer is `ref/semver`. First publication of this specification is version 0.1.0 dated 20261225. The version line on this file is 0.1.0 dated 20261228. No earlier shipped version of this specification is claimed.

A conforming Surmount App is not claimed. This repository does not claim that it ships a Surmount App.

This document SHALL NOT name a builder host or a laptop.

[0011_Surmount_Systems_Tech_Tree.md](0011_Surmount_Systems_Tech_Tree.md) remains the owner of the `.sstt` format. This document does not define a second magic or a second edge layout.

A MUST or SHALL phrase for the socket wire lives only in [0015_Session_Bus.md](0015_Session_Bus.md). This document cites the `fleet-probe` payload that specification owns. This document SHALL NOT restate that wire.

Layer duties live only in [0016_Structured_Hierarchical_Subagents.md](0016_Structured_Hierarchical_Subagents.md). This document cites `L1` and `L0` as that specification names them after the inner desktop rename. This document SHALL NOT restate those duties. In this document `L0` means the inner desktop specified here.

`Fargo` is specification 0019. This document does not steal 0019. Carbonado has no assigned number. This document does not assign number 0018 to Carbonado, and this document does not create a Carbonado numbered file.

This document does not claim a conforming session bus, a conforming layer tree, or a conforming Schedula. Those claims remain the documents that own them.

### 1.1 Status of this document

1. This document is normative for the Unlicense rewrite on `GPUI` 0.3.0 in Clause 4.1, for the Linux first desktop shell in Clause 4.2, for the `RGBCMYKW` palette in Clause 4.3, for routing of models for each session in Clause 4.4, for `3-P` isolation in Clause 4.5, for embedded lossless memory and `OpenTimestamps` proofs in Clause 4.6, for the nested square conversation view in Clause 4.7, for `Help Me Grok` and overlays in Clause 4.8, for the `Monitor` grid in Clause 4.9, for `Radars` in Clause 4.10, for the named gate cite in Clause 4.11, for first class personas in Clause 4.12, for the shell engine that presents and routes specification 0004 deltas in Clause 4.13, for the inner desktop in Clause 4.14, for transport and storage for more than one device in Clause 4.15, for pinned model unavailability in Clause 4.16, for local `NPU` inference in Clause 4.17, for embedded specification 0012 `Memex` in Clause 4.18, and for fitness `F(v)` in Clause 4.19.
2. Versioning of this document SHALL follow [0000_spec.md](0000_spec.md) (the Surmount spec spec) and Semantic Versioning 2.0.0 (SemVer). Local path for SemVer: `ref/semver`.
3. This specification is number 0018. The file name is `0018_Surmount_App.md`. The version line is 0.1.0 dated 20261228. First publication was 0.1.0 dated 20261225. No earlier shipped version of this specification is claimed.
4. Concise American Technical English (CATE) is specified in [0005_CATE.md](0005_CATE.md). CATE is specification 0005. CATE is not this specification.
5. Formal Vibefication is specified in [0008_Formal_Vibefication.md](0008_Formal_Vibefication.md). That document is specification 0008. That document is not this specification.
6. Public Domain Open Source Software is specified in [0009_PDOSS.md](0009_PDOSS.md). That document is specification 0009. That document is not this specification. Unlicense remains the license.
7. This document does not steal specification numbers [0005](0005_CATE.md) through [0017](0017_Schedula.md). This document does not steal 0019, 0020, 0021, or 0022.
8. This document SHALL NOT name a builder host or a laptop.

### 1.2 Spec and proof (informative)

This clause is informative.

Numbered markdown at the repository root is the contract humans read. Lean spec encodings and their proofs are a separate model of selected clauses. They are not a second markdown form checker. They are not this specification.

This repository keeps spec encodings and proofs in separate Lean modules. A mash of those encodings with those proofs is `False`.

Companion files for this specification:

1. `0018_Surmount_App.lean` holds line encodings of this markdown.
2. `lean/SurmountAppSpec.lean` holds spec encodings.
3. `lean/Proofs_0018.lean` holds proofs of those encodings.
4. `lean/SurmountAppTests.lean` holds tests.

A mash of spec encodings with proofs is `False`. A mash of this markdown with a claimed conforming Surmount App is `False`.

### 1.3 Documents this specification does not replace

1. Form rules remain [0000_spec.md](0000_spec.md).
2. Palette ownership remains [0001_DOGE.md](0001_DOGE.md).
3. Supercompiler delta reconciliation remains [0004_SSSSS.md](0004_SSSSS.md). This document names the shell engine that presents and routes those deltas. This document SHALL NOT restate a MUST or SHALL sentence from specification 0004.
4. CATE remains [0005_CATE.md](0005_CATE.md).
5. Formal Vibefication remains [0008_Formal_Vibefication.md](0008_Formal_Vibefication.md).
6. Public Domain Open Source Software remains [0009_PDOSS.md](0009_PDOSS.md).
7. Tech Tree format ownership remains [0011_Surmount_Systems_Tech_Tree.md](0011_Surmount_Systems_Tech_Tree.md).
8. Majestic `Memex` remains [0012_Majestic_Memex.md](0012_Majestic_Memex.md). Specification 0012 owns magic `MAJESTIC` plus byte `0x01`. This document embeds that archive. This document SHALL NOT restate a MUST or SHALL sentence from specification 0012.
9. Session bus socket ownership, socket mode, peer checks, and the ban on a network listener remain [0015_Session_Bus.md](0015_Session_Bus.md).
10. Layer duties remain [0016_Structured_Hierarchical_Subagents.md](0016_Structured_Hierarchical_Subagents.md). After the inner desktop rename, `L0` in this document means the inner desktop specified here.
11. `Fargo` is specification 0019. This document does not steal 0019.
12. Spatial encoding of nested square graphs, tiled `PTY` splits, and 0011 spatial Tech `DAG` views remains specification 0022 Clause 4.6. This document SHALL NOT restate the bisection algorithm.

## 2. Normative references

The following documents are indispensable for the application of this document. For dated references, only the edition cited applies. For undated references, the latest edition of the referenced document (including any amendments) applies.

1. RFC 2119, Key words for use in RFCs to Indicate Requirement Levels, March 1997. https://www.rfc-editor.org/rfc/rfc2119 Local path: `ref/rfc2119`
2. Semantic Versioning 2.0.0. Local path: `ref/semver`
3. [0000_spec.md](0000_spec.md), Surmount spec spec
4. [0001_DOGE.md](0001_DOGE.md), Deterministic Open Graphical Encoding, Clause 4
5. [0004_SSSSS.md](0004_SSSSS.md), Surmount Systems Smart Symbolic Supercompiler, for ownership of supercompiler delta reconciliation. This document does not restate a requirement from specification 0004.
6. [0005_CATE.md](0005_CATE.md), Concise American Technical English
7. [0007_CI.md](0007_CI.md), Continuous Integration, Clause 4.1 named Nix flake check. This document cites that clause and does not restate a requirement from specification 0007.
8. [0008_Formal_Vibefication.md](0008_Formal_Vibefication.md), Formal Vibefication
9. [0009_PDOSS.md](0009_PDOSS.md), Public Domain Open Source Software
10. [0011_Surmount_Systems_Tech_Tree.md](0011_Surmount_Systems_Tech_Tree.md), Surmount Systems Tech Tree, owner of `.sstt`
11. [0012_Majestic_Memex.md](0012_Majestic_Memex.md), Majestic Memex, owner of magic `MAJESTIC` plus byte `0x01`
12. [0015_Session_Bus.md](0015_Session_Bus.md), Session Bus, owner of the socket wire and of `fleet-probe`
13. [0016_Structured_Hierarchical_Subagents.md](0016_Structured_Hierarchical_Subagents.md), Structured Hierarchical Subagents, owner of layer duties
14. Specification 0022 Clause 4.6, spatial encoding of nested square graphs, tiled `PTY` splits, and 0011 spatial Tech `DAG` views. This document does not restate the bisection algorithm. This document does not add a Clause 12 pin for that encoding.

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
11. Persona means an agent identity the operator can select, presented as a first class object in the shell. A persona is not a layer. A persona is not `L4`. There is no `L4`.
12. Inner desktop means the `L0` `GPUI` 0.3.0 surface specified here: tiling and split native `PTY` terminals bound to specification 0015 `L1` sockets, plus Dreams, Goals, and an 0011 Tech `DAG` cockpit. `surmount-coordinator-gui` is superseded.
13. Designated relay host means the host chosen for relay transport. This document does not name that host.
14. Pinned model means a model the operator has pinned for a session. Unavailability means that model cannot serve the session at that time.
15. Fitness `F(v)` means the scored value of a candidate after hard gates `H(v)`. Hard gate `H(v)` means a gate whose value is only 0 or 1.
16. The key words MUST, MUST NOT, REQUIRED, SHALL, SHALL NOT, SHOULD, SHOULD NOT, RECOMMENDED, MAY, and OPTIONAL in this document are to be interpreted as described in RFC 2119.

## 4. Core requirements

The key words MUST, MUST NOT, REQUIRED, SHALL, SHALL NOT, SHOULD, SHOULD NOT, RECOMMENDED, MAY, and OPTIONAL in this document are to be interpreted as described in RFC 2119.

### 4.1 Rewrite on GPUI 0.3.0

A Surmount App SHALL be a clean rewrite in Rust on `GPUI` 0.3.0, dedicated under the Unlicense as specified in [0009_PDOSS.md](0009_PDOSS.md).

1. The implementation language SHALL be Rust.
2. The user interface toolkit SHALL be `GPUI` 0.3.0.
3. The app license SHALL be the Unlicense.
4. The app SHALL NOT be a `Zed` GPL fork.
5. The app SHALL NOT copy `grok-oss` source.
6. `GPUI` 0.3.0 is a named toolkit. This document SHALL NOT add a Clause 12 pin for `GPUI`.

### 4.2 Desktop shell and switcher

The app SHALL run as one instance, SHALL target Linux first, SHALL use `XDG` directories, and SHALL prefer `Wayland`. The `Meta+Alt` switcher SHALL cover `Chat`, `Code`, `Plan`, `Term`, and `Monitor`. Bare `Meta` SHALL be gated in `SurmountOS` mode when the program is compiled for that mode.

1. The app SHALL run as one instance.
2. The app SHALL target Linux first.
3. The app SHALL use `XDG` directories.
4. The app SHALL prefer `Wayland`.
5. The switcher chord SHALL be `Meta+Alt`.
6. The switcher SHALL cover `Chat`, `Code`, `Plan`, `Term`, and `Monitor`.
7. Bare `Meta` SHALL be gated in `SurmountOS` mode when the program is compiled for that mode.
8. This document SHALL NOT restate the session bus socket path.
9. This document SHALL NOT restate the session bus socket wire.
10. This document SHALL NOT name a builder host or a laptop.

### 4.3 DOGE palette

The app SHALL use the pure 3 bit `RGBCMYKW` palette from [0001_DOGE.md](0001_DOGE.md) Clause 4. Agent colors SHALL use that same palette. This document SHALL NOT add shades or alpha as extra palette colors. This document SHALL NOT replace [0001_DOGE.md](0001_DOGE.md).

1. The palette token SHALL be `RGBCMYKW`.
2. The palette SHALL have eight colors: Red, Green, Blue, Cyan, Magenta, Yellow, Black, White.
3. The letter codes SHALL be `R`, `G`, `B`, `C`, `M`, `Y`, `K`, `W`.
4. Agent colors SHALL use that same palette.
5. This document SHALL NOT add shades or alpha as extra palette colors.
6. This document SHALL NOT replace [0001_DOGE.md](0001_DOGE.md).

### 4.4 Routing of models for each session

Routing of models SHALL be explicit for each session. Cloud providers and local inference SHALL both be routing destinations. Local inference SHALL include `FastFlowLM` on a local `Ryzen` AI `NPU`. This document SHALL NOT name a GPU vendor as a pin. This document SHALL NOT add a Clause 12 pin for `FastFlowLM`.

1. Routing SHALL be explicit for each session.
2. Cloud providers SHALL be routing destinations.
3. Local inference SHALL include `FastFlowLM` on a local `Ryzen` AI `NPU`.
4. This document SHALL NOT name a GPU vendor as a pin.
5. This document SHALL NOT add a Clause 12 pin for `FastFlowLM`.

### 4.5 Three class isolation

Sessions SHALL be isolated into three classes: `Personal`, `Peer`, and `Public`.

1. The three classes SHALL be `Personal`, `Peer`, and `Public`.
2. Isolation SHALL apply to process, to permissions, and to filesystem view.
3. This document SHALL NOT collapse those three classes into one.

### 4.6 Embedded lossless memory

The app SHALL embed lossless memory as specified in [0012_Majestic_Memex.md](0012_Majestic_Memex.md). Each turn SHALL record an `OpenTimestamps` `.ots` `Merkle` attestation.

1. The app SHALL embed lossless memory as specified in [0012_Majestic_Memex.md](0012_Majestic_Memex.md).
2. Each turn SHALL record an `OpenTimestamps` `.ots` `Merkle` attestation.
3. This document SHALL NOT treat a `.sstt` Tech Tree file as a `.majestic` archive.
4. This document SHALL NOT restate a MUST or SHALL sentence from [0012_Majestic_Memex.md](0012_Majestic_Memex.md).

### 4.7 Nested square conversation view

The conversation view SHALL be nested squares that fill the plane. Drawers SHALL hold side branches and conversations about the conversation. The view SHALL support turn curation, dumps, and metrics including leaderboards.

1. Conversation turns SHALL be nested squares that fill the plane.
2. Drawers SHALL hold side branches.
3. Drawers SHALL hold conversations about the conversation.
4. The view SHALL support turn curation.
5. The view SHALL support dumps.
6. The view SHALL support metrics including leaderboards.

### 4.8 Help Me Grok and overlays

`Help Me Grok` SHALL present tutor and quiz modes. Overlays MAY show meters, dice, and stats.

1. `Help Me Grok` SHALL present a tutor mode.
2. `Help Me Grok` SHALL present a quiz mode.
3. Overlays MAY show meters.
4. Overlays MAY show dice.
5. Overlays MAY show stats.

### 4.9 Monitor grid

`Monitor` SHALL present a grid of agents, tokens, a `tokei` line of code chart, a fleet view of cloned repositories, the frozen `fleet-probe` `delta` fields, a headless `L1` daemon, streaming of tokens, and the 0015 `wire-inspector`. This document SHALL NOT restate the socket wire.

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

### 4.12 First class personas

The app SHALL present agent personas the operator can select as first class objects in the shell. A persona is not a layer. A persona is not `L4`. There is no `L4`. This document SHALL NOT invent a persona roster. When the host rules directory has files, the app SHALL fold those files into the selectable persona set. When that directory is empty, the roster is residual.

1. Personas SHALL be first class objects in the shell.
2. A persona SHALL NOT be a layer.
3. A persona SHALL NOT be `L4`.
4. There SHALL be no `L4`.
5. This document SHALL NOT invent a persona roster.
6. When the host rules directory has files, the app SHALL fold those files into the selectable persona set.
7. When the host rules directory is empty, the roster SHALL remain residual.

### 4.13 Shell engine for specification 0004 deltas

The shell SHALL present a symbolic engine that presents and routes deltas that [0004_SSSSS.md](0004_SSSSS.md) owns. Specification 0004 owns supercompiler delta reconciliation. This document names the shell engine. This document SHALL NOT restate a MUST or SHALL sentence from specification 0004.

1. The shell SHALL present and route deltas that [0004_SSSSS.md](0004_SSSSS.md) owns.
2. This document SHALL cite specification 0004 as the owner of supercompiler delta reconciliation.
3. This document SHALL NOT restate a MUST or SHALL sentence from [0004_SSSSS.md](0004_SSSSS.md).

### 4.14 Inner desktop

The inner desktop is `L0` for this specification. `L0` means this inner desktop on `GPUI` 0.3.0. The inner desktop SHALL provide tiling and split native `PTY` terminals bound to specification 0015 `L1` sockets, plus Dreams, Goals, and an 0011 Tech `DAG` cockpit. `surmount-coordinator-gui` is superseded. Nested square graphs, tiled `PTY` splits, and 0011 spatial Tech `DAG` views SHALL follow specification 0022 Clause 4.6. This document SHALL NOT restate the bisection algorithm. This document SHALL NOT add a Clause 12 pin for `GPUI`. This document SHALL NOT restate the session bus socket wire.

1. The inner desktop SHALL be `L0` for this specification.
2. The inner desktop SHALL run on `GPUI` 0.3.0.
3. The inner desktop SHALL provide tiling.
4. The inner desktop SHALL provide split native `PTY` terminals bound to specification 0015 `L1` sockets.
5. The inner desktop SHALL provide Dreams.
6. The inner desktop SHALL provide Goals.
7. The inner desktop SHALL provide an 0011 Tech `DAG` cockpit.
8. `surmount-coordinator-gui` SHALL be superseded.
9. Nested square graphs, tiled `PTY` splits, and 0011 spatial Tech `DAG` views SHALL follow specification 0022 Clause 4.6.
10. This document SHALL NOT restate the bisection algorithm.
11. This document SHALL NOT add a Clause 12 pin for `GPUI`.
12. This document SHALL NOT restate the session bus socket wire.
13. This document SHALL NOT restate layer duties from [0016_Structured_Hierarchical_Subagents.md](0016_Structured_Hierarchical_Subagents.md).

### 4.15 Transport and storage for more than one device

Transport and storage for more than one device SHALL sit behind shared traits. Backends SHALL include a designated relay host, peer to peer with post quantum cryptography, and Carbonado storage and sync. Carbonado is a storage and sync trait backend. Carbonado has no assigned specification number. This document SHALL NOT pin Carbonado as a Clause 12 pin. This document SHALL NOT name a builder host or a laptop.

1. Transport and storage for more than one device SHALL sit behind shared traits.
2. Backends SHALL include a designated relay host.
3. Backends SHALL include peer to peer with post quantum cryptography.
4. Backends SHALL include Carbonado storage and sync.
5. Carbonado SHALL be a storage and sync trait backend.
6. Carbonado SHALL have no assigned specification number.
7. This document SHALL NOT pin Carbonado as a Clause 12 pin.
8. This document SHALL NOT name a builder host or a laptop.

### 4.16 Pinned model unavailability

When a pinned model is unavailable, the app MUST NOT pause. The app SHALL fail loudly or SHALL follow deterministic routing that does not block.

1. The app MUST NOT pause when a pinned model is unavailable.
2. The app SHALL fail loudly or follow deterministic routing that does not block.

### 4.17 Local NPU inference

Local neural inference SHALL include `FastFlowLM` and `Colibri` on an `XDNA` `NPU`. Those names are product names in this document. This document SHALL NOT add a Clause 12 pin for `FastFlowLM`, `Colibri`, or `XDNA`. This document SHALL NOT name a laptop.

1. Local neural inference SHALL include `FastFlowLM`.
2. Local neural inference SHALL include `Colibri`.
3. Local neural inference SHALL run on an `XDNA` `NPU`.
4. This document SHALL NOT add a Clause 12 pin for `FastFlowLM`.
5. This document SHALL NOT add a Clause 12 pin for `Colibri`.
6. This document SHALL NOT add a Clause 12 pin for `XDNA`.
7. This document SHALL NOT name a laptop.

### 4.18 Embedded specification 0012 Memex

The app SHALL embed Majestic `Memex` as specified in [0012_Majestic_Memex.md](0012_Majestic_Memex.md). Specification 0012 owns magic `MAJESTIC` plus byte `0x01`. This document embeds that archive. This document SHALL NOT restate a MUST or SHALL sentence from specification 0012.

1. The app SHALL embed Majestic `Memex` as specified in [0012_Majestic_Memex.md](0012_Majestic_Memex.md).
2. Specification 0012 SHALL remain the owner of magic `MAJESTIC` plus byte `0x01`.
3. This document SHALL NOT restate a MUST or SHALL sentence from [0012_Majestic_Memex.md](0012_Majestic_Memex.md).

### 4.19 Fitness F(v)

Fitness `F(v)` SHALL use hard gates `H(v)` whose values are only 0 or 1. Default weights SHALL be 35 percent rule compliance, 25 percent primary source accuracy, 15 percent pollution defense on turns after turn 50, 10 percent latency, 5 percent cost, and 10 percent operator ground truth. Those six weights SHALL sum to 100 percent. Promotion SHALL require a 3 point margin. The app SHALL support live canary rollback. When scores conflict, the app SHALL add another dimension rather than collapsing those tradeoffs (`Pareto`). This document encodes both the default weighted sum and that conflict rule. The exact conflict detector is residual and is not claimed implemented.

1. Hard gates `H(v)` SHALL take only the values 0 or 1.
2. Default weight for rule compliance SHALL be 35 percent.
3. Default weight for primary source accuracy SHALL be 25 percent.
4. Default weight for pollution defense on turns after turn 50 SHALL be 15 percent.
5. Default weight for latency SHALL be 10 percent.
6. Default weight for cost SHALL be 5 percent.
7. Default weight for operator ground truth SHALL be 10 percent.
8. Those six default weights SHALL sum to 100 percent.
9. Promotion SHALL require a 3 point margin.
10. The app SHALL support live canary rollback.
11. When scores conflict, the app SHALL add another dimension rather than collapsing those tradeoffs.
12. This document SHALL encode both the default weighted sum and that conflict rule.
13. This document SHALL NOT claim that the exact conflict detector is implemented.

## 5. Conformance

A product MAY claim conformance to this specification only if it meets every MUST and SHALL clause in this document. This repository does not claim a conforming Surmount App.

Required conformance to this specification holds if and only if every item in this list holds.

1. The app is a clean Unlicense rewrite in Rust on `GPUI` 0.3.0, is not a `Zed` GPL fork, and does not copy `grok-oss` source (Clause 4.1).
2. The desktop shell runs as one instance, targets Linux first, uses `XDG` directories, prefers `Wayland`, uses the `Meta+Alt` switcher covering `Chat`, `Code`, `Plan`, `Term`, and `Monitor`, and gates bare `Meta` in `SurmountOS` mode when the program is compiled for that mode (Clause 4.2).
3. The palette is the pure 3 bit `RGBCMYKW` palette from [0001_DOGE.md](0001_DOGE.md) Clause 4 (Clause 4.3).
4. Routing of models is explicit for each session, with cloud providers and local inference including `FastFlowLM` on a local `Ryzen` `AI` `NPU` (Clause 4.4).
5. Sessions are isolated into `Personal`, `Peer`, and `Public` (Clause 4.5).
6. Embedded lossless memory follows [0012_Majestic_Memex.md](0012_Majestic_Memex.md), and each turn records an `OpenTimestamps` `.ots` `Merkle` attestation (Clause 4.6).
7. The conversation view is nested squares that fill the plane, with drawers for side branches and for conversations about the conversation, turn curation, dumps, and metrics including leaderboards (Clause 4.7).
8. `Help Me Grok` presents tutor and quiz modes, and overlays may show meters, dice, and stats (Clause 4.8).
9. `Monitor` presents agents, tokens, a `tokei` line of code chart, the fleet view, the frozen `fleet-probe` `delta` fields, a headless `L1` daemon, streaming of tokens, and the 0015 `wire-inspector`, without restating the socket wire (Clause 4.9).
10. Routine daemons start through Nix, a queue works while offline, and `Radars` is the daemon surface that wakes on `cron` (Clause 4.10).
11. The named gate cite is [0007_CI.md](0007_CI.md) Clause 4.1 plus the `justfile` remote recipe, without restating a requirement from specification 0007 (Clause 4.11).
12. Personas are first class objects in the shell, are not a layer, and are not `L4`. There is no `L4`. This document does not invent a persona roster (Clause 4.12).
13. The shell presents and routes deltas that [0004_SSSSS.md](0004_SSSSS.md) owns, without restating a requirement from specification 0004 (Clause 4.13).
14. The inner desktop is `L0` on `GPUI` 0.3.0, provides tiling and split native `PTY` terminals bound to specification 0015 `L1` sockets, plus Dreams, Goals, and an 0011 Tech `DAG` cockpit, supersedes `surmount-coordinator-gui`, and cites specification 0022 Clause 4.6 without restating the bisection algorithm (Clause 4.14).
15. Transport and storage for more than one device sit behind shared traits, with a designated relay host, peer to peer with post quantum cryptography, and Carbonado storage and sync. Carbonado is unnumbered and is not a Clause 12 pin (Clause 4.15).
16. When a pinned model is unavailable, the app does not pause, and it fails loudly or follows deterministic routing that does not block (Clause 4.16).
17. Local neural inference includes `FastFlowLM` and `Colibri` on an `XDNA` `NPU`, without a Clause 12 pin for those names (Clause 4.17).
18. The app embeds Majestic `Memex` as specified in [0012_Majestic_Memex.md](0012_Majestic_Memex.md). Specification 0012 owns magic `MAJESTIC` plus byte `0x01` (Clause 4.18).
19. Fitness `F(v)` uses hard gates `H(v)` in `{0, 1}`, default weights that sum to 100 percent, a 3 point promotion margin, live canary rollback, and the `Pareto` rule that a scoring conflict adds another dimension. The exact conflict detector is not claimed implemented (Clause 4.19).
20. This specification is number 0018 and the file name is `0018_Surmount_App.md` (Clause 1).
21. Numbered markdown remains the contract humans read. Lean spec encodings and their proofs stay in separate modules (Clause 1.2).
22. A conforming Surmount App is not claimed (Clause 1).
23. This document names no builder host and no laptop (Clause 1).

This markdown file is not itself a running app.

Optional recommendations (SHOULD, RECOMMENDED, MAY, OPTIONAL) are not required for that claim.

## 6. Residual

### 6.1 Honesty

1. A conforming Surmount App is not claimed. This repository does not claim that it ships a Surmount App.
2. This document does not claim a conforming session bus, a conforming layer tree, or a conforming Schedula.
3. Companion Lean encodings and proofs are not this specification. Those files are `lean/SurmountAppSpec.lean`, `0018_Surmount_App.lean`, `lean/Proofs_0018.lean`, and `lean/SurmountAppTests.lean`.
4. `GPUI` 0.3.0 is named. Form 1 publisher git https://github.com/zed-industries/gpui.git. Tag `v0.3.0`, commit `531fd5df2f7fb9c6f8406f885c5254dfa5755ba9`. Local path: `ref/gpui`. This document does not steal a specification number for `GPUI`.
5. `FastFlowLM` is named. Form 1 publisher git https://github.com/ROCm/FastFlowLM.git. Tag `v1.0.17`, commit `4ea2b6c71d697e6b8514b27a2c655684e220766f`. Local path: `ref/fastflowlm`. This document does not steal a specification number for `FastFlowLM`.
6. `Colibri` and `XDNA` are named. Form 1 publisher git https://github.com/SurmountSystems/colibri.git. Named default branch `main` HEAD with no tags, commit `e0db083cdc9e563e0766cc6fc661ef23c32298e0`. Local path: `ref/colibri`. This document does not add a Clause 12 pin for `XDNA`. This document does not steal a specification number for `Colibri`.
7. Carbonado is named as a storage and sync trait backend. Carbonado has no assigned number. Form 1 publisher git https://github.com/bitmask-stack/carbonado.git. Named default branch `main` HEAD with no tags, commit `9426e79f5dc4d0017d2d2da45644fcb7e713ac18`. Local path: `ref/carbonado`. Carbonado stays unnumbered.
8. The exact `F(v)` conflict detector is not claimed implemented.
9. The host rules directory `~/.grok/rules/` had no files at encode time on 20261228. This document does not invent a persona roster. The roster remains residual.
10. Fargo is specification 0019. This document does not steal 0019. Carbonado stays unnumbered.
11. Specification 0021 is residual bootstrap of this app as a standalone OS. This document does not claim that bootstrap as a product.
12. Specification 0022 is the spatial encoding this document cites for Clause 4.6. A conforming spatial encoder is not claimed.
13. This specification names no builder host and no laptop.
14. This document does not edit `AGENTS.md`, `README.md`, or the spelling list. Another specialist owns those files.
15. This document does not say that a named product never started.
16. The inner desktop, `Monitor`, `Radars`, personas, and the fitness engine are specified here. This document does not claim they are built.

### 6.2 Out of scope

1. Socket ownership, socket mode, peer checks, and the ban on a network listener remain [0015_Session_Bus.md](0015_Session_Bus.md). This document does not restate those sentences.
2. Layer duties remain [0016_Structured_Hierarchical_Subagents.md](0016_Structured_Hierarchical_Subagents.md).
3. The named gate sentences in [0007_CI.md](0007_CI.md) remain that specification. This document cites Clause 4.1 and does not copy them.
4. Supercompiler delta reconciliation sentences in [0004_SSSSS.md](0004_SSSSS.md) remain that specification. This document cites ownership and does not copy them.
5. Magic `MAJESTIC` plus byte `0x01` remains [0012_Majestic_Memex.md](0012_Majestic_Memex.md). This document cites ownership and does not copy a MUST sentence.
6. The bisection algorithm remains specification 0022. This document cites Clause 4.6 and does not copy that algorithm.
7. Opcode names are out of scope. This document does not invent them.
8. A persona roster is out of scope of this encode. This document does not invent one.

## 7. Changelog

### 0.1.0 - 20261228

This 0.1.0 dated 20261228 records the Clause 4.12 through 4.19 expansion: first class personas, the shell engine that presents and routes specification 0004 deltas, the inner desktop that supersedes `surmount-coordinator-gui`, transport and storage for more than one device behind shared traits, pinned model unavailability that never pauses, local `NPU` inference with `FastFlowLM` and `Colibri` on an `XDNA` `NPU`, embedded specification 0012 `Memex`, and fitness `F(v)` with hard gates `H(v)` in `{0, 1}`, default weights that sum to 100 percent, a 3 point promotion margin, live canary rollback, and the `Pareto` rule that a scoring conflict adds another dimension. Residual item 10 records that Fargo is specification 0019, that this document does not steal 0019, and that Carbonado stays unnumbered. Residual item 8 records that the exact `F(v)` conflict detector is not claimed implemented. Residual also records that the persona roster is residual because the host rules directory was empty at encode time, and that specification 0021 is residual bootstrap of this app as a standalone OS, not a claimed product. A conforming Surmount App is not claimed.

### 0.1.0 - 20261225

First encoding of specification 0018 with file name `0018_Surmount_App.md`. Records the Unlicense rewrite on `GPUI` 0.3.0, one instance with `XDG` directories and `Wayland` first, the `Meta+Alt` switcher, the `RGBCMYKW` palette, routing of models for each session, `3-P` isolation, embedded lossless memory with `OpenTimestamps` proofs, the nested square conversation view, `Help Me Grok`, the `Monitor` grid that consumes `fleet-probe` `delta` fields, `Radars`, and the named gate cite. A conforming Surmount App is not claimed.

No prior public release of this specification exists.

## 8. Copyright

This work is released into the public domain under the Unlicense as specified in [0009_PDOSS.md](0009_PDOSS.md). Anyone is free to copy, modify, publish, use, compile, sell, or distribute this specification, either in source code form or as a compiled binary, for any purpose, commercial or noncommercial, and by any means. See [UNLICENSE.md](UNLICENSE.md) in this repository.
