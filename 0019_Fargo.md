# Fargo

> v0.1.0 - 20261228
>
> Supply chain cooldowns and elevation of a Rust crate through LLVM IR

## 1. Scope

This document specifies Fargo, the Surmount cargo fork that enforces registry cooldowns by published time and that elevates a Rust crate into Systems Lean through LLVM IR. The contract covers the `pubtime` cooldown policy, the `FargoLlvm` elevation path, Gates A through F with the letter meanings kept by Systems Lean, the further conjunct `AbiCompat`, and the ownership encoding `BorrowOrOwned`.

This document cites [0021_Slix.md](0021_Slix.md) as the consumer of the Fargo registry cooldown contract, vendored Rust crates, and crates elevated from Rust to Systems Lean through LLVM IR, including mixed Rust and elevated builds. That file is specification 0021. This document does not edit that file. A conforming Slix is not claimed.

This specification is number 0019. The file name is `0019_Fargo.md`. This document is Fargo. Systems Lean as specified in [0002_Systems_Lean.md](0002_Systems_Lean.md) keeps the gate letter meanings and points here.

Versioning of this document SHALL follow [0000_spec.md](0000_spec.md) and Semantic Versioning 2.0.0 (SemVer). The local path for SemVer is `ref/semver`. First publication of this specification is version 0.1.0 dated 20261228. No earlier shipped version of this specification is claimed.

A conforming Fargo is not claimed. This repository does not claim that it ships a Fargo.

This document SHALL NOT name a builder host or a laptop.

Number 0005 remains Concise American Technical English as specified in [0005_CATE.md](0005_CATE.md). Number 0006 remains Recursive Self Improvement as specified in [0006_RSI.md](0006_RSI.md). This document does not steal those numbers.

The Carbonado Network Protocol has no assigned number. This document does not assign number 0019 to Carbonado, and this document does not create a Carbonado numbered file.

Concise American Technical English is specified in [0005_CATE.md](0005_CATE.md). CATE is specification 0005. CATE is not this specification.

### 1.1 Status of this document

1. This document is normative for the identity of Fargo as specification 0019, for the `pubtime` cooldown policy in Clause 4.2, for `FargoLlvm` in Clause 4.3, for Gate A in Clause 4.4, for Gate B in Clause 4.5, for Gate C in Clause 4.6, for Gate D (`LayoutCompat`) in Clause 4.7, for Gate E (`VTableCompat`) in Clause 4.8, for Gate F (product clean emit) in Clause 4.9, for `AbiCompat` in Clause 4.10, and for `BorrowOrOwned` in Clause 4.11.
2. Versioning of this document SHALL follow [0000_spec.md](0000_spec.md) (the Surmount spec spec) and Semantic Versioning 2.0.0 (SemVer). Local path for SemVer: `ref/semver`.
3. This specification is number 0019. The file name is `0019_Fargo.md`. The version line is 0.1.0 dated 20261228. No earlier shipped version of this specification is claimed.
4. Concise American Technical English (CATE) is specified in [0005_CATE.md](0005_CATE.md). CATE is specification 0005. CATE is not this specification.
5. Formal Vibefication is specified in [0008_Formal_Vibefication.md](0008_Formal_Vibefication.md). That document is specification 0008. That document is not this specification.
6. Public Domain Open Source Software is specified in [0009_PDOSS.md](0009_PDOSS.md). That document is specification 0009. That document is not this specification. Unlicense remains the license.
7. Systems Lean is specified in [0002_Systems_Lean.md](0002_Systems_Lean.md). That document is specification 0002. That document is not this specification. That document keeps the gate letter meanings.
8. This document does not steal specification numbers [0005](0005_CATE.md) through [0018](0018_Surmount_App.md).
9. This document SHALL NOT name a builder host or a laptop.
10. This document cites [0021_Slix.md](0021_Slix.md) in Clause 4.16 as the consumer of the Fargo registry cooldown contract, vendored Rust crates, and crates elevated from Rust to Systems Lean through LLVM IR, including mixed Rust and elevated builds. Clause numbers 4.1 through 4.15 stay.

### 1.2 Spec and proof (informative)

