@echo off
setlocal
cd /d "%~dp0\.."
echo Building File Organizer for Windows...
python -m pip install --quiet pyinstaller
pyinstaller --onefile --noconsole --clean --name FileOrganizer organizer.py
if %ERRORLEVEL% neq 0 (
  echo Build failed.
  exit /b %ERRORLEVEL%
)
echo Build complete: dist\FileOrganizer.exe
endlocal