@echo off
title TotalBoost v3.0
color 0B
cls

:main
echo ===============================
echo       TotalBoost v3.0
echo ===============================
echo.
echo 1. Flush DNS Cache
echo 2. Clean Temporary Files
echo 3. Set High Performance Power Plan
echo 4. Optimize WiFi Network
echo 5. Exit
echo.
set /p option=Choose an option (1-5): 

if "%option%"=="1" goto flushdns
if "%option%"=="2" goto cleantemp
if "%option%"=="3" goto powerboost
if "%option%"=="4" goto wifiopt
if "%option%"=="5" exit
goto main

:flushdns
cls
echo Flushing DNS Cache...
ipconfig /flushdns
echo Done!
pause
goto main

:cleantemp
cls
echo Cleaning temporary files...
del /q /f /s "%temp%\*.*"
echo Temp files deleted.
pause
goto main

:powerboost
cls
echo Setting High Performance Power Plan...
powercfg /setactive SCHEME_MIN
echo Power Plan updated.
pause
goto main

:wifiopt
cls
echo Optimizing WiFi settings...
netsh int tcp set global autotuninglevel=normal
netsh int tcp set global rss=enabled
netsh int tcp set global chimney=enabled
echo Network optimizations applied.
pause
goto main

