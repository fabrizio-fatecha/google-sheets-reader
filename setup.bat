
@echo off
setlocal

echo [1/4] Creating Python virtual environment...
python -m venv venv
if errorlevel 1 goto error

echo [2/4] Activating virtual environment...
call venv\Scripts\activate.bat
if errorlevel 1 goto error

echo [3/4] Installing Google API dependencies...
python -m pip install --upgrade google-api-python-client google-auth-httplib2 google-auth-oauthlib
if errorlevel 1 goto error

echo [4/4] Activating virtual environment again...
call venv\Scripts\activate.bat
if errorlevel 1 goto error

echo.
echo Setup completed successfully!
echo Virtual environment is ready.
cmd /k
exit /b 0

:error
echo.
echo ERROR: Setup failed.
pause
exit /b 1
