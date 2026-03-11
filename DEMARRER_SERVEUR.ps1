#!/usr/bin/env pwsh
# Script de démarrage rapide pour tester l'application RH centralisée
# Auteur: Assistant IA
# Date: 2024
# Compatible: Windows PowerShell 5.0+ / PowerShell Core

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Application de Gestion RH Centralisée" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Vérifier Python
$pythonCmd = $null

if (Get-Command python -ErrorAction SilentlyContinue) {
    Write-Host "✓ Python 3 détecté" -ForegroundColor Green
    $pythonCmd = "python"
} elseif (Get-Command py -ErrorAction SilentlyContinue) {
    Write-Host "✓ Python détecté" -ForegroundColor Green
    $pythonCmd = "py"
} else {
    Write-Host "✗ Python n'est pas installé ou non disponible dans le PATH" -ForegroundColor Red
    Write-Host ""
    Write-Host "Veuillez :" -ForegroundColor Yellow
    Write-Host "  1. Installer Python : https://www.python.org/" -ForegroundColor Yellow
    Write-Host "  2. Ou utiliser Node.js :" -ForegroundColor Yellow
    Write-Host "     npm install -g http-server" -ForegroundColor Yellow
    Write-Host "     http-server ." -ForegroundColor Yellow
    Write-Host ""
    Read-Host "Appuyez sur Entrée pour quitter"
    exit 1
}

Write-Host ""
Write-Host "Lancement du serveur HTTP local..." -ForegroundColor Yellow
Write-Host ""

Write-Host "====================================" -ForegroundColor Green
Write-Host "   SERVEUR DÉMARRÉ" -ForegroundColor Green
Write-Host "   Accédez à : http://localhost:8000" -ForegroundColor Green
Write-Host "====================================" -ForegroundColor Green
Write-Host ""

Write-Host "Pages à tester :" -ForegroundColor Cyan
Write-Host "  - Accueil             : http://localhost:8000/" -ForegroundColor White
Write-Host "  - Dashboard           : http://localhost:8000/html/dashboard.html" -ForegroundColor White
Write-Host "  - Employés            : http://localhost:8000/html/employees.html" -ForegroundColor White
Write-Host "  - Connexion           : http://localhost:8000/html/login.html" -ForegroundColor White
Write-Host "  - Contrats            : http://localhost:8000/html/contracts.html" -ForegroundColor White
Write-Host "  - Paie                : http://localhost:8000/html/payroll.html" -ForegroundColor White
Write-Host "  - Congés              : http://localhost:8000/html/leave_requests.html" -ForegroundColor White
Write-Host "  - Rapports            : http://localhost:8000/html/reports.html" -ForegroundColor White
Write-Host ""

Write-Host "Appuyez sur Ctrl+C pour arrêter le serveur" -ForegroundColor Yellow
Write-Host "====================================" -ForegroundColor Green
Write-Host ""

# Lancer le serveur
& $pythonCmd -m http.server 8000

Write-Host ""
Write-Host "Serveur arrêté." -ForegroundColor Yellow
Read-Host "Appuyez sur Entrée pour quitter"
