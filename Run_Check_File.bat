@echo off
REM ================================
REM Run Check File Details
REM ================================

REM Get the folder where this BAT file is located
set SCRIPT_DIR=%~dp0

REM Build the PS1 path (make sure the PS1 file name matches your actual script)
set SCRIPT_PATH=%SCRIPT_DIR%check_file_details_v1.00.ps1

echo Running PowerShell script at:
echo %SCRIPT_PATH%
echo.

REM Run the PS1 with ExecutionPolicy bypass
powershell.exe -ExecutionPolicy Bypass -File "%SCRIPT_PATH%"

echo.
echo Scan Completed.
pause