This subsection is informative. It records how this specification relates to proofs checked by machine. It is not a form rule under [0000_spec.md](0000_spec.md).

The numbered markdown is the contract humans read. The specification is also encoded in Lean as declarations of what must be true. Proofs live in a separate module. Lean proofs are not the specification. Formal Vibefication, as specified in [0008_Formal_Vibefication.md](0008_Formal_Vibefication.md), asks for that split. `lean/FargoSpec.lean`, the sibling `0019_Fargo.lean`, `lean/Proofs_0019.lean`, and `lean/FargoTests.lean` are not this specification.

1. The numbered markdown is the contract humans read.
2. `lean/FargoSpec.lean` encodes this specification as declarations of what must be true.
3. Proofs live in a separate module.
4. The sibling line encoding is `0019_Fargo.lean`.
5. `lean/Proofs_0019.lean` is the separate module named for proofs of that sibling line encoding.
6. `lean/FargoTests.lean` is the tests executable root named `fargo_tests`.
7. Lean proofs are not the specification.
8. Those companion files are not this specification.
9. A mash of spec encodings and their proofs in one module does not conform in this repository.

### 1.3 Documents this specification does not replace

1. Form rules remain [0000_spec.md](0000_spec.md). That document points at [0005_CATE.md](0005_CATE.md) for CATE. Clause 11.4 of that document requires markdown path links in this repository to resolve.
2. Digital Octal Graphical Emissive remains [0001_DOGE.md](0001_DOGE.md).
3. Systems Lean remains [0002_Systems_Lean.md](0002_Systems_Lean.md). Gate letter meanings remain that document. This document does not restate the Safe judgments.
4. Concise American Technical English remains [0005_CATE.md](0005_CATE.md).
5. Recursive Self Improvement remains [0006_RSI.md](0006_RSI.md).
6. Continuous Integration remains [0007_CI.md](0007_CI.md). This document cites that specification by clause and does not restate a requirement from it.
7. Formal Vibefication remains [0008_Formal_Vibefication.md](0008_Formal_Vibefication.md).
8. Public Domain Open Source Software remains [0009_PDOSS.md](0009_PDOSS.md). Unlicense remains the license.
9. Surmount Systems remains [0010_Surmount_Systems.md](0010_Surmount_Systems.md).
10. Surmount App remains [0018_Surmount_App.md](0018_Surmount_App.md). This document does not steal number 0018.
11. Slix remains [0021_Slix.md](0021_Slix.md). This document cites that file and does not replace that specification.

## 2. Normative references

The following documents are indispensable for the application of this specification. For undated references, the latest edition applies.

1. RFC 2119, Key words for use in RFCs to Indicate Requirement Levels, March 1997. Local path: `ref/rfc2119`.
2. Semantic Versioning 2.0.0 (SemVer). Local path: `ref/semver`.
3. Surmount specification [0000_spec.md](0000_spec.md).
4. Surmount specification [0002_Systems_Lean.md](0002_Systems_Lean.md), including Clause 3.28 (five passing modes), Clause 3.41 (`BorrowOrOwned`), Clause 3.47 (gate letter meanings), and Clause 3.13 (`LayoutCompat`, `VTableCompat`, `AbiCompat`).
5. Surmount specification [0005_CATE.md](0005_CATE.md).
6. Surmount specification [0007_CI.md](0007_CI.md).
7. Surmount specification [0008_Formal_Vibefication.md](0008_Formal_Vibefication.md).
8. Surmount specification [0009_PDOSS.md](0009_PDOSS.md).
9. Surmount specification [0010_Surmount_Systems.md](0010_Surmount_Systems.md).
10. Surmount specification [0021_Slix.md](0021_Slix.md).

## 3. Definitions

