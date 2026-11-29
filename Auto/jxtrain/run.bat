@echo off
@setlocal enableextensions
cd /d %~dp0

:: Dừng tất cả tiến trình AutoVLBS.exe nếu có
echo Killing AutoVLBS.exe...
taskkill /F /IM AutoVLBS.exe >nul 2>&1

:: Bắt đầu AutoTrain.exe
echo Starting AutoTrain.exe...
start "" AutoTrain.exe
