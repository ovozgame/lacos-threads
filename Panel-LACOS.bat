@echo off
chcp 65001 >nul
title Panel LACOS Threads
"%~dp0.venv\Scripts\python.exe" "%~dp0jalankan.py" panel
