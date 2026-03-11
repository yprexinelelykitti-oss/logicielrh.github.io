@echo off
REM Script de démarrage rapide pour tester l'application RH centralisée
REM Auteur: Assistant IA
REM Date: 2024

echo ========================================
echo  Application de Gestion RH Centralisée
echo ========================================
echo.

REM Déterminer la version de Python disponible
python --version >nul 2>&1
if %errorlevel% equ 0 (
    echo ✓ Python 3 détecté
    set PYTHON_CMD=python
    goto start_server
)

py --version >nul 2>&1
if %errorlevel% equ 0 (
    echo ✓ Python détecté
    set PYTHON_CMD=py
    goto start_server
)

echo ✗ Python n'est pas installé ou non disponible dans le PATH
echo.
echo Veuillez installer Python depuis : https://www.python.org/
echo Ou utiliser une alternative comme Node.js :
echo   - npm install -g http-server
echo   - http-server .
echo.
pause
exit /b 1

:start_server
echo.
echo Lancement du serveur HTTP local...
echo.
echo ====================================
echo   SERVEUR DÉMARRÉ
echo   Accédez à : http://localhost:8000
echo ====================================
echo.
echo Pages à tester :
echo   - Accueil             : http://localhost:8000/
echo   - Dashboard           : http://localhost:8000/html/dashboard.html
echo   - Employés            : http://localhost:8000/html/employees.html
echo   - Connexion           : http://localhost:8000/html/login.html
echo   - Contrats            : http://localhost:8000/html/contracts.html
echo   - Paie                : http://localhost:8000/html/payroll.html
echo   - Congés              : http://localhost:8000/html/leave_requests.html
echo   - Rapports            : http://localhost:8000/html/reports.html
echo.
echo Appuyez sur Ctrl+C pour arrêter le serveur
echo ====================================
echo.

%PYTHON_CMD% -m http.server 8000

pause
