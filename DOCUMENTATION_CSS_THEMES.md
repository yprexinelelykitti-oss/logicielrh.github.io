# 📚 Documentation Complète - Système CSS & Thèmes
## Application Web de Gestion RH

---

## 📑 Table des Matières

1. [Structure des Fichiers](#structure-des-fichiers)
2. [Ordre d'Intégration CSS](#ordre-d-intégration-css)
3. [Variables CSS Principales](#variables-css-principales)
4. [Guide des Classes CSS](#guide-des-classes-css)
5. [Composants et Exemples](#composants-et-exemples)
6. [Système de Thèmes](#système-de-thèmes)
7. [Design Responsive](#design-responsive)
8. [Styles d'Impression](#styles-d-impression)
9. [Personnalisation](#personnalisation)
10. [Recommandations](#recommandations)

---

## 🗂️ Structure des Fichiers

```
css/
├── style.css                  # Styles généraux et variables
├── dashboard.css              # Composants du tableau de bord
├── forms.css                  # Styles des formulaires
├── tables.css                 # Mise en forme des tableaux
├── responsive.css             # Media queries (mobile/tablette/desktop)
├── print.css                  # Styles d'impression (A4)
├── README-STYLES.css          # Documentation intégrée
└── themes/
    ├── light.css             # Thème clair (défaut)
    └── dark.css              # Thème sombre
```

**Total:** 9 fichiers CSS + 1 documentation interne

---

## 🔗 Ordre d'Intégration CSS

**⚠️ L'ordre est IMPORTANT pour que la cascade fonctionne correctement.**

```html
<!DOCTYPE html>
<html lang="fr">
<head>
    <!-- 1️⃣ STYLES GÉNÉRAUX -->
    <link rel="stylesheet" href="css/style.css">
    
    <!-- 2️⃣ COMPOSANTS SPÉCIFIQUES -->
    <link rel="stylesheet" href="css/dashboard.css">
    <link rel="stylesheet" href="css/forms.css">
    <link rel="stylesheet" href="css/tables.css">
    
    <!-- 3️⃣ RESPONSIVE DESIGN (PRIORITÉ) -->
    <link rel="stylesheet" href="css/responsive.css">
    
    <!-- 4️⃣ IMPRESSION -->
    <link rel="stylesheet" href="css/print.css">
    
    <!-- 5️⃣ THÈME (charge en dernier pour avoir priorité) -->
    <link rel="stylesheet" href="css/themes/light.css">
</head>
```

---

## 🎨 Variables CSS Principales

Définies dans **`style.css`** et overridées par les thèmes.

### Couleurs Principales
```css
:root {
    /* Couleurs Principales */
    --primary-color: #667eea;           /* Bleu/Violet */
    --secondary-color: #764ba2;         /* Violet foncé */
    --accent-color: #42b883;            /* Vert accent */
    
    /* Couleurs de Statut */
    --success: #27ae60;                 /* Vert succès */
    --danger: #e74c3c;                  /* Rouge danger */
    --warning: #f39c12;                 /* Orange warning */
    --info: #3498db;                    /* Bleu info */
    
    /* Neutres */
    --text-dark: #2c3e50;               /* Texte foncé */
    --text-muted: #95a5a6;              /* Texte estompé */
    --border-color: #ecf0f1;            /* Bordure */
    --body-bg: #f5f5f5;                 /* Fond corps */
}
```

### Espacements
```css
:root {
    --spacing-xs: 4px;
    --spacing-sm: 8px;
    --spacing-md: 12px;
    --spacing-lg: 20px;
    --spacing-xl: 30px;
    --spacing-xxl: 40px;
}
```

### Typographie
```css
:root {
    --font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    --font-size-sm: 12px;
    --font-size-base: 14px;
    --font-size-lg: 16px;
    --font-size-xl: 18px;
    --font-size-heading: 24px;
}
```

### Effets
```css
:root {
    --box-shadow-sm: 0 2px 4px rgba(0,0,0,0.1);
    --box-shadow-md: 0 4px 8px rgba(0,0,0,0.12);
    --box-shadow-lg: 0 8px 16px rgba(0,0,0,0.15);
    --transition: all 0.3s ease;
    --border-radius-sm: 4px;
    --border-radius-md: 8px;
    --border-radius-lg: 12px;
}
```

---

## 📖 Guide des Classes CSS

### Classes de Boutons
```html
<!-- Couleurs -->
<button class="btn btn-primary">Bouton Primary</button>
<button class="btn btn-secondary">Bouton Secondary</button>
<button class="btn btn-success">Bouton Success</button>
<button class="btn btn-danger">Bouton Danger</button>
<button class="btn btn-warning">Bouton Warning</button>
<button class="btn btn-info">Bouton Info</button>

<!-- Tailles -->
<button class="btn btn-primary btn-small">Petit (8px 16px)</button>
<button class="btn btn-primary">Normal (12px 24px)</button>
<button class="btn btn-primary btn-large">Grand (16px 32px)</button>

<!-- États -->
<button class="btn btn-primary disabled">Désactivé</button>
<button class="btn btn-primary" disabled>Désactivé (HTML)</button>
```

### Classes de Badges
```html
<!-- Badges colorés -->
<span class="badge badge-primary">Primary</span>
<span class="badge badge-success">Success</span>
<span class="badge badge-danger">Danger</span>
<span class="badge badge-warning">Warning</span>
<span class="badge badge-info">Info</span>

<!-- Badges arrondis -->
<span class="badge badge-primary" style="border-radius: 20px;">Arrondi</span>
```

### Classes de Statuts
```html
<!-- Statuts -->
<span class="status active">Actif</span>
<span class="status inactive">Inactif</span>
<span class="status pending">En Attente</span>

<!-- Dans les tableaux -->
<span class="table-status active">Actif</span>
<span class="table-status inactive">Inactif</span>
```

### Classes d'Alertes
```html
<!-- Alertes -->
<div class="alert alert-success">✓ Succès!</div>
<div class="alert alert-danger">✗ Erreur!</div>
<div class="alert alert-warning">⚠ Attention</div>
<div class="alert alert-info">ⓘ Information</div>

<!-- Alertes avec fermeture -->
<div class="alert alert-success alert-dismissible">
    ✓ Succès!
    <button type="button" class="close" data-dismiss="alert">&times;</button>
</div>
```

### Classes d'Espacement
```html
<!-- Marges -->
<div class="m-xs">Marge très petite</div>
<div class="m-sm">Marge petite</div>
<div class="m-md">Marge normale</div>
<div class="m-lg">Marge grande</div>
<div class="m-xl">Marge très grande</div>

<!-- Padding -->
<div class="p-sm">Padding petit</div>
<div class="p-lg">Padding grand</div>

<!-- Spécifiques -->
<div class="mb-lg">Marge inférieure grande</div>
<div class="mt-md">Marge supérieure normale</div>
<div class="pl-lg">Padding gauche grand</div>
```

### Classes de Texte
```html
<!-- Alignement -->
<p class="text-center">Texte centré</p>
<p class="text-right">Texte à droite</p>
<p class="text-left">Texte à gauche</p>

<!-- Styles -->
<p class="text-muted">Texte estompé (gris)</p>
<p class="text-primary">Texte couleur primaire</p>
<p class="text-success">Texte succès</p>
<p class="text-danger">Texte danger</p>

<!-- Transformation -->
<p class="text-uppercase">EN MAJUSCULES</p>
<p class="text-lowercase">en minuscules</p>
<p class="text-capitalize">En Majuscules Chaque Mot</p>

<!-- Poids -->
<p class="text-bold">Texte en gras</p>
<p class="text-light">Texte léger</p>
```

### Classes de Display et Flexbox
```html
<!-- Display -->
<div class="flex">Flexbox (défaut)</div>
<div class="flex-between">Items espacés</div>
<div class="flex-center">Centré verticalement/horizontalement</div>
<div class="flex-wrap">Avec retour à la ligne</div>

<!-- Grid -->
<div class="grid grid-2">2 colonnes</div>
<div class="grid grid-3">3 colonnes</div>
<div class="grid grid-4">4 colonnes</div>

<!-- Autres -->
<div class="block">Display: block</div>
<div class="inline-block">Display: inline-block</div>
<div class="hidden">Masqué</div>
<div class="invisible">Invisible mais occupe l'espace</div>
```

### Classes de Cartes
```html
<!-- Simple carte -->
<div class="card">
    <h3>Titre</h3>
    <p>Contenu de la carte</p>
</div>

<!-- Carte avec header/footer -->
<div class="card">
    <div class="card-header">
        <h3>Titre</h3>
    </div>
    <div class="card-body">
        Contenu principal
    </div>
    <div class="card-footer">
        <button>Action</button>
    </div>
</div>
```

---

## 🧩 Composants et Exemples

### 1. Cartes de Statistiques (Stats Cards)

```html
<!-- Stats Cards dans Dashboard -->
<div class="stats-grid">
    <div class="stat-card">
        <h3>Total Employés</h3>
        <div class="number">145</div>
    </div>
    <div class="stat-card success">
        <h3>Actifs</h3>
        <div class="number">140</div>
    </div>
    <div class="stat-card warning">
        <h3>En Attente</h3>
        <div class="number">4</div>
    </div>
    <div class="stat-card danger">
        <h3>Congés</h3>
        <div class="number">1</div>
    </div>
</div>
```

### 2. Formulaires

```html
<form class="form">
    <!-- Champ simple -->
    <div class="form-group">
        <label for="email">Email</label>
        <input type="email" id="email" placeholder="email@exemple.com">
    </div>
    
    <!-- Ligne avec 2 colonnes -->
    <div class="form-row two-col">
        <div class="form-group">
            <label for="firstname">Prénom</label>
            <input type="text" id="firstname">
        </div>
        <div class="form-group">
            <label for="lastname">Nom</label>
            <input type="text" id="lastname">
        </div>
    </div>
    
    <!-- Checkbox -->
    <div class="form-check">
        <input type="checkbox" id="agree">
        <label for="agree">J'accepte les conditions</label>
    </div>
    
    <!-- Select -->
    <div class="form-group">
        <label for="dept">Département</label>
        <select id="dept">
            <option>Sélectionner...</option>
            <option>IT</option>
            <option>RH</option>
            <option>Finance</option>
        </select>
    </div>
    
    <!-- Textarea -->
    <div class="form-group">
        <label for="notes">Notes</label>
        <textarea id="notes" rows="4"></textarea>
    </div>
    
    <!-- Actions -->
    <div class="form-actions">
        <button type="submit" class="btn btn-primary">Envoyer</button>
        <button type="reset" class="btn btn-secondary">Réinitialiser</button>
    </div>
</form>
```

### 3. Tableaux

```html
<!-- Tableau simple -->
<table>
    <thead>
        <tr>
            <th>Nom</th>
            <th>Poste</th>
            <th>Statut</th>
        </tr>
    </thead>
    <tbody>
        <tr>
            <td>Jean Dupont</td>
            <td>Développeur</td>
            <td><span class="table-status active">Actif</span></td>
        </tr>
        <tr>
            <td>Marie Martin</td>
            <td>Chef de Projet</td>
            <td><span class="table-status pending">En Attente</span></td>
        </tr>
    </tbody>
</table>

<!-- Tableau avec actions -->
<div class="table-wrapper">
    <table>
        <!-- ... -->
        <td class="table-actions">
            <button class="btn btn-secondary btn-small">Voir</button>
            <button class="btn btn-danger btn-small">Supprimer</button>
        </td>
    </table>
</div>
```

### 4. Sidebar et Navigation

```html
<div class="sidebar">
    <h2>Menu</h2>
    <ul class="nav-menu">
        <li><a href="dashboard.html" class="active">📊 Tableau de Bord</a></li>
        <li><a href="employees.html">👥 Employés</a></li>
        <li><a href="contracts.html">📋 Contrats</a></li>
        <li><a href="payroll.html">💰 Paie</a></li>
        <li><a href="leave_requests.html">📅 Congés</a></li>
        <li><a href="reports.html">📊 Rapports</a></li>
    </ul>
</div>
```

### 5. En-tête

```html
<div class="header">
    <h1>Tableau de Bord</h1>
    <div class="user-info">
        <div class="user-avatar">AD</div>
        <span>Admin</span>
    </div>
</div>
```

---

## 🎭 Système de Thèmes

### Thème Clair (light.css)
- **Utilisation:** Par défaut, professionnel
- **Couleurs:** Fond blanc/gris clair, texte foncé
- **Idéal pour:** Bureaux bien éclairés, environnements professionnels

### Thème Sombre (dark.css)
- **Utilisation:** Alternative pour réduire la fatigue oculaire
- **Couleurs:** Fond foncé, texte clair
- **Idéal pour:** Travail nocturne, environnements sombres

### Comment Changer de Thème

**1️⃣ Dans le HTML (Manuel)**
```html
<!-- Pour thème clair -->
<link rel="stylesheet" href="css/themes/light.css">

<!-- Pour thème sombre -->
<link rel="stylesheet" href="css/themes/dark.css">
```

**2️⃣ Avec JavaScript (Dynamique)**
```javascript
// Fonction pour changer de thème
function switchTheme(themeName) {
    const link = document.querySelector('link[href*="themes/"]');
    if (link) {
        link.href = `css/themes/${themeName}.css`;
        localStorage.setItem('theme', themeName);
    }
}

// Utilisation
switchTheme('dark');    // Passer au thème sombre
switchTheme('light');   // Passer au thème clair

// Charger le thème sauvegardé au chargement
window.addEventListener('load', function() {
    const savedTheme = localStorage.getItem('theme') || 'light';
    switchTheme(savedTheme);
});
```

**3️⃣ Bouton de Changement de Thème (HTML)**
```html
<button onclick="switchTheme('light')" class="btn btn-secondary">
    ☀️ Thème Clair
</button>
<button onclick="switchTheme('dark')" class="btn btn-secondary">
    🌙 Thème Sombre
</button>
```

---

## 📱 Design Responsive

### Points de Rupture (Breakpoints)

| Appareil | Largeur | Fichier |
|----------|---------|---------|
| Desktop large | 1200px+ | `responsive.css` |
| Tablette | 768px - 1199px | `responsive.css` |
| Téléphone | 576px - 767px | `responsive.css` |
| Petit téléphone | < 576px | `responsive.css` |

### Approche Mobile-First

Le CSS de base cible les mobiles, puis les media queries élargissent pour les écrans plus grands:

```css
/* Mobile (défaut) */
.sidebar { position: static; width: 100%; }
.grid-2 { grid-template-columns: 1fr; }

/* Tablette et plus */
@media (min-width: 768px) {
    .sidebar { position: fixed; width: 250px; }
    .grid-2 { grid-template-columns: repeat(2, 1fr); }
}

/* Desktop et plus */
@media (min-width: 1024px) {
    .main-content { margin-left: 250px; }
}
```

### Exemples de Grilles Responsive

```html
<!-- Grid 2 colonnes (1 sur mobile, 2 sur tablette+) -->
<div class="grid grid-2">
    <div class="card">Colonne 1</div>
    <div class="card">Colonne 2</div>
</div>

<!-- Grid 3 colonnes (1 sur mobile, 2 sur tablette, 3 sur desktop) -->
<div class="grid grid-3">
    <div class="card">Colonne 1</div>
    <div class="card">Colonne 2</div>
    <div class="card">Colonne 3</div>
</div>

<!-- Grid 4 colonnes -->
<div class="grid grid-4">
    <div class="card">Col 1</div>
    <div class="card">Col 2</div>
    <div class="card">Col 3</div>
    <div class="card">Col 4</div>
</div>
```

---

## 🖨️ Styles d'Impression

### Classes Spéciales pour l'Impression

```html
<!-- Masqué à l'impression -->
<div class="no-print">
    Navigation, boutons, etc.
</div>

<!-- Visible seulement à l'impression -->
<div class="print-visible" style="display: none;">
    En-tête d'impression, watermark, etc.
</div>

<!-- Saut de page avant -->
<div class="print-break"></div>

<!-- Pas de saut de page -->
<table class="print-no-break">
    <!-- Contenu qui ne doit pas être coupé -->
</table>

<!-- Largeur 100% à l'impression -->
<div class="print-width-full">
    <!-- Contenu qui prend toute la largeur -->
</div>
```

### Exemple de Fiche de Paie à Imprimer

```html
<div class="payslip print-break">
    <div class="payslip-header">
        <h2>FICHE DE PAIE</h2>
        <p>Période: Janvier 2024</p>
    </div>
    
    <div class="payslip-content">
        <div class="payslip-section">
            <h4>Salaire Brut</h4>
            <p>2500.00 €</p>
        </div>
        <!-- ... -->
    </div>
    
    <div class="payslip-footer no-print">
        <button onclick="window.print()" class="btn btn-primary">
            🖨️ Imprimer
        </button>
    </div>
</div>
```

### Testez l'Impression

Pour tester l'impression:
1. Ouvrir la page dans le navigateur
2. Appuyer sur `Ctrl+P` ou `Cmd+P`
3. Prévisualiser les styles d'impression

---

## 🎨 Personnalisation

### Modifier les Couleurs Principales

Éditez les variables dans **`css/style.css`**:

```css
:root {
    --primary-color: #667eea;           /* Bleu par défaut */
    --secondary-color: #764ba2;
    --success: #27ae60;
    --danger: #e74c3c;
    /* ... */
}
```

### Ajouter une Nouvelle Couleur

```css
/* Dans style.css */
:root {
    --custom-color: #ff6b6b;
}

/* Dans votre composant */
.custom-element {
    background: var(--custom-color);
    color: white;
}
```

### Modifier l'Espacement Global

```css
:root {
    --spacing-lg: 24px;  /* Au lieu de 20px */
    --spacing-xl: 36px;  /* Au lieu de 30px */
}
```

### Créer un Nouveau Thème

Créez un fichier **`css/themes/custom.css`**:

```css
/* custom.css */
:root {
    /* Couleurs personnalisées */
    --primary-color: #ff6b6b;
    --secondary-color: #feca57;
    --success: #48dbfb;
    --danger: #ff9ff3;
    
    /* Autres variables... */
    
    /* Fond personnalisé */
    --body-bg: #fafafa;
    --text-dark: #1e1e1e;
}
```

Puis incluez dans le HTML:
```html
<link rel="stylesheet" href="css/themes/custom.css">
```

### Ajouter des Styles Personnalisés

Créez un fichier **`css/custom.css`** après tous les autres CSS:

```css
/* custom.css */

/* Override de classe existante */
.btn-custom {
    background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%);
    border: none;
    border-radius: 25px;
    padding: 12px 32px;
    font-weight: bold;
    text-transform: uppercase;
    box-shadow: 0 4px 15px rgba(0,0,0,0.2);
    transition: var(--transition);
}

.btn-custom:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 25px rgba(0,0,0,0.3);
}

/* Nouveau composant */
.hero-section {
    background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%);
    color: white;
    padding: var(--spacing-xxl);
    border-radius: var(--border-radius-lg);
    text-align: center;
}
```

Et incluez dans le HTML:
```html
<link rel="stylesheet" href="css/custom.css">
```

---

## ✅ Recommandations

### Bonnes Pratiques

1. **Respecter l'ordre d'intégration CSS** - Critical pour la cascade
2. **Utiliser les variables CSS** - Cohérence et maintenabilité
3. **Tester sur mobile** - Responsive design important
4. **Vérifier l'impression** - Utiliser `print.css`
5. **Tester les deux thèmes** - Light et dark
6. **Accessibilité** - Contraste suffisant, focus states
7. **Performance** - Minimifier le CSS en production

### Checklist de Déploiement

- [ ] Tous les CSS présents dans le dossier `/css`
- [ ] Thèmes présents dans `/css/themes`
- [ ] Ordre CSS correct dans le HTML
- [ ] Liens relatifs vers les fichiers CSS
- [ ] Test sur desktop (1920px)
- [ ] Test sur tablette (768px)
- [ ] Test sur mobile (375px)
- [ ] Test impression (Ctrl+P)
- [ ] Test thème sombre
- [ ] Validation HTML5
- [ ] Pas d'erreurs console
- [ ] Performance > 90 Lighthouse

### Dépannage

| Problème | Solution |
|----------|----------|
| Couleurs ne changent pas au changement de thème | Vérifier ordre CSS - thème doit être en dernier |
| Mise en page cassée sur mobile | Vérifier `responsive.css` est chargé |
| Impression mauvaise | Ajouter classes `.no-print`, vérifier `print.css` |
| Variables CSS non reconnues | Vérifier support navigateur (IE11 non supporté) |
| Styles ne s'appliquent pas | Vérifier spécificité CSS, order du code |

---

## 📞 Support et Questions

### Fichiers de Référence
- **Exemple complet:** `css-template-guide.html`
- **Variables CSS:** `css/style.css` (lignes 1-100)
- **Documentation CSS:** `css/README-STYLES.css`

### Ressources Utiles
- [MDN - CSS Custom Properties](https://developer.mozilla.org/en-US/docs/Web/CSS/--*)
- [MDN - Media Queries](https://developer.mozilla.org/en-US/docs/Web/CSS/Media_Queries)
- [CSS Grid Layout](https://developer.mozilla.org/en-US/docs/Web/CSS/CSS_Grid_Layout)
- [Flexbox](https://developer.mozilla.org/en-US/docs/Web/CSS/CSS_Flexible_Box_Layout)

---

**Document créé:** 2024  
**Version:** 1.0  
**Compatibilité:** Chrome 90+, Firefox 88+, Safari 14+, Edge 90+
