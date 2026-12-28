# Analytical Engine

> v0.1.0 - 20261228
>
> Research and design exploration of `Babbage`'s Analytical Engine and of modern manufacturing feasibility

## 1. Scope

This document specifies the Analytical Engine as a research and design exploration. It records historical architecture, named operations from verified sources, open problems, and a modern manufacturing comparison. A conforming Analytical Engine is not claimed. This repository does not claim that it ships a conforming engine, reconstruction, or modern build.

This specification is number 0023. The file name is `0023_Analytical_Engine.md`.

Versioning of this document SHALL follow [0000_spec.md](0000_spec.md) and Semantic Versioning 2.0.0 (SemVer). The local path for SemVer is `ref/semver`. First publication of this specification is version 0.1.0 dated 20261228. No earlier shipped version of this specification is claimed.

This document records research and design exploration from a 2026-12-28 voice session with `Naksh`. It is not a product claim.

This document SHALL specify architecture in enough detail to assess modern build feasibility, part count, a tolerance budget, and cost using today's manufacturing. Those assessments SHALL be labeled as this specification's exploration.

This document SHALL NOT name a builder host or a laptop.

The Carbonado Network Protocol has no assigned number. This document does not assign number 0023 to fargo or to Carbonado, and this document does not create a file for either.

Concise American Technical English is specified in [0005_CATE.md](0005_CATE.md). CATE is specification 0005. CATE is not this specification.

Chemical computing specifications are later, unpublished, and unnumbered here. This document SHALL NOT invent specification number 0024. This document SHALL NOT create a numbered file for chemical computing.

### 1.1 Status of this document

1. This document is normative for the architecture enumeration in Clause 4.10, for data representation in Clause 4.11, for named operations in Clause 4.12, for open problems in Clause 4.13, for the source table in Clause 4.9, for feasibility labels in Clause 4.14, and for accompanying tooling in Clause 4.15.
2. Versioning of this document SHALL follow [0000_spec.md](0000_spec.md) (the Surmount spec spec) and Semantic Versioning 2.0.0 (SemVer). Local path for SemVer: `ref/semver`.
3. This specification is number 0023. The file name is `0023_Analytical_Engine.md`. The version line is 0.1.0 dated 20261228. No earlier shipped version of this specification is claimed.
4. Concise American Technical English (CATE) is specified in [0005_CATE.md](0005_CATE.md). CATE is specification 0005. CATE is not this specification.
5. Formal Vibefication is specified in [0008_Formal_Vibefication.md](0008_Formal_Vibefication.md). That document is specification 0008. That document is not this specification.
6. Public Domain Open Source Software is specified in [0009_PDOSS.md](0009_PDOSS.md). That document is specification 0009. That document is not this specification. Unlicense remains the license.
7. The Unlicense text is [UNLICENSE.md](UNLICENSE.md) in this repository. That file is not this specification.
8. Draconian Spatial Encoding is specified in [0022_Draconian_Spatial_Encoding.md](0022_Draconian_Spatial_Encoding.md). That document is specification 0022. That document is not this specification.
9. Clauses 4.1 through 4.8 are informative background. They SHALL NOT be read as a claim that a conforming engine was completed, is claimed, or is shipped.
10. The first publication of this specification is version 0.1.0 dated 20261228.

### 1.2 Spec and proof (informative)

This subsection is informative. It records how this specification relates to proofs checked by machine. It is not a form rule under [0000_spec.md](0000_spec.md).

The numbered markdown is the contract humans read. This specification has a sibling line encoding `0023_Analytical_Engine.lean`. Proofs of that encoding live in `lean/Proofs_0023.lean`. There is no meaning model Spec module. There is no `lean/AnalyticalEngineSpec.lean`. There is no `lean/AnalyticalEngineTests.lean`. Lean proofs are not the specification. Formal Vibefication, as specified in [0008_Formal_Vibefication.md](0008_Formal_Vibefication.md) and as stated by `Keagan` McLelland (Proof of Keags), asks that numbered markdown remain the contract humans read and that Lean proofs are not the specification. This document does not add a meaning model.

