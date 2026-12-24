#!/bin/bash
# Stages verifies then activates a versioned release; see package script.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
pkg="$(basename "$here")"
program="${pkg%-linux-x86_64}"
bins="physis physis-gui physis-world physis-hud physis-overlay physis-paper physis-field physis-service"
rollback=""
uninstall=0
dest=""
for arg in "$@"; do
  case "$arg" in
    --rollback) rollback="previous" ;;
    --uninstall) uninstall=1 ;;
    --*) echo "unknown option: $arg" >&2; exit 2 ;;
    legacy|previous|physis-*)
      if [ -n "$rollback" ]; then rollback="$arg"; else dest="$arg"; fi ;;
    *) dest="$arg" ;;
  esac
done
if [ -n "$rollback" ] && [ "$rollback" != "previous" ] && [ "$rollback" != "legacy" ] \
   && [[ "$rollback" != physis-* ]]; then
  dest="$rollback"; rollback=""
fi
if [ "$uninstall" = 1 ] && [ -n "$rollback" ]; then
  echo "choose either --uninstall or --rollback" >&2; exit 2
elif [ "$rollback" = "previous" ]; then
  echo "usage: install.sh --rollback <release-id|legacy> [dest]" >&2; exit 2
fi
dest="${dest:-$HOME/.local/bin}"
state="$dest/.physis-open"
releases="$state/releases"
current_link="$state/current"

verify_file() {
  local f="$1" want got
  want="$(awk -v n="$f" '$2==n || $2=="./"n {print $1; exit}' "$here/SHA256SUMS.txt")"
  [ -n "$want" ] || { echo "refusing to install: $f is not in SHA256SUMS.txt" >&2; exit 1; }
  got="$(sha256sum "$here/$f" | cut -d' ' -f1)"
  [ "$got" = "$want" ] || { echo "checksum verification failed: $f" >&2; exit 1; }
}

verify_release() {
  local id="$1" dir="$releases/$1" f actual
  for f in $bins LICENSE BINARY-LICENSE.txt install.sh; do
    if [ ! -f "$dir/$f" ] || [ -L "$dir/$f" ]; then
      echo "cannot verify cached release $id: missing regular $f; install from a verified archive" >&2
      return 1
    fi
  done
  for f in $bins; do
    if [ ! -x "$dir/$f" ]; then
      echo "cannot verify cached release $id: $f is not executable" >&2
      return 1
    fi
  done
  # Match the ordered package manifest used to name this release.
  actual="$(cd "$dir" && sha256sum $bins LICENSE BINARY-LICENSE.txt install.sh | sha256sum | cut -d' ' -f1)" || return 1
  if [ "$actual" != "${id##*-}" ]; then
    echo "checksum verification failed for cached release $id" >&2
    return 1
  fi
}

activate() {
  local id="$1"
  rm -f "$current_link.tmp.$$"
  ln -sfn "releases/$id" "$current_link.tmp.$$"
  mv -T "$current_link.tmp.$$" "$current_link"
}

