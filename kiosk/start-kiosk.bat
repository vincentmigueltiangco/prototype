@echo off
setlocal
set "HTML=%~dp0navigator-offline.html"
set "URL=file:///%HTML:\=/%?kiosk"
set "BR="
for %%P in ("%ProgramFiles%\Google\Chrome\Application\chrome.exe" "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" "%LocalAppData%\Google\Chrome\Application\chrome.exe" "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe") do (
  if not defined BR if exist "%%~P" set "BR=%%~P"
)
if not defined BR (
  echo Google Chrome or Microsoft Edge was not found on this computer.
  pause
  exit /b 1
)
start "" "%BR%" --kiosk "%URL%" --user-data-dir="%LocalAppData%\DingalanKiosk" --no-first-run --no-default-browser-check --disable-pinch --overscroll-history-navigation=0 --disable-features=TranslateUI --disable-session-crashed-bubble --noerrdialogs
endlocal