Canonical pages:

1. Formal Vibefication (2026-05-12) - https://proofofkeags.com/research/2026-05-12-formal-vibefication.html
2. Taking "Don't Trust. Verify." Seriously (2026-07-20) - https://proofofkeags.com/research/2026-07-20-taking-dont-trust-verify-seriously.html

1. The numbered markdown is the contract humans read.
2. The sibling line encoding is `0023_Analytical_Engine.lean`.
3. `lean/Proofs_0023.lean` is the separate module named for proofs of that sibling line encoding.
4. There is no `lean/AnalyticalEngineSpec.lean`.
5. There is no `lean/AnalyticalEngineTests.lean`.
6. Lean proofs are not the specification.
7. No Lean meaning model beyond line encoding is claimed.

### 1.3 Documents this specification does not replace

This document SHALL NOT replace [0000_spec.md](0000_spec.md). This document SHALL NOT replace [0005_CATE.md](0005_CATE.md). This document SHALL NOT replace [0008_Formal_Vibefication.md](0008_Formal_Vibefication.md). This document SHALL NOT replace [0009_PDOSS.md](0009_PDOSS.md). This document SHALL NOT replace [0022_Draconian_Spatial_Encoding.md](0022_Draconian_Spatial_Encoding.md). This document does not steal specification numbers [0005_CATE.md](0005_CATE.md) through [0022_Draconian_Spatial_Encoding.md](0022_Draconian_Spatial_Encoding.md). Number 0023 is this specification.

## 2. Normative references

1. RFC 2119, Key words for use in RFCs to Indicate Requirement Levels, March 1997. Local path: `ref/rfc2119`.
2. Semantic Versioning 2.0.0. Local path: `ref/semver`.
3. [0000_spec.md](0000_spec.md), Surmount spec spec.
4. [0005_CATE.md](0005_CATE.md), Concise American Technical English.
5. [0008_Formal_Vibefication.md](0008_Formal_Vibefication.md), Formal Vibefication.
6. [0009_PDOSS.md](0009_PDOSS.md), Public Domain Open Source Software.
7. [UNLICENSE.md](UNLICENSE.md), Unlicense text.

## 3. Definitions

1. The Analytical Engine means the later general purpose mechanical computer designed by `Charles` `Babbage` from about 1833 or 1834 until `Babbage`'s death in 1871. It is not the Difference Engine. The living Wikipedia title is Analytical engine, not `Analytic_Engine`. Authors MUST NOT treat Wikipedia as a primary source.
2. The Difference Engine means `Babbage`'s earlier special purpose mechanical calculator for polynomial tables, designed about 1822 or 1823 and abandoned in 1842.
3. Mill means the engine's arithmetic mechanism. Authors MUST NOT encode `ALU` as a `Babbage` historical term. A modern commentary MAY note `ALU` as a later analogy.
4. Store means the engine's variable memory of number columns.
5. Control and sequencing means the mechanisms that order operations, including card readers and combinatorial cards.
6. Input and output means number cards, print apparatus, and related apparatus.
7. A `Jacquard` inspired card reader means a reader of pasteboard cards in the manner of a `Jacquard` loom.
8. Operation cards, variable cards, and number cards are the three card types named in verified sources. Authors SHALL record three readers, one per card type.
9. `run-up` means overflow or sign detection on a column, as verified sources use that term.
10. Anticipating carriage means `Babbage`'s simultaneous carry mechanism.
11. Stepping up and stepping down mean decimal place shift, as verified sources use those terms.
12. This specification's exploration means an arithmetic product, a tolerance stack, a cost comparison, or a feasibility remark that this document computes or proposes. It is not a published forecast of `Tesla`, `Figure`, `Nabtesco`, `McKinsey`, or `Swade`.
13. The key words MUST, MUST NOT, REQUIRED, SHALL, SHALL NOT, SHOULD, SHOULD NOT, RECOMMENDED, MAY, and OPTIONAL in this document are to be interpreted as described in RFC 2119.

