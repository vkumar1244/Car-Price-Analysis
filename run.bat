@echo off
title Car Price Analysis

if not exist "venv\Scripts\python.exe" (
    echo.
    echo Setup has not been completed.
    echo Please run setup.bat first.
    echo.
    pause
    exit /b 1
)

echo ==========================================
echo       STARTING JUPYTER NOTEBOOK
echo ==========================================
echo.

venv\Scripts\python.exe -m jupyter notebook

pause