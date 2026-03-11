# Application Web de Gestion RH

## 📋 Description

Application web complète pour la gestion des ressources humaines incluant:
- Gestion des employés et départements
- Gestion des contrats de travail
- Gestion de la paie et des ajustements salariaux
- Suivi des compétences
- Gestion des documents

## 🛠️ Configuration Requise

- **Python**: 3.14.3+
- **Django**: 4.2.11
- **Base de données**: SQLite (par défaut), PostgreSQL (en production)
- **Node.js**: Recommandé pour le frontend

## 📦 Installation

### 1. Environnement Virtuel

```bash
# L'environnement virtuel est déjà créé dans: ./venv/
# Activez-le avec:
.\venv\Scripts\Activate.ps1
```

### 2. Dépendances

Les dépendances sont listées dans `requirements.txt`:

```bash
pip install -r requirements.txt
```

### 3. Configuration

Le fichier `.env` contient la configuration:

```
DEBUG=True
SECRET_KEY=your-secret-key
ALLOWED_HOSTS=localhost,127.0.0.1
DATABASE=sqlite3
LANGUAGE_CODE=fr-fr
TIME_ZONE=Europe/Paris
```

### 4. Migrations de Base de Données

```bash
python manage.py migrate
```

### 5. Créer un Super Utilisateur

```bash
python manage.py createsuperuser
```

## 🚀 Démarrage

### Serveur de Développement

```bash
# Option 1: Script Python
python run_server.py

# Option 2: Commande Django directe
python manage.py runserver
```

L'application sera disponible à: **http://127.0.0.1:8000**
Admin: **http://127.0.0.1:8000/admin**

## 📁 Structure du Projet

```
application web rh/
├── venv/                    # Environnement virtuel
├── rh_config/              # Configuration Django
│   ├── settings.py         # Paramètres principaux
│   ├── urls.py             # URLs du projet
│   └── wsgi.py             # Serveur WSGI
├── employees/              # App Gestion Employés
│   ├── models.py
│   ├── admin.py
│   └── ...
├── contracts/              # App Gestion Contrats
│   ├── models.py
│   ├── admin.py
│   └── ...
├── payroll/                # App Gestion Paie
│   ├── models.py
│   ├── admin.py
│   └── ...
├── manage.py               # Utilitaire Django
├── requirements.txt        # Dépendances Python
├── .env                    # Variables d'environnement
└── README.md               # Cette documentation
```

## 🗄️ Applications Django

### Employees (Gestion Employés)

**Modèles:**
- `Department`: Départements
- `Employee`: Employés
- `Skill`: Compétences
- `EmployeeSkill`: Compétences des employés
- `EmployeeDocument`: Documents des employés

### Contracts (Gestion Contrats)

**Modèles:**
- `Contract`: Contrats de travail
- `ContractTemplate`: Modèles de contrat
- `Amendment`: Avenants

### Payroll (Gestion Paie)

**Modèles:**
- `Payroll`: Fiches de paie
- `PayrollItem`: Lignes de paie
- `SalaryAdjustment`: Ajustements salariaux
- `PayrollReport`: Rapports de paie

## 👤 Authentification

### Comptes par Défaut

- **Admin**:
  - Username: `admin`
  - Email: `admin@rh.local`
  - Mot de passe: À définir lors de la création

## 🔐 Sécurité

### Configuration en Production

Avant de déployer en production:

1. Générez une nouvelle `SECRET_KEY`:
```python
from django.core.management.utils import get_random_secret_key
print(get_random_secret_key())
```

2. Mettez à jour `.env`:
```
DEBUG=False
SECRET_KEY=votre-clé-secrète
ALLOWED_HOSTS=votre-domaine.com
```

3. Exécutez les vérifications:
```bash
python manage.py check --deploy
```

## 📊 API REST

L'application inclut Django REST Framework pour créer une API.

### Points d'Accès (à implémenter)

```
/api/employees/          - Liste des employés
/api/contracts/          - Liste des contrats
/api/payroll/            - Liste des paies
/api/departments/        - Liste des départements
```

## 🛠️ Commandes Utiles

```bash
# Créer des migrations
python manage.py makemigrations

# Appliquer les migrations
python manage.py migrate

# Créer un superutilisateur
python manage.py createsuperuser

# Collecter les fichiers statiques
python manage.py collectstatic

# Lancer la console Django
python manage.py shell

# Exécuter les tests
python manage.py test

# Vérifier les erreurs
python manage.py check
```

## 📈 Initialisation avec Données d'Exemple

```bash
python setup_db.py
```

Cela crée:
- 3 départements
- 5 employés
- 6 compétences
- 5 contrats
- 5 fiches de paie

## 🔄 Intégration Frontend

Le projet inclut des fichiers HTML/CSS/JS existants qui peuvent être intégrés avec Django:

1. Créez une app `frontend`:
```bash
python manage.py startapp frontend
```

2. Configurez les templates Django
3. Servez les fichiers statiques

## 📚 Documentation Supplémentaire

- [Django Documentation](https://docs.djangoproject.com/)
- [Django REST Framework](https://www.django-rest-framework.org/)
- [Python-Decouple](https://pypi.org/project/python-decouple/)

## 🤝 Support

Pour toute question ou problème:
1. Vérifiez les logs: `logs/django.log`
2. Exécutez `python manage.py check`
3. Vérifiez la configuration `.env`

## 📝 Licence

Tous droits réservés © 2024

## ✅ Checklist de Finalisation

- [x] Environnement virtuel Python créé
- [x] Django installé et configuré
- [x] 3 apps créées (employees, contracts, payroll)
- [x] Modèles de base de données définis
- [x] Migrations appliquées
- [x] Admin Django configuré
- [x] Fichier .env créé
- [x] requirements.txt généré
- [ ] API REST à implémenter
- [ ] Tests à écrire
- [ ] Authentification avancée à configurer
- [ ] Intégration frontend à terminer

---

**Dernière mise à jour**: 17 février 2026
**Version**: 1.0.0-beta
