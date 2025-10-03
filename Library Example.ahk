; Uses UDP Server
; Requires AHK64
#NoEnv
#SingleInstance Force
#Persistent
#Include <OBSBOTController>
SetBatchLines, -1

; Instantiate OBSBOTController class
myCam := new OBSBOTController("127.0.0.1", 16284)

; Set zoom to 100
myCam.SetZoom(100)
Sleep, 2000

; Reset zoom to 0
myCam.SetZoom(0)
Sleep, 2000

; Set field of view
myCam.SetFOV(2)
Sleep, 2000

; Reset zoom again
myCam.setZoom(0)
Sleep, 2000

; Enable mirror mode
myCam.SetMirror(1)
Sleep, 2000

; Disable mirror mode
myCam.SetMirror(0)
Sleep, 2000

; Move gimbal to position (speed, pan, pitch)
MsgBox "Moving gimbal!"
myCam.SetGimbal(45, 50, 20)
Sleep, 3000

; Reset gimbal to default position
MsgBox "Moving gimbal back!"
myCam.ResetGimbal()

; Unload dll and exit
DllCall("FreeLibrary", "Ptr", "OSC2AHKv1.2.dll")
ExitApp
