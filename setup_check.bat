@echo off
echo ========================================
echo IBM TechXchange 2025 - Setup Verification
echo ========================================
echo.

echo 1. Checking Python Virtual Environment...
if exist "venv\Scripts\activate.bat" (
    echo ? Virtual Environment exists
) else (
    echo ? Virtual Environment not found
)

echo.
echo 2. Checking Python in PATH...
python --version
if %errorlevel% equ 0 (
    echo ? Python is accessible
) else (
    echo ? Python not found
)

echo.
echo 3. Checking required packages...
call venv\Scripts\activate.bat
python -c "import pandas; print('? pandas installed')"
python -c "import numpy; print('? numpy installed')" 
python -c "import langchain; print('? langchain installed')"
python -c "import crewai; print('? crewai installed')"
python -c "import gradio; print('? gradio installed')"

echo.
echo 4. Checking folder structure...
dir /B data-science-ai

echo.
echo ========================================
echo Setup check completed!
echo ========================================
pause
