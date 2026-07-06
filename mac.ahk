SendMode Input

;==========================================
;Switch language cmd+Shift+Space
;==========================================

!sc039::PostMessage, 0x50, 2, 0,, A 

;======================================================
; Disable system menu by Alt
;======================================================
~LAlt::Send {Blind}{vkE8}
~RAlt::Send {Blind}{vkE8}

;======================================================
;Hotkeys cmd+{Key}: 
;  Undo, Cut, Copy, Paste, Save, Find
;======================================================

!sc02C::SendInput ^{sc02C}  ; Undo  cmd+z
!sc02D::SendInput ^{sc02D}  ; Cut cmd+x
!sc02E::SendInput ^{sc02E}  ; Copycmd+c
!sc02F::SendInput ^{sc02F}  ; Paste  cmd+v
!sc031::SendInput ^{sc031}  ; New  cmd+n
!sc01E::SendInput ^{sc01E}  ; Select All cmd+a
!sc01F::SendInput ^{sc01F}  ; Save  cmd+s
!sc021::SendInput ^{sc021}  ; Find  cmd+f
!sc018::SendInput ^{sc018}  ; Open  cmd+o
!sc011::SendInput ^{F4}     ; Close  cmd+w
!sc014::SendInput ^{sc014} ; New Tab cmd+t
!sc013::SendInput ^{sc013} ; Reload cmd+r
!sc030::SendInput ^{sc030}  ; Bold  cmd+b 
!sc017::SendInput ^{sc017}  ; Italic  cmd+i
!+sc014::SendInput ^+{sc014} ; Reopen Tab cmd+shift+t

!LButton::SendInput ^{LButton} ; Cmd + click for new tab

;======================================================
; Screens
;======================================================
!+3::SendInput #{PrintScreen} ; Screen
!+4::SendInput #+s            ; Cut

;======================================================
; Text delete
;======================================================
; Option + Backspace
#Backspace::SendInput ^{Backspace} 

; Cmd + Backspace
!Backspace::SendInput +{Home}{Backspace}

;==============================================================
; RU/ENG Apple Keyboard
;==============================================================

$+5::CheckRus(":","%")  ; : by Shift+5
$+6::CheckRus(",","^")  ; , by Shift+6
$+7::CheckRus(".","&")  ; . by Shift+7
$+8::CheckRus(";","*") ; ; by Shift+8
; $.::CheckRus("/","/")
; $+.::CheckRus("?","?")

$sc035::
    Send, {U+002F}
return

$+sc035::
    Send, {U+003F}
return

; ==========================================
; Navigate text 
; ==========================================
#Left::Send, ^{Left}
#Right::Send, ^{Right}
#Up::Send, ^{Up}
#Down::Send, ^{Down}

+#Left::Send, +^{Left}
+#Right::Send, +^{Right}
+#Up::Send, +^{Up}
+#Down::Send, +^{Down}

^Left::Send, {Home}
^Right::Send, {End}
^Up::Send, ^{Home}
^Down::Send, ^{End}

+^Left::Send, +{Home}
+^Right::Send, +{End}
+^Up::Send, +^{Home}
+^Down::Send, +^{End}

!Left::Send, ^{Left}
!Right::Send, ^{Right}
!Up::Send, ^{Up}
!Down::Send, ^{Down}

+!Left::Send, +^{Left}
+!Right::Send, +^{Right}
+!Up::Send, +^{Up}
+!Down::Send, +^{Down}


CheckRus(rus,eng)
{
SetFormat, Integer, H
WinGet, WinID,, A
ThreadID:=DllCall("GetWindowThreadProcessId", "Int", WinID, "Int", 0)
InputLocaleID:=DllCall("GetKeyboardLayout", "Int", ThreadID)
if(InputLocaleID == "0x4190419")
{
Send %rus%
}
if(InputLocaleId == "0x4090409")
{
SendRaw %eng%
}
Return
}
