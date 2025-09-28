REM ### Archive variant of MarkSpengler's No Man's Sky Autobackup by RedFox - Simplified by Nucifera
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
For /F %%B In ('PowerShell "(Get-Date).ToString('HH_mm_ss')"') Do Set "mytime=%%B"
set folder="%backuplocation%\[Date-%mydate%-Time-%mytime%]_Game_started"

:: Save as zip and exclude the cache subfolder
"%zippath%"\7z.exe a %folder%.7z "%appdata%\HelloGames\NMS\*" -mx5 -xr!cache\

rem ### Check if Task is still Running
:check
REM echo Checking if NMS is still running...
tasklist | find /i "NMS.exe" >nul 2>&1
if errorlevel 1 (
    echo NMS EXITED
    goto cleanup
)
REM echo NMS is running, checking for save changes...

rem ### Initialize last modification time on first run
if not exist %temp%\NMS\last_mod_time.txt (
    echo Initializing save monitoring...
    goto store_current_time
)

rem ### Get current latest modification time
:check_saves
pushd "%appdata%\HelloGames\NMS\st*"
set "current_time=0"
for %%f in (save*.hg) do (
    for /f "tokens=*" %%t in ('powershell "if(Test-Path '%%f') { (Get-Item '%%f').LastWriteTime.ToString('yyyyMMddHHmmss') }"') do (
        if %%t GTR !current_time! set "current_time=%%t"
    )
)
popd

rem ### Compare with stored time
set /p last_time=<%temp%\NMS\last_mod_time.txt
rem strip whitespaces
set last_time=%last_time: =%
REM echo Debug: Comparing timestamps - Last: %last_time%, Current: %current_time%

if "%current_time%" GTR "%last_time%" (
    REM echo Save file change detected! Last: %last_time%, Current: %current_time%
    echo %current_time% > %temp%\NMS\last_mod_time.txt
    goto savebackup
) else (
    REM echo No changes detected. Current: %current_time%, Last: %last_time%
)

timeout /t 10 /nobreak >nul
goto check

rem ### Store current time (for initialization)
:store_current_time
pushd "%appdata%\HelloGames\NMS\st*"
set "current_time=0"
for %%f in (save*.hg) do (
    for /f "tokens=*" %%t in ('powershell "if(Test-Path '%%f') { (Get-Item '%%f').LastWriteTime.ToString('yyyyMMddHHmmss') }"') do (
        if %%t GTR !current_time! set "current_time=%%t"
    )
)
popd
echo %current_time% > %temp%\NMS\last_mod_time.txt
REM echo Baseline timestamp stored: %current_time%
goto check_saves

rem ### Save Backup
:savebackup
echo Saving backup now...
pushd "%appdata%\HelloGames\NMS\st*"
For /F %%A In ('PowerShell "(Get-Date).ToString('yyyyMMdd')"') Do Set "mydate=%%A"
For /F %%B In ('PowerShell "(Get-Date).ToString('HH_mm_ss')"') Do Set "mytime=%%B"
set folder="%backuplocation%"\[Date-%mydate%-Time-%mytime%]_Save_changed
"%zippath%"\7z.exe a %folder%.7z "%appdata%\HelloGames\NMS\*" -mx5 -xr!cache\
timeout /t 1 /nobreak >nul
goto check

rem ### Cleanup
:cleanup
RD /S /Q %temp%\NMS
exit