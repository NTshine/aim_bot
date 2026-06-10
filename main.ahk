#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
; #Warn  ; Enable warnings to assist with detecting common errors.
SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.
SetWorkingDir %A_ScriptDir%  ; Ensures a consistent starting directory.

Numpad0::
reload
return

Numpad1::
IfWinActive, Human Benchmark - Aim Trainer
{
    Click, 959, 398
    Loop, {
        PixelSearch, FoundX, FoundY, 486, 189, 1453, 666, 0xFFFFFF, 0, Fast
	ClickX := FoundX + 50
	ClickY := FoundY + 50
        Click, %ClickX%, %ClickY%
    }
}
return