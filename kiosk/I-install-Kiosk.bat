@echo off
setlocal
echo Ini-install ang Dingalan Munisipyo Navigator kiosk...
echo.
rem 1. Kusang bubukas ang kiosk pag binuksan ang laptop
powershell -NoProfile -ExecutionPolicy Bypass -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut([Environment]::GetFolderPath('Startup')+'\Dingalan Navigator Kiosk.lnk');$s.TargetPath='%~dp0Simulan-ang-Kiosk.bat';$s.WorkingDirectory='%~dp0';$s.WindowStyle=7;$s.Save()"
if errorlevel 1 (echo Hindi nagawa ang auto-start shortcut.) else (echo [OK] Kusang bubukas ang kiosk tuwing bubuksan ang laptop.)
rem 2. Huwag patayin ang screen at huwag patulugin habang nakasaksak sa kuryente
powercfg /change monitor-timeout-ac 0
powercfg /change standby-timeout-ac 0
powercfg /change hibernate-timeout-ac 0
echo [OK] Hindi na mamamatay ang screen habang nakasaksak sa kuryente.
rem 3. Shortcut sa Desktop
powershell -NoProfile -ExecutionPolicy Bypass -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut([Environment]::GetFolderPath('Desktop')+'\Dingalan Navigator Kiosk.lnk');$s.TargetPath='%~dp0Simulan-ang-Kiosk.bat';$s.WorkingDirectory='%~dp0';$s.WindowStyle=7;$s.Save()"
echo [OK] May shortcut na sa Desktop.
echo.
echo Tapos na! Bubuksan na ang kiosk ngayon. Para lumabas: Alt + F4.
pause
call "%~dp0Simulan-ang-Kiosk.bat"
endlocal
