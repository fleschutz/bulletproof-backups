@echo off
chcp 65001 >NUL
title ⏳ Backup of D: in progress...

set "SOURCE=D:\"
set "TARGET=%~dp0..\DATA\Drive_D\"
set OPTIONS=/MIR /FFT /SL /NJH /NFL /xa:o /r:3 /w:10 /unicode
set LOGFILE=..\docs\Logbook.csv

cls
echo.
echo       __________________________
echo.
echo           Backup of D: Drive
echo       __________________________
echo.
echo.
echo.
echo This script will mirror your D: drive:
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
echo Backup is about to start...    (or abort now with [Ctrl] [C])
timeout 9

echo %DATE%; %TIME%; %COMPUTERNAME%; %SOURCE%; Started; >>%LOGFILE%
if not exist "%TARGET%" mkdir "%TARGET%"
robocopy %SOURCE% %TARGET% %OPTIONS%
echo %DATE%; %TIME%; %COMPUTERNAME%; %SOURCE%; Completed; >>%LOGFILE%

title ✅ Drive D: backed up
echo ✅ Backup of drive D: completed and logged to logfile.
echo.
echo 💡 When finished: Eject the drive properly(!) and store it in a separate and secure location!
echo.
pause
exit 0