1. Fargo means the Surmount cargo fork specified by this document. The cargo package name is `fargo`. The product name is Fargo.
2. `pubtime` means the published time of a crate version on the registry that Fargo consults. The `pubtime` policy is the supply chain cooldown policy of this specification.
3. `FargoLlvm` means elevation of a Rust crate through LLVM IR, with layout compatibility and Rust trait object tables.
4. Gate A means the syntax fragment contains no `unsafe` code, or `unsafe` code is isolated behind an `OwnerHandle` interface the Safe judgments can see.
5. Gate B means every type from the Rust compiler (`rustc`) maps to Bits, an `OwnerHandle`, a `LoanHandle`, or Reject.
6. Gate C means each function passing mode maps to one of the five passing modes in [0002_Systems_Lean.md](0002_Systems_Lean.md) Clause 3.28: `CopyBits`, `MoveOwner`, `LoanShared`, `LoanMut`, and `CopyHandle`.
7. Gate D means layout compatibility. The encoding name is `LayoutCompat`.
8. Gate E means virtual table compatibility. The encoding name is `VTableCompat`.
9. Gate F means product clean emit, as C or as LLVM IR, contains no managed Lean runtime and no managed Idris runtime.
10. `AbiCompat` means binary interface compatibility. It is a further conjunct of `SafeLayout` as [0002_Systems_Lean.md](0002_Systems_Lean.md) Clause 3.13 already names.
11. `BorrowOrOwned` is either a loan or an owned copy. It is the Fargo name for the Rust standard library `enum` that holds one of those two. `BorrowOrOwned` is not `ObjectCow`. `BorrowOrOwned` is not `PageCow`. `PosixFork` is not `BorrowOrOwned`.
12. The designated builder means the remote builder a product tree names for the gate in [0007_CI.md](0007_CI.md) Clause 4.1. This specification does not name that host.
13. The key words MUST, MUST NOT, REQUIRED, SHALL, SHALL NOT, SHOULD, SHOULD NOT, RECOMMENDED, MAY, and OPTIONAL in this document are to be interpreted as described in RFC 2119.
14. Slix means the consumer specified in [0021_Slix.md](0021_Slix.md). Slix consumes the Fargo registry cooldown contract, vendored Rust crates, and crates elevated from Rust to Systems Lean through LLVM IR, including mixed Rust and elevated builds. This document does not claim a conforming Slix.

## 4. Core requirements

The keywords MUST, MUST NOT, REQUIRED, SHALL, SHALL NOT, SHOULD, SHOULD NOT, RECOMMENDED, MAY, and OPTIONAL in this document are to be interpreted as described in RFC 2119.

### 4.1 Identity, license, and claim

Fargo SHALL be specified as number 0019 with file name `0019_Fargo.md`. Important work of Fargo SHALL be dedicated under the Unlicense as specified in [0009_PDOSS.md](0009_PDOSS.md).

1. This specification SHALL be number 0019.
2. The file name SHALL be `0019_Fargo.md`.
3. The product name SHALL be Fargo.
4. The license of important work of Fargo SHALL be the Unlicense.
5. Authors MUST NOT claim this repository ships a Fargo.
6. A conforming Fargo is not claimed.
7. Authors MUST NOT write that Fargo never started.

### 4.2 `pubtime` cooldown policy

Fargo SHALL enforce a supply chain cooldown keyed on `pubtime`. A crate version MUST NOT become eligible until its published time plus the configured cooldown duration has passed.

1. `pubtime` SHALL mean the published time of that crate version on the registry Fargo consults.
2. The cooldown duration MUST be greater than zero.
3. A cooldown duration of zero does not conform.
4. This specification does not invent a shipped default duration. The duration is behavior the implementation defines and MUST be recorded where Fargo is configured.
5. Fargo MUST NOT fetch the live crates.io index in order to skip that wait.
6. Fargo MUST NOT copy a crates.io crate tree into a product tree, a `patches` directory, or a `third_party` directory in order to skip that wait or to loosen a pin.
7. A yanked crate version MUST remain ineligible regardless of `pubtime`.
8. `cargo audit` is the start of a security pass, not the end. Yanked crates, `RUSTSEC` pages, and public vulnerability records remain in scope.
9. Test dependencies and build dependencies SHALL be treated as supply chain. A finding is not out of scope because the crate is only a test helper.
10. The `Menhera` crates.io cooldown proxy is informative prior art. This document does not add a Clause 12 pin for that proxy.
11. Postcard is a Form 1 pin at `ref/postcard`. This document does not own adding that pin.

### 4.3 `FargoLlvm` elevation

