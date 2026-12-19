#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."

cask=Casks/knell.rb
repo=wlkr-si/knell
tag=$(gh release view --repo "$repo" --json tagName --jq .tagName)
if [[ ! "$tag" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "Expected a stable Knell release tag, got $tag" >&2
  exit 1
fi
version=${tag#v}
current=$(awk -F'"' '/^  version / {print $2}' "$cask")
if [[ "$(printf '%s\n' "$current" "$version" | sort -V | tail -1)" != "$version" ]]; then
  echo "Refusing to downgrade Knell from $current to $version" >&2
  exit 1
fi

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
archive="Knell-$version-macos-arm64.zip"
gh release download "$tag" --repo "$repo" --pattern "$archive" --pattern SHA256SUMS --dir "$work"
hash=$(shasum -a 256 "$work/$archive" | awk '{print $1}')
grep -Fxq "$hash  $archive" "$work/SHA256SUMS" || { echo "Knell checksum mismatch" >&2; exit 1; }
ditto -x -k "$work/$archive" "$work/unpacked"
app="$work/unpacked/Knell.app"
test "$(plutil -extract CFBundleShortVersionString raw "$app/Contents/Info.plist")" = "$version"
codesign --verify --deep --strict -R='identifier "si.wlkr.knell" and anchor apple generic and certificate leaf[subject.OU] = "QP9SJRTA44"' "$app"
xcrun stapler validate "$app"
spctl --assess --type execute --verbose=2 "$app"

if [[ "$current" == "$version" ]]; then
  grep -Fxq "  sha256 \"$hash\"" "$cask" || { echo "Published checksum changed for $tag" >&2; exit 1; }
  echo "Knell $version is current"
  exit 0
fi
sed -E -e "s/^  version .*/  version \"$version\"/" -e "s/^  sha256 .*/  sha256 \"$hash\"/" "$cask" > "$work/knell.rb"
ruby -c "$work/knell.rb"
cp "$work/knell.rb" "$cask"
echo "Updated Knell from $current to $version. Review the diff before publishing."
