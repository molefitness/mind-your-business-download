@echo off
setlocal
cd /d "%~dp0"
if not exist "GrandpasLedger-win64\Grandpa's Ledger.exe" goto extract
if exist ".windows-ready-f5bb2a0d" goto play
:extract
where tar.exe >nul 2>nul
if errorlevel 1 goto notar
echo Grandpa's Ledger wird einmalig entpackt. Bitte kurz warten.
copy /b /y "GrandpasLedger-Windows-1.0.10-f5bb2a0d.tar.xz.001"+"GrandpasLedger-Windows-1.0.10-f5bb2a0d.tar.xz.002"+"GrandpasLedger-Windows-1.0.10-f5bb2a0d.tar.xz.003" "GrandpasLedger-Windows-1.0.10-f5bb2a0d.tar.xz" >nul
if errorlevel 1 goto failed
tar.exe -xf "GrandpasLedger-Windows-1.0.10-f5bb2a0d.tar.xz" -C "%~dp0."
if errorlevel 1 goto failed
if not exist "GrandpasLedger-win64\Grandpa's Ledger.exe" goto failed
del "GrandpasLedger-Windows-1.0.10-f5bb2a0d.tar.xz" >nul 2>nul
type nul > ".windows-ready-f5bb2a0d"
:play
start "" /D "%~dp0GrandpasLedger-win64" "%~dp0GrandpasLedger-win64\Grandpa's Ledger.exe"
exit /b 0
:notar
echo Der Windows-Entpacker tar.exe fehlt. Das Spiel braucht Windows 10 ab Version 1803 oder Windows 11.
pause
exit /b 1
:failed
echo Entpacken fehlgeschlagen. Bitte das komplette Download-ZIP erneut in einen neuen Ordner entpacken.
pause
exit /b 1
