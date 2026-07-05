@echo off
echo [Internet Checker]
powershell -Command "Write-Host 'Checking internet connection...' -ForegroundColor Cyan"
:sleep
timeout /t 5 /nobreak > nul

:internet_checker
ping -n 1 www.google.com > nul
if %errorlevel%==0 (
    cls
    echo [Internet Checker]
    powershell -Command "Write-Host 'Internet connection is active.' -ForegroundColor Green"
    powershell -c "[console]::beep(220,100)"
    powershell -c "[console]::beep(330,100)"
) else (
    cls
    echo [Internet Checker]
    powershell -Command "Write-Host 'Error in internet connection detected.' -ForegroundColor Red"
    powershell -c "[console]::beep(330,100)"
    powershell -c "[console]::beep(220,100)"
)
call :sleep
call :internet_checker