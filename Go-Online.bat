@echo off
title Cafe Yadgaar POS - Go Online
setlocal
set "TS=C:\Program Files\Tailscale\tailscale.exe"
set "PORT=3000"

echo.
echo  ===============================================
echo   Cafe Yadgaar POS - put the POS on the internet
echo  ===============================================
echo.

if not exist "%TS%" (
  echo  Tailscale is not installed on this PC.
  echo  1. Download it from  https://tailscale.com/download/windows
  echo  2. Install it and sign in with your Google account.
  echo  3. Run this file again.
  echo.
  start "" "https://tailscale.com/download/windows"
  pause & exit /b 1
)

"%TS%" status >nul 2>&1
if errorlevel 1 (
  echo  Tailscale is installed but not signed in. A sign-in page will open now.
  "%TS%" up
)

echo  BEFORE YOU CONTINUE: the admin password must NOT be admin123.
echo  Anyone on the internet can open the link and try to log in.
echo.
pause

echo  Turning on the internet link for port %PORT% ...
"%TS%" funnel --bg %PORT%
if errorlevel 1 (
  echo.
  echo  Tailscale could not turn on Funnel. Usually this means it is not allowed yet:
  echo  open https://login.tailscale.com/admin/dns  and press "Enable HTTPS",
  echo  then allow Funnel for this PC when Tailscale asks, and run this file again.
  echo.
  pause & exit /b 1
)

echo.
echo  Done. Your POS link is the https://....ts.net address below.
echo  Save it on your phone. It keeps working after a restart.
echo  (A new link can take up to 10 minutes to start working.)
echo.
"%TS%" funnel status
echo.
pause
