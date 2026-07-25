@echo off
title The Lewd Trap Tower - Restore Gallery Backup
setlocal

tasklist /FI "IMAGENAME eq TheLewdTrapTower.exe" 2>NUL | find /I "TheLewdTrapTower.exe" >NUL
if not errorlevel 1 (
    echo Close The Lewd Trap Tower before restoring the backup.
    pause
    exit /b 1
)

set "BACKUP=%~dp0TLTT_PlayerPrefs_Backup.reg"
set "REGPATH=HKCU\Software\TheLewdTrapTower\TheLewdTrapTower"

if exist "%BACKUP%" (
    echo Restoring the saved PlayerPrefs registry backup...
    reg import "%BACKUP%"
    echo.
    echo Backup restored.
) else (
    echo No backup file was found.
    echo Resetting the gallery floor value to 0 instead...
    reg add "%REGPATH%" /v "ClearFloor_h752986916" /t REG_DWORD /d 0 /f >NUL
    reg add "%REGPATH%" /v "ClearFloor" /t REG_DWORD /d 0 /f >NUL
    echo Gallery floor value reset to 0.
)

echo.
pause
