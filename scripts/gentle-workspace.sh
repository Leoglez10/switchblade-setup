#!/bin/bash

# @raycast.schemaVersion 1
# @raycast.title Abrir en Gentle Shell
# @raycast.mode silent
# @raycast.icon 📂
# @raycast.description Open the selected Finder folder as a Gentle Shell workspace

gs="/Applications/Gentle Shell.app/Contents/MacOS/gentle-shell-gpui"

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

open -a "Gentle Shell"
for _ in {1..20}; do
  list=$("$gs" workspace list --json 2>/dev/null) && break
  sleep 0.25
done
[[ -n "$list" ]] || { echo "Gentle Shell is not responding"; exit 1; }

# Reuse the workspace already rooted at this folder.
name=$(jq -r --arg d "$dir" 'map(select(.root == $d))[0].name // empty' <<<"$list")
if [[ -n "$name" ]]; then
  "$gs" workspace switch "$name" >/dev/null || exit 1
else
  name=$(basename "$dir")
  jq -e --arg n "$name" 'any(.name == $n)' <<<"$list" >/dev/null &&
    name="$name ($(basename "$(dirname "$dir")"))"
  "$gs" workspace create "$name" "$dir" >/dev/null || exit 1
fi
echo "Workspace: $name"
