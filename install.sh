#!/usr/bin/env bash
# Install physis-computer. Linux x86_64, no root, no package manager.
#
# What this does, in two lines:
#   Verifies EVERY file against the bundled SHA256SUMS.txt — a missing
#   manifest or a single mismatch aborts the install — then copies four
#   binaries (including both native GUIs), corpus and licence texts into the
#   destination. No network.
#
# Usage:
#   ./install.sh                 → ~/.local/bin
#   ./install.sh /usr/local/bin  → that directory (needs write access)
#   ./install.sh --dry-run       → print the plan, change nothing
#
# Every prior executable is kept as .backup-<sha256> rather than replaced, so a
# bad install is reversible without a reinstall.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"

# Parse args: --dry-run flag + optional destination directory.
DRY_RUN=0
DEST=""
for arg in "$@"; do
    case "$arg" in
        --dry-run) DRY_RUN=1 ;;
        -h|--help)
            sed -n '2,/^$/p' "$0" | sed 's/^# \{0,1\}//'
            exit 0 ;;
        *) DEST="$arg" ;;
    esac
done
DEST="${DEST:-$HOME/.local/bin}"

# Binaries live in ./bin/ when this is the unpacked public repository, and
# beside this script when it is the contents of a release tarball. Accept both
# rather than making the reader work out which layout they downloaded.
BIN_SRC="$HERE"
if [ ! -f "$HERE/physis" ] && [ -f "$HERE/bin/physis" ]; then
    BIN_SRC="$HERE/bin"
fi

# The checksum manifest is required, not optional: an install that cannot
# prove what it copies must not run. Release tarballs carry it at the top
# level (beside this script, with entries like ./physis or ./bin/physis);
# an unpacked repository may carry it beside the binaries instead.
MANIFEST=""
for candidate in "$HERE/SHA256SUMS.txt" "$BIN_SRC/SHA256SUMS.txt"; do
    if [ -f "$candidate" ]; then
        MANIFEST="$candidate"
        break
    fi
done
if [ -z "$MANIFEST" ]; then
    echo "missing SHA256SUMS.txt — no checksum manifest in $HERE or $BIN_SRC" >&2
    echo "refusing to install: verification is required, not optional" >&2
    exit 1
fi
MANIFEST_DIR="$(cd "$(dirname "$MANIFEST")" && pwd)"

# Never overwrite an existing corpus: it may contain user data.
CORPUS_SRC="$HERE/corpus"
[ -d "$CORPUS_SRC" ] || CORPUS_SRC="$BIN_SRC/corpus"
if [ -d "$CORPUS_SRC" ]; then
    CORPUS_DEST="$(realpath -m -- "$DEST/../share/physis")/corpus"
    if [ -e "$CORPUS_DEST" ] || [ -L "$CORPUS_DEST" ]; then
        echo "refusing to overwrite existing corpus at $CORPUS_DEST; use a different prefix" >&2
        exit 1
    fi
fi

if [ "$DRY_RUN" = 1 ]; then
    echo "[dry-run] PLAN — prints what would happen. Writes nothing, backs up nothing, verifies nothing yet."
    echo "[dry-run] destination:      $DEST"
    echo "[dry-run] binary source:    $BIN_SRC"
    echo "[dry-run] plan: verify every file against $MANIFEST, then copy"
    for executable in physis physis-hud physis-gui physis-overlay physis-paper physis-service physis-next; do
        if [ ! -f "$BIN_SRC/$executable" ]; then
            echo "[dry-run] missing $executable in $BIN_SRC — is this a complete download?" >&2
            exit 1
        fi
        if [ -e "$DEST/$executable" ]; then
            OLD_HASH="$(sha256sum "$DEST/$executable" | cut -d ' ' -f1)"
            echo "[dry-run] would back up existing $DEST/$executable → .backup-$OLD_HASH"
        fi
        echo "[dry-run] would install $executable → $DEST/$executable (0755)"
    done
    if [ -d "$CORPUS_SRC" ]; then
        echo "[dry-run] would install corpus → $CORPUS_DEST"
    fi
    for licence in LICENSE BINARY-LICENSE.txt; do
        if [ -f "$HERE/$licence" ] || [ -f "$BIN_SRC/$licence" ]; then
            echo "[dry-run] would install $licence → $(cd "$DEST" 2>/dev/null && pwd || echo "$DEST")/../share/physis/$licence"
        else
            echo "[dry-run] missing $licence — the real install would refuse" >&2
            exit 1
        fi
    done
    exit 0
