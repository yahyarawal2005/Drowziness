@echo off
title Drowsiness Detection System Installer
echo ==============================================
echo   Smart Drowsiness Detection System Launcher
echo ==============================================
echo.

:: Check if python is installed
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Python is not installed or not added to your system PATH.
    echo Please download and install Python from: https://www.python.org/downloads/
    echo IMPORTANT: Make sure to check the box "Add Python to PATH" during installation.
    echo.
    pause
    exit /b
)

:: Create virtual environment if it doesn't exist
if not exist "venv\Scripts\activate.bat" (
    echo [1/3] Creating a separate Virtual Environment (this may take a minute^)...
    python -m venv venv
    if %errorlevel% neq 0 (
        echo [ERROR] Failed to create a virtual environment.
        pause
        exit /b
    )
    echo Virtual environment created successfully.
) else (
    echo [1/3] Virtual environment already exists.
)

:: Activate the virtual environment
call venv\Scripts\activate.bat

:: Upgrade PIP
echo [2/3] Checking and updating package manager...
python -m pip install --upgrade pip >nul 2>&1

:: Install dependencies
echo [3/3] Installing/verifying required dependencies (this might take a few minutes^)...
pip install -r requirements.txt
if %errorlevel% neq 0 (
    echo [ERROR] Failed to install missing dependencies. Please check your internet connection.
    pause
    exit /b
)

echo.
echo ==============================================
echo   Setup Complete! Starting the system now...
echo   (Press 'q' in the camera window to exit)
echo ==============================================
echo.

:: Start the program
python drowsiness_yawn.py

:: If the program crashes or the user exits, we hold the window
echo.
echo Process ended.
pause
