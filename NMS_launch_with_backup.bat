REM ### Archive variant of MarkSpengler's No Man's Sky Autobackup by RedFox.
set zippath=C:\Program Files\7-Zip
set steampath=G:\Games\Steam
set backuplocation=C:\Users\Birgit\Dropbox\Backup\No Man's Sky Saves

rem ### Start NMS
@echo off
start "NMS.exe" "%steampath%\SteamApps\common\No Man's Sky\Binaries\nms.exe"
echo Starting No Man's Sky...
timeout /t 15 /nobreak >nul

rem ### Check for Task
:wait
echo Waiting for NMS to start...
tasklist | find /i "NMS.exe" >nul 2>&1
if errorlevel 1 (
    timeout /t 5 /nobreak >nul
    goto wait
)
echo NMS detected, proceeding with backup...
mkdir %temp%\NMS
For /F %%A In ('PowerShell "(Get-Date).ToString('yyyyMMdd')"') Do Set "mydate=%%A"
For /F %%B In ('PowerShell "(Get-Date).ToString('hh_mm_ss')"') Do Set "mytime=%%B"
set folder="%backuplocation%\[Date-%mydate%-Time-%mytime%]_Game_started"
echo %backuplocation% >%temp%\NMS\exclude.txt
echo cache >>%temp%\NMS\exclude.txt
"%zippath%"\7z.exe a %folder%.7z "%appdata%\HelloGames\NMS\*" -mx5 -x@%temp%\NMS\exclude.txt

rem ### Check if Task is still Running
:check
echo Checking if NMS is still running...
tasklist | find /i "NMS.exe" >nul 2>&1
if errorlevel 1 (
    echo NMS EXITED
    goto cleanup
)
echo NMS is running, checking for save changes...

rem ### Store File Attributes
pushd "%appdata%\HelloGames\NMS\st*"
if exist save.hg dir save.hg|findstr /i /l "save.hg" >%temp%\NMS\last_save_ping.txt
if exist save2.hg dir save2.hg|findstr /i /l "save2.hg" >%temp%\NMS\last_save2_ping.txt
if exist save3.hg dir save3.hg|findstr /i /l "save3.hg" >%temp%\NMS\last_save3_ping.txt
if exist save4.hg dir save4.hg|findstr /i /l "save4.hg" >%temp%\NMS\last_save4_ping.txt
if exist save5.hg dir save5.hg|findstr /i /l "save5.hg" >%temp%\NMS\last_save5_ping.txt
if exist save6.hg dir save6.hg|findstr /i /l "save6.hg" >%temp%\NMS\last_save6_ping.txt
if exist save7.hg dir save7.hg|findstr /i /l "save7.hg" >%temp%\NMS\last_save7_ping.txt
if exist save8.hg dir save8.hg|findstr /i /l "save8.hg" >%temp%\NMS\last_save8_ping.txt
if exist save9.hg dir save9.hg|findstr /i /l "save9.hg" >%temp%\NMS\last_save9_ping.txt
if exist save10.hg dir save10.hg|findstr /i /l "save10.hg" >%temp%\NMS\last_save10_ping.txt
timeout /t 1 /nobreak >nul