## 4. Core clauses

The keywords MUST, MUST NOT, REQUIRED, SHALL, SHALL NOT, SHOULD, SHOULD NOT, RECOMMENDED, MAY, and OPTIONAL in this document are to be interpreted as described in RFC 2119.

### 4.1 Informative background: Difference Engine and Analytical Engine

The Difference Engine is a special purpose mechanical calculator for polynomial tables. Design work is dated about 1822 or 1823. The project was abandoned in 1842. `Babbage` did not complete a Difference Engine.

The Analytical Engine is a later general purpose mechanical computer. Design work is dated about 1833 or 1834 and continues until `Babbage`'s death in 1871. `Babbage` did not complete an Analytical Engine. A small trial mill was begun in metal a few years before 1871. That trial mill is not a completed engine.

Authors SHALL record those dates as background. Authors MUST NOT claim that `Babbage` completed either engine.

### 4.2 Informative: Henry Prevost Babbage mill

`Henry` `Prevost` `Babbage` (`HPB`) built a mill from his father's drawings. Work in metal is dated 1880 to 1910. `HPB` described the mill in Monthly Notices of the Royal Astronomical Society volume 70 (1910), pages 517 to 526, with errata at page 645. `Fourmilab` hosts a transcription at https://www.fourmilab.ch/babbage/hpb1910.html . This document does not add a Clause 12 pin for `Fourmilab`.

That mill performed addition, subtraction, multiplication, and division. It used anticipating carriage. It used `run-up` as overflow or sign. It used sign wheels. It is a mill, not a completed Analytical Engine with store, control, and card readers.

### 4.3 Informative: BAAS 1878

The British Association for the Advancement of Science (`BAAS`) reported against constructing the Analytical Engine in 1878. `Fourmilab` hosts a transcription at https://www.fourmilab.ch/babbage/baas.html . This document does not add a Clause 12 pin for `Fourmilab`.

### 4.4 Informative: Doron Swade and Difference Engine No. 2

`Doron` `Swade` led the Science Museum build of Difference Engine No. 2 (`DE2`). The Computer History Museum sequel page records about 8,000 parts, about 5 tons, and a seventeen year project. The Centre for Computing History `Swade` page records about 8,000 parts, about 5 tons, and an eighteen year project. Authors SHALL encode both durations. Authors MUST NOT collapse 17 years and 18 years into one figure.

The Computer History Museum sequel page records that Victorian precision was not the limiting reason `DE2` would have failed. Authors MUST NOT encode a `Swade` sentence that punch card logic is trivial.

`John` Graham-Cumming recorded a 2010 conversation with `Swade` at https://blog.jgc.org/2010/09/quick-chat-with-doron-swade.html . That page records a late 1980s `DE2` floor of about 250,000 GBP. That page records a 3D physics simulation first approach for any Analytical Engine build, because `Babbage`'s plans are incomplete and exist in multiple versions.

`Swade`'s Dartmouth lecture titled Mission Impossible: Constructing Charles Babbage's Analytical Engine, uploaded 2012-08-28, living YouTube identifier `FFUuN-ZRLz8` at https://www.youtube.com/watch?v=FFUuN-ZRLz8 , estimates 50,000 to 80,000 parts and about 170 years of construction for an Analytical Engine. Authors SHALL record those figures as a lecture estimate. Authors MUST NOT treat them as a bill of materials or as a studied construction schedule. The drawings are incomplete. Identifier `lnFe4UUE4KM` is not the living lecture identifier.

### 4.5 Informative: Plan 28

`Plan 28` is a project to understand and, if possible, build an Analytical Engine from `Babbage`'s plans. `John` Graham-Cumming announced the campaign in October 2010. The May 2016 Computer Conservation Society report by `Swade` records that incomplete drawings across decades do not reverse engineer a consistent machine. Indexed addressing of the store, and the related relative addressing discussion for Note G, is dated October 2016, not May 2016. Authors SHALL keep that split. Whether a consistent design can be reconstructed remains open.

