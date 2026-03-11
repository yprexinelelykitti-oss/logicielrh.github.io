#!/usr/bin/env python
"""
Script de gestion de l'environnement Django RH
Utilisé pour initialiser la base de données avec des données de test
"""

import os
import sys
import django
from django.conf import settings
from datetime import datetime, timedelta

# Setup Django
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'rh_config.settings')
django.setup()

from django.contrib.auth.models import User
from employees.models import Department, Employee, Skill, EmployeeSkill
from contracts.models import Contract
from payroll.models import Payroll, SalaryAdjustment

def create_sample_data():
    """Crée des données d'exemple pour tester"""
    
    print("Création des données d'exemple...")
    
    # Créer les départements
    it_dept = Department.objects.create(
        name="Informatique",
        description="Département IT et développement"
    )
    print(f"✓ Département créé: {it_dept.name}")
    
    hr_dept = Department.objects.create(
        name="Ressources Humaines",
        description="Département RH"
    )
    print(f"✓ Département créé: {hr_dept.name}")
    
    finance_dept = Department.objects.create(
        name="Finance",
        description="Département Finance et Comptabilité"
    )
    print(f"✓ Département créé: {finance_dept.name}")
    
    # Créer les employés
    users = []
    employees = []
    
    emp_data = [
        ("Jean", "Dupont", "jean.dupont", "Jean", "Developer", it_dept, 3500),
        ("Marie", "Martin", "marie.martin", "Marie", "Chef de Projet", it_dept, 3200),
        ("Sophie", "Laurent", "sophie.laurent", "Sophie", "Responsable Finance", finance_dept, 2900),
        ("Pierre", "Bernard", "pierre.bernard", "Pierre", "Developer", it_dept, 2800),
        ("Thomas", "Moreau", "thomas.moreau", "Thomas", "Responsable RH", hr_dept, 2600),
    ]
    
    for first, last, username, _, position, dept, salary in emp_data:
        user = User.objects.create_user(
            username=username,
            email=f"{username}@rh.local",
            first_name=first,
            last_name=last,
            password='RH2024!'
        )
        
        emp = Employee.objects.create(
            user=user,
            employee_id=f"EMP{len(employees)+1:04d}",
            first_name=first,
            last_name=last,
            email=f"{username}@rh.local",
            position=position,
            department=dept,
            hire_date=datetime.now().date() - timedelta(days=365),
            salary=salary,
            status='active'
        )
        
        users.append(user)
        employees.append(emp)
        print(f"✓ Employé créé: {emp.full_name}")
    
    # Créer les compétences
    skills_data = [
        ("Python", "Langage de programmation"),
        ("JavaScript", "Langage frontend"),
        ("Django", "Framework web"),
        ("SQL", "Base de données"),
        ("Excel", "Bureautique"),
        ("Gestion de projet", "Management"),
    ]
    
    skills = []
    for name, desc in skills_data:
        skill = Skill.objects.create(name=name, description=desc)
        skills.append(skill)
        print(f"✓ Compétence créée: {skill.name}")
    
    # Attribuer les compétences aux employés
    for emp in employees[:2]:  # Développeurs
        for skill in skills[:4]:  # Python, JS, Django, SQL
            EmployeeSkill.objects.create(
                employee=emp,
                skill=skill,
                proficiency_level=3
            )
    
    print(f"\n✓ {len(employees)} employés ont reçu des compétences")
    
    # Créer les contrats
    for emp in employees:
        contract = Contract.objects.create(
            employee=emp,
            contract_type='cdi',
            status='active',
            start_date=emp.hire_date,
            salary=emp.salary,
            position=emp.position,
            department=emp.department.name,
            working_hours=35,
            signed_date=emp.hire_date
        )
        print(f"✓ Contrat créé pour: {emp.full_name}")
    
    # Créer les paies
    for emp in employees:
        payroll = Payroll.objects.create(
            employee=emp,
            month=datetime.now().date().replace(day=1),
            gross_salary=emp.salary,
            social_security=emp.salary * 0.08,
            income_tax=emp.salary * 0.10,
            health_insurance=emp.salary * 0.02,
            net_salary=emp.salary * 0.80,
            status='processed',
            payment_date=datetime.now().date(),
            payment_method='bank'
        )
        print(f"✓ Paie créée pour: {emp.full_name}")
    
    print("\n✓ Données d'exemple créées avec succès!")

def check_database():
    """Vérifie l'état de la base de données"""
    print("\n=== Vérification de la base de données ===")
    
    emp_count = Employee.objects.count()
    dept_count = Department.objects.count()
    contract_count = Contract.objects.count()
    payroll_count = Payroll.objects.count()
    
    print(f"• Employés: {emp_count}")
    print(f"• Départements: {dept_count}")
    print(f"• Contrats: {contract_count}")
    print(f"• Paies: {payroll_count}")
    
    return emp_count > 0

if __name__ == "__main__":
    try:
        # Vérifier si des données existent déjà
        if Employee.objects.exists():
            print("Des données existent déjà dans la base de données.")
            response = input("Voulez-vous ajouter plus de données? (y/n): ")
            if response.lower() != 'y':
                print("Annulation...")
                sys.exit(0)
        
        create_sample_data()
        check_database()
        print("\n✓ Environnement finalisé avec succès!")
        
    except Exception as e:
        print(f"\n✗ Erreur: {str(e)}")
        sys.exit(1)
