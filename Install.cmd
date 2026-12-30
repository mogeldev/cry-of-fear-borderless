@echo off
setlocal
title Cry of Fear - Borderless Fullscreen
echo.
echo   Cry of Fear - Borderless Fullscreen
echo   -----------------------------------
echo   This copies two small files into your game folder.
echo   It does not replace any game files.
echo.

if not exist "%~dp0borderless.asi" goto notextracted
if not exist "%~dp0cof.exe.manifest" goto notextracted

set "GAME=%~1"
if not defined GAME call :find
if defined GAME goto check

echo   I could not find the game automatically.
echo   In Steam: right-click Cry of Fear, Manage, Browse local files.
echo   Then copy the folder address and paste it here.
echo.
set /p "GAME=  Game folder: "
if not defined GAME goto notfound
set "GAME=%GAME:"=%"

:check
if not exist "%GAME%\cof.exe" goto notfound
echo   Game found: "%GAME%"
echo.
copy /y "%~dp0borderless.asi" "%GAME%\" >nul || goto failed
copy /y "%~dp0cof.exe.manifest" "%GAME%\" >nul || goto failed
rem Windows caches "no manifest" per exe timestamp, so refresh it. The file's content does not change.
powershell -NoProfile -Command "(Get-Item -LiteralPath (Join-Path $env:GAME 'cof.exe')).LastWriteTime = Get-Date" || goto failed

set "OPTS="
for /f "delims=" %%r in ('powershell -NoProfile -Command "Get-CimInstance Win32_VideoController | Where-Object CurrentHorizontalResolution | Select-Object -First 1 | ForEach-Object { '-w {0} -h {1}' -f $_.CurrentHorizontalResolution, $_.CurrentVerticalResolution }"') do set "OPTS=%%r"
if not defined OPTS set "OPTS=-w 1920 -h 1080"

echo   Installed! Two things left, you only do them once:
echo.
echo   1. In Steam, right-click Cry of Fear, Properties, Launch Options.
echo      Type this (it should be your screen's resolution):
echo.
echo          %OPTS%
echo.
echo   2. Start the game and tick "Windowed" in the launcher.
echo.
echo   To uninstall, delete borderless.asi and cof.exe.manifest
echo   from the game folder.
echo.
pause
exit /b 0

:notextracted
echo   Some files are missing. Please extract the whole zip first,
echo   then run Install.cmd from the extracted folder.
goto stop

:notfound
echo   cof.exe is not in that folder. Nothing was changed.
goto stop

:failed
echo   Could not finish. If the game is running, close it and try again.
goto stop

:stop
echo.
pause
exit /b 1

:find
set "STEAM="
for /f "tokens=2,*" %%a in ('reg query "HKCU\Software\Valve\Steam" /v SteamPath 2^>nul') do set "STEAM=%%b"
if not defined STEAM exit /b
set "STEAM=%STEAM:/=\%"
if not exist "%STEAM%\steamapps\libraryfolders.vdf" exit /b
for /f "usebackq tokens=1,*" %%a in ("%STEAM%\steamapps\libraryfolders.vdf") do if /i "%%~a"=="path" call :try "%%~b"
exit /b

:try
set "LIB=%~1"
set "LIB=%LIB:\\=\%"
if exist "%LIB%\steamapps\common\Cry of Fear\cof.exe" set "GAME=%LIB%\steamapps\common\Cry of Fear"
exit /b
