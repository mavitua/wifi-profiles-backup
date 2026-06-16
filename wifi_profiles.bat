:: Wi-Fi Profiles Backup / Restore
:: Simple Windows 10/11 BAT script for exporting and importing saved Wi-Fi profiles.
:: Uses built-in Windows netsh wlan commands.
:: Warning: exported XML files may contain Wi-Fi passwords in plain text.
@echo off
chcp 65001 >nul
title Wi-Fi profiles backup / restore

:: Получаем папку скрипта и убираем финальный слэш
set "SCRIPT_DIR=%~dp0"
if "%SCRIPT_DIR:~-1%"=="\" set "SCRIPT_DIR=%SCRIPT_DIR:~0,-1%"

set "BACKUP_DIR=%SCRIPT_DIR%\wifi_profiles"

:: Проверка запуска от администратора
fltmc >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo ERROR: Run this file as Administrator.
    echo Right click - Run as administrator.
    echo.
    pause
    exit /b 1
)

:menu
cls
echo ===============================
echo Wi-Fi profiles backup / restore
echo ===============================
echo.
echo 1 - Backup saved Wi-Fi profiles to XML
echo 2 - Restore Wi-Fi profiles from XML
echo 3 - Show saved backup folder
echo 0 - Exit
echo.

set "choice="
set /p choice=Choose action: 

if "%choice%"=="1" goto backup
if "%choice%"=="2" goto restore
if "%choice%"=="3" goto openfolder
if "%choice%"=="0" exit /b 0

goto menu


:backup
cls
echo Backup Wi-Fi profiles...
echo.

if not exist "%BACKUP_DIR%" (
    mkdir "%BACKUP_DIR%"
)

if %errorlevel% neq 0 (
    echo.
    echo ERROR: Cannot create backup folder:
    echo %BACKUP_DIR%
    echo.
    pause
    goto menu
)

del /q "%BACKUP_DIR%\*.xml" >nul 2>&1

netsh wlan export profile key=clear folder="%BACKUP_DIR%"

if %errorlevel% neq 0 (
    echo.
    echo ERROR: Export failed.
    echo.
    pause
    goto menu
)

dir /b "%BACKUP_DIR%\*.xml" >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo ERROR: No Wi-Fi profiles were exported.
    echo Maybe this computer has no saved Wi-Fi profiles.
    echo.
    pause
    goto menu
)

echo.
echo Done.
echo Profiles saved to:
echo %BACKUP_DIR%
echo.
echo WARNING:
echo Wi-Fi passwords are saved in XML as plain text.
echo Do not send this folder to anyone.
echo.
pause
goto menu


:restore
cls
echo Restore Wi-Fi profiles...
echo.

if not exist "%BACKUP_DIR%" (
    echo ERROR: Folder not found:
    echo %BACKUP_DIR%
    echo.
    pause
    goto menu
)

dir /b "%BACKUP_DIR%\*.xml" >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: No XML profiles found in:
    echo %BACKUP_DIR%
    echo.
    pause
    goto menu
)

for %%F in ("%BACKUP_DIR%\*.xml") do (
    echo Importing: %%~nxF
    netsh wlan add profile filename="%%F" user=all

    if errorlevel 1 (
        echo ERROR: Failed to import %%~nxF
    ) else (
        echo OK: %%~nxF
    )

    echo.
)

echo Done.
echo Wi-Fi profiles restored.
echo.
pause
goto menu


:openfolder
if not exist "%BACKUP_DIR%" (
    mkdir "%BACKUP_DIR%"
)

explorer "%BACKUP_DIR%"
goto menu