# 📖 GUIDE D'INSTALLATION - REFONTE VENDOR APP

## 🚀 DÉMARRAGE RAPIDE

### Étape 1: Mettre à jour pubspec.yaml

Ajouter les dépendances manquantes:

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # UI
  flutter_svg: ^2.0.10+1
  cached_network_image: ^3.3.1
  
  # State Management (optionnel)
  provider: ^6.1.2
  
  # HTTP
  dio: ^5.4.2+1
  
  # Storage
  hive_flutter: ^1.1.0
  shared_preferences: ^2.2.3
  
  # Charts (pour analytiques)
  fl_chart: ^0.65.0
  
  # Utils
  intl: ^0.20.2
  logger: ^2.0.2+1
```

### Étape 2: Installer les dépendances

```bash
cd agbofy-vendor-v2-main
flutter pub get
```

### Étape 3: Remplacer main.dart

```bash
# Backup l'ancien main.dart
mv lib/main.dart lib/main_old.dart

# Utiliser le nouveau
mv lib/main_new.dart lib/main.dart
```

### Étape 4: Lancer l'app

```bash
flutter run
```

---

## 📁 STRUCTURE DES FICHIERS

```
lib/
├── main.dart                    # Point d'entrée (nouveau)
├── theme/
│   └── app_colors.dart         # Palette de couleurs
├── widgets/
│   ├── glass_card.dart         # Carte glassmorphism
│   ├── gradient_button.dart    # Bouton dégradé
│   └── stat_card.dart          # Carte statistiques
├── layout/
│   ├── app_layout.dart         # Layout principal
│   ├── sidebar.dart            # Barre latérale
│   └── header.dart             # En-tête
├── screens/
│   └── dashboard_screen.dart   # Tableau de bord
└── [autres dossiers existants]
```

---

## 🎨 PERSONNALISATION

### Changer la couleur d'accent

**Fichier**: `lib/theme/app_colors.dart`

```dart
// Avant
static const Color accentCyan = Color(0xFF38BDF8);

// Après (exemple: violet)
static const Color accentCyan = Color(0xFF8B5CF6);
```

### Ajouter un nouveau menu item

**Fichier**: `lib/layout/sidebar.dart`

```dart
_SidebarItem(
  icon: Icons.your_icon,
  label: 'Votre label',
  onTap: () {
    // Votre action
  },
),
```

### Modifier les couleurs du statut

**Fichier**: `lib/screens/dashboard_screen.dart`

```dart
Color statusColor = AppColors.textSecondary;
if (status == 'Votre statut') {
  statusColor = AppColors.yourColor;
}
```

---

## 🔧 CONFIGURATION

### Theme Material 3

Le theme est configuré dans `lib/main.dart`:

```dart
theme: ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  scaffoldBackgroundColor: AppColors.darkBg,
  // ...
)
```

### Input Decoration

Les inputs sont stylisés automatiquement:

```dart
inputDecorationTheme: InputDecorationTheme(
  filled: true,
  fillColor: AppColors.darkBg,
  border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(8),
    borderSide: const BorderSide(color: AppColors.borderColor),
  ),
  // ...
)
```

---

## 📱 RESPONSIVE DESIGN

### Breakpoints

```dart
// Mobile
if (MediaQuery.of(context).size.width < 768) {
  // Layout mobile
}

// Tablet
if (MediaQuery.of(context).size.width >= 768 && 
    MediaQuery.of(context).size.width < 1200) {
  // Layout tablet
}

// Desktop
if (MediaQuery.of(context).size.width >= 1200) {
  // Layout desktop
}
```

### Grid Responsive

```dart
GridView.count(
  crossAxisCount: MediaQuery.of(context).size.width > 1200 ? 4 : 2,
  crossAxisSpacing: 16,
  mainAxisSpacing: 16,
  children: [...],
)
```

---

## 🎬 ANIMATIONS

### Fade In Animation

```dart
import 'package:flutter/material.dart';

class FadeInAnimation extends StatefulWidget {
  final Widget child;
  final Duration duration;

  const FadeInAnimation({
    required this.child,
    this.duration = const Duration(milliseconds: 500),
  });

  @override
  State<FadeInAnimation> createState() => _FadeInAnimationState();
}

class _FadeInAnimationState extends State<FadeInAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: widget.duration, vsync: this);
    _animation = Tween<double>(begin: 0, end: 1).animate(_controller);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(opacity: _animation, child: widget.child);
  }
}
```

### Utilisation

```dart
FadeInAnimation(
  duration: Duration(milliseconds: 500),
  child: YourWidget(),
)
```

---

## 🐛 TROUBLESHOOTING

### Erreur: "Target of URI doesn't exist"

**Solution**: Vérifier que tous les fichiers sont créés dans les bons dossiers.

```bash
# Vérifier la structure
ls -la lib/theme/
ls -la lib/widgets/
ls -la lib/layout/
ls -la lib/screens/
```

### Erreur: "The method 'X' isn't defined"

**Solution**: Vérifier les imports dans le fichier.

```dart
import '../theme/app_colors.dart';
import '../widgets/glass_card.dart';
import '../layout/app_layout.dart';
```

### Erreur: "Undefined name 'AppColors'"

**Solution**: Ajouter l'import:

```dart
import '../theme/app_colors.dart';
```

---

## 📚 RESSOURCES

### Fichiers de documentation
- `DESIGN_REFONTE_CRM.md` - Architecture complète
- `REFONTE_IMPLEMENTATION.md` - Implémentation détaillée
- `REFONTE_VENDOR_RESUME.md` - Résumé visuel

### Fichiers de code
- `lib/theme/app_colors.dart` - Palette de couleurs
- `lib/widgets/*.dart` - Composants réutilisables
- `lib/layout/*.dart` - Layout components
- `lib/screens/dashboard_screen.dart` - Exemple de screen

---

## ✅ CHECKLIST D'INSTALLATION

- [ ] Ajouter les dépendances dans pubspec.yaml
- [ ] Exécuter `flutter pub get`
- [ ] Créer les dossiers (theme, widgets, layout, screens)
- [ ] Copier les fichiers créés
- [ ] Remplacer main.dart
- [ ] Exécuter `flutter run`
- [ ] Vérifier que le dashboard s'affiche
- [ ] Tester la responsivité (redimensionner la fenêtre)
- [ ] Tester les boutons et interactions
- [ ] Vérifier les couleurs et animations

---

## 🎯 PROCHAINES ÉTAPES

### Court terme (1-2 jours)
1. Créer les autres screens (Products, Orders, etc.)
2. Ajouter la navigation entre screens
3. Implémenter le state management

### Moyen terme (1-2 semaines)
1. Intégrer l'API backend
2. Ajouter l'authentification
3. Implémenter les données réelles

### Long terme (1-2 mois)
1. Ajouter les graphiques et analytiques
2. Implémenter les notifications
3. Ajouter les paramètres utilisateur
4. Tester et optimiser

---

## 📞 SUPPORT

Pour toute question ou problème:
1. Vérifier la documentation
2. Consulter les fichiers d'exemple
3. Vérifier les imports et les chemins
4. Exécuter `flutter clean` puis `flutter pub get`

---

**Installation complète !** 🎉

Vous êtes maintenant prêt à utiliser la nouvelle vendor app avec le design CRM moderne.
