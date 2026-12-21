@echo off
setlocal EnableExtensions
title Windows XP 2024 Theme - Installer
cd /d "%~dp0"

set "DEST=C:\XP2024"
set "BACKUP=%DEST%\backup"
set "ADV=HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced"
set "PERS=HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize"

echo.
echo  ==========================================================
echo     Windows XP 2024 Theme - Taskbar installer
echo  ==========================================================
echo.

rem ---- Sanity checks --------------------------------------------------------
if not exist "assets\start-pill.png" (
    echo  [ERROR] Can't find the assets folder.
    echo          Run install.bat from inside the downloaded repo folder.
    goto :fail
)

set "BUILD=0"
for /f "tokens=3" %%B in ('reg query "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v CurrentBuildNumber 2^>nul ^| find /i "CurrentBuildNumber"') do set "BUILD=%%B"
if %BUILD% LSS 22000 (
    echo  [ERROR] This theme needs Windows 11. Detected build: %BUILD%
    goto :fail
)

rem ---- Choose variant -------------------------------------------------------
echo  Which version do you want?
echo    [L] Light - XP blue taskbar, green Start button
echo    [D] Dark  - near-black taskbar, blue Start button
echo.
choice /c LD /n /m "  Press L or D: "
if errorlevel 2 (
    set "VARIANT=Dark"
    set "CONFIG=config\XP2024-taskbar-dark.yaml"
) else (
    set "VARIANT=Light"
    set "CONFIG=config\XP2024-taskbar.yaml"
)
echo.

rem ---- 1. Copy images -------------------------------------------------------
echo  [1/5] Copying Start button images to %DEST% ...
if not exist "%DEST%" mkdir "%DEST%" 2>nul
if not exist "%DEST%" (
    echo  [ERROR] Couldn't create %DEST%. Try right-clicking install.bat and
    echo          choosing "Run as administrator".
    goto :fail
)
copy /y "assets\start-*.png" "%DEST%\" >nul
if errorlevel 1 (
    echo  [ERROR] Copying the images failed.
    goto :fail
)
echo        Done.

rem ---- 2. Back up current settings (first run only) -------------------------
echo  [2/5] Backing up your current taskbar settings ...
if not exist "%BACKUP%" mkdir "%BACKUP%"
if exist "%BACKUP%\restore.cmd" (
    echo        Backup already exists from an earlier install - keeping it.
) else (
    call :backup
    echo        Saved to %BACKUP%\restore.cmd
)

rem ---- 3. Apply Windows settings --------------------------------------------
echo  [3/5] Setting taskbar alignment to Left ...
reg add "%ADV%" /v TaskbarAl /t REG_DWORD /d 0 /f >nul
echo        Done.
echo.
echo  The theme looks best with Windows set to Dark mode (white tray icons
echo  and pop-ups). This doesn't change your apps' light/dark setting.
choice /c YN /n /m "  Switch Windows mode to Dark? [Y/N]: "
if errorlevel 2 (
    echo        Skipped.
) else (
    reg add "%PERS%" /v SystemUsesLightTheme /t REG_DWORD /d 0 /f >nul
    echo        Done.
)
echo.

rem ---- 4. Check for Windhawk and Start11 ------------------------------------
echo  [4/5] Checking for Windhawk and Start11 ...
set "WINDHAWK="
if exist "%ProgramFiles%\Windhawk\windhawk.exe" set "WINDHAWK=1"
if exist "%ProgramFiles(x86)%\Windhawk\windhawk.exe" set "WINDHAWK=1"
if defined WINDHAWK (
    echo        Windhawk found.
) else (
    echo        Windhawk not found - opening windhawk.net so you can install it.
    start "" "https://windhawk.net"
)
set "START11="
if exist "%ProgramFiles%\Stardock\Start11" set "START11=1"
if exist "%ProgramFiles(x86)%\Stardock\Start11" set "START11=1"
if defined START11 (
    echo        Start11 found. Open Start11 and turn OFF
    echo        "Let Start11 enhance the taskbar", or it will clash with this theme.
)

rem ---- 5. Config to clipboard + restart Explorer ----------------------------
echo  [5/5] Copying the %VARIANT% config to your clipboard and restarting Explorer ...
clip < "%CONFIG%"
taskkill /f /im explorer.exe >nul 2>&1
start "" explorer.exe
echo        Done.

echo.
echo  ==========================================================
echo     Almost there - one manual step in Windhawk:
echo  ==========================================================
echo.
echo    1. Open Windhawk and install the "Windows 11 Taskbar Styler" mod
echo       (Explore tab - search "Taskbar Styler").
echo    2. Click Details, then the Settings tab.
echo    3. Turn on "Textual mode".
echo    4. Clear the text box, press Ctrl+V to paste, then Save settings.
echo.
echo    The %VARIANT% config is already on your clipboard.
echo    If you've copied something since, it's in:
echo      %~dp0%CONFIG%
echo.
pause
exit /b 0

rem ---- Subroutines ----------------------------------------------------------
:backup
set "OLD_AL=1"
set "OLD_LIGHT=1"
for /f "tokens=3" %%V in ('reg query "%ADV%" /v TaskbarAl 2^>nul ^| find /i "TaskbarAl"') do set /a OLD_AL=%%V
for /f "tokens=3" %%V in ('reg query "%PERS%" /v SystemUsesLightTheme 2^>nul ^| find /i "SystemUsesLightTheme"') do set /a OLD_LIGHT=%%V
> "%BACKUP%\restore.cmd" (
    echo @echo off
    echo rem Settings from before the Windows XP 2024 Theme was installed.
    echo reg add "%ADV%" /v TaskbarAl /t REG_DWORD /d %OLD_AL% /f ^>nul
    echo reg add "%PERS%" /v SystemUsesLightTheme /t REG_DWORD /d %OLD_LIGHT% /f ^>nul
)
exit /b 0

:fail
echo.
echo  Nothing else was changed.
pause
exit /b 1
