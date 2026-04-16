-- RSP: Read SuperCollider Post Window
-- Reads the last line of the SuperCollider Post Window aloud using VoiceOver.
-- Designed and built by Soheil Zarrinpour with the assistance of AI.

set LF to character id 10

tell application "System Events"
	tell process "SuperCollider"
		tell window 1
			set postText to value of text area 1
		end tell
	end tell
end tell

set AppleScript's text item delimiters to LF
set allLines to text items of postText

repeat while (count of allLines) > 0 and last item of allLines is ""
	set allLines to items 1 thru -2 of allLines
end repeat

if (count of allLines) > 0 then
	set lastLine to last item of allLines
	tell application "VoiceOver"
		output lastLine
	end tell
end if

set AppleScript's text item delimiters to ""
