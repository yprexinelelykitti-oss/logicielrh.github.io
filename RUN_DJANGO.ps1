#!/usr/bin/env powershell

# Script de démarrage du serveur Django
# Application Web RH - Gestion des Ressources Humaines

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Démarrage de l'application Django RH" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Chemins
$VENV_PATH = Join-Path $PSScriptRoot "venv"
$PYTHON_PATH = Join-Path $VENV_PATH "Scripts\python.exe"

# Vérifier l'environnement virtuel
if (-not (Test-Path $PYTHON_PATH)) {
    Write-Host "[ERREUR] L'environnement virtuel n'a pas été trouvé." -ForegroundColor Red
    Write-Host "Créez-le avec: python -m venv venv" -ForegroundColor Yellow
    Read-Host "Appuyez sur Entrée pour quitter"
    exit 1
}

Write-Host "[OK] Environnement virtuel détecté" -ForegroundColor Green

# Faire les migrations
Write-Host ""
Write-Host "[INFO] Application des migrations..." -ForegroundColor Yellow
& $PYTHON_PATH manage.py migrate

if ($LASTEXITCODE -ne 0) {
    Write-Host "[ERREUR] Erreur lors des migrations" -ForegroundColor Red
    Read-Host "Appuyez sur Entrée pour quitter"
    exit 1
}

# Démarrer le serveur
Write-Host ""
Write-Host "[INFO] Démarrage du serveur Django..." -ForegroundColor Yellow
Write-Host "[INFO] L'application sera disponible à: http://127.0.0.1:8000" -ForegroundColor Green
Write-Host "[INFO] Admin: http://127.0.0.1:8000/admin" -ForegroundColor Green
Write-Host "[INFO] Appuyez sur Ctrl+C pour arrêter le serveur" -ForegroundColor Yellow
Write-Host ""

& $PYTHON_PATH manage.py runserver 0.0.0.0:8000

Read-Host "Appuyez sur Entrée pour quitter"
