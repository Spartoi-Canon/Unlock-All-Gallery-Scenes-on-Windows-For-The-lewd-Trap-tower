@echo off
title The Lewd Trap Tower - Unlock All Gallery
setlocal

echo Close The Lewd Trap Tower before continuing.
echo.
tasklist /FI "IMAGENAME eq TheLewdTrapTower.exe" 2>NUL | find /I "TheLewdTrapTower.exe" >NUL
if not errorlevel 1 (
    echo The game is currently running.
    echo Close it completely, then run this file again.
    echo.
    pause
    exit /b 1
)

set "REGPATH=HKCU\Software\TheLewdTrapTower\TheLewdTrapTower"
set "BACKUP=%~dp0TLTT_PlayerPrefs_Backup.reg"

echo Backing up the current PlayerPrefs registry key...
reg query "%REGPATH%" >NUL 2>&1
if not errorlevel 1 (
    reg export "%REGPATH%" "%BACKUP%" /y >NUL
    echo Backup created:
    echo %BACKUP%
) else (
    echo No existing PlayerPrefs registry key was found.
)

echo.
echo Unlocking all gallery entries...
reg add "%REGPATH%" /v "ClearFloor_h752986916" /t REG_DWORD /d 999 /f >NUL
reg add "%REGPATH%" /v "ClearFloor" /t REG_DWORD /d 999 /f >NUL

if errorlevel 1 (
    echo.
    echo The registry change failed.
    echo Try right-clicking this file and selecting "Run as administrator."
    pause
    exit /b 1
)

echo.
echo All gallery entries should now be unlocked.
echo Start the game and open Gallery.
echo.
pause