`FargoLlvm` SHALL mean elevation of a Rust crate through LLVM IR. The path SHALL carry layout compatibility and Rust trait object tables.

1. `FargoLlvm` SHALL elevate a Rust crate through LLVM IR.
2. That elevation SHALL include layout compatibility.
3. That elevation SHALL include Rust trait object tables.
4. `FargoLlvm` is a named profile of Systems Lean as [0002_Systems_Lean.md](0002_Systems_Lean.md) Clause 3.30 item 3 already names. This document owns the numbered specification for Fargo. That document keeps the gate letter meanings.
5. Elevation of these gates in the `fargo` fork is not claimed implemented.
6. This clause does not make Fargo run cargo as a proof that a gate succeeded.
7. Form 1 pins of Lean 4, CompCert, Idris 2, and Rust live in the Systems Lean product tree. This specifications repository MUST NOT copy those trees into this repository's `ref/`.

### 4.4 Gate A

Gate A SHALL hold only when the syntax fragment contains no `unsafe` code, or when `unsafe` code is isolated behind an `OwnerHandle` interface the Safe judgments can see.

1. A fragment with no `unsafe` code meets Gate A on this item.
2. A fragment whose `unsafe` code is isolated behind `OwnerHandle` meets Gate A on this item.
3. A fragment whose `unsafe` code is not isolated behind `OwnerHandle` does not meet Gate A.
4. Gate A is not by itself Safe (Clause 4.12).

### 4.5 Gate B

Gate B SHALL hold only when every type from the Rust compiler (`rustc`) maps to Bits, an `OwnerHandle`, a `LoanHandle`, or Reject.

1. A `rustc` type that maps to Bits meets this item for that type.
2. A `rustc` type that maps to `OwnerHandle` meets this item for that type.
3. A `rustc` type that maps to `LoanHandle` meets this item for that type.
4. A `rustc` type that maps to Reject meets this item for that type by refusal.
5. A `rustc` type that maps to none of those four does not meet Gate B.
6. This document MUST name not all of `rustc` as the `rustc` bound. Rust that Fargo cannot encode stays outside the encoded fragment for that crate.

### 4.6 Gate C

Gate C SHALL hold only when each function passing mode maps to one of the five passing modes in [0002_Systems_Lean.md](0002_Systems_Lean.md) Clause 3.28.

1. The five passing modes SHALL be `CopyBits`, `MoveOwner`, `LoanShared`, `LoanMut`, and `CopyHandle`.
2. No sixth passing mode is permitted.
3. A missing framing mode is the named stash. It is not a sixth passing mode.
4. This document does not restate the Safe judgments of [0002_Systems_Lean.md](0002_Systems_Lean.md).

### 4.7 Gate D (`LayoutCompat`)

Gate D SHALL mean `LayoutCompat`. Layout compatibility SHALL hold for every type that crosses a binary interface or is stored in a structure Fargo emits.

1. The encoding name for Gate D SHALL be `LayoutCompat`.
2. Gate D SHALL apply to every type that crosses a binary interface Fargo emits.
3. Gate D SHALL apply to every type stored in a structure Fargo emits.
4. Structure padding SHALL use C representation first. A Rust representation is a second fragment only when tests exist.
5. CompCert does not prove layout compatibility against `rustc`. That layout obligation is the LLVM and Fargo path.
6. A proof hole written as `sorry` on Gate D MUST NOT be described as success.

### 4.8 Gate E (`VTableCompat`)

Gate E SHALL mean `VTableCompat`. Virtual table compatibility SHALL hold for every trait object Fargo emits.

1. The encoding name for Gate E SHALL be `VTableCompat`.
2. Gate E SHALL apply to every trait object Fargo emits.
3. Rust trait object tables travel with `FargoLlvm`.
4. Default fat pointer fields of a trait object remain residual correspondence. They are not a finished isomorphism.
5. A proof hole written as `sorry` on Gate E MUST NOT be described as success.

### 4.9 Gate F (product clean emit)

Gate F SHALL mean product clean emit. Product clean emit, as C or as LLVM IR, SHALL contain no managed Lean runtime and no managed Idris runtime.

