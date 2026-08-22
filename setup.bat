@echo off
title Car Price Analysis - Setup

echo ==========================================
echo       CAR PRICE ANALYSIS - SETUP
echo ==========================================
echo.

echo Checking Python...

py --version >nul 2>&1

if errorlevel 1 (
    echo.
    echo ERROR: Python is not installed or not added to PATH.
    echo.
    echo Please install Python 3.11 or later.
    pause
    exit /b 1
)

echo Python found.
echo.

echo Creating virtual environment...

py -m venv venv

if errorlevel 1 (
    echo.
    echo ERROR: Could not create virtual environment.
    pause
    exit /b 1
)

echo.
echo Upgrading pip...

venv\Scripts\python.exe -m pip install --upgrade pip

echo.
echo Installing required libraries...

venv\Scripts\python.exe -m pip install -r requirements.txt

if errorlevel 1 (
    echo.
    echo ERROR: Library installation failed.
    pause
    exit /b 1
)

echo.
echo ==========================================
echo       SETUP COMPLETED SUCCESSFULLY
echo ==========================================
echo.
echo You can now run run.bat
echo.

pause