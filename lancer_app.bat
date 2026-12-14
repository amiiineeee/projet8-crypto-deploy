@echo off
cd /d "%~dp0"

if not exist ".venv\Scripts\python.exe" (
    echo Creation de l'environnement virtuel .venv...
    python -m venv .venv
    if errorlevel 1 (
        echo Erreur : Python 3.10+ est requis dans le PATH.
        pause
        exit /b 1
    )
    echo Installation des dependances...
    .venv\Scripts\python.exe -m pip install -r requirements.txt
)

echo Demarrage de l'application sur http://localhost:8501 ...
start "" "http://localhost:8501"
.venv\Scripts\python.exe -m streamlit run app.py --server.port 8501 --server.headless true
pause
