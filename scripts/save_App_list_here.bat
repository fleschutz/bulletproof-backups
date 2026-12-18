@echo off
chcp 65001 >NUL
title ⏳ App export in progress...

set "TARGET_FILE=%~dp0..\DATA\My_Apps.json"
set LOGFILE=..\docs\Logbook.csv

cls
echo.
echo      _________________________________
echo.
echo            Backup of Installed Apps
echo      _________________________________
echo.
echo.
echo.
echo This script will export a list of your installed apps:
echo.
echo.
echo.
echo       TO : %TARGET_FILE%
echo.
echo    USING : winget
echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo Backup is about to start...    (or abort now with [Ctrl] [C])
timeout 9

echo %DATE%; %TIME%; %COMPUTERNAME%; "Apps"; Started; >>%LOGFILE%
winget export -o %TARGET_FILE%
echo %DATE%; %TIME%; %COMPUTERNAME%; "Apps"; Completed; >>%LOGFILE%

title ✅ Apps exported
echo.
echo ✅ Application list saved to %TARGET_FILE% and logged to logbook.
echo   For recovery use 'winget import My_Apps.json' to re-install them.
echo.
echo 💡 When finished: Eject the drive properly(!) and store it in a separate and secure location!
echo.
pause
exit 0