1. Gate F emit MAY be C.
2. Gate F emit MAY be LLVM IR.
3. Gate F emit MUST NOT contain a managed Lean runtime.
4. Gate F emit MUST NOT contain a managed Idris runtime.
5. Product clean is not hosted, is not ISO freestanding by itself, is not bare metal, and is not the Rust attribute `no_std`.
6. A proof hole written as `sorry` on Gate F MUST NOT be described as success.

### 4.10 `AbiCompat`

`AbiCompat` SHALL remain the further conjunct already named in [0002_Systems_Lean.md](0002_Systems_Lean.md) Clause 3.13.

1. `SafeLayout` means `LayoutCompat` holds for the program.
2. Where a Fargo gate applies, `VTableCompat` and `AbiCompat` are further conjuncts.
3. A claim of LLVM fragment compatibility (`IrFragCompat`) is not claimed proved by this document.
4. This document does not reassign the Gate letters. Gate D remains `LayoutCompat`. Gate E remains `VTableCompat`. Gate F remains product clean emit.

### 4.11 `BorrowOrOwned`

`BorrowOrOwned` SHALL be the linear ownership encoding for a loan or an owned copy.

1. `BorrowOrOwned` SHALL be either a loan or an owned copy.
2. `BorrowOrOwned` SHALL be the Fargo name for the Rust standard library `enum` that holds one of those two.
3. Rust `Cow` maps to `BorrowOrOwned`.
4. Copy on write that Fargo lowers SHALL become `BorrowOrOwned` unless uniqueness tests exist.
5. `BorrowOrOwned` MUST NOT be treated as `ObjectCow`.
6. `BorrowOrOwned` MUST NOT be treated as `PageCow`.
7. `PosixFork` MUST NOT be treated as `BorrowOrOwned`.
8. `ObjectCow`, `PageCow`, and `BorrowOrOwned` SHALL stay distinct.

### 4.12 Gate A only is not Safe

A crate that meets Gate A and does not meet Gate D, Gate E, and Gate F is not Safe.

1. Gate A alone MUST NOT be called Safe.
2. If a note names a crate gate, it MUST name the highest completed gate.
3. This document states what a gate MUST prove. This clause does not make Fargo run cargo.
4. Correspondence MUST be in place before any isomorphism claim, as [0002_Systems_Lean.md](0002_Systems_Lean.md) Clause 3.32 already requires.

### 4.13 Correspondence before isomorphism

Correspondence is a map from judgments on a named fragment to Safe judgments, together with a map back. An isomorphism on a fragment is the further claim that both maps are total on that fragment and compose to identity.

1. Correspondence MUST be stated before any isomorphism claim.
2. Until both maps are total on that fragment and compose to identity, text MUST say correspondence of judgments on the fragment and MUST NOT call the maps an isomorphism.
3. Rust `Box` maps to `UniqueBlock`. `Rc` and `Arc` map to a shared owner that already has a header. `Vec` is a `UniqueBlock` buffer whose length and capacity are Bits. Those maps are correspondence and are not a finished isomorphism.

### 4.14 Named gate cite

The named gate for this specifications repository is the Nix flake check in [0007_CI.md](0007_CI.md) Clause 4.1. The `justfile` remote recipe is the convenience path that runs that same gate on the designated builder. This document does not restate a requirement from specification 0007.

1. Authors SHALL cite [0007_CI.md](0007_CI.md) Clause 4.1 for the named Nix flake check.
2. Authors SHALL treat the `justfile` remote recipe as the convenience path for that same gate on the designated builder.
3. This document SHALL NOT restate a MUST or SHALL sentence from [0007_CI.md](0007_CI.md).
4. This document SHALL NOT name the builder host.

### 4.15 Host lock

This document SHALL NOT name a builder host or a laptop.

1. This document names no builder host.
2. This document names no laptop.
3. The designated builder remains unnamed here.

### 4.16 Slix consumes Fargo surfaces

[0021_Slix.md](0021_Slix.md) is the consumer of the Fargo surfaces named in this clause. This document cites that file. This document does not edit that file. Gates A through F keep the clause numbers already assigned in Clauses 4.4 through 4.9. A conforming Fargo is not claimed. A conforming Slix is not claimed.

