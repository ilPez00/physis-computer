@echo off
rem Install Physis Computer (Windows x86_64 binaries).
rem Verifies nothing implicitly: run SHA256SUMS.txt check first if paranoid:
rem   certutil -hashfile bin-windows\physis.exe SHA256
setlocal
set "DEST=%~1"
if "%DEST%"=="" set "DEST=%LOCALAPPDATA%\Programs\Physis"
if not exist "%DEST%" mkdir "%DEST%"
echo Installing Physis Computer to %DEST% ...
xcopy /E /I /Y "%~dp0bin-windows\*" "%DEST%\" >nul
if %ERRORLEVEL% neq 0 (echo install failed & exit /b 1)
echo OK: %DEST%\physis.exe
echo Try: "%DEST%\physis.exe" --version
echo GUI: "%DEST%\physis-gui.exe" --path .
echo MCP: "%DEST%\physis.exe" serve --stdio --path .
