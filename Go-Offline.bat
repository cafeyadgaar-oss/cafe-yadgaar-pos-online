@echo off
title Cafe Yadgaar POS - Go Offline
"C:\Program Files\Tailscale\tailscale.exe" funnel reset
echo.
echo  The internet link is now OFF. The POS still works inside the shop.
echo  Run Go-Online.bat to turn it on again.
echo.
pause