`Plan 28` Winter 2021 records square root as a Great Operation. Authors MAY record that name. Authors MUST NOT invent a historical opcode for it.

### 4.6 Informative: Ada Lovelace

`Ada` `Lovelace` translated `Luigi` `Menabrea`'s Sketch of the Analytical Engine and added notes. Note G describes `Bernoulli` numbers. That note is a program for the Analytical Engine as `Lovelace` understood the engine. It is not a claim that the engine was built.

`Allan` G. `Bromley` published papers on `Babbage`'s engines. `Raul` `Rojas` published How Charles Babbage Invented the Computer as arXiv 2311.04371. Those are secondary scholarly sources. Wikipedia is not a primary source.

### 4.7 Informative: Phillips Machine

The Phillips Machine, also named `MONIAC` (Monetary National Income Analogue Computer), is a 1949 hydraulic analogue of a national economy. The Centre for Computing History records a date of 29 November 1949. That page does not state a cost of 400 GBP. That page does not state a count of twelve to fourteen machines. Wikipedia, Engineering New Zealand, and the Science Museum Group record about 400 GBP and about twelve to fourteen machines. Authors SHALL keep that split. `Perspex` tanks and colored water are analogue computing, not a `Babbage` mill.

### 4.8 Informative: modern manufacturing

This clause is informative for quoted figures. Labels that a product is this specification's exploration are normative in Clause 4.14.

`Tesla` `Optimus` is a humanoid robot program. `Tesla`'s Q1 2026 Update PDF, recovered from https://electrek.co/wp-content/uploads/sites/3/2026/04/TSLA-Q1-2026-Update.pdf , states:

```
Preparations for our first large-scale Optimus factory will begin shortly in Q2. The first-generation line, designed for 1 million robots a year, will replace the Model S and Model X lines in Fremont. We are also preparing Gigafactory Texas for the second-generation line, which is being designed for long-term annual production capacity of 10 million robots.
```

Those figures are design capacities. They are not units built. Surrounding prose SHALL say first generation line and second generation line.

A `McKinsey` article at https://www.mckinsey.com/industries/industrials/our-insights/turning-humanoid-supply-chain-constraints-into-billion-dollar-wins records actuators as 40 to 60 percent of a humanoid bill of materials. The same article records a gearbox as 30 to 50 percent of actuator cost. A search snippet of that page records:

```
Tesla's Optimus, for example, has 28 joint actuators in its body, plus 50 additional actuators in its Gen 3 hands.
```

The same snippet records:

```
There is no equivalent of an "engine supplier" for humanoid actuators. Instead, the industry remains in a premodular phase, with each leading project resorting to custom development.
```

A direct HTML fetch of that `McKinsey` URL failed on 2026-12-28. The 28 plus 50 sentence is encoded as verified `McKinsey` recovered from a search snippet of the named URL.

`Elon` `Musk`, in a 2026-03-03 conversation published by `All-In`, said:

```
With Optimus, there is no supply chain. We've had to build up a supply chain in its entirety or in-house the production.
```

`Figure` AI published Figure 03 at https://www.figure.ai/news/introducing-figure-03 and `BotQ` at https://www.figure.ai/news/botq . `BotQ`'s first generation manufacturing line is capable of manufacturing up to 12,000 humanoids per year as a design capacity. The Figure 03 page records:

```
Figure chose to vertically integrate across many critical module builds including actuators, batteries, sensors, structures, and electronics, all of which were designed completely in-house.
```

The `BotQ` page records:

```
We made the decision to focus heavily on the assembly of our core technology in-house (actuators, hands, batteries, final assembly) and when needed, leverage outside vendors for piece part manufacturing.
```

