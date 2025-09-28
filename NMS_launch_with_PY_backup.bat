REM ### Launch NMS, then also launch the Autobackup utility 

set steampath=G:\Games\Steam


rem ### Start NMS
@echo off
start "NMS.exe" "%steampath%\SteamApps\common\No Man's Sky\Binaries\nms.exe"
echo Starting No Man's Sky...
timeout /t 10 /nobreak >nul

rem ### Lauch autobackup (replacing this script)
echo Starting Autobackup...
"C:\develop\nms-safegame-autobackup\start_windows_nogui.bat"
