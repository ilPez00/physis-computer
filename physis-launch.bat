@echo off
rem physis-launch.bat - Windows entry point for Physis Computer surfaces.
rem Binaries are Linux x86_64 builds; on Windows use WSL2 (see README).
setlocal
set "BIN=%~dp0"
if not exist "%BIN%physis.exe" if exist "%BIN%bin\physis.exe" set "BIN=%BIN%bin\"
if "%~1"=="--check" (
  for %%B in (physis.exe physis-gui.exe physis-hud.exe physis-overlay.exe physis-field.exe physis-paper.exe physis-service.exe physis-world.exe) do (
    if exist "%BIN%%%B" (echo OK %%B) else (echo MISSING %%B)
  )
  exit /b 0
)
if "%~1"=="--hud" ( "%BIN%physis-hud.exe" --path "%~2" & exit /b %ERRORLEVEL% )
if "%~1"=="--browser" ( echo Open http://127.0.0.1:18977/ui/world after the engine starts. & "%BIN%physis.exe" serve --http 127.0.0.1:18977 --path "%~2" & exit /b %ERRORLEVEL% )
"%BIN%physis-gui.exe" --path "%~1"
