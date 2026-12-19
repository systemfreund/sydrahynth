#!/bin/bash
# Makes the Sinowi installer disk image (DMG) from a macOS Release build.
#   scripts/make-dmg.sh [artefacts folder] [version]
# The default artefacts folder is build/Sinowi_artefacts/Release.
# The default version is the project version in CMakeLists.txt.
# The DMG goes into dist/.
set -euo pipefail
cd "$(dirname "$0")/.."

OUT="${1:-build/Sinowi_artefacts/Release}"
VERSION="${2:-$(sed -n 's/^project(sinowi VERSION \([0-9.]*\).*/\1/p' CMakeLists.txt)}"
NAME="Sinowi-$VERSION-macOS-AppleSilicon"

for item in "$OUT/Standalone/Sinowi.app" "$OUT/VST3/Sinowi.vst3" "$OUT/AU/Sinowi.component"; do
    [ -d "$item" ] || { echo "Missing: $item. Build the Release configuration first."; exit 1; }
done

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
STAGE="$WORK/Sinowi"
mkdir -p "$STAGE/Plug-Ins" dist

ditto "$OUT/Standalone/Sinowi.app" "$STAGE/Sinowi.app"
ditto "$OUT/VST3/Sinowi.vst3" "$STAGE/Plug-Ins/Sinowi.vst3"
ditto "$OUT/AU/Sinowi.component" "$STAGE/Plug-Ins/Sinowi.component"

# Ad-hoc signature: Apple Silicon Macs do not run unsigned code. The build is
# not notarized, so macOS asks the user to confirm the first start.
for bundle in "$STAGE/Sinowi.app" "$STAGE/Plug-Ins/Sinowi.vst3" "$STAGE/Plug-Ins/Sinowi.component"; do
    codesign --force --deep --sign - "$bundle"
    codesign --verify --deep "$bundle"
done

cp "packaging/macos/Install Sinowi.command" "$STAGE/"
chmod +x "$STAGE/Install Sinowi.command"
sed "s/@VERSION@/$VERSION/g" "packaging/macos/READ ME FIRST.txt" > "$STAGE/READ ME FIRST.txt"
cp LICENSE "$STAGE/LICENSE.txt"

rm -f "dist/$NAME.dmg"
hdiutil create -volname "Sinowi $VERSION" -srcfolder "$STAGE" \
    -fs HFS+ -format UDZO -ov "dist/$NAME.dmg"
echo "Made dist/$NAME.dmg"
