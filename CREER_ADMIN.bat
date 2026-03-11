@echo off
REM ╔═══════════════════════════════════════════════════════════════════════════╗
REM ║  Création d'un Compte Administrateur Django                              ║
REM ╚═══════════════════════════════════════════════════════════════════════════╝

cd /d "C:\Users\PC\Desktop\application web rh"

echo ╔════════════════════════════════════════════════════════════════╗
echo ║  🔐 Création d'un Compte Administrateur                        ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.

REM Activer l'environnement virtuel
echo Activation de l'environnement virtuel...
call venv\Scripts\activate.bat

REM Créer un superutilisateur
python manage.py createsuperuser

echo.
echo ✓ Compte administrateur créé avec succès!
echo.
echo 🌐 Accédez à l'admin Django:
echo    http://127.0.0.1:8000/admin
echo.
echo 📋 Vos identifiants ont été enregistrés.
echo.
pause