managed_launcher() {
  local b="$1" target id
  target="$(readlink "$dest/$b")" || return 1
  if [ "$target" = ".physis-open/current/$b" ]; then return 0; fi
  case "$target" in
    ".physis-open/releases/"*"/$b")
      id="${target#".physis-open/releases/"}"
      id="${id%/*}"
      [[ "$id" == physis-* && "$id" != */* ]] && [ -f "$releases/$id/.complete" ]
      ;;
    *) return 1 ;;
  esac
}

switch_bins() {
  local scope="${1:-all}"
  local b target
  for b in $bins; do
    target=".physis-open/current/$b"
    if [ "$(readlink "$dest/$b" || true)" = "$target" ]; then continue; fi
    if [ "$scope" = managed ] && ! managed_launcher "$b"; then continue; fi
    rm -f "$dest/.link.tmp.$$"
    ln -s "$target" "$dest/.link.tmp.$$"
    mv -T "$dest/.link.tmp.$$" "$dest/$b"
  done
}

prepare_legacy_targets() {
  local b target legacy="$releases/legacy"
  for b in $bins; do
    if [ ! -L "$legacy/links/$b" ] || [ -L "$legacy/$b" ]; then continue; fi
    target="$(readlink "$legacy/links/$b")"
    case "$target" in /*) ;; *) target="../../../$target" ;; esac
    ln -s "$target" "$legacy/$b"
  done
}

restore_legacy() {
  local scope="$1" b target
  [ -f "$releases/legacy/.complete" ] || { echo "no complete legacy release recorded" >&2; return 1; }
  prepare_legacy_targets
  if [ -L "$current_link" ]; then switch_bins "$scope"; fi
  activate legacy
  for b in $bins; do
    if [ "$scope" = managed ] && ! managed_launcher "$b"; then continue; fi
    if [ -L "$releases/legacy/links/$b" ]; then
      target="$(readlink "$releases/legacy/links/$b")"
      rm -f "$dest/.link.tmp.$$"; ln -s "$target" "$dest/.link.tmp.$$"; mv -T "$dest/.link.tmp.$$" "$dest/$b"
    elif [ -f "$releases/legacy/$b" ]; then
      rm -f "$dest/.link.tmp.$$"; cp -p "$releases/legacy/$b" "$dest/.link.tmp.$$"; mv -T "$dest/.link.tmp.$$" "$dest/$b"
    else
      rm -f "$dest/$b"
    fi
  done
}

# Verify the package before modifying the destination.
if [ "$uninstall" = 1 ]; then
  if [ ! -d "$releases" ]; then
    echo "no managed installation in $dest"
    exit 0
  fi
elif [ -z "$rollback" ]; then
  (cd "$here" && sha256sum -c SHA256SUMS.txt) || { echo "checksum verification failed — refusing to install" >&2; exit 1; }
  for f in $bins LICENSE BINARY-LICENSE.txt install.sh; do verify_file "$f"; done
fi

mkdir -p "$releases"
exec 9>"$state/install.lock"
flock -x 9

if [ "$uninstall" = 1 ]; then
  restore_legacy managed
  echo "uninstalled managed launchers from $dest; user data and cached releases retained"
  exit 0
fi

if [ -n "$rollback" ]; then
  if [ "$rollback" = "legacy" ]; then
    restore_legacy all
    echo "rolled back to legacy install in $dest"
    exit 0
  fi
  target_id="$rollback"
  [[ "$target_id" =~ ^physis-[^/]+-[0-9a-f]{64}$ ]] || {
    echo "invalid release ID: $target_id" >&2; exit 2
  }
  [ -f "$releases/$target_id/.complete" ] || { echo "release $target_id is missing or incomplete" >&2; exit 1; }
  verify_release "$target_id"
  prepare_legacy_targets
  switch_bins
  activate "$target_id"
  echo "rolled back to $target_id in $dest"
  exit 0
fi

manifest_digest="$(
  for f in $bins LICENSE BINARY-LICENSE.txt install.sh; do
    awk -v n="$f" '$2==n || $2=="./"n {print $1"  "n; exit}' "$here/SHA256SUMS.txt"
  done | sha256sum | cut -d' ' -f1
)"
release_id="$program-$manifest_digest"
stage_dir="$releases/$release_id"
if [ ! -f "$stage_dir/.complete" ]; then
  rm -rf "$stage_dir"; mkdir -p "$stage_dir"
  for b in $bins; do install -m 755 "$here/$b" "$stage_dir/$b"; done
  install -m 644 "$here/LICENSE" "$here/BINARY-LICENSE.txt" "$here/install.sh" "$stage_dir"
fi
verify_release "$release_id"
if [ ! -f "$stage_dir/.complete" ]; then touch "$stage_dir/.complete"; fi

# First install over a pre-existing tree: preserve it as `legacy` before
# switching anything. Symlinks keep their link text; regular files are copied.
if [ ! -L "$current_link" ] && [ ! -f "$releases/legacy/.complete" ]; then
  mkdir -p "$releases/legacy/links"
  for b in $bins; do
    if [ -L "$dest/$b" ]; then
      ln -sfn "$(readlink "$dest/$b")" "$releases/legacy/links/$b"
    elif [ -f "$dest/$b" ]; then
      cp -p "$dest/$b" "$releases/legacy/$b"
    fi
  done
  touch "$releases/legacy/.complete"
fi
prepare_legacy_targets
if [ ! -L "$current_link" ]; then activate legacy; fi

# Old direct launchers are re-pointed through the still-active release first.
switch_bins
activate "$release_id"
echo "installed $release_id into $dest (add it to PATH if needed)"
printf 'rollback: %q --rollback legacy %q\n' "$here/install.sh" "$dest"
printf 'uninstall: %q --uninstall %q\n' "$here/install.sh" "$dest"