rem ### Check Autosaves for Change
set slot=1
set savetype=Auto_save
set savename=save
if exist %savename%.hg dir %savename%.hg|findstr /i /l "%savename%.hg" >%temp%\NMS\current_%savename%_ping.txt
if exist %savename%.hg fc %temp%\NMS\last_%savename%_ping.txt %temp%\NMS\current_%savename%_ping.txt > nul
if errorlevel 1 goto savebackup
set slot=2
set savetype=Auto_save
set savename=save3
if exist %savename%.hg dir %savename%.hg|findstr /i /l "%savename%.hg" >%temp%\NMS\current_%savename%_ping.txt
if exist %savename%.hg fc %temp%\NMS\last_%savename%_ping.txt %temp%\NMS\current_%savename%_ping.txt > nul
if errorlevel 1 goto savebackup
set slot=3
set savetype=Auto_save
set savename=save5
if exist %savename%.hg dir %savename%.hg|findstr /i /l "%savename%.hg" >%temp%\NMS\current_%savename%_ping.txt
if exist %savename%.hg fc %temp%\NMS\last_%savename%_ping.txt %temp%\NMS\current_%savename%_ping.txt > nul
if errorlevel 1 goto savebackup
set slot=4
set savetype=Auto_save
set savename=save7
if exist %savename%.hg dir %savename%.hg|findstr /i /l "%savename%.hg" >%temp%\NMS\current_%savename%_ping.txt
if exist %savename%.hg fc %temp%\NMS\last_%savename%_ping.txt %temp%\NMS\current_%savename%_ping.txt > nul
if errorlevel 1 goto savebackup
set slot=5
set savetype=Auto_save
set savename=save9
if exist %savename%.hg dir %savename%.hg|findstr /i /l "%savename%.hg" >%temp%\NMS\current_%savename%_ping.txt
if exist %savename%.hg fc %temp%\NMS\last_%savename%_ping.txt %temp%\NMS\current_%savename%_ping.txt > nul
if errorlevel 1 goto savebackup

rem ## Check Manual Saves for Change
set slot=1
set savetype=Manual_save
set savename=save2
if exist %savename%.hg dir %savename%.hg|findstr /i /l "%savename%.hg" >%temp%\NMS\current_%savename%_ping.txt
if exist %savename%.hg fc %temp%\NMS\last_%savename%_ping.txt %temp%\NMS\current_%savename%_ping.txt > nul
if errorlevel 1 goto savebackup
set slot=2
set savetype=Manual_save
set savename=save4
if exist %savename%.hg dir %savename%.hg|findstr /i /l "%savename%.hg" >%temp%\NMS\current_%savename%_ping.txt
if exist %savename%.hg fc %temp%\NMS\last_%savename%_ping.txt %temp%\NMS\current_%savename%_ping.txt > nul
if errorlevel 1 goto savebackup
set slot=3
set savetype=Manual_save
set savename=save6
if exist %savename%.hg dir %savename%.hg|findstr /i /l "%savename%.hg" >%temp%\NMS\current_%savename%_ping.txt
if exist %savename%.hg fc %temp%\NMS\last_%savename%_ping.txt %temp%\NMS\current_%savename%_ping.txt > nul
if errorlevel 1 goto savebackup
set slot=4
set savetype=Manual_save
set savename=save8
if exist %savename%.hg dir %savename%.hg|findstr /i /l "%savename%.hg" >%temp%\NMS\current_%savename%_ping.txt
if exist %savename%.hg fc %temp%\NMS\last_%savename%_ping.txt %temp%\NMS\current_%savename%_ping.txt > nul
if errorlevel 1 goto savebackup
set slot=5
set savetype=Manual_save
set savename=save10
if exist %savename%.hg dir %savename%.hg|findstr /i /l "%savename%.hg" >%temp%\NMS\current_%savename%_ping.txt
if exist %savename%.hg fc %temp%\NMS\last_%savename%_ping.txt %temp%\NMS\current_%savename%_ping.txt > nul
if errorlevel 1 goto savebackup
timeout /t 5 /nobreak >nul
goto check

rem ### Save Backup
:savebackup
echo Saving backup now...
pushd "%appdata%\HelloGames\NMS\st*"
For /F %%A In ('PowerShell "(Get-Date).ToString('M_d_yyyy')"') Do Set "mydate=%%A"
For /F %%B In ('PowerShell "(Get-Date).ToString('hh_mm_ss')"') Do Set "mytime=%%B"
set folder="%backuplocation%"\[Date-%mydate%-Time-%mytime%]_Slot_%slot%_%savetype%
"%zippath%"\7z.exe a %folder%.7z *%savename%.hg -mx5
timeout /t 1 /nobreak >nul
goto check

rem ### Cleanup
:cleanup
RD /S /Q %temp%\NMS
exit