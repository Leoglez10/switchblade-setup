tell application "Finder"
	set sel to selection
	if sel is {} then set sel to {insertion location}
	set out to ""
	repeat with i in sel
		set p to POSIX path of (i as alias)
		if p ends with "/" and p is not "/" then set p to text 1 thru -2 of p
		if out is not "" then set out to out & linefeed
		set out to out & p
	end repeat
	set n to count of sel
end tell
set the clipboard to out
set msg to "✓ Ruta copiada"
if n > 1 then set msg to "✓ " & n & " rutas copiadas"
set hud to POSIX path of (path to resource "hud.scpt")
do shell script "/usr/bin/osascript " & quoted form of hud & " " & quoted form of msg & " >/dev/null 2>&1 &"
