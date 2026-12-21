@echo off
setlocal EnableExtensions
title Windows XP 2024 Theme - Uninstaller

set "DEST=C:\XP2024"
set "ADV=HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced"

echo.
echo  ==========================================================
echo     Windows XP 2024 Theme - Uninstaller
echo  ==========================================================
echo.
echo  First, remove the theme from Windhawk:
echo    Open Windhawk, then Windows 11 Taskbar Styler, then Details.
echo    Either turn the mod off, or clear its Settings text box and save.
echo.
echo  Otherwise the taskbar will keep looking for the deleted images.
echo.
choice /c YN /n /m "  Have you done that? [Y/N]: "
if errorlevel 2 (
    echo.
    echo  No problem - run this again once it's done. Nothing was changed.
    pause
    exit /b 0
)
echo.

echo  [1/3] Restoring your previous taskbar settings ...
if exist "%DEST%\backup\restore.cmd" (
    call "%DEST%\backup\restore.cmd"
    echo        Restored from backup.
) else (
    reg add "%ADV%" /v TaskbarAl /t REG_DWORD /d 1 /f >nul
    echo        No backup found - set taskbar alignment back to Center.
)

echo  [2/3] Removing %DEST% ...
if exist "%DEST%" rmdir /s /q "%DEST%"
if exist "%DEST%" (
    echo        Couldn't remove it completely - delete %DEST% manually.
) else (
    echo        Done.
)

echo  [3/3] Restarting Explorer ...
taskkill /f /im explorer.exe >nul 2>&1
start "" explorer.exe
echo        Done.

echo.
echo  The theme has been removed. You can uninstall Windhawk too if you
echo  don't use it for anything else.
echo.
pause
exit /b 0
