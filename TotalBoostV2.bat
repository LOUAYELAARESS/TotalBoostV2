@echo off
title TakumaLouay Team - Full PC & Wi-Fi Optimizer ✅
color 0A
mode con: cols=60 lines=25

:: Function for cool loading animation
:loading
setlocal enabledelayedexpansion
set chars=⣾⣽⣻⢿⡿⣟⣯⣷
for /l %%i in (1,1,15) do (
    for %%a in (!chars!) do (
        <nul set /p="%%a Loading... %%i%%/15%%" 
        timeout /t 0.1 >nul
        cls
    )
)
endlocal
exit /b

:: Header
echo ==============================================
echo         Made by TakumaLouay Team ✅
echo   Fixing PC lag & Wi-Fi problems...
echo ==============================================
echo.

call :loading

:: Check Admin Rights
NET SESSION >nul 2>&1
if %errorLevel% NEQ 0 (
    echo Please run this script as Administrator!
    pause
    exit
)

:: 1. Restart Explorer (fixes right-click & crashes)
echo [1/8] Restarting Windows Explorer...
taskkill /f /im explorer.exe >nul 2>&1
timeout /t 2 >nul
start explorer.exe
echo Explorer restarted.
timeout /t 1 >nul

:: 2. Clean deep junk
echo [2/8] Cleaning system junk...
del /s /f /q %temp%\* >nul 2>&1
del /s /f /q C:\Windows\Temp\* >nul 2>&1
del /s /f /q C:\Windows\Prefetch\* >nul 2>&1
cleanmgr /sagerun:1
echo Junk cleaned.
timeout /t 1 >nul

:: 3. Fix system corruption
echo [3/8] Running System File Checker...
sfc /scannow
echo [4/8] Running DISM Repair...
DISM /Online /Cleanup-Image /RestoreHealth
timeout /t 1 >nul

:: 4. Full Network & Wi-Fi Reset
echo [5/8] Resetting Network Settings...
ipconfig /release
ipconfig /flushdns
ipconfig /renew
netsh winsock reset
netsh int ip reset
netsh int tcp reset
netsh wlan delete profile name=* >nul 2>&1
echo Network fully reset.
timeout /t 1 >nul

:: 5. Wi-Fi & TCP Optimizations
echo [6/8] Optimizing Wi-Fi & TCP...
netsh int tcp set global autotuninglevel=normal
netsh int tcp set global congestionprovider=ctcp
netsh int tcp set global rss=enabled
netsh int tcp set global chimney=enabled
netsh int tcp set global ecncapability=disabled
echo Wi-Fi optimized.
timeout /t 1 >nul

:: 6. Speed up Windows (disable animations & laggy effects)
echo [7/8] Setting Windows to Best Performance...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" /v VisualFXSetting /t REG_DWORD /d 2 /f >nul
timeout /t 1 >nul

:: 7. Free memory
echo [8/8] Clearing standby memory...
%SystemRoot%\System32\rundll32.exe advapi32.dll,ProcessIdleTasks
timeout /t 1 >nul

:: 8. Disable unnecessary startup apps
echo Disabling unnecessary startup apps...
wmic startup where "not Caption like '%%Windows%%'" call Disable >nul 2>&1

echo ==============================================
echo        Optimization Complete! ✅
echo   Please RESTART your PC for full effect.
echo ==============================================
pause