fi

(cd "$MANIFEST_DIR" && sha256sum -c "$(basename "$MANIFEST")") || {
    echo "checksum verification failed — refusing to install" >&2
    exit 1
}

# `sha256sum -c` only proves the listed entries match. It says nothing about a
# file the manifest never lists, so a symlink, a FIFO or an injected file would
# be copied *unverified*. Verify the set, not just the hashes: every file this
# script installs must be a regular file and must be listed.
LISTED="$(sed -n 's/^[0-9a-f]\{64\}  //p' "$MANIFEST")"
# Membership tests use a herestring, not `printf "$LISTED" | grep -q`: under
# pipefail, grep -q exiting at an early match SIGPIPEs the printf producer
# (141) and the pipeline reads as FAILURE — a nondeterministic false refusal
# of covered files. A herestring has no producer process to kill.
require_listed() {
    local path="$1" rel not_regular
    case "$path" in
        "$MANIFEST_DIR"/*) ;;
        *) return 0 ;;  # a manifest beside the binaries cannot cover them
    esac
    rel="${path#"$MANIFEST_DIR"/}"
    # `find <symlink> -mindepth 1` yields nothing (GNU does not traverse a
    # symlinked start point) and `-f`/`-d` follow links, so a symlinked corpus
    # would pass this check with zero files verified and then be copied anyway.
    if [ -L "$path" ]; then
        echo "refusing to install: $rel is a symbolic link" >&2
        exit 1
    fi
    # Directories are legitimate containers; only something that is neither a
    # file nor a directory (symlink, FIFO, device) is refused. A flat test
    # fixture hides this: the shipped corpus has nested directories.
    not_regular="$(find "$path" -mindepth 1 ! -type f ! -type d -print -quit 2>/dev/null || true)"
    if [ -n "$not_regular" ] || { [ ! -f "$path" ] && [ ! -d "$path" ]; }; then
        echo "refusing to install: ${not_regular:-$rel} is not a regular file" >&2
        exit 1
    fi
    if [ -f "$path" ]; then
        if ! grep -qxF -e "$rel" -e "./$rel" <<< "$LISTED"; then
            echo "refusing to install: $rel is not covered by $(basename "$MANIFEST")" >&2
            exit 1
        fi
        return 0
    fi
    while IFS= read -r -d '' entry; do
        rel="${entry#"$MANIFEST_DIR"/}"
        if ! grep -qxF -e "$rel" -e "./$rel" <<< "$LISTED"; then
            echo "refusing to install: $rel is not covered by $(basename "$MANIFEST")" >&2
            exit 1
        fi
    done < <(find "$path" -type f -print0)
}

for executable in physis physis-hud physis-gui physis-overlay physis-paper physis-service physis-next; do
    require_listed "$BIN_SRC/$executable"
done
require_listed "$CORPUS_SRC"
# The licence texts are resolved below (a tarball may keep them under `docs/`),
# so they are checked after resolution: the file actually installed must be the
# file that was verified.

# Resolve the licence texts before anything is written. A package that cannot
# say what its binaries are licensed under is not a complete download, and
# refusing after the copy would leave a half-installed tree behind.
LICENCE_APACHE=""
LICENCE_BINARY=""
for candidate in "$HERE/LICENSE" "$BIN_SRC/LICENSE" "$HERE/docs/LICENSE" "$BIN_SRC/docs/LICENSE"; do
    if [ -f "$candidate" ]; then LICENCE_APACHE="$candidate"; break; fi
done
for candidate in "$HERE/BINARY-LICENSE.txt" "$BIN_SRC/BINARY-LICENSE.txt" \
                 "$HERE/docs/BINARY-LICENSE.txt" "$BIN_SRC/docs/BINARY-LICENSE.txt"; do
    if [ -f "$candidate" ]; then LICENCE_BINARY="$candidate"; break; fi
done
if [ -z "$LICENCE_APACHE" ] || [ -z "$LICENCE_BINARY" ]; then
    missing=""
    [ -n "$LICENCE_APACHE" ] || missing="$missing LICENSE"
    [ -n "$LICENCE_BINARY" ] || missing="$missing BINARY-LICENSE.txt"
    echo "missing$missing — refusing to install without the licence text ($HERE or $BIN_SRC)" >&2
    exit 1
fi
# Check the texts that will actually be installed, wherever they were found.
require_listed "$LICENCE_APACHE"
require_listed "$LICENCE_BINARY"

mkdir -p "$DEST"
for executable in physis physis-hud physis-gui physis-overlay physis-paper physis-service physis-next; do
    if [ ! -f "$BIN_SRC/$executable" ]; then
        echo "missing $executable in $BIN_SRC — is this a complete download?" >&2
        exit 1
    fi
    if [ -L "$DEST/$executable" ]; then
        # `install` would write through the link and truncate whatever it
        # points at; a symlink in the destination is not ours to replace.
        echo "refusing to install: $DEST/$executable is a symbolic link" >&2
        exit 1
    fi
    if [ -e "$DEST/$executable" ]; then
        OLD_HASH="$(sha256sum "$DEST/$executable" | cut -d ' ' -f1)"
        BACKUP="$DEST/$executable.backup-$OLD_HASH"
        cp -p --no-clobber -- "$DEST/$executable" "$BACKUP"
        if [ -L "$BACKUP" ] || [ ! -f "$BACKUP" ] || [ "$(sha256sum "$BACKUP" | cut -d ' ' -f1)" != "$OLD_HASH" ]; then
            echo "backup verification failed: $BACKUP" >&2
            exit 1
        fi
    fi
    install -m 755 "$BIN_SRC/$executable" "$DEST/$executable"
done

# The interview corpus is data, not code, and it is what lets `physis quiz`
# and `physis q` answer in any directory rather than only inside a Physis
# checkout. It goes beside the binaries at the exact prefix the runtime's
# shipped-corpus fallback searches, so the install location and the lookup
# cannot drift apart.
if [ -d "$CORPUS_SRC" ]; then
    mkdir -p "$(dirname "$CORPUS_DEST")"
    mkdir "$CORPUS_DEST"
    cp -R "$CORPUS_SRC/." "$CORPUS_DEST/"
    printf 'Installed interview corpus at %s\n' "$CORPUS_DEST"
fi

# The licence texts travel with the binaries: a user who has the executable has
# the terms it was licensed under, without going back to the download page.
LICENCE_DEST="$(cd "$DEST" && pwd)/../share/physis"
mkdir -p "$LICENCE_DEST"
install -m 644 "$LICENCE_APACHE" "$LICENCE_DEST/LICENSE"
install -m 644 "$LICENCE_BINARY" "$LICENCE_DEST/BINARY-LICENSE.txt"
printf 'Installed LICENSE and BINARY-LICENSE.txt at %s\n' "$LICENCE_DEST"

printf 'Installed physis-computer in %s\n' "$DEST"
printf 'Prior binaries retained as .backup-<sha256>.\n\n'
cat <<'NEXT'
Next:
  physis demo                                ← the 30-second tour (runs anywhere)
  cd ~/your-project && physis computer       ← first run on your own code
  physis-hud                                 ← the full TUI

Nothing here needs an account, a network, or a model download.
NEXT
