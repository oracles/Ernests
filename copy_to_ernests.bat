@echo off
setlocal
set "SOURCE=%~dp0index.html"
set "DEST=C:\temp\Ernests"
if not exist "%SOURCE%" (
  echo ERROR: index.html not found next to this BAT file.
  pause
  exit /b 1
)
if not exist "%DEST%" mkdir "%DEST%"
if exist "%DEST%\index.html" copy /Y "%DEST%\index.html" "%DEST%\index.html.bak" >nul
copy /Y "%SOURCE%" "%DEST%\index.html"
if errorlevel 1 (echo Copy failed.) else (echo Done: %DEST%\index.html)
pause
