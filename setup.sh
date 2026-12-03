
#!/bin/bash

set -e

echo "[1/3] Creating Python virtual environment..."
python3 -m venv venv

echo "[2/3] Activating virtual environment..."
if [ -f "venv/bin/activate" ]; then
    source venv/bin/activate
elif [ -f "venv/Scripts/activate" ]; then
    source venv/Scripts/activate
else
    echo "ERROR: Activation script not found."
    exit 1
fi

echo "[3/3] Installing Google API dependencies..."
python -m pip install --upgrade \
    google-api-python-client \
    google-auth-httplib2 \
    google-auth-oauthlib

source venv/bin/activate
echo ""
echo "Setup completed successfully!"
echo "Virtual environment is ready."
