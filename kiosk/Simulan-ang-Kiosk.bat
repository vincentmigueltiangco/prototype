@echo off
setlocal
rem Binubuksan ang Dingalan Munisipyo Navigator sa full screen (kiosk mode).
rem Para lumabas: pindutin ang Alt + F4.
set "HTML=%~dp0navigator.html"
set "URL=file:///%HTML:\=/%?kiosk"
set "BR="
for %%P in ("%ProgramFiles%\Google\Chrome\Application\chrome.exe" "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" "%LocalAppData%\Google\Chrome\Application\chrome.exe" "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe") do (
  if not defined BR if exist "%%~P" set "BR=%%~P"
)
if not defined BR (
  echo Walang nakitang Google Chrome o Microsoft Edge sa computer na ito.
  echo Mag-install muna ng Chrome, tapos subukan ulit.
  pause
  exit /b 1
)
start "" "%BR%" --kiosk "%URL%" --user-data-dir="%LocalAppData%\DingalanKiosk" --no-first-run --no-default-browser-check --disable-pinch --overscroll-history-navigation=0 --disable-features=TranslateUI --disable-session-crashed-bubble --noerrdialogs
endlocal