1. Specification 0021 consumes the registry cooldown contract in Clause 4.2. A crate version that is still inside the cooldown MUST be refused. That refusal is a Fargo contract. Specification 0021 consumes that refusal and does not replace it.
2. Specification 0021 consumes vendored Rust crates under the same cooldown. A vendored crate does not become eligible early because it was copied into a tree. Copying a crates.io tree in order to skip the wait still does not conform (Clause 4.2).
3. Specification 0021 consumes crates elevated from Rust to Systems Lean through LLVM IR under Clause 4.3. That elevation is not claimed implemented.
4. Specification 0021 consumes a build that mixes Rust crates with crates elevated through LLVM IR. The cooldown refusal in item 1 applies to each Rust crate in that mix.
5. This clause does not assign number 0019 to the Carbonado Network Protocol. Carbonado has no assigned number.
6. This clause does not reopen Gates A through F. Gate D remains `LayoutCompat`. Gate E remains `VTableCompat`. Gate F remains product clean emit.
7. This document does not edit `0021_Slix.md`. The cite of this specification inside that file is not written here.

## 5. Conformance

A product MAY claim conformance to this specification only if it meets every MUST and SHALL clause in this document. This repository does not claim a conforming Fargo.

Required conformance to this specification holds if and only if every item in this list holds.

1. This specification is number 0019 and the file name is `0019_Fargo.md` (Clause 4.1).
2. Important work of Fargo is dedicated under the Unlicense as specified in [0009_PDOSS.md](0009_PDOSS.md) (Clause 4.1).
3. The `pubtime` cooldown policy holds: published time plus a positive duration, no skip by fetching crates.io, no copy of a crates.io tree to skip the wait, yanked versions ineligible (Clause 4.2).
4. `FargoLlvm` elevates a Rust crate through LLVM IR with layout compatibility and Rust trait object tables (Clause 4.3).
5. Gate A holds only when there is no `unsafe` code, or when `unsafe` code is isolated behind `OwnerHandle` (Clause 4.4).
6. Gate B maps every `rustc` type to Bits, `OwnerHandle`, `LoanHandle`, or Reject (Clause 4.5).
7. Gate C maps each passing mode to `CopyBits`, `MoveOwner`, `LoanShared`, `LoanMut`, or `CopyHandle` (Clause 4.6).
8. Gate D is `LayoutCompat` (Clause 4.7).
9. Gate E is `VTableCompat` (Clause 4.8).
10. Gate F is product clean emit as C or LLVM IR with no managed Lean runtime and no managed Idris runtime (Clause 4.9).
11. `AbiCompat` remains the further conjunct named in [0002_Systems_Lean.md](0002_Systems_Lean.md) Clause 3.13 (Clause 4.10).
12. `BorrowOrOwned` is the linear ownership encoding for a loan or an owned copy, and is not `ObjectCow`, `PageCow`, or `PosixFork` (Clause 4.11).
13. A crate that meets only Gate A is not Safe (Clause 4.12).
14. Correspondence is stated before any isomorphism claim (Clause 4.13).
15. The named gate cite is [0007_CI.md](0007_CI.md) Clause 4.1 plus the `justfile` remote recipe, without restating a requirement from specification 0007 (Clause 4.14).
16. Numbered markdown remains the contract humans read. Lean spec encodings and their proofs stay in separate modules (Clause 1.2).
17. A conforming Fargo is not claimed (Clause 1).
18. This document names no builder host and no laptop (Clause 4.15).
19. Specification 0021 consumes the Fargo registry cooldown contract, vendored Rust crates, and crates elevated from Rust to Systems Lean through LLVM IR, including mixed Rust and elevated builds, and a crate version still inside the cooldown is refused (Clause 4.16).

This markdown file is not itself a running Fargo.

Optional recommendations (SHOULD, RECOMMENDED) do not break conformance when unmet.

## 6. Residual

This section is normative for residual honesty of this document. Silence about an unpublished specification, an unassigned number, an unimplemented requirement, or an out of scope item named in this document is nonconforming for this specification as a document. Naming a file only in Scope is not the residual record. This clause is the residual record for this specification.

