@echo off
chcp 65001 >NUL
title ⏳ Backup of sysinfo...

set "TARGET_FILE=%~dp0..\DATA\System_info.txt"
set LOGFILE=..\docs\Logbook.csv

cls
echo.
echo      _________________________________
echo.
echo         Backup of System Information
echo      _________________________________
echo.
echo.
echo.
echo This script will save your system information...
echo.
echo.
echo.
echo       TO: %TARGET_FILE%
echo.
echo    USING: msinfo32.exe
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

echo %DATE%; %TIME%; %COMPUTERNAME%; "Sysinfo"; Started; >>%LOGFILE%
msinfo32 /report %TARGET_FILE%
timeout 60
echo %DATE%; %TIME%; %COMPUTERNAME%; "Sysinfo"; Completed; >>%LOGFILE%

title ✅ Sysinfo backed up
echo.
echo ✅ System information saved to %TARGET_FILE% and logged to logfile.
echo.
echo 💡 Eject the drive properly(!) (when finished) and store it in a separate and secure location!
echo.
pause
exit 0