Surrounding prose SHALL say designed and assembled inside the company. Surrounding prose SHALL say piece part manufacturing with outside vendors. The Figure 03 page records Helix 2.3x faster inference and a 2.5x improvement in vision and language action. Authors SHALL record both Helix figures. Authors MUST NOT collapse 2.3x and 2.5x into one figure. The Figure 03 page records a 9 kg battery. The Figure 03 page records hands with 16 degrees of freedom. The Figure 03 page records:

```
~90% of the robot's parts are now manufactured in-house at BotQ.
```

Surrounding prose SHALL say about 90 percent of parts at `BotQ`. The `BotQ` page records a first production robot in August 2025. The Figure 03 page records actuators that can perform at 2x faster speeds. A 100,000 robot figure on those pages is an expectation of infrastructure or a four year goal. It is not a 2026 output claim.

`Nabtesco` FY2024/Q4 precision reduction gear capacity is 1.15 million units per year globally, recovered from https://www.nabtesco.com/en/news/20250219-16205/ : `Tsu` 890 thousand, `Changzhou` 170 thousand, `Hamamatsu` 90 thousand. A future plan figure of 2.26 million is a plan, not an achieved capacity. Authors MUST NOT encode 2 million as achieved.

Germany's Federal Cartel Office (`Bundeskartellamt`) published a 2026-12-23 press release on `EMAG` and `Tesla`. The official German release does not print case number `B5-132/26` and does not name `Optimus`. Journalism at `Heise` and `TeslAnt` reports case number `B5-132/26`. Authors SHALL keep that split. The Amt text, paraphrased in ASCII, says the `Tesla` group uses these machines to make parts for its products, including production of humanoid robots.

### 4.9 Source table

Authors SHALL record the following source table. The table SHALL separate verified primary sources, verified secondary sources pending a transcript, and still unverified items.

1. Verified primary
	a. `Swade` 2012 Dartmouth lecture titled Mission Impossible: Constructing Charles Babbage's Analytical Engine, living identifier `FFUuN-ZRLz8`: 50,000 to 80,000 parts and about 170 years as a lecture estimate. Identifier `lnFe4UUE4KM` did not match.
	b. `Tesla` Q1 2026 Update PDF: Fremont first generation line designed for 1 million robots a year; Texas second generation line designed for 10 million robots a year.
	c. `Nabtesco` FY2024/Q4: 1.15 million precision reduction gears per year (`Tsu` 890 thousand, `Changzhou` 170 thousand, `Hamamatsu` 90 thousand).
	d. `McKinsey` named article: actuators 40 to 60 percent of bill of materials; gearbox 30 to 50 percent of actuator cost; 28 body joint actuators plus 50 `Gen 3` hand actuators, recovered from a search snippet of the named URL; the quoted McKinsey sentence about a phase before modular actuator suppliers, recovered from the same snippet.
	e. `Figure` AI Figure 03 and `BotQ` pages: 12,000 humanoids per year as first generation line design; actuators, batteries, sensors, structures, and electronics designed inside the company; piece part manufacturing with outside vendors; Helix 2.3x faster inference and a 2.5x improvement in vision and language action; 9 kg battery; hands with 16 degrees of freedom; about 90 percent of parts at `BotQ`; first production robot in August 2025; 2x faster actuator speeds on the Figure 03 page.
	f. `JGC` 2010 `Swade` conversation: late 1980s `DE2` about 250,000 GBP; 3D physics simulation first.
	g. Computer History Museum sequel: about 8,000 parts, about 5 tons, seventeen years; Victorian precision was not the limiting reason `DE2` would have failed.
	h. Centre for Computing History `Swade` page: about 8,000 parts, about 5 tons, eighteen year project.
	i. `Plan 28`: campaign October 2010; May 2016 Computer Conservation Society report by `Swade` that drawings do not reverse engineer a consistent machine; October 2016 indexed addressing for Lovelace `Bernoulli`; Winter 2021 square root as a Great Operation.
	j. `HPB` mill 1880 to 1910; `MNRAS` 70 (1910) 517 to 526 and 645 errata.
	k. `BAAS` 1878 against construction.
	l. Centre for Computing History `MONIAC`: 29 November 1949.
	m. `Musk` 2026-03-03 `All-In` quote on building a supply chain or production inside the company.
	n. `Rojas` arXiv 2311.04371 as a scholarly secondary source on `Babbage` programs.
