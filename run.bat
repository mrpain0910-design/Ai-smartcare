@echo off
cd /d "%~dp0"
if not exist .venv\Scripts\python.exe py -3.12 -m venv .venv
if not exist .venv\Scripts\python.exe (echo Install Python 3.12 first from python.org & pause & exit /b 1)
.venv\Scripts\python.exe -m pip install -r requirements.txt
if errorlevel 1 (echo Install failed. Check your internet connection. & pause & exit /b 1)
.venv\Scripts\python.exe -m streamlit run app.py
pause
