#!/bin/sh
# Builds Sanguine.app into a folder: sh dev/bundle.sh FOLDER
# It is signed for this Mac only. `.github/workflows/release.yml` signs it again for everyone.
set -eu
[ $# -eq 1 ] || { echo "usage: sh dev/bundle.sh FOLDER" >&2; exit 2; }
mkdir -p "$1"
to=$(cd "$1" && pwd)
cd "$(dirname "$0")/.."
[ "$(uname -s)" = Darwin ] || { echo "Sanguine is for the Mac." >&2; exit 1; }
if command -v blood >/dev/null 2>&1; then blood=blood
elif [ -x "$HOME/.blood/bin/blood" ]; then blood="$HOME/.blood/bin/blood"
else echo "Blood 0.0.25 is needed first: https://blood-lang.org" >&2; exit 1; fi

version=$(sh dev/version.sh)
app="$to/Sanguine.app"
[ ! -e "$app" ] || { echo "$app is already there." >&2; exit 1; }
icons=$(mktemp -d)
trap 'rm -rf "$icons"' EXIT
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources" "$icons/icon.iconset"
"$blood" build sanguine.main -o "$app/Contents/MacOS/sanguine"
# At 32 pixels and under, a plainer drawing stays clear.
drawing() { if [ "$1" -le 32 ]; then echo assets/icon-small.png; else echo assets/icon.png; fi; }
for size in 16 32 128 256 512; do
  sips -z $size $size "$(drawing $size)" --out "$icons/icon.iconset/icon_${size}x${size}.png" >/dev/null
  double=$((size * 2))
  sips -z $double $double "$(drawing $double)" --out "$icons/icon.iconset/icon_${size}x${size}@2x.png" >/dev/null
done
iconutil -c icns "$icons/icon.iconset" -o "$app/Contents/Resources/icon.icns"
cp LICENSE NOTICES.md "$app/Contents/Resources/"
sed "s/@VERSION@/$version/g" dev/Info.plist > "$app/Contents/Info.plist"
plutil -lint "$app/Contents/Info.plist" >/dev/null
codesign --force --sign - "$app"
codesign --verify --strict "$app"
