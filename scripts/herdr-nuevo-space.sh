#!/bin/zsh

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Abrir en Herdr
# @raycast.mode compact

# Optional parameters:
# @raycast.icon 🗂️
# @raycast.packageName Herdr
# @raycast.description Abre la carpeta seleccionada en Finder como un nuevo Space de Herdr y trae Herdr.app al frente.

# Documentation:
# @raycast.author Leo

HERDR_APP_BIN="$HOME/.local/bin/herdr-app"
[ -x "$HERDR_APP_BIN" ] || { echo "herdr-app binary not found"; exit 1; }

HERDR_APP="$HOME/Applications/Herdr.app"

# space.new talks to the open window; launch Herdr.app first if it is closed.
if ! /usr/bin/pgrep -f "Herdr.app/Contents/MacOS/Herdr" >/dev/null 2>&1; then
  /usr/bin/open "$HERDR_APP"
  for _ in {1..20}; do "$HERDR_APP_BIN" status >/dev/null 2>&1 && break; sleep 0.25; done
fi

get_selection() {
  /usr/bin/osascript <<'APPLESCRIPT'
tell application "Finder"
  set out to ""
  try
    set sel to (selection as alias list)
  on error
    set sel to {}
  end try
  if (count of sel) = 0 then
    try
      set out to (POSIX path of (target of front window as alias)) & linefeed
    end try
  else
    repeat with i in sel
      set out to out & (POSIX path of i) & linefeed
    end repeat
  end if
  return out
end tell
APPLESCRIPT
}

if [ "$#" -gt 0 ]; then
  raw="$(printf '%s\n' "$@")"
else
  raw="$(get_selection)"
fi

typeset -A seen
created=0
labels=""
while IFS= read -r item; do
  [ -n "$item" ] || continue
  if [ -d "$item" ]; then
    dir="$item"
  else
    dir="$(/usr/bin/dirname "$item")"
  fi
  [ -d "$dir" ] || continue
  [ -n "${seen[$dir]}" ] && continue
  seen[$dir]=1
  label="$(/usr/bin/basename "$dir")"
  [ -n "$label" ] || label="home"
  "$HERDR_APP_BIN" do space.new --name "$label" --folder "$dir" >/dev/null || { echo "No se pudo crear el Space en Herdr"; exit 1; }
  created=$((created + 1))
  labels="$labels $label"
done <<< "$raw"

[ "$created" -gt 0 ] || { echo "No hay carpeta seleccionada en Finder"; exit 1; }

echo "Nuevo Space:$labels"

/usr/bin/open "$HERDR_APP"
