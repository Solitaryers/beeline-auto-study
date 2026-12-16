@echo off
chcp 65001 >nul
rem 用 PyInstaller 把 beeline_gui.py 打成单文件 exe（仅构建用；运行 exe 不需要 Python）
cd /d "%~dp0"
set PYTHONUTF8=1

echo [1/3] installing PyInstaller ...
python -m pip install --upgrade pyinstaller
if errorlevel 1 goto :fail

echo [2/3] building dist\beeline-auto-study.exe ...
python -m PyInstaller --noconfirm --clean --onefile --windowed ^
  --name beeline-auto-study ^
  --icon assets\app.ico ^
  --version-file assets\version_info.txt ^
  beeline_gui.py
if errorlevel 1 goto :fail

echo [3/3] done.
echo exe: dist\beeline-auto-study.exe
pause
exit /b 0

:fail
echo BUILD FAILED
pause
exit /b 1
