@echo off
where flutter >nul 2>nul || set PATH=D:\flutter\bin;%PATH%
cd /d "%~dp0.."
call flutter clean
if %errorlevel% neq 0 exit /b %errorlevel%

call flutter build appbundle --release
