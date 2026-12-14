#!/usr/bin/env bash
# For every Casks/*.rb: check Ruby syntax, download the file its url points
# to and compare the SHA-256 with the cask's. One PASS/FAIL line per cask;
# exits non-zero if any cask fails. Works on macOS (shasum) and Linux
# (sha256sum). CASKS_DIR overrides the default Casks/ next to this script.

set -uo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
casks_dir="${CASKS_DIR:-$root/Casks}"

if command -v sha256sum >/dev/null 2>&1; then
  sha256() { sha256sum "$1" | cut -d' ' -f1; }
else
  sha256() { shasum -a 256 "$1" | cut -d' ' -f1; }
fi

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

# First quoted value of a cask stanza, e.g. field version <file>.
field() {
  sed -nE "s/^[[:space:]]*$1[[:space:]]+\"([^\"]*)\".*/\1/p" "$2" | head -n 1
}

failures=0
count=0

for cask in "$casks_dir"/*.rb; do
  [ -e "$cask" ] || { echo "FAIL: no casks found in $casks_dir"; exit 1; }
  count=$((count + 1))
  name="$(basename "$cask" .rb)"

  fail() {
    echo "FAIL  $name: $*"
    failures=$((failures + 1))
  }

  if ! err="$(ruby -c "$cask" 2>&1 >/dev/null)"; then
    fail "ruby syntax error: $err"
    continue
  fi

  version="$(field version "$cask")"
  want="$(field sha256 "$cask")"
  url="$(field url "$cask")"
  if [ -z "$version" ] || [ -z "$want" ] || [ -z "$url" ]; then
    fail "could not read version, sha256 and url"
    continue
  fi
  url="${url//\#\{version\}/$version}"
  case "$url" in
    *'#{'*) fail "url still has an unresolved interpolation: $url"; continue ;;
  esac

  file="$tmp/$name.download"
  if ! curl --fail --silent --show-error --location --retry 2 \
    --output "$file" "$url" 2>"$tmp/curl.err"; then
    fail "download failed ($url): $(cat "$tmp/curl.err")"
    continue
  fi

  got="$(sha256 "$file")"
  if [ "$got" = "$want" ]; then
    echo "PASS  $name $version"
  else
    fail "sha256 mismatch for $url (cask $want, download $got)"
  fi
  rm -f "$file"
done

echo "verify-casks: $((count - failures))/$count passed"
[ "$failures" -eq 0 ]
