FileInstall, chess.jpg, %A_Temp%\chess.jpg, 1
FileInstall, chess.mp3, %A_Temp%\chess.mp3, 1

Gui, Add, Picture, x0 y0, %A_Temp%\chess.jpg
Gui, Show

player := ComObjCreate("WMPlayer.OCX")
player.settings.setMode("loop", True)
player.URL := A_Temp "\chess.mp3"
player.controls.play()

return

GuiClose:
player.controls.stop()
ExitApp