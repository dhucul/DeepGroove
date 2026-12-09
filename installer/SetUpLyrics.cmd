@echo off
echo Setting up Lyrics and Speech for your Windows account.
echo The first setup downloads several gigabytes and can take a while.
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -File "%~dp0Prepare-LyricsBundle.ps1" -ForCurrentUser
if errorlevel 1 (
    echo Setup did not finish. Check the message above and run this shortcut again to retry.
    pause
    exit /b 1
)
echo Setup complete. Open or reopen Tools ^> Lyrics ^& Speech in Deep Groove.
pause
