#!/bin/bash
# Installs Sinowi from this folder: the app into ~/Applications, the VST3 and AU
# plug-ins into ~/Library/Audio/Plug-Ins, and clears macOS's download block.
# Replaces Sydrahynth (Sinowi's former name) if it is installed, keeping its data.
cd "$(dirname "$0")" || exit 1
echo "Installing Sinowi..."
echo
if [ "$(uname -m)" != "arm64" ]; then
    echo "Sorry: Sinowi needs a Mac with Apple Silicon (M1 or newer)."
    read -r -p "Press Return to close." _
    exit 1
fi
APPS="$HOME/Applications"
VST3="$HOME/Library/Audio/Plug-Ins/VST3"
COMPONENTS="$HOME/Library/Audio/Plug-Ins/Components"
SUPPORT="$HOME/Library/Application Support"
DATA="$SUPPORT/sinowi"

install_item() {
    local source="$1" folder="$2"
    local name
    name="$(basename "$source")"
    mkdir -p "$folder"
    rm -rf "${folder:?}/$name"
    ditto "$source" "$folder/$name"
    xattr -dr com.apple.quarantine "$folder/$name" 2>/dev/null || true
    echo "  $name  ->  $folder"
}
install_item "Sinowi.app" "$APPS"
install_item "Plug-Ins/Sinowi.vst3" "$VST3"
install_item "Plug-Ins/Sinowi.component" "$COMPONENTS"

# An earlier Sydrahynth install: carry its firmware, banks and settings over once,
# then remove the old app and plug-ins (Sinowi opens projects saved with them).
if [ -d "$SUPPORT/sydrahynth" ] && [ ! -d "$DATA" ]; then
    ditto "$SUPPORT/sydrahynth" "$DATA"
    if [ -f "$DATA/sydrahynth.settings" ]; then
        sed 's#Application Support/sydrahynth/#Application Support/sinowi/#g' "$DATA/sydrahynth.settings" > "$DATA/sinowi.settings"
        rm -f "$DATA/sydrahynth.settings"
    fi
    echo "  Carried Sydrahynth's firmware and settings over"
fi
if [ -f "$SUPPORT/Sydrahynth.settings" ] && [ ! -f "$SUPPORT/Sinowi.settings" ]; then
    cp -p "$SUPPORT/Sydrahynth.settings" "$SUPPORT/Sinowi.settings"
fi
for old in "$APPS/Sydrahynth.app" "$VST3/Sydrahynth.vst3" "$COMPONENTS/Sydrahynth.component"; do
    [ -e "$old" ] && rm -rf "$old" && echo "  Removed the old $(basename "$old")"
done
killall -9 AudioComponentRegistrar >/dev/null 2>&1 || true  # makes hosts see the new AU

mkdir -p "$DATA"
echo
if ls "$DATA"/*.dat >/dev/null 2>&1; then
    echo "Firmware found. You're ready: open Sinowi from the Applications folder in your home folder."
else
    echo "Last step: put Hydrasynth_Desktop_Firmware_2.2.0.dat from ASM's Hydrasynth Desktop"
    echo "firmware pack into the folder that is opening now (optionally also a .hydra patch bank)."
    open "$DATA"
fi
echo
read -r -p "Done. Press Return to close this window." _