2. Verified secondary pending transcript
	a. About 10,000 unique parts for `Optimus`, reported as an `Electrek` paraphrase of a `Tesla` Q1 2026 earnings call. A verbatim `Tesla` earnings transcript is needed for primary confirmation.
	b. Fremont line installation reported 2026-12-03 as secondary reports of a `Tesla` X post. A `Tesla` document is needed for primary confirmation.
	c. Wikipedia, Engineering New Zealand, and Science Museum Group: `MONIAC` about 400 GBP and about twelve to fourteen machines. The Computing History page does not state those figures.
	d. `Heise` and `TeslAnt` journalism: case number `B5-132/26`. The Amt press page does not print that number and does not name `Optimus`.
3. Still unverified
	a. `Optimus` Gen 4 actuator architecture. A primary `Tesla` earnings transcript, investor update, or hardware disclosure naming Gen 4 actuator architecture is required.
	b. A `McKinsey` HTML body of the named URL was not recovered by direct fetch on 2026-12-28. The 28 plus 50 sentence and the quoted McKinsey sentence about a phase before modular actuator suppliers are encoded from a search snippet of that URL.
	c. https://roboterminal.app/posts/optimus-parts-orders-vs-robots returned HTTP 502 on 2026-12-28.
	d. https://technewsdaily.com/news/the-reality-of-tesla-optimus-production-scaling/ did not return the named article body on 2026-12-28.

Authors SHALL also record the following numbered list of spec only statements versus verified primary source facts.

1. Spec only: one million robots a year times 28 body actuators equals 28 million body actuators a year. That product sits in a 25 million to 30 million range. This is this specification's exploration. It is not a `Tesla` published actuator forecast.
2. Spec only: one million robots a year times 78 actuators (28 body plus 50 hand) equals 78 million actuators a year. This is this specification's exploration.
3. Spec only: a precision tolerance stack across motor, reducer, sensors, and bearings is this specification's exploration. It is not a published `Tesla` or `Figure` stack.
4. Verified primary: `Tesla` Q1 2026 Update states a Fremont first generation line designed for 1 million robots a year and a Texas second generation line designed for 10 million robots a year. Those are design capacities, not units built.
5. Verified primary: `Nabtesco` FY2024/Q4 global precision reduction gear capacity is 1.15 million units per year.
6. Verified primary: `McKinsey` named article, recovered from a search snippet, names 28 body joint actuators plus 50 `Gen 3` hand actuators for `Optimus`.
7. Verified primary: `Swade` 2012 lecture estimates 50,000 to 80,000 parts and about 170 years. That estimate is informal because the drawings are incomplete.

### 4.10 Architecture (normative)

Authors SHALL enumerate these subsystems:

1. Mill (arithmetic).
2. Store (variables).
3. Control and sequencing.
4. Input and output.
5. A `Jacquard` inspired card reader.

Authors SHALL record three card types: operation cards, variable cards, and number cards. Authors SHALL record three readers, one per card type.

Authors MUST NOT claim that `Babbage` completed this architecture in metal beyond a trial mill.

### 4.11 Data representation (normative)

Authors SHALL record these word lengths:

1. 50 decimal digits in late plans.
2. 40 decimal digits in 1837 plans.
3. 25 decimal digits in other drafts.
4. 30 decimal digits in other drafts.

Authors MUST NOT collapse those widths into one width. Authors SHALL say words of 50 decimal digits, not a leftover hyphen compound.

### 4.12 Named operations (normative)

Authors SHALL record these named operations from verified sources:

1. Addition.
2. Subtraction.
3. Multiplication.
4. Division.
5. Stepping up.
6. Stepping down.
7. Square root as a Great Operation, as `Plan 28` Winter 2021 records that name.
8. Combinatorial cards, also named combination cards in verified sources.
9. Anticipating carriage.
10. Run-up as overflow or sign.
11. Sign wheels.

