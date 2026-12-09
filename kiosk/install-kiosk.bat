@echo off
setlocal
echo Installing Dingalan Municipal Hall Navigator kiosk...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut([Environment]::GetFolderPath('Startup')+'\Dingalan Navigator Kiosk.lnk');$s.TargetPath='%~dp0start-kiosk.bat';$s.WorkingDirectory='%~dp0';$s.WindowStyle=7;$s.Save()"
if errorlevel 1 (echo Failed to create the startup shortcut.) else (echo [OK] Kiosk will start automatically at sign-in.)
powercfg /change monitor-timeout-ac 0
powercfg /change standby-timeout-ac 0
powercfg /change hibernate-timeout-ac 0
echo [OK] Display sleep and standby disabled on AC power.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut([Environment]::GetFolderPath('Desktop')+'\Dingalan Navigator Kiosk.lnk');$s.TargetPath='%~dp0start-kiosk.bat';$s.WorkingDirectory='%~dp0';$s.WindowStyle=7;$s.Save()"
echo [OK] Desktop shortcut created.
echo Done. Press Alt+F4 to exit kiosk mode.
pause
call "%~dp0start-kiosk.bat"
endlocal
