property scriptPath : "__SCRIPT__"
on launchScript(args)
	try
		set msg to do shell script quoted form of scriptPath & args
	on error errText
		set msg to errText
	end try
	if msg is not "" then display notification msg
end launchScript
on run
	launchScript("")
end run
on open theItems
	repeat with i in theItems
		launchScript(" " & quoted form of POSIX path of i)
	end repeat
end open
