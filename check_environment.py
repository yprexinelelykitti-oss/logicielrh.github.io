#!/usr/bin/env python
"""
Script de vérification de l'environnement Django
Vérifie que tout est correctement configuré
"""

import os
import sys
import subprocess
from pathlib import Path

class EnvironmentChecker:
    def __init__(self):
        self.project_path = Path(__file__).parent
        self.venv_path = self.project_path / 'venv'
        self.python_exe = self.venv_path / 'Scripts' / 'python.exe'
        self.checks_passed = 0
        self.checks_failed = 0

    def print_header(self, title):
        print(f"\n{'='*60}")
        print(f"  {title}")
        print(f"{'='*60}")

    def check(self, title, condition):
        """Effectue une vérification"""
        if condition:
            print(f"✓ {title}")
            self.checks_passed += 1
        else:
            print(f"✗ {title}")
            self.checks_failed += 1

    def run(self):
        """Exécute toutes les vérifications"""
        self.print_header("VÉRIFICATION DE L'ENVIRONNEMENT DJANGO")

        # Vérifications de base
        print("\n1. Fichiers et répertoires")
        self.check("Répertoire projet existe", self.project_path.exists())
        self.check("Environnement virtuel existe", self.venv_path.exists())
        self.check("Python exécutable", self.python_exe.exists())
        self.check("manage.py existe", (self.project_path / 'manage.py').exists())
        self.check("rh_config/settings.py existe", (self.project_path / 'rh_config' / 'settings.py').exists())

        # Vérifications des apps
        print("\n2. Applications Django")
        apps = ['employees', 'contracts', 'payroll']
        for app in apps:
            app_path = self.project_path / app / 'models.py'
            self.check(f"App '{app}' configurée", app_path.exists())

        # Vérifications des fichiers de configuration
        print("\n3. Configuration")
        self.check(".env existe", (self.project_path / '.env').exists())
        self.check("requirements.txt existe", (self.project_path / 'requirements.txt').exists())

        # Vérifications Django
        print("\n4. Django")
        try:
            result = subprocess.run(
                [str(self.python_exe), 'manage.py', 'check'],
                cwd=self.project_path,
                capture_output=True,
                text=True,
                timeout=10
            )
            self.check("Django check (pas d'erreurs)", result.returncode == 0)
            
            if result.returncode != 0:
                print(f"  Erreurs Django:")
                for line in result.stdout.split('\n'):
                    if line.strip():
                        print(f"    {line}")
        except Exception as e:
            self.check(f"Django check", False)
            print(f"  Erreur: {e}")

        # Vérifications de la base de données
        print("\n5. Base de données")
        db_path = self.project_path / 'db.sqlite3'
        self.check("Base de données créée", db_path.exists())

        # Vérifications des migrations
        print("\n6. Migrations")
        migrations_path = self.project_path / 'employees' / 'migrations'
        self.check("Dossier migrations (employees)", migrations_path.exists())

        # Résumé
        self.print_header("RÉSUMÉ")
        total = self.checks_passed + self.checks_failed
        percentage = (self.checks_passed / total * 100) if total > 0 else 0
        
        print(f"Vérifications réussies: {self.checks_passed}/{total} ({percentage:.1f}%)")
        
        if self.checks_failed == 0:
            print("\n✓ L'environnement est correctement configuré!")
            print(f"\nPour démarrer l'application, exécutez:")
            print(f"  python RUN_DJANGO.py")
            print(f"  ou")
            print(f"  .\\RUN_DJANGO.bat")
            return 0
        else:
            print(f"\n✗ {self.checks_failed} vérification(s) ont échoué.")
            print(f"\nVeuillez corriger les erreurs ci-dessus.")
            return 1

if __name__ == '__main__':
    checker = EnvironmentChecker()
    exit_code = checker.run()
    input("\nAppuyez sur Entrée pour fermer...")
    sys.exit(exit_code)
