; This script receives a Teams keyboard shortcut as a parameter
; and fires it at all likely Teams meeting windows.
; Usage: AutoHotkey64.exe teams-hotkey.ahk "^+m"
;
; AHK special key notation:
; ^ = Ctrl
; + = Shift
; ! = Alt
; # = Win key

#Requires AutoHotkey v2.0
if A_Args.Length = 0
  ExitApp
hk := A_Args[1]
for hwnd in WinGetList("ahk_exe ms-teams.exe") {
  title := WinGetTitle(hwnd)
  if RegExMatch(title, "^(Shared content|Chat|Microsoft Teams|Calendar|Activity|Files|Teams|Calls|Sharing control bar)")
    continue
  if InStr(title, "(External unfamiliar)")
    continue
  if title = ""
    continue
  WinActivate hwnd
  WinWaitActive hwnd,, 1
  Send hk
}
