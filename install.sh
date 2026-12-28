#!/bin/sh
# Builds Sanguine from this folder and puts it in ~/Applications.
#
#   sh install.sh            build and install
#   sh install.sh --remove   take it away again (your files in ~/.config/sanguine stay)
set -eu
cd "$(dirname "$0")"
app="$HOME/Applications/Sanguine.app"
old=dev.sanguine.launcher
agent="$HOME/Library/LaunchAgents/$old.plist"

if [ "${1:-}" = "--remove" ]; then
  [ -f "$agent" ] && { launchctl bootout "gui/$(id -u)" "$agent" 2>/dev/null || true; rm -f "$agent"; }
  osascript -e 'tell application "Sanguine" to quit' >/dev/null 2>&1 || true
  rm -rf "$app"
  echo "Sanguine is gone. Your settings are still in ~/.config/sanguine."
  exit 0
fi

[ "$(uname -s)" = Darwin ] || { echo "Sanguine is for the Mac." >&2; exit 1; }
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
echo "Building. The first time takes a minute or two."
sh dev/bundle.sh "$work"

osascript -e 'tell application "Sanguine" to quit' >/dev/null 2>&1 || true
mkdir -p "$HOME/Applications"
rm -rf "$app"
mv "$work/Sanguine.app" "$app"

# Version 0.1 started at login with a file of its own. The switch in Settings replaces it.
if [ -f "$agent" ]; then
  launchctl bootout "gui/$(id -u)" "$agent" 2>/dev/null || true
  rm -f "$agent"
  echo "To keep starting at login, turn on Start at Login in Sanguine's settings."
fi

echo "Installed in ~/Applications. Opening it now; after this, press Option-Space."
open "$app"
