@echo off
REM Vérification rapide de l'environnement Django
echo.
echo ============================================
echo Verification de l'environnement Django RH
echo ============================================
echo.

REM Vérifier Python
echo Verification Python...
python --version >nul 2>&1
if %errorlevel% equ 0 (
    echo [OK] Python installe
) else (
    echo [ERREUR] Python non trouve
    exit /b 1
)

REM Vérifier venv
echo Verification venv...
if exist venv\Scripts\python.exe (
    echo [OK] Environnement virtuel existe
) else (
    echo [ERREUR] Environnement virtuel non trouve
    exit /b 1
)

REM Vérifier manage.py
echo Verification manage.py...
if exist manage.py (
    echo [OK] manage.py existe
) else (
    echo [ERREUR] manage.py non trouve
    exit /b 1
)

REM Vérifier la base de données
echo Verification base de donnees...
if exist db.sqlite3 (
    echo [OK] Base de donnees existe
) else (
    echo [WARNING] Base de donnees non trouvee
)

REM Vérifier les migrations
echo Verification apps...
if exist employees\migrations (
    echo [OK] App employees configuree
) else (
    echo [ERREUR] App employees manquante
    exit /b 1
)

echo.
echo ============================================
echo STATUT: Tout est configure!
echo ============================================
echo.
echo Pour demarrer l'application:
echo   .\RUN_DJANGO.bat
echo.
pause
