@echo off
chcp 65001 >nul
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js가 설치되어 있지 않습니다. https://nodejs.org 에서 설치한 뒤 다시 실행하세요.
  pause
  exit /b 1
)
start "도시 비행 3D 서버" /D "%~dp0" cmd /k "node server.js"
timeout /t 2 /nobreak >nul
start "" "http://localhost:3001"
