{
	description = "Surmount miscellaneous specifications with Lean form rule validator";

	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
		# Pinned nixpkgs that packages lean4 4.35.0. Main nixpkgs stays put.
		nixpkgs-lean.url = "github:NixOS/nixpkgs/02c087f3fe673c9e317f206a627cb6b910336dbe";
		git-hooks = {
			url = "github:cachix/git-hooks.nix";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs =
		{
			self,
			nixpkgs,
			nixpkgs-lean,
			git-hooks,
		}:
		let
			systems = [
				"x86_64-linux"
				"aarch64-linux"
				"x86_64-darwin"
				"aarch64-darwin"
			];
			forAllSystems = nixpkgs.lib.genAttrs systems;

			# Replace only lean4. Its closure stays on nixpkgs-lean.
			pkgsFor =
				system:
				nixpkgs.legacyPackages.${system}.extend (
					final: prev: {
						lean4 = nixpkgs-lean.legacyPackages.${system}.lean4;
					}
				);

			# Working tree the checks read, and the tree a remote builder receives.
			# path: copies every name. Nix 2.35 defaultPathFilter keeps them all,
			# including Lake caches, .git, and result links. This drops those.
			# Untracked numbered specifications and Lean sources stay in.
			# ref/ pins and skills/lean4-skills stay in.
			repoSrc = nixpkgs.lib.cleanSourceWith {
				name = "spec-repo-src";
				src = ./.;
				filter =
					path: type:
					let
						base = baseNameOf path;
						pathStr = toString path;
						rootStr = toString ./.;
						rel =
							if pathStr == rootStr then
								""
							else if nixpkgs.lib.hasPrefix (rootStr + "/") pathStr then
								nixpkgs.lib.removePrefix (rootStr + "/") pathStr
							else
								base;
						isBuildProduct =
							base == ".git"
							|| base == ".direnv"
							|| base == ".lake"
							|| rel == "lean/.lake"
							|| nixpkgs.lib.hasPrefix "lean/.lake/" rel
							|| base == "result"
							|| nixpkgs.lib.hasPrefix "result-" base
							|| base == "lake-manifest.json"
							|| base == ".pre-commit-config.yaml"
							|| nixpkgs.lib.hasSuffix ".olean" base
							|| nixpkgs.lib.hasSuffix ".ilean" base;
					in
					!isBuildProduct;
			};

			# Pure Nix project-wide whitespace gate (trailing WS; tab leading indent).
			# Empty list = ok. Non-empty = "path:line: message" diagnostics.
			# Same filtered tree as the remote checks, so the gate does not read Lake caches.
			# cleanSourceWith returns a set. outPath is a path. fileFilter rejects a string from toString.
			whitespaceViolations = import ./nix/whitespace.nix {
				lib = nixpkgs.lib;
			} repoSrc.outPath;
		in
		{
			# Debug: nix eval path:$PWD#lib.whitespaceViolations
			lib = {
				inherit whitespaceViolations;
			};

			# Only real software: Lean spec_check binary.
			packages = forAllSystems (
				system:
				let
					pkgs = pkgsFor system;

					# Lake lives in lean/. Sibling NNNN_descriptive.lean encodings and the
					# numbered markdown those encodings match sit at the repository root
					# with the same basename. include_str is not a line encoding.
					# Drop host .lake caches so lake cannot replay host-linked objects
					# (those pin /lib64/ld-linux and break the Nix sandbox).
					leanSrc = pkgs.lib.cleanSourceWith {
						name = "spec-check-lean-src";
						src = ./.;
						filter =
							path: type:
							let
								base = baseNameOf path;
								pathStr = toString path;
								rootStr = toString ./.;
								rel =
									if pathStr == rootStr then
										""
									else if pkgs.lib.hasPrefix (rootStr + "/") pathStr then
										pkgs.lib.removePrefix (rootStr + "/") pathStr
									else
										base;
								isLeanTree =
									rel == "lean"
									|| pkgs.lib.hasPrefix "lean/" rel;
								isLakeJunk =
									base == ".lake"
									|| rel == "lean/.lake"
									|| pkgs.lib.hasPrefix "lean/.lake/" rel
									|| base == "lake-manifest.json"
									|| pkgs.lib.hasSuffix ".olean" base
									|| pkgs.lib.hasSuffix ".ilean" base;
								isRootSpecLean = builtins.match "[0-9][0-9][0-9][0-9]_[A-Za-z0-9_]+\\.lean" rel != null;
								isRootNumberedMd = builtins.match "[0-9][0-9][0-9][0-9]_[A-Za-z0-9_]+\\.md" rel != null;
							in
							if type == "directory" then
								(rel == "" || isLeanTree)
								&& !isLakeJunk
							else
								(isLeanTree && !isLakeJunk) || isRootSpecLean || isRootNumberedMd;
					};

					# Shared Lean build env (sandbox-clean leanSrc; no host .lake).
					# libleanrt.a from lean4 4.35.0 references std::__detail::__wait_impl
					# at GLIBCXX_3.4.35. That libstdc++ is nixpkgs-lean gcc 16, not the
					# main nixpkgs stdenv. Link with the nixpkgs-lean stdenv. gmp and
					# libuv come from that same pin so the link does not mix glibc.
					leanLinkPkgs = nixpkgs-lean.legacyPackages.${system};
					leanBuildInputs = [
						leanLinkPkgs.gmp
						leanLinkPkgs.libuv
					];
					mkLeanBin =
						{
							pname,
							lakeTarget,
							binName,
							description,
						}:
						leanLinkPkgs.stdenv.mkDerivation {
							inherit pname;
							version = "1.0.0";
							src = leanSrc;
							nativeBuildInputs = [
								pkgs.lean4
							];
							buildInputs = leanBuildInputs;
							dontStrip = true;
							buildPhase = ''
								runHook preBuild
								export HOME="$TMPDIR"
								export LEAN_CC="$CC"
								# Store copy is read only; Lake must write .lake under lean/.
								chmod -R u+w .
								cd lean
								rm -rf .lake
								lake build ${lakeTarget}
								install -m755 .lake/build/bin/${binName} "$NIX_BUILD_TOP/${binName}"
								runHook postBuild
							'';
							installPhase = ''
								runHook preInstall
								mkdir -p $out/bin
								install -m755 "$NIX_BUILD_TOP/${binName}" $out/bin/${binName}
								runHook postInstall
							'';
							meta = with pkgs.lib; {
								inherit description;
								license = licenses.unlicense;
								mainProgram = binName;
							};
						};

					spec_check = mkLeanBin {
						pname = "spec_check";
						lakeTarget = "spec_check";
						binName = "spec_check";
						description = "Lean checker for Surmount spec spec mechanical form rules and spelling";
					};

					# Hermetic string-fixture unit tests (not the default package).
					spec_check_tests = mkLeanBin {
						pname = "spec_check_tests";
						lakeTarget = "spec_check_tests";
						binName = "spec_check_tests";
						description = "Lean unit tests for SpecCheck form-rule helpers";
					};

					# Companion meaning-model tests for 0002_Systems_Lean.md (not form rules).
					systems_lean_tests = mkLeanBin {
						pname = "systems_lean_tests";
						lakeTarget = "systems_lean_tests";
						binName = "systems_lean_tests";
						description = "Lean tests for the Systems Lean meaning model (spec 0002)";
					};

					# Companion meaning-model tests for 0003_beastdb.md (not form rules).
					beastdb_tests = mkLeanBin {
						pname = "beastdb_tests";
						lakeTarget = "beastdb_tests";
						binName = "beastdb_tests";
						description = "Lean tests for the beastdb meaning model (spec 0003) and the numbered-spec registry";
					};

					# Companion meaning-model tests for 0004_SSSSS.md (not form rules).
					sssss_tests = mkLeanBin {
						pname = "sssss_tests";
						lakeTarget = "sssss_tests";
						binName = "sssss_tests";
						description = "Lean tests for the SSSSS meaning model (spec 0004) and the numbered-spec registry";
					};

					# Companion meaning-model tests for 0005_CATE.md (not form rules).
					cate_tests = mkLeanBin {
						pname = "cate_tests";
						lakeTarget = "cate_tests";
						binName = "cate_tests";
						description = "Lean tests for the CATE meaning model (spec 0005)";
					};

					# Companion meaning-model tests for 0006_RSI.md (not form rules).
					rsi_tests = mkLeanBin {
						pname = "rsi_tests";
						lakeTarget = "rsi_tests";
						binName = "rsi_tests";
						description = "Lean tests for the RSI meaning model (spec 0006)";
					};

					# Companion meaning-model tests for 0007_CI.md (not form rules).
					ci_tests = mkLeanBin {
						pname = "ci_tests";
						lakeTarget = "ci_tests";
						binName = "ci_tests";
						description = "Lean tests for the CI meaning model (spec 0007)";
					};

					# Isomorphism between aspell_words.txt and 0005_CATE.md catalog headings.
					vocab_aspell_tests = mkLeanBin {
						pname = "vocab_aspell_tests";
						lakeTarget = "vocab_aspell_tests";
						binName = "vocab_aspell_tests";
						description = "Lean tests that 0005_CATE.md catalog headings are an isomorphism of aspell_words.txt";
					};

					# Composition proof over the numbered-spec meaning models (not form rules).
					surmount_tests = mkLeanBin {
						pname = "surmount_tests";
						lakeTarget = "surmount_tests";
						binName = "surmount_tests";
						description = "Lean tests for the Surmount composition proof (spec 0010, stack identities, spec encoding versus proof split)";
					};

					# Spec encodings versus proofs for Formal Vibefication (spec 0008).
					formal_vibefication_tests = mkLeanBin {
						pname = "formal_vibefication_tests";
						lakeTarget = "formal_vibefication_tests";
						binName = "formal_vibefication_tests";
						description = "Lean tests for Formal Vibefication spec encodings and separate proofs (spec 0008)";
					};

					# Spec encodings versus proofs for PDOSS (spec 0009). Lake keeps unlicense_tests.
					unlicense_tests = mkLeanBin {
						pname = "unlicense_tests";
						lakeTarget = "unlicense_tests";
						binName = "unlicense_tests";
						description = "Lean tests for PDOSS spec encodings and separate proofs (spec 0009); Unlicense remains the license";
					};

					# Spec encodings versus proofs for Surmount Systems Tech Tree (spec 0011).
					tech_tree_tests = mkLeanBin {
						pname = "tech_tree_tests";
						lakeTarget = "tech_tree_tests";
						binName = "tech_tree_tests";
						description = "Lean tests for Tech Tree spec encodings, CompactSize golden vectors, DAG fixtures, and separate proofs (spec 0011)";
					};

					# Spec encodings versus proofs for Majestic Memex (spec 0012).
					memex_tests = mkLeanBin {
						pname = "memex_tests";
						lakeTarget = "memex_tests";
						binName = "memex_tests";
						description = "Lean tests for Majestic Memex spec encodings, magic MAJESTIC plus 0x01, and separate proofs (spec 0012)";
					};

					lean_machine_tests = mkLeanBin {
						pname = "lean_machine_tests";
						lakeTarget = "lean_machine_tests";
						binName = "lean_machine_tests";
						description = "Lean tests for Lean Machine spec encodings, assignment as specification 0013, and separate proofs (spec 0013)";
					};

					anunnaki_tests = mkLeanBin {
						pname = "anunnaki_tests";
						lakeTarget = "anunnaki_tests";
						binName = "anunnaki_tests";
						description = "Lean tests for Anunnaki Encoding spec encodings, assignment as specification 0014, and separate proofs (spec 0014)";
					};

					session_bus_tests = mkLeanBin {
						pname = "session_bus_tests";
						lakeTarget = "session_bus_tests";
						binName = "session_bus_tests";
						description = "Lean tests for Session Bus spec encodings, assignment as specification 0015, and separate proofs (spec 0015)";
					};

					hierarchical_subagents_tests = mkLeanBin {
						pname = "hierarchical_subagents_tests";
						lakeTarget = "hierarchical_subagents_tests";
						binName = "hierarchical_subagents_tests";
						description = "Lean tests for Structured Hierarchical Subagents spec encodings, assignment as specification 0016, and separate proofs (spec 0016)";
					};

					schedula_tests = mkLeanBin {
						pname = "schedula_tests";
						lakeTarget = "schedula_tests";
						binName = "schedula_tests";
						description = "Lean tests for Schedula spec encodings, assignment as specification 0017, and separate proofs (spec 0017). A conforming Schedula is not claimed. The gate is not claimed passed.";
					};

					spec_interactions_tests = mkLeanBin {
						pname = "spec_interactions_tests";
						lakeTarget = "spec_interactions_tests";
						binName = "spec_interactions_tests";
						description = "Lean tests that elaborate cited interactions among numbered specifications 0 through 16. Specification 0017 is not an edge. The gate is not claimed passed.";
					};

					# Writer and reader of .sstt files (spec 0011 format, Lake package).
					sstt_tests = mkLeanBin {
						pname = "sstt_tests";
						lakeTarget = "sstt_tests";
						binName = "sstt_tests";
						description = "Lean tests for the .sstt writer and reader: wrong magic, DAG roundtrip, cyclic graph, spec edge orientation";
					};

					sstt_write = mkLeanBin {
						pname = "sstt_write";
						lakeTarget = "sstt_write";
						binName = "sstt_write";
						description = "Lean writer and reader of .sstt Tech Tree files from this repository; refuses to write tech_tree.sstt into the repository root";
					};

					# Hermetic tests for markdown path links in this repository.
					repo_links_tests = mkLeanBin {
						pname = "repo_links_tests";
						lakeTarget = "repo_links_tests";
						binName = "repo_links_tests";
						description = "Lean unit tests that missing in-repository markdown path links fail and remote URLs are skipped";
					};

					# Runtime scan: markdown path links in numbered specs and README exist.
					repo_links_check = mkLeanBin {
						pname = "repo_links_check";
						lakeTarget = "repo_links_check";
						binName = "repo_links_check";
						description = "Lean checker that markdown path links in numbered specifications and README.md resolve to existing paths";
					};

					# Hermetic tests for isomorphism of markdown lines and Lean encodings.
					line_encodings_tests = mkLeanBin {
						pname = "line_encodings_tests";
						lakeTarget = "line_encodings_tests";
						binName = "line_encodings_tests";
						description = "Lean unit tests for sibling NNNN_descriptive.lean line encodings and leftover unstack floor";
					};

					# Runtime iso: each NNNN_*.md versus compiled NNNN_descriptive.lean lines.
					line_encodings_check = mkLeanBin {
						pname = "line_encodings_check";
						lakeTarget = "line_encodings_check";
						binName = "line_encodings_check";
						description = "Lean checker that numbered specification markdown lines match sibling NNNN_descriptive.lean encodings and that those encodings use the CATE leftover unstack floor";
					};

					# Hermetic tests for unique English word tracking versus the CATE catalog.
					word_stats_tests = mkLeanBin {
						pname = "word_stats_tests";
						lakeTarget = "word_stats_tests";
						binName = "word_stats_tests";
						description = "Lean unit tests for unique ASCII letter token tracking versus the CATE catalog and RFC 2119 requirement keywords";
					};

					# Runtime scan: Surmount authored markdown versus CATE catalog; WORD_STATS.md must match.
					word_stats = mkLeanBin {
						pname = "word_stats";
						lakeTarget = "word_stats";
						binName = "word_stats";
						description = "Lean checker that WORD_STATS.md matches unique English word counts in Surmount authored markdown versus the CATE L_n catalog";
					};

					# Hermetic tests for the README proven logical inconsistency table.
					inconsistency_report_tests = mkLeanBin {
						pname = "inconsistency_report_tests";
						lakeTarget = "inconsistency_report_tests";
						binName = "inconsistency_report_tests";
						description = "Lean unit tests that a missing or stale README proven inconsistency table fails and a matching table passes";
					};

					# Runtime scan: README table of proven False mash claims must match the Lean catalog.
					inconsistency_report = mkLeanBin {
						pname = "inconsistency_report";
						lakeTarget = "inconsistency_report";
						binName = "inconsistency_report";
						description = "Lean checker that README.md contains a current table of proven logical inconsistencies in Lean meaning models";
					};

					inventory_rank_tests = mkLeanBin {
						pname = "inventory_rank_tests";
						lakeTarget = "inventory_rank_tests";
						binName = "inventory_rank_tests";
						description = "Lean unit tests for the inventory rank table, the highest shrink row, and the living catalog length";
					};

					inventory_rank = mkLeanBin {
						pname = "inventory_rank";
						lakeTarget = "inventory_rank";
						binName = "inventory_rank";
						description = "Lean checker that prints the highest shrink row and the living catalog length and exits nonzero when INVENTORY.md or RESIDUAL.md is present under REPO_ROOT";
					};

					# ResidualClaimsTests has no program entry. Elaborating the library is the test.
					residual_claims_tests = leanLinkPkgs.stdenv.mkDerivation {
						pname = "residual_claims_tests";
						version = "1.0.0";
						src = leanSrc;
						nativeBuildInputs = [
							pkgs.lean4
						];
						buildInputs = leanBuildInputs;
						dontStrip = true;
						buildPhase = ''
							runHook preBuild
							export HOME="$TMPDIR"
							export LEAN_CC="$CC"
							chmod -R u+w .
							cd lean
							rm -rf .lake
							lake build ResidualClaimsTests
							printf '%s\n' '#!/bin/sh' 'echo residual_claims_tests: library elaborated' 'exit 0' > "$NIX_BUILD_TOP/residual_claims_tests"
							chmod 755 "$NIX_BUILD_TOP/residual_claims_tests"
							runHook postBuild
						'';
						installPhase = ''
							runHook preInstall
							mkdir -p $out/bin
							install -m755 "$NIX_BUILD_TOP/residual_claims_tests" $out/bin/residual_claims_tests
							runHook postInstall
						'';
						meta = with pkgs.lib; {
							description = "Lean elaboration of residual claim restatements. The test module has no program entry. The package build fails when a restatement does not elaborate.";
							license = licenses.unlicense;
							mainProgram = "residual_claims_tests";
						};
					};

					# SimdEvidenceTests has no program entry. Elaborating the library is the test.
					simd_evidence_tests = leanLinkPkgs.stdenv.mkDerivation {
						pname = "simd_evidence_tests";
						version = "1.0.0";
						src = leanSrc;
						nativeBuildInputs = [
							pkgs.lean4
						];
						buildInputs = leanBuildInputs;
						dontStrip = true;
						buildPhase = ''
							runHook preBuild
							export HOME="$TMPDIR"
							export LEAN_CC="$CC"
							chmod -R u+w .
							cd lean
							rm -rf .lake
							lake build SimdEvidenceTests
							printf '%s\n' '#!/bin/sh' 'echo simd_evidence_tests: library elaborated' 'exit 0' > "$NIX_BUILD_TOP/simd_evidence_tests"
							chmod 755 "$NIX_BUILD_TOP/simd_evidence_tests"
							runHook postBuild
						'';
						installPhase = ''
							runHook preInstall
							mkdir -p $out/bin
							install -m755 "$NIX_BUILD_TOP/simd_evidence_tests" $out/bin/simd_evidence_tests
							runHook postInstall
						'';
						meta = with pkgs.lib; {
							description = "Lean elaboration of evidence based supercompiler locks. The test module has no program entry. The package build fails when a lock does not elaborate.";
							license = licenses.unlicense;
							mainProgram = "simd_evidence_tests";
						};
					};

					lean4 = pkgs.lean4;
				in
				{
					inherit spec_check spec_check_tests systems_lean_tests beastdb_tests sssss_tests cate_tests rsi_tests ci_tests vocab_aspell_tests surmount_tests formal_vibefication_tests unlicense_tests tech_tree_tests memex_tests lean_machine_tests anunnaki_tests session_bus_tests hierarchical_subagents_tests schedula_tests spec_interactions_tests sstt_tests sstt_write repo_links_tests repo_links_check line_encodings_tests line_encodings_check word_stats_tests word_stats inconsistency_report_tests inconsistency_report inventory_rank_tests inventory_rank residual_claims_tests simd_evidence_tests lean4;
					default = spec_check;
				}
			);

			# Only the Lean binary (default -> same).
			# nix flake check requires apps.*.meta (at least meta.description).
			apps = forAllSystems (
				system:
				let
					spec = self.packages.${system}.spec_check;
					app = {
						type = "app";
						program = "${spec}/bin/spec_check";
						meta = {
							description = "Run Lean spec_check on numbered Surmount specs (form rules and spelling)";
						};
					};
				in
				{
					spec_check = app;
					default = app;
				}
			);

			# Separate checks; flake check runs all. No bash policy packages.
			# Why Lean vs pure Nix: README.md 7.2.1, AGENTS.md "Why Lean vs pure Nix".
			checks = forAllSystems (
				system:
				let
					pkgs = pkgsFor system;
					spec = self.packages.${system}.spec_check;
					aspellEnv = pkgs.aspellWithDicts (dicts: [ dicts.en ]);
					# Hook binary: same Lean tool with aspell on PATH (makeWrapper; no shell app).
					specCheckHook = pkgs.symlinkJoin {
						name = "spec_check-hook";
						paths = [ spec ];
						nativeBuildInputs = [ pkgs.makeWrapper ];
						postBuild = ''
							wrapProgram $out/bin/spec_check \
								--prefix PATH : ${aspellEnv}/bin
						'';
					};
					# Numbered specs only (not README / AGENTS / UNLICENSE).
					numberedSpecFiles = "^[0-9]{4}_[A-Za-z0-9_]+\\.md$";
					pre-commit-check = git-hooks.lib.${system}.run {
						src = repoSrc;
						hooks = {
							spec_check = {
								enable = true;
								name = "spec check (Lean)";
								description = "Enforce 0000_spec.md mechanical rules and spelling via Lean spec_check on numbered specs";
								entry = "${specCheckHook}/bin/spec_check";
								language = "system";
								files = numberedSpecFiles;
								pass_filenames = true;
							};
						};
					};

					# Pure Nix: fail evaluation when violations exist; else store text marker.
					whitespace =
						if whitespaceViolations == [ ] then
							pkgs.writeText "whitespace-ok" "ok"
						else
							throw (
								"whitespace violations:\n"
								+ nixpkgs.lib.concatStringsSep "\n" whitespaceViolations
							);

					# Lean form rules + spelling: thin invoke glue only (aspell on PATH).
					spec_check =
						pkgs.runCommand "spec_check"
							{
								nativeBuildInputs = [
									spec
									aspellEnv
								];
							}
							''
								export REPO_ROOT=${repoSrc}
								cd "$REPO_ROOT"
								spec_check
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					# Hermetic Lean unit tests (string fixtures; no bash/python policy).
					spec_check_tests =
						pkgs.runCommand "spec_check_tests"
							{
								nativeBuildInputs = [
									self.packages.${system}.spec_check_tests
								];
							}
							''
								spec_check_tests
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					# Systems Lean meaning proofs (0002); not a second markdown linter.
					systems_lean_tests =
						pkgs.runCommand "systems_lean_tests"
							{
								nativeBuildInputs = [
									self.packages.${system}.systems_lean_tests
								];
							}
							''
								systems_lean_tests
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					# beastdb meaning proofs (0003) and registry fixtures; not a second markdown linter.
					beastdb_tests =
						pkgs.runCommand "beastdb_tests"
							{
								nativeBuildInputs = [
									self.packages.${system}.beastdb_tests
								];
							}
							''
								beastdb_tests
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					# SSSSS meaning proofs (0004) and registry fixtures; not a second markdown linter.
					sssss_tests =
						pkgs.runCommand "sssss_tests"
							{
								nativeBuildInputs = [
									self.packages.${system}.sssss_tests
								];
							}
							''
								sssss_tests
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					# CATE meaning proofs (0005); not a second markdown linter.
					cate_tests =
						pkgs.runCommand "cate_tests"
							{
								nativeBuildInputs = [
									self.packages.${system}.cate_tests
								];
							}
							''
								cate_tests
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					# RSI meaning proofs (0006); not a second markdown linter.
					rsi_tests =
						pkgs.runCommand "rsi_tests"
							{
								nativeBuildInputs = [
									self.packages.${system}.rsi_tests
								];
							}
							''
								rsi_tests
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					# CI meaning proofs (0007); not a second markdown linter.
					ci_tests =
						pkgs.runCommand "ci_tests"
							{
								nativeBuildInputs = [
									self.packages.${system}.ci_tests
								];
							}
							''
								ci_tests
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					# aspell list and 0005_CATE.md catalog headings are inverse maps (same tokens, L_n ids).
					vocab_aspell_tests =
						pkgs.runCommand "vocab_aspell_tests"
							{
								nativeBuildInputs = [
									self.packages.${system}.vocab_aspell_tests
								];
							}
							''
								export REPO_ROOT=${repoSrc}
								cd "$REPO_ROOT"
								vocab_aspell_tests
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					# Surmount composition proof; not a second markdown linter.
					surmount_tests =
						pkgs.runCommand "surmount_tests"
							{
								nativeBuildInputs = [
									self.packages.${system}.surmount_tests
								];
							}
							''
								surmount_tests
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					# Formal Vibefication spec encodings versus proofs; not a second markdown linter.
					formal_vibefication_tests =
						pkgs.runCommand "formal_vibefication_tests"
							{
								nativeBuildInputs = [
									self.packages.${system}.formal_vibefication_tests
								];
							}
							''
								formal_vibefication_tests
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					# Unlicense spec encodings versus proofs; not a second markdown linter.
					unlicense_tests =
						pkgs.runCommand "unlicense_tests"
							{
								nativeBuildInputs = [
									self.packages.${system}.unlicense_tests
								];
							}
							''
								unlicense_tests
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					# Tech Tree spec encodings versus proofs; CompactSize golden vectors; not a second markdown linter.
					tech_tree_tests =
						pkgs.runCommand "tech_tree_tests"
							{
								nativeBuildInputs = [
									self.packages.${system}.tech_tree_tests
								];
							}
							''
								tech_tree_tests
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					# Majestic Memex spec encodings versus proofs; not a second markdown linter.
					memex_tests =
						pkgs.runCommand "memex_tests"
							{
								nativeBuildInputs = [
									self.packages.${system}.memex_tests
								];
							}
							''
								memex_tests
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					lean_machine_tests =
						pkgs.runCommand "lean_machine_tests"
							{
								nativeBuildInputs = [
									self.packages.${system}.lean_machine_tests
								];
							}
							''
								lean_machine_tests
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					anunnaki_tests =
						pkgs.runCommand "anunnaki_tests"
							{
								nativeBuildInputs = [
									self.packages.${system}.anunnaki_tests
								];
							}
							''
								anunnaki_tests
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					session_bus_tests =
						pkgs.runCommand "session_bus_tests"
							{
								nativeBuildInputs = [
									self.packages.${system}.session_bus_tests
								];
							}
							''
								session_bus_tests
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					hierarchical_subagents_tests =
						pkgs.runCommand "hierarchical_subagents_tests"
							{
								nativeBuildInputs = [
									self.packages.${system}.hierarchical_subagents_tests
								];
							}
							''
								hierarchical_subagents_tests
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					schedula_tests =
						pkgs.runCommand "schedula_tests"
							{
								nativeBuildInputs = [
									self.packages.${system}.schedula_tests
								];
							}
							''
								schedula_tests
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					spec_interactions_tests =
						pkgs.runCommand "spec_interactions_tests"
							{
								nativeBuildInputs = [
									self.packages.${system}.spec_interactions_tests
								];
							}
							''
								spec_interactions_tests
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					# .sstt writer and reader contracts, including --decode with
					# and without REPO_ROOT; not a second markdown linter.
					sstt_tests =
						pkgs.runCommand "sstt_tests"
							{
								nativeBuildInputs = [
									self.packages.${system}.sstt_tests
								];
							}
							''
								sstt_tests
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					# Write a .sstt file from this repository, read it back, fail on
					# wrong magic, a cyclic graph, missing published numbered specs,
					# a withdrawn name, or a cited skill, ref/ pin, or SOURCE dest
					# missing from disk. Output is $out/tech_tree.sstt, not the
					# repository root.
					sstt_write =
						pkgs.runCommand "sstt_write"
							{
								nativeBuildInputs = [
									self.packages.${system}.sstt_write
								];
							}
							''
								export REPO_ROOT=${repoSrc}
								mkdir -p "$out"
								sstt_write --self-check -o "$out/tech_tree.sstt"
								echo ok > "$out/result"
							'';

					# Hermetic markdown path link fixtures; not a second markdown linter.
					repo_links_tests =
						pkgs.runCommand "repo_links_tests"
							{
								nativeBuildInputs = [
									self.packages.${system}.repo_links_tests
								];
							}
							''
								repo_links_tests
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					# Markdown path links in numbered specifications and README resolve.
					repo_links_check =
						pkgs.runCommand "repo_links_check"
							{
								nativeBuildInputs = [
									self.packages.${system}.repo_links_check
								];
							}
							''
								export REPO_ROOT=${repoSrc}
								cd "$REPO_ROOT"
								repo_links_check
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					# Hermetic line encoding fixtures; not a second markdown linter.
					line_encodings_tests =
						pkgs.runCommand "line_encodings_tests"
							{
								nativeBuildInputs = [
									self.packages.${system}.line_encodings_tests
								];
							}
							''
								line_encodings_tests
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					# Sibling NNNN_descriptive.lean lines match numbered markdown; leftover unstack floor on encodings.
					line_encodings_check =
						pkgs.runCommand "line_encodings_check"
							{
								nativeBuildInputs = [
									self.packages.${system}.line_encodings_check
								];
							}
							''
								export REPO_ROOT=${repoSrc}
								cd "$REPO_ROOT"
								line_encodings_check
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					# Hermetic unique English word tracking fixtures; not a second markdown linter.
					word_stats_tests =
						pkgs.runCommand "word_stats_tests"
							{
								nativeBuildInputs = [
									self.packages.${system}.word_stats_tests
								];
							}
							''
								word_stats_tests
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					# WORD_STATS.md matches the current Surmount authored markdown scan.
					word_stats =
						pkgs.runCommand "word_stats"
							{
								nativeBuildInputs = [
									self.packages.${system}.word_stats
								];
							}
							''
								export REPO_ROOT=${repoSrc}
								cd "$REPO_ROOT"
								word_stats
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					# Hermetic README table fixtures; not a second markdown linter.
					inconsistency_report_tests =
						pkgs.runCommand "inconsistency_report_tests"
							{
								nativeBuildInputs = [
									self.packages.${system}.inconsistency_report_tests
								];
							}
							''
								inconsistency_report_tests
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					# README table of proven False mash claims matches the Lean catalog.
					inconsistency_report =
						pkgs.runCommand "inconsistency_report"
							{
								nativeBuildInputs = [
									self.packages.${system}.inconsistency_report
								];
							}
							''
								export REPO_ROOT=${repoSrc}
								cd "$REPO_ROOT"
								inconsistency_report
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					inventory_rank_tests =
						pkgs.runCommand "inventory_rank_tests"
							{
								nativeBuildInputs = [
									self.packages.${system}.inventory_rank_tests
								];
							}
							''
								inventory_rank_tests
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					# Highest shrink row and living catalog length. REPO_ROOT set, same shape as inconsistency_report.
					inventory_rank =
						pkgs.runCommand "inventory_rank"
							{
								nativeBuildInputs = [
									self.packages.${system}.inventory_rank
								];
							}
							''
								export REPO_ROOT=${repoSrc}
								cd "$REPO_ROOT"
								inventory_rank
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					residual_claims_tests =
						pkgs.runCommand "residual_claims_tests"
							{
								nativeBuildInputs = [
									self.packages.${system}.residual_claims_tests
								];
							}
							''
								residual_claims_tests
								mkdir -p "$out"
								echo ok > "$out/result"
							'';

					simd_evidence_tests =
						pkgs.runCommand "simd_evidence_tests"
							{
								nativeBuildInputs = [
									self.packages.${system}.simd_evidence_tests
								];
							}
							''
								simd_evidence_tests
								mkdir -p "$out"
								echo ok > "$out/result"
							'';
				in
				{
					inherit
						pre-commit-check
						whitespace
						spec_check
						spec_check_tests
						systems_lean_tests
						beastdb_tests
						sssss_tests
						cate_tests
						rsi_tests
						ci_tests
						vocab_aspell_tests
						surmount_tests
						formal_vibefication_tests
						unlicense_tests
						tech_tree_tests
						memex_tests
						lean_machine_tests
						anunnaki_tests
						session_bus_tests
						hierarchical_subagents_tests
						schedula_tests
						spec_interactions_tests
						sstt_tests
						sstt_write
						repo_links_tests
						repo_links_check
						line_encodings_tests
						line_encodings_check
						word_stats_tests
						word_stats
						inconsistency_report_tests
						inconsistency_report
						inventory_rank_tests
						inventory_rank
						residual_claims_tests
						simd_evidence_tests
						;
				}
			);

			devShells = forAllSystems (
				system:
				let
					pkgs = pkgsFor system;
					preCommit = self.checks.${system}.pre-commit-check;
					# aspellWithDicts so local hooks and ad-hoc spec_check can spell-check.
					# Bare nixpkgs#aspell cannot find en_US word lists without the wrapper.
					aspellEnv = pkgs.aspellWithDicts (dicts: [ dicts.en ]);
				in
				{
					default = pkgs.mkShell {
						inherit (preCommit) shellHook;
						packages = preCommit.enabledPackages ++ [
							pkgs.git
							pkgs.just
							pkgs.lean4
							aspellEnv
							self.packages.${system}.spec_check
						];
					};
				}
			);
		};
}
