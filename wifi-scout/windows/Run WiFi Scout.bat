@echo off
rem WiFi Scout launcher for Windows.
rem Keep this file next to wifiscout.pyz and double-click it.
rem Results, including report.html, are saved in this same folder.

cd /d "%~dp0"
set "WS_PY=py"
where py >nul 2>nul || set "WS_PY=python"
%WS_PY% --version >nul 2>nul
if errorlevel 1 goto nopython
if not exist "%~dp0wifiscout.pyz" goto noprogram

%WS_PY% "%~dp0wifiscout.pyz" --data "%~dp0." %*

echo.
echo Finished. report.html is in %~dp0
pause
exit /b 0

:nopython
echo Python is not installed on this computer.
echo Install it from https://www.python.org/downloads/ then double-click this file again.
echo.
pause
exit /b 1

:noprogram
echo wifiscout.pyz is missing. Put it in the same folder as this file.
echo.
pause
exit /b 1