### 6.1 What remains unfinished

1. A conforming Fargo is not claimed.
2. Elevation of Gates A through F in the `fargo` fork is not claimed implemented.
3. Companion Lean encodings and proofs are not this specification. `lean/FargoSpec.lean`, `0019_Fargo.lean`, `lean/Proofs_0019.lean`, and `lean/FargoTests.lean` are the Formal Vibefication split for this specification.
4. The flake check named `fargo_tests` is named by another specialist. This document does not edit `flake.nix`.
5. This document does not invent cited pairs for specification 0019 in `SpecInteractions`. Other specialists inspect that trio.
6. The `Menhera` crates.io cooldown proxy is named here as informative prior art and is not a Clause 12 pin.
7. Lean 4, CompCert, Idris 2, and Rust remain Form 1 pins of the Systems Lean product tree. This document does not copy those trees into this repository's `ref/`.
8. `Aeneas`, `Charon`, and `Hax` are preferred extractors for safe fragments. This specifications repository does not implement those extractors.
9. Proofs of Gate D, Gate E, and Gate F MAY lag. A proof hole is not a record that a gate succeeded.
10. Default fat pointer fields of a trait object remain residual correspondence.
11. `IrFragCompat` is not claimed proved.
12. The cooldown duration is behavior the implementation defines and is not a shipped default in this document.
13. Carbonado has no assigned number. This document does not create a file for Carbonado.
14. This specification names no builder host and no laptop.
15. This document does not edit `AGENTS.md`, `README.md`, or the spelling list. Another specialist owns those files.
16. Postcard is a Form 1 pin at `ref/postcard` (tag `postcard/v1.2.0`, lightweight commit `f02e1047fb7fcab023000aa63ffca06fea44836e`). This document does not own adding that pin.
17. This document does not say that a named product never started.
18. [0002_Systems_Lean.md](0002_Systems_Lean.md) points at `0019_Fargo.md`. A conforming Fargo is still not claimed.
19. This document cites [0021_Slix.md](0021_Slix.md) and does not edit that file. A conforming Slix is not claimed. A conforming Fargo is not claimed. The cite of this specification inside that file is not written here.

### 6.2 Out of scope

1. Safe judgments, multiplicities, and the emit split remain [0002_Systems_Lean.md](0002_Systems_Lean.md). This document cites gate letters and does not copy those sentences.
2. The named gate sentences in [0007_CI.md](0007_CI.md) remain that specification. This document cites Clause 4.1 and does not copy them.
3. Opcode names are out of scope. This document does not invent them.
4. CompactSize proofs remain Form 1 `ref/btc-verified`. This document does not edit that pin.
5. A Unix file lock on a builder wait path is out of scope for this specification.
6. Store objects, derivation records, and an operating system image remain [0021_Slix.md](0021_Slix.md). This document cites the Fargo surfaces that specification consumes and does not copy those sentences.

## 7. Changelog

### 0.1.0 - 20261228

First encoding of specification 0019 with file name `0019_Fargo.md`. Records the `pubtime` supply chain cooldown policy, `FargoLlvm` elevation of a Rust crate through LLVM IR, Gates A through F with Gate D as `LayoutCompat`, Gate E as `VTableCompat`, and Gate F as product clean emit, the further conjunct `AbiCompat`, and linear `BorrowOrOwned`. A conforming Fargo is not claimed.

No prior public release of this specification exists.

### 0.1.0 - 20261230

Additive cite dated 20261230. This document cites [0021_Slix.md](0021_Slix.md) as the consumer of the Fargo registry cooldown contract, vendored Rust crates, and crates elevated from Rust to Systems Lean through LLVM IR, including mixed Rust and elevated builds. Clause numbers 4.1 through 4.15 stay. A conforming Fargo is not claimed.

## 8. Copyright

This work is released into the public domain under the Unlicense as specified in [0009_PDOSS.md](0009_PDOSS.md). Anyone is free to copy, modify, publish, use, compile, sell, or distribute this specification, either in source code form or as a compiled binary, for any purpose, commercial or noncommercial, and by any means. See [UNLICENSE.md](UNLICENSE.md) in this repository.
