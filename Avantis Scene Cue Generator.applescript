-- Avantis Scene Cue Generator (QLab 5)
-- Builds Network cues that recall Avantis scenes via Bank Select + Program Change.
-- Cues are created in a new, separate cue list.
--
--	Created by: James Dethefson
--	Created on: 12/8/26
--
--	Copyright © 2026 CSU Bakersfield, All Rights Reserved
--

use AppleScript version "2.4" -- Yosemite (10.10) or later
use scripting additions

property cuePrefix : "Avantis Scene " -- cue names: "Avantis Scene 1", "Avantis Scene 2", ...
property patchName : "Avantis" -- Network patch (must be set to Hex in QLab Settings > Network)
property listName : "Avantis Scenes" -- name of the new cue list
property baseChannel : 12 -- Avantis base MIDI channel (1-12); 12 -> BB / CB
property maxScenes : 500 -- Avantis holds 500 scenes

on hexByte(n)
	set digits to "0123456789ABCDEF"
	return (character ((n div 16) + 1) of digits) & (character ((n mod 16) + 1) of digits)
end hexByte

-- Ask how many cues to create
set dlg to display dialog "How many Avantis scene cues? (1-" & maxScenes & ")" default answer "128" buttons {"Cancel", "Create"} default button "Create" with title "Avantis Scene Cue Generator"
try
	set total to (text returned of dlg) as integer
on error
	display dialog "Please enter a whole number." buttons {"OK"} default button "OK" with icon stop
	return
end try
if total < 1 or total > maxScenes then
	display dialog "Enter a number from 1 to " & maxScenes & "." buttons {"OK"} default button "OK" with icon stop
	return
end if

-- Status bytes: Bank Select = B0 + channel, Program Change = C0 + channel
set bankStatus to my hexByte(176 + (baseChannel - 1))
set pcStatus to my hexByte(192 + (baseChannel - 1))

tell application id "com.figure53.QLab.5"
	tell front workspace
		make type "Cue List"
		set sceneList to (first cue whose q name is "Cue List")
		set q name of sceneList to listName
		set current cue list to sceneList
		repeat with n from 1 to total
			set idx to n - 1
			set bankNum to idx div 128 -- 0..3
			set prog to idx mod 128 -- resets to 0 at each bank
			set hexString to bankStatus & " 00 " & (my hexByte(bankNum)) & " " & pcStatus & " " & (my hexByte(prog))
			make type "Network"
			set theCue to the first item of (selected as list)
			set q name of theCue to cuePrefix & n
			set network patch name of theCue to patchName
			set custom string of theCue to hexString
		end repeat
	end tell
end tell

display dialog "Created " & total & " cues in the cue list \"" & listName & "\"." buttons {"OK"} default button "OK"
