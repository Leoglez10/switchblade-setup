#!/bin/bash

# @raycast.schemaVersion 1
# @raycast.title Abrir en OpenCode Dev
# @raycast.mode silent
# @raycast.icon 🧠
# @raycast.description Open the selected Finder folder as a project in the OpenCode Dev app

# Optional path argument; otherwise the Finder selection, falling back to the front window.
dir="${1:-$(osascript <<'OSA'
tell application "Finder"
  if selection is not {} then
    return POSIX path of (item 1 of (get selection) as alias)
  end if
  return POSIX path of (insertion location as alias)
end tell
OSA
)}"
[[ -f "$dir" ]] && dir=$(dirname "$dir")
[[ -d "$dir" ]] || { echo "No folder selected"; exit 1; }
dir=$(cd "$dir" && pwd)

enc=$(python3 -c 'import sys,urllib.parse;print(urllib.parse.quote(sys.argv[1],safe=""))' "$dir")
open -b ai.opencode.desktop.dev "opencode://open-project?directory=$enc"
echo "OpenCode Dev: $(basename "$dir")"
