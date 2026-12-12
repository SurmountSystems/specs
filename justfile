# Surmount specs - optional local convenience wrappers.
#
# 1. Nix is the first-class interface for validation (packages, checks, shell).
# 2. just is optional sugar only; you do not need it if you run Nix directly.
# 3. `just check` simply runs the documented nix flake check line (same as CI).
#
# Default (no recipe): list available recipes.

# List recipes (same family as `just -l` / `just --list`).
default:
	just --list

# Same underlying gate as CI: all flake checks for this system.
# Equivalent to: nix flake check "path:$PWD" --print-build-logs
# Uses path: so untracked flake files still evaluate (pure git tree is not required).
# path: copies this working tree. flake.nix repoSrc drops Lake caches, .git, and result links before they are derivation inputs. check, check-local, and check-remote share that filter.
# Uses this machine's Nix config, which may send builds to a remote builder.
check:
	nix flake check "path:{{justfile_directory()}}" --print-build-logs

# Same flake check, local builders only (no remote builder).
check-local:
	nix flake check "path:{{justfile_directory()}}" --print-build-logs --builders ''

# Evaluate on this machine (--eval-store auto).
# Build every checks.x86_64-linux output on surmount-1 in its own store so nothing builds on this laptop.
# Names come from nix eval of checks.x86_64-linux so a new check is picked up without editing the list.
check-remote:
	#!/usr/bin/env bash
	set -euo pipefail
	while IFS= read -r name || [ -n "$name" ]; do
		echo "$name"
		nix build "path:{{justfile_directory()}}#checks.x86_64-linux.${name}" --print-build-logs --eval-store auto --store 'ssh-ng://surmount-1?remote-program=/etc/surmount/niced-nix-daemon-stdio'
	done < <(nix eval --raw "path:{{justfile_directory()}}#checks.x86_64-linux" --apply 'x: builtins.concatStringsSep "\n" (builtins.attrNames x)')
	echo "all checks passed"

# Enter the development shell (lean4, just, git, spec_check, aspellWithDicts).
dev:
	nix develop "path:{{justfile_directory()}}"
