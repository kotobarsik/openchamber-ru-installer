@echo off
setlocal
set "OC_INSTALL_TARGET=%~1"
echo OpenChamber RU - downloading the latest translation from GitHub...
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; $src=Invoke-RestMethod 'https://raw.githubusercontent.com/kotobarsik/openchamber-ru-installer/main/install-desktop-ru.ps1'; & ([scriptblock]::Create($src.TrimStart([char]0xFEFF))) -OpenChamberPath $env:OC_INSTALL_TARGET"
set "result=%ERRORLEVEL%"
if not "%result%"=="0" echo Installation failed. See the error above.
pause
exit /b %result%