`Babbage` is not known to have written an explicit instruction set. Authors MUST NOT encode `ADD`, `LOAD`, `JMP`, or `CB` as `Babbage` historical mnemonics. Authors MUST NOT invent opcodes.

Authors MUST NOT encode ALU as a `Babbage` historical term.

### 4.13 Open problems (normative)

Authors SHALL record these open problems:

1. Incomplete drawings and multiple versions of the plans.
2. Indexed addressing of the store, dated October 2016 in `Plan 28`, not May 2016.
3. Tolerance stacking across 50,000 to 80,000 parts, as a `Swade` lecture estimate, not as a bill of materials.

Authors SHOULD record that a 3D physics simulation first approach is the approach `Swade` and Graham-Cumming discussed in 2010.

### 4.14 Feasibility exploration (this specification's exploration)

A modern build assessment MAY compare part count, a tolerance budget, and cost against today's manufacturing. Authors SHALL label every arithmetic product in this clause as this specification's exploration.

1. One million robots a year times 28 body actuators equals 28 million body actuators a year. That product sits in a 25 million to 30 million range.
2. One million robots a year times 78 actuators equals 78 million actuators a year.
3. A precision tolerance stack across motor, reducer, sensors, and bearings is this specification's exploration.
4. A cost comparison against `DE2`'s late 1980s floor of about 250,000 GBP is this specification's exploration. It is not a present day quote.

Authors MUST NOT present those products as `Tesla` published actuator forecasts.

### 4.15 Accompanying tooling

Note that accompanying modern CAD, simulation, and build tooling would be specified in Rust and Nix for reproducibility. That tooling is not claimed shipped. This repository does not claim that it ships that tooling.

## 5. Conformance

A product MAY claim conformance to this specification only if it meets every MUST and SHALL clause in this document. This repository does not claim a conforming Analytical Engine.

Required conformance holds iff:

1. The architecture enumeration in Clause 4.10 is present and complete.
2. Word lengths in Clause 4.11 are recorded and not collapsed.
3. Named operations in Clause 4.12 are taken from verified sources, and `ADD`, `LOAD`, `JMP`, and `CB` are not encoded as `Babbage` historical mnemonics.
4. The source table in Clause 4.9 separates verified primary sources, verified secondary sources pending a transcript, and still unverified items.
5. Spec only statements are labeled as this specification's exploration.
6. The specification number is 0023 and the file name is `0023_Analytical_Engine.md`.
7. Numbered markdown is the contract humans read. A sibling line encoding exists. Proofs of that encoding live in `lean/Proofs_0023.lean`. No Lean meaning model beyond line encoding is claimed. There is no `lean/AnalyticalEngineSpec.lean`.
8. A conforming Analytical Engine is not claimed.
9. This document does not name a builder host or a laptop.
10. Chemical computing remains unnumbered. This document does not invent specification number 0024.
11. Carbonado remains unnumbered.

This markdown is not itself a running engine.

## 6. Residual

A conforming Analytical Engine is not claimed. This repository does not claim that it ships a conforming engine, reconstruction, or modern build. This landing includes the sibling encoding `0023_Analytical_Engine.lean` and `lean/Proofs_0023.lean`. There is no `lean/AnalyticalEngineSpec.lean`. There is no `lean/AnalyticalEngineTests.lean`. No Lean meaning model beyond line encoding is claimed. `flake.nix`, `lakefile.lean`, `lean/SpecRegistry.lean`, `README.md`, and `AGENTS.md` wiring remain out of this write set.

### 6.1 What remains unfinished

