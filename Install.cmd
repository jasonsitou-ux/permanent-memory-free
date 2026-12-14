@echo off
setlocal
if not defined CODEX_HOME set "CODEX_HOME=%USERPROFILE%\.codex"
set "dest=%CODEX_HOME%\skills\permanent-memory-free"
if exist "%dest%" goto failed
if not exist "%~dp0permanent-memory-free\SKILL.md" goto failed
mkdir "%dest%" || goto failed
xcopy "%~dp0permanent-memory-free\*" "%dest%" /E /I /H /Y >nul || goto failed
echo Installed. Restart Codex.
if not defined PM_TEST pause
exit /b 0
:failed
echo Installation stopped. Check existing folder, ZIP extraction and permissions.
if not defined PM_TEST pause
exit /b 1
