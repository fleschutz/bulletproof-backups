@echo off
chcp 65001 >NUL
title ⏳ Backup of M: in progress...

set "SOURCE=M:\"
set "TARGET=%~dp0..\DATA\Drive_M\"
set OPTIONS=/MIR /FFT /SL /NJH /NFL /xa:o /r:3 /w:10 /unicode
set LOGFILE=..\docs\Logbook.csv

cls
echo.
echo       ____________________________
echo.
echo            Backup of M: Drive
echo       ____________________________
echo.
echo.
echo.
echo This script will mirror your M: drive:
echo.
echo.
echo         FROM : %SOURCE%
echo.
echo           TO : %TARGET%
echo.
echo        USING : robocopy
echo.
echo WITH OPTIONS : %OPTIONS%
echo.
echo.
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

echo %DATE%; %TIME%; %COMPUTERNAME%; %SOURCE%; Started; >>%LOGFILE%
if not exist "%TARGET%" mkdir "%TARGET%"
robocopy %SOURCE% %TARGET% %OPTIONS%
echo %DATE%; %TIME%; %COMPUTERNAME%; %SOURCE%; Completed; >>%LOGFILE%

title ✅ Drive M: backed up
echo ✅ Backup of drive M: completed and logged to logbook.
echo.
echo 💡 When finished: Eject the drive properly(!) and store it in a separate and secure location!
echo.
pause
exit 0