1. `Swade`'s 50,000 to 80,000 parts and 170 years remain a lecture estimate. They are not a bill of materials and not a studied construction schedule, because the drawings are incomplete.
2. `Optimus` Gen 3 body and hand actuator counts are encoded from a `McKinsey` search snippet of the named URL. A direct HTML fetch of that URL failed on 2026-12-28.
3. `Tesla` Fremont 1 million robots a year and Texas 10 million robots a year are design capacities from the Q1 2026 Update PDF, not units built.
4. `Nabtesco` 1.15 million FY2024/Q4 is verified. 2 million is not encoded as achieved.
5. The quoted McKinsey sentence about a phase before modular actuator suppliers is encoded as a verbatim fenced quote recovered from a search snippet of the named URL.
6. `Figure` AI actuators, batteries, sensors, structures, and electronics designed inside the company, and piece part manufacturing with outside vendors, are encoded from the Figure 03 and `BotQ` pages. Helix 2.3x faster inference, a 2.5x improvement in vision and language action, a 9 kg battery, hands with 16 degrees of freedom, about 90 percent of parts at `BotQ`, and a first production robot in August 2025 are encoded from those pages. `BotQ` 12,000 per year is a design capacity.
7. About 10,000 unique parts remains an `Electrek` paraphrase of a `Tesla` earnings call. A verbatim `Tesla` earnings transcript is needed for primary confirmation.
8. `Optimus` Gen 4 actuator architecture remains unverified. A primary `Tesla` earnings transcript, investor update, or hardware disclosure naming Gen 4 actuator architecture is required.
9. Fremont line installation on 2026-12-03 remains secondary reports of a `Tesla` X post. A `Tesla` document is needed.
10. Case number `B5-132/26` is not on the Amt press page. Journalism reports that number. The Amt text does not name `Optimus`.
11. Helix 2.3x faster inference, a 2.5x improvement in vision and language action, a 9 kg battery, hands with 16 degrees of freedom, about 90 percent of parts at `BotQ`, and a first production robot in August 2025 are encoded from https://www.figure.ai/news/introducing-figure-03 and https://www.figure.ai/news/botq . Surrounding prose says designed and assembled inside the company.
12. https://roboterminal.app/posts/optimus-parts-orders-vs-robots returned HTTP 502 on 2026-12-28.
13. https://technewsdaily.com/news/the-reality-of-tesla-optimus-production-scaling/ did not return the named article body on 2026-12-28.
14. Identifier `lnFe4UUE4KM` did not match the living `Swade` lecture. The living identifier is `FFUuN-ZRLz8`.
15. `MONIAC` cost and count are not on the Computing History page. Wikipedia and related pages record about 400 GBP and about twelve to fourteen machines.
16. Indexed addressing is October 2016, not May 2016. Authors of later work MUST keep that split.
17. Accompanying CAD, simulation, and build tooling in Rust and Nix is not claimed shipped.
18. This document does not add a Clause 12 pin for `Fourmilab` or for the Science Museum.
19. `DE2` materials such as bronze, cast iron, or steel are not encoded, because a named fetched page did not print those alloys in the 2026-12-28 recovery used here.

### 6.2 Out of scope

1. A completed Analytical Engine in metal.
2. An invented `Babbage` instruction set.
3. A Lean meaning model of mill, store, or cards.
4. Chemical computing as a numbered specification.
5. Carbonado as a numbered specification.
6. A named builder host or laptop.
7. A claim that this repository ships a conforming engine.

## 7. Changelog

### 0.1.0 - 20261228

First encoding of specification 0023 with file name `0023_Analytical_Engine.md`. Records research from a 2026-12-28 voice session, `Babbage` architecture, `Lovelace` notes, `Plan 28`, `Swade` lecture estimates, the Phillips Machine contrast, and modern manufacturing exploration. A conforming Analytical Engine is not claimed.

No prior public release of this specification is claimed.

## 8. Copyright

This work is released into the public domain under the Unlicense as specified in [0009_PDOSS.md](0009_PDOSS.md). Anyone is free to copy, modify, publish, use, compile, sell, or distribute this specification, either in source code form or as a compiled binary, for any purpose, commercial or noncommercial, and by any means. See [UNLICENSE.md](UNLICENSE.md) in this repository.
