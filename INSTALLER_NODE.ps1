# ╔═══════════════════════════════════════════════════════════════════════════╗
# ║  Installation Automatique de Node.js LTS                                   ║
# ╚═══════════════════════════════════════════════════════════════════════════╝

Write-Host "╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  📦 Installation de Node.js LTS                               ║" -ForegroundColor Cyan
Write-Host "║     Cette opération nécessite les droits administrateur       ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Vérifier si l'exécution en tant qu'administrateur
$IsAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] 'Administrator')

if (-not $IsAdmin) {
    Write-Host "❌ Ce script nécessite les droits administrateur!" -ForegroundColor Red
    Write-Host ""
    Write-Host "📋 Pour exécuter ce script en tant qu'administrateur:" -ForegroundColor Yellow
    Write-Host "   1. Clic droit sur PowerShell" -ForegroundColor Yellow
    Write-Host "   2. Sélectionner 'Exécuter en tant qu'administrateur'" -ForegroundColor Yellow
    Write-Host "   3. Exécuter: Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser" -ForegroundColor Yellow
    Write-Host "   4. Re-lancer ce script" -ForegroundColor Yellow
    Write-Host ""
    exit 1
}

Write-Host "✓ Droits administrateur détectés" -ForegroundColor Green
Write-Host ""

# Installer Chocolatey si nécessaire
Write-Host "🔍 Vérification de Chocolatey..." -ForegroundColor Yellow
$choco = Get-Command choco -ErrorAction SilentlyContinue

if (-not $choco) {
    Write-Host "📥 Installation de Chocolatey..." -ForegroundColor Cyan
    Set-ExecutionPolicy Bypass -Scope Process -Force
    [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072
    Invoke-Expression ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
    Write-Host "✓ Chocolatey installé" -ForegroundColor Green
} else {
    Write-Host "✓ Chocolatey déjà installé" -ForegroundColor Green
}

Write-Host ""

# Installer Node.js
Write-Host "📥 Installation de Node.js LTS..." -ForegroundColor Cyan
choco install nodejs-lts -y
Write-Host "✓ Node.js LTS installé" -ForegroundColor Green

Write-Host ""

# Vérifier l'installation
Write-Host "🔍 Vérification de l'installation..." -ForegroundColor Yellow
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

node --version
npm --version

Write-Host ""
Write-Host "✓ Installation réussie!" -ForegroundColor Green
Write-Host ""
Write-Host "📋 Prochaines étapes:" -ForegroundColor Cyan
Write-Host "   1. Fermer et rouvrir PowerShell" -ForegroundColor Cyan
Write-Host "   2. Exécuter: npm install" -ForegroundColor Cyan
Write-Host "   3. Exécuter: npm start" -ForegroundColor Cyan
