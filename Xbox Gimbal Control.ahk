; This example was downloaded from the AutoHotkey forums and modified with OBSBOTController class
; It allows an Xbox360 or compatible controller to move the gimbal using the analog stick


; Joystick Test Script
; http://www.autohotkey.com
; This script helps determine the button numbers and other attributes
; of your joystick. It might also reveal if your joystick is in need
; of calibration; that is, whether the range of motion of each of its
; axes is from 0 to 100 percent as it should be. If calibration is
; needed, use the operating system's control panel or the software
; that came with your joystick.

; July 6, 2005: Added auto-detection of joystick number.
; May 8, 2005 : Fixed: JoyAxes is no longer queried as a means of
; detecting whether the joystick is connected.  Some joysticks are
; gamepads and don't have even a single axis.

; For XBox 360 wireless controller
; Left stick X/Y		-> X,Y (values 0-100)
; Left stick click	-> Button 9
; Right stick X/Y		-> R, U
; Right stick click	-> Button 10
; Button A					-> Button 1
; Button B					-> Button 2
; Button X					-> Button 3
; Button Y					-> Button 4
; Button LB					-> Button 5
; Button RB					-> Button 6
; Button LT					-> Z (values 50-100)
; Button RT					-> Z (values 50-0)
; Start Button			-> Button 8
; Back Button				-> Button 7

; If you want to unconditionally use a specific joystick number, change
; the following value from 0 to the number of the joystick (1-16).
; A value of 0 causes the joystick number to be auto-detected:
#SingleInstance Force
SetBatchLines, -1
#Include <OBSBOTController>
JoystickNumber = 0
myCam := new OBSBOTController("127.0.0.1", 16284)

; END OF CONFIG SECTION. Do not make changes below this point unless
; you wish to alter the basic functionality of the script.

; Auto-detect the joystick number if called for:
if JoystickNumber <= 0
{
	Loop 16  ; Query each joystick number to find out which ones exist.
	{
		GetKeyState, JoyName, %A_Index%JoyName
		if JoyName <>
		{
			JoystickNumber = %A_Index%
			break
		}
	}
	if JoystickNumber <= 0
	{
		MsgBox The system does not appear to have any joysticks.
		ExitApp
	}
}

SetFormat, float, 03  ; Omit decimal point from axis position percentages.
Loop
{
	GetKeyState, joyx, %JoystickNumber%JoyX
	axis_info = X%joyx%
	GetKeyState, joyy, %JoystickNumber%JoyY
	ToolTip % "X: " calculateX(joyx) "`nY: " calculateY(joyy)
	myCam.SetGimbal(60, calculateX(joyx), calculateY(joyy))
	Sleep, 100
}
return

calculateX(joyx) {
    return Round((joyx - 50) * -(129 / 50))
}

calculateY(joyy) {
    return Round((joyy - 50) * (59 / 50))
}