@echo off
rem The game is 32-bit, so this must be an x86 build.
for /f "usebackq delims=" %%i in (`"%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe" -latest -products * -property installationPath`) do call "%%i\VC\Auxiliary\Build\vcvars32.bat" >nul
cl /nologo /W4 /O2 /MT /LD "%~dp0borderless.c" /Fo"%TEMP%\borderless.obj" /link /OUT:"%~dp0borderless.asi" /NOIMPLIB /NOEXP user32.lib
