@echo off
setlocal EnableDelayedExpansion
title ATMBreach - Mod Installer (by Integer)

echo =====================================================================
echo   ATMBreach - Standalone GTA VI Mod Installer
echo   Author: Integer
echo =====================================================================
echo.

set "SRC_DIR=%~dp0files"
if not exist "%SRC_DIR%\ATMBreach.asi" (
    echo [ERROR] Missing "%SRC_DIR%\ATMBreach.asi".
    echo Please extract the entire archive before running Install.bat.
    echo.
    pause
    exit /b 1
)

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
    echo.
    echo [WARNING] Folder "%MODS_DIR%" does not exist yet.
    set /p "CREATE_DIR=Create it now? (Y/N): "
    if /I not "!CREATE_DIR!"=="Y" if /I not "!CREATE_DIR!"=="J" (
        echo Installation cancelled.
        pause
        exit /b 1
    )
    mkdir "%MODS_DIR%" 2>nul
    if errorlevel 1 (
        echo [ERROR] Could not create "%MODS_DIR%".
        pause
        exit /b 1
    )
)

echo.
echo Installing ATMBreach into: "%MODS_DIR%"
copy /Y "%SRC_DIR%\ATMBreach.asi" "%MODS_DIR%\ATMBreach.asi" >nul
if errorlevel 1 (
    echo [ERROR] Failed to copy ATMBreach.asi. Is GTA VI currently running?
    pause
    exit /b 1
)

if exist "%MODS_DIR%\ATMBreach.ini" (
    echo [INFO] Existing ATMBreach.ini detected.
    set /p "OVERWRITE_INI=Overwrite existing ATMBreach.ini with defaults? (Y/N): "
    if /I "!OVERWRITE_INI!"=="Y" (
        copy /Y "%SRC_DIR%\ATMBreach.ini" "%MODS_DIR%\ATMBreach.ini" >nul
        echo [OK] ATMBreach.ini updated.
    ) else if /I "!OVERWRITE_INI!"=="J" (
        copy /Y "%SRC_DIR%\ATMBreach.ini" "%MODS_DIR%\ATMBreach.ini" >nul
        echo [OK] ATMBreach.ini updated.
    ) else (
        echo [OK] Kept your existing ATMBreach.ini.
    )
) else (
    copy /Y "%SRC_DIR%\ATMBreach.ini" "%MODS_DIR%\ATMBreach.ini" >nul
    echo [OK] ATMBreach.ini installed.
)

echo.
echo =====================================================================
echo   [SUCCESS] ATMBreach has been installed!
echo   Start GTA VI or press INSERT in-game to load the mod.
echo =====================================================================
echo.
pause
endlocal
