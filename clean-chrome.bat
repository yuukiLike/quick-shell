@echo off
REM 清理 Chrome 缓存脚本

REM 强制关闭所有 Chrome 进程
taskkill /F /IM chrome.exe 2>nul

REM 等待 1 秒
timeout /t 1 /nobreak >nul

REM 清理 Chrome 缓存目录
echo close chrome and clear
rd /s /q "%LOCALAPPDATA%\Google\Chrome\User Data\Default\Cache" 2>nul
rd /s /q "%LOCALAPPDATA%\Google\Chrome\User Data\Default\Code Cache" 2>nul
rd /s /q "%LOCALAPPDATA%\Google\Chrome SxS\User Data\Default\Cache" 2>nul
rd /s /q "%LOCALAPPDATA%\Google\Chrome SxS\User Data\Default\Code Cache" 2>nul

echo ok!
pause
