@echo off
setlocal

echo ^> git switch main
git switch main
if errorlevel 1 exit /b %errorlevel%

echo ^> git pull --ff-only origin main
git pull --ff-only origin main
if errorlevel 1 exit /b %errorlevel%

echo ^> git config --local core.hooksPath .githooks
git config --local core.hooksPath .githooks
if errorlevel 1 exit /b %errorlevel%

echo ^> git config --local --get core.hooksPath
git config --local --get core.hooksPath
exit /b %errorlevel%
