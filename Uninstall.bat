@echo off
setlocal EnableDelayedExpansion
title ATMBreach - Mod Uninstaller (by Integer)

echo =====================================================================
echo   ATMBreach - Standalone GTA VI Mod Uninstaller
echo   Author: Integer
echo =====================================================================
echo.

set "DEFAULT_VODKA=%LOCALAPPDATA%\VODKA"
echo Enter your VODKA installation folder (or press ENTER for default):
echo Default: %DEFAULT_VODKA%
echo.
set "VODKA_DIR="
set /p "VODKA_DIR=VODKA Path: "

if "%VODKA_DIR%"=="" set "VODKA_DIR=%DEFAULT_VODKA%"
set "VODKA_DIR=%VODKA_DIR:"=%"
if "%VODKA_DIR:~-1%"=="\" set "VODKA_DIR=%VODKA_DIR:~0,-1%"

if /I "%VODKA_DIR:~-5%"=="\mods" (
    set "MODS_DIR=%VODKA_DIR%"
) else (
    set "MODS_DIR=%VODKA_DIR%\mods"
)

if not exist "%MODS_DIR%" (
    echo [ERROR] Folder "%MODS_DIR%" was not found.
    pause
    exit /b 1
)

set "REMOVED=0"
if exist "%MODS_DIR%\ATMBreach.asi" (
    del /F /Q "%MODS_DIR%\ATMBreach.asi"
    if not errorlevel 1 (
        echo [OK] Removed ATMBreach.asi
        set "REMOVED=1"
    ) else (
        echo [ERROR] Could not remove ATMBreach.asi. Close GTA VI first.
    )
)

if exist "%MODS_DIR%\ATMBreach.ini" (
    set /p "DEL_INI=Also delete ATMBreach.ini? (Y/N): "
    if /I "!DEL_INI!"=="Y" (
        del /F /Q "%MODS_DIR%\ATMBreach.ini"
        echo [OK] Removed ATMBreach.ini
        set "REMOVED=1"
    ) else if /I "!DEL_INI!"=="J" (
        del /F /Q "%MODS_DIR%\ATMBreach.ini"
        echo [OK] Removed ATMBreach.ini
        set "REMOVED=1"
    )
)

if "%REMOVED%"=="0" (
    echo [INFO] ATMBreach was not installed in "%MODS_DIR%".
)

echo.
pause
endlocal
