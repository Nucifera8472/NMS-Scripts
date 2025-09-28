REM ### Launch NMS, then also launch the FreeFileSync 

set steampath=G:\Games\Steam


rem ### Start NMS
@echo off
start "NMS.exe" "%steampath%\SteamApps\common\No Man's Sky\Binaries\nms.exe"
echo Starting No Man's Sky...
timeout /t 15 /nobreak >nul

