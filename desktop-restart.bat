@echo off
echo Restarting your desktop...
taskkill /f /im "explorer.exe"
start explorer.exe
:sleep
ping 127.0.0.1 -n 2 -w 1000 > NUL
ping 127.0.0.1 -n %1 -w 1000 > NUL
echo Desktop restarted!
pause
exit

:sleep
ping 127.0.0.1 -n 2 -w 1000 > NUL
ping 127.0.0.1 -n %1 -w 1000 > NUL