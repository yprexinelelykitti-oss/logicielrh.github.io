#!/usr/bin/env python
# Script de démarrage rapide du serveur Django

import os
import sys
import subprocess

# Chemins
VENV_PATH = os.path.join(os.path.dirname(__file__), 'venv')
PYTHON_PATH = os.path.join(VENV_PATH, 'Scripts', 'python.exe')

def run_command(cmd):
    """Exécute une commande"""
    print(f"\n>>> {' '.join(cmd)}\n")
    subprocess.run(cmd, shell=True)

if __name__ == "__main__":
    print("=" * 60)
    print("Démarrage de l'application Django RH")
    print("=" * 60)
    
    # Vérifier l'environnement virtuel
    if not os.path.exists(PYTHON_PATH):
        print("✗ L'environnement virtuel n'a pas été trouvé.")
        print("Exécutez d'abord: python -m venv venv")
        sys.exit(1)
    
    print("✓ Environnement virtuel détecté")
    
    # Faire les migrations
    print("\nApplication des migrations...")
    run_command([f'"{PYTHON_PATH}"', 'manage.py', 'migrate'])
    
    # Collecter les fichiers statiques
    print("\nCo llection des fichiers statiques...")
    run_command([f'"{PYTHON_PATH}"', 'manage.py', 'collectstatic', '--noinput'])
    
    # Démarrer le serveur
    print("\nDémarrage du serveur Django (Ctrl+C pour arrêter)...")
    print("L'application sera disponible à: http://127.0.0.1:8000")
    print("Admin: http://127.0.0.1:8000/admin\n")
    
    run_command([f'"{PYTHON_PATH}"', 'manage.py', 'runserver'])
