@echo off
REM Script de démarrage du serveur Django
REM Application Web RH - Gestion des Ressources Humaines

setlocal enabledelayedexpansion

echo.
echo ========================================
echo Démarrage de l'application Django RH
echo ========================================
echo.

REM Chemins
set VENV_PATH=%~dp0venv
set PYTHON_PATH=%VENV_PATH%\Scripts\python.exe

REM Vérifier l'environnement virtuel
if not exist "%PYTHON_PATH%" (
    echo Erreur: L'environnement virtuel n'a pas été trouvé.
    echo Créez-le avec: python -m venv venv
    pause
    exit /b 1
)

echo [OK] Environnement virtuel détecté

REM Faire les migrations
echo.
echo [INFO] Application des migrations...
"%PYTHON_PATH%" manage.py migrate
if errorlevel 1 (
    echo Erreur lors des migrations
    pause
    exit /b 1
)

REM Démarrer le serveur
echo.
echo [INFO] Démarrage du serveur Django...
echo [INFO] L'application sera disponible à: http://127.0.0.1:8000
echo [INFO] Admin: http://127.0.0.1:8000/admin
echo [INFO] Appuyez sur Ctrl+C pour arrêter le serveur
echo.

"%PYTHON_PATH%" manage.py runserver 0.0.0.0:8000

pause
