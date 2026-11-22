@ECHO OFF
TITLE CommandBridge
ECHO Starting CommandBridge...
POWERSHELL.EXE -NoProfile -ExecutionPolicy Bypass -STA -File "%~dp0CommandBridge.ps1"
IF ERRORLEVEL 1 ECHO The script exited with an error.
PAUSE
