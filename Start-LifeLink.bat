@echo off
title LifeLink - Blood Donor Finder (PulseNex)
echo ===================================================
echo   Starting LifeLink - Blood Donor Finder
echo   Team: PulseNex
echo ===================================================

set "PATH=C:\Users\Sunil\AppData\Local\Programs\nodejs;%PATH%"

echo Starting Backend API Server (Port 5000)...
start "LifeLink Backend" /min cmd /c "cd /d C:\Users\Sunil\.gemini\antigravity\scratch\lifelink-blood-finder\server && node server.js"

timeout /t 2 /nobreak >nul

echo Starting Frontend Dev Server (Port 5173)...
start "LifeLink Frontend" /min cmd /c "cd /d C:\Users\Sunil\.gemini\antigravity\scratch\lifelink-blood-finder\client && npm run dev -- --host 0.0.0.0"

timeout /t 3 /nobreak >nul

echo Opening browser to http://localhost:5173 ...
start http://localhost:5173

echo ===================================================
echo LifeLink is running!
echo App:     http://localhost:5173
echo API:     http://localhost:5000
echo ===================================================
timeout /t 5
