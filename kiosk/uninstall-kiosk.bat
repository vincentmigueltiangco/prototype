@echo off
del "%AppData%\Microsoft\Windows\Start Menu\Programs\Startup\Dingalan Navigator Kiosk.lnk" 2>nul
powershell -NoProfile -Command "Remove-Item ([Environment]::GetFolderPath('Desktop')+'\Dingalan Navigator Kiosk.lnk') -ErrorAction SilentlyContinue"
powercfg /change monitor-timeout-ac 10
powercfg /change standby-timeout-ac 30
echo Kiosk auto-start removed and power settings restored.
pause
