@echo off
setlocal
pushd "%~dp0" || exit /b 1

set "GIT_TERMINAL_PROMPT=0"
if exist ".git" (
    echo Checking for updates...
    git pull --ff-only || echo Update failed. Starting local version.
)

set "PYTHON_EXE=.venv\Scripts\python.exe"
if exist "%PYTHON_EXE%" goto dependencies
echo Creating Python environment...
python -m venv .venv || py -3 -m venv .venv || goto failed

:dependencies
"%PYTHON_EXE%" -m pip install --disable-pip-version-check --quiet -r requirements.txt
if errorlevel 1 goto failed
echo Starting Signatum...
"%PYTHON_EXE%" main.py
if errorlevel 1 goto failed
popd
exit /b 0

:failed
echo Signatum failed to start. See the error above.
popd
pause
exit /b 1
