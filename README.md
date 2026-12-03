
#   Brief guide on how to access google sheets files in readonly mode with python

**setup steps**

    if linux (bash) :
        1. chmod +x setup.sh
        2. /setup.sh

    if windows (cmd) :
        1. Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
        2. venv\Scripts\activate.bat


**google console steps**

    1. create project
    2. enable google sheets api
    3. give the readonly permissions (third page)
    4. configure credentials in desktop app mode
    5. download credentials
    6. set the credentials client to external and set test mode
    7. set the approved user email (gmail)

**to run**

    1. python3 quickstart.py