# Surmount specs - optional local convenience wrappers.
#
# 1. Nix is the first-class interface for validation (packages, checks, shell).
# 2. just is optional sugar only; you do not need it if you run Nix directly.
# 3. `just check` simply runs the documented nix flake check line (same as CI).
#
# Default (no recipe): list available recipes.

set positional-arguments

remote_nix_store := "ssh-ng://surmount-2?remote-program=/etc/surmount/niced-nix-daemon-stdio"
remote_nix_lock := "/mnt/hdd/projects/specs/var/remote-nix.lock"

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

# Serialize remote Nix builds on surmount-2 using an exclusive remote file lock.
# Wraps remote commands in bash -lc because surmount-2 login shell is fish with no python3.
_remote-nix-locked +command:
	#!/usr/bin/env bash
	set -euo pipefail
	if [[ "$#" -lt 1 ]]; then
		echo "remote nix file lock: missing command" >&2
		exit 1
	fi
	lock='{{remote_nix_lock}}'
	lock_dir="${lock%/*}"
	ssh -o BatchMode=yes surmount-2 "bash -lc 'mkdir -p ${lock_dir}'" < /dev/null
	coproc LOCKSSH {
		ssh -o BatchMode=yes surmount-2 "bash -lc 'exec flock -x ${lock} awk -v r=READY \"BEGIN{print r; fflush()} {next}\"'"
	}
	lock_pid=$LOCKSSH_PID
	lock_acquired=0
	release_remote_nix_lock() {
		local rc=$?
		trap - EXIT INT TERM
		if [[ -n "${LOCKSSH[1]:-}" ]]; then
			exec {LOCKSSH[1]}>&- 2>/dev/null || true
		fi
		if [[ -n "${LOCKSSH[0]:-}" ]]; then
			exec {LOCKSSH[0]}<&- 2>/dev/null || true
		fi
		if [[ -n "${lock_pid:-}" ]]; then
			if [[ "$lock_acquired" -eq 0 ]]; then
				kill "$lock_pid" 2>/dev/null || true
			fi
			wait "$lock_pid" 2>/dev/null || true
			lock_pid=
		fi
		exit "$rc"
	}
	on_signal() {
		local code=$1
		if [[ -n "${lock_pid:-}" ]]; then
			kill "$lock_pid" 2>/dev/null || true
		fi
		exit "$code"
	}
	trap release_remote_nix_lock EXIT
	trap 'on_signal 130' INT
	trap 'on_signal 143' TERM
	if ! IFS= read -r ready <&"${LOCKSSH[0]}"; then
		echo "remote nix file lock: no handshake from surmount-2" >&2
		exit 1
	fi
	if [[ "$ready" != "READY" ]]; then
		echo "remote nix file lock: bad handshake (${ready})" >&2
		exit 1
	fi
	lock_acquired=1
	rc=0
	"$@" || rc=$?
	exit "$rc"

# Evaluate on this machine (--eval-store auto).
# Build every checks.x86_64-linux output in one parallel remote nix build on surmount-2 under the remote file lock.
# Uses path: so untracked flake files still evaluate.
# Names come from nix eval of checks.x86_64-linux so a new check is picked up without editing the list.
check-remote:
	#!/usr/bin/env bash
	set -euo pipefail
	store='{{remote_nix_store}}'
	ref="path:{{justfile_directory()}}"
	names_text="$(nice -n 19 nix eval --raw --eval-store auto --store "$store" --apply 'cs: builtins.concatStringsSep "\n" (builtins.attrNames cs)' "${ref}#checks.x86_64-linux")"
	installables=()
	mapfile -t names <<< "$names_text"
	for name in "${names[@]}"; do
		[[ -z "$name" ]] && continue
		installables+=("${ref}#checks.x86_64-linux.${name}")
	done
	if [[ "${#installables[@]}" -eq 0 ]]; then
		echo "check-remote: no checks.x86_64-linux names" >&2
		exit 1
	fi
	nice -n 19 just _remote-nix-locked nix build --keep-going --max-jobs auto --option cores 80 --no-link --print-build-logs --eval-store auto --store "$store" "${installables[@]}"
	echo "all checks passed"

# Build a single checks.x86_64-linux.<name> output on surmount-2 under the remote file lock.
check-remote-one name:
	#!/usr/bin/env bash
	set -euo pipefail
	store='{{remote_nix_store}}'
	ref="path:{{justfile_directory()}}"
	name="${1:-}"
	if [[ -z "$name" || ! "$name" =~ ^[A-Za-z0-9_-]+$ ]]; then
		echo "check-remote-one: missing or unsafe name (${name})" >&2
		exit 1
	fi
	nice -n 19 just _remote-nix-locked nix build --max-jobs auto --option cores 80 --no-link --print-build-logs --eval-store auto --store "$store" "${ref}#checks.x86_64-linux.${name}"

# Enter the development shell (lean4, just, git, spec_check, aspellWithDicts).
dev:
	nix develop "path:{{justfile_directory()}}"
