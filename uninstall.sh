#!/bin/bash
# Removes Scramdio completely, for when the app was already dragged to the Trash
# (the in-app About → Uninstall does the same thing). Host it on the website, not in the DMG:
# downloaded shell scripts are quarantined and can't be notarized.
# Asks for your password once (the microphone driver lives in /Library).
set -u
ID="com.scramdioapp.scramdio"
LEGACY_IDS=("local.audioscrambler")
DRIVERS=("/Library/Audio/Plug-Ins/HAL/ScramdioMic.driver" "/Library/Audio/Plug-Ins/HAL/AudioScramblerMic.driver")

echo "This removes the Scramdio microphone, its settings and saved voices."
echo "Sound stops in every app for a few seconds. Don't run it during a call."
read -r -p "Continue? [y/N] " answer
[[ "$answer" =~ ^[Yy]$ ]] || { echo "Cancelled."; exit 0; }

# Quit normally first: a clean quit tells the crash watchdog not to relaunch the app.
osascript -e "tell application id \"$ID\" to quit" >/dev/null 2>&1
sleep 2
pkill -x Scramdio 2>/dev/null
if [ -d "${DRIVERS[0]}" ] || [ -d "${DRIVERS[1]}" ]; then
    sudo rm -rf "${DRIVERS[@]}" && sudo launchctl kickstart -k system/com.apple.audio.coreaudiod 2>/dev/null || sudo killall coreaudiod 2>/dev/null
fi
defaults delete "$ID" 2>/dev/null
for old in "${LEGACY_IDS[@]}"; do defaults delete "$old" 2>/dev/null; done
rm -rf "$HOME/Library/Caches/$ID" "$HOME/Library/HTTPStorages/$ID" "$HOME/Library/HTTPStorages/$ID.binarycookies" \
       "$HOME/Library/Saved Application State/$ID.savedState" \
       "$HOME/Library/Application Support/Scramdio" "$HOME/Library/Caches/Scramdio"   # natural voice model + compiled cache
tccutil reset Microphone "$ID" >/dev/null 2>&1
[ -d "/Applications/Scramdio.app" ] && mv "/Applications/Scramdio.app" "$HOME/.Trash/"
echo "Scramdio is removed."
