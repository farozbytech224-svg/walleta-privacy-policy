# Bolokada 🎓📱

**Bolokada** est une application mobile (Android & iOS) de **vente de formations en ligne**, dans l'esprit d'Udemy. Elle est développée en **Flutter**.

> Apprends. Progresse. Réussis.

## ✨ Fonctionnalités

- 🚀 **Splash & Onboarding** : écran d'accueil animé et présentation en 3 étapes.
- 🔐 **Authentification** : connexion et inscription (simulées, prêtes à être branchées sur un vrai backend).
- 🏠 **Accueil** : recherche, filtres par catégorie, formations populaires et liste complète.
- 📚 **Détail d'une formation** : description, programme (leçons), aperçus gratuits, notes et statistiques.
- 🛒 **Panier & paiement** : ajout au panier, achat direct, total et validation de commande (simulés).
- 🎬 **Mes cours** : retrouve les formations achetées.
- 👤 **Profil** : informations de l'utilisateur, statistiques et déconnexion.

## 🧱 Architecture

```
lib/
├── main.dart                 # Point d'entrée
├── app.dart                  # MaterialApp + Providers
├── core/
│   └── theme/                # Couleurs et thème global
├── models/                   # Course, Lesson, Category, AppUser
├── data/
│   └── mock_data.dart        # Données de démonstration (à remplacer par une API)
├── providers/                # AuthProvider, CartProvider (gestion d'état)
├── widgets/                  # Composants réutilisables (cartes de cours)
└── screens/                  # Écrans de l'application
    ├── splash/
    ├── onboarding/
    ├── auth/
    ├── home/
    ├── course_detail/
    ├── cart/
    ├── my_courses/
    └── profile/
```

La gestion d'état utilise le package [`provider`](https://pub.dev/packages/provider).

## ▶️ Lancer le projet

Assure-toi d'avoir [Flutter installé](https://docs.flutter.dev/get-started/install).

```bash
# 1. Récupérer les dépendances
flutter pub get

# 2. (Première fois) générer les dossiers natifs Android/iOS
flutter create .

# 3. Lancer l'application sur un émulateur ou un appareil connecté
flutter run
```

> 💡 Le dossier ne contient que le code Dart (`lib/`) et la configuration.
> La commande `flutter create .` génère automatiquement les dossiers
> `android/`, `ios/`, `web/`, etc.

## 🔌 Étapes suivantes (production)

Ce projet est un **MVP fonctionnel avec des données fictives**. Pour le mettre
en production :

1. **Backend / base de données** : brancher un vrai service (Supabase, Firebase
   ou une API maison) à la place de `lib/data/mock_data.dart`.
2. **Authentification réelle** : remplacer la logique simulée dans
   `AuthProvider` par Supabase Auth / Firebase Auth.
3. **Paiement** : intégrer un prestataire (Stripe, PayDunya, CinetPay, Orange
   Money, Wave…) dans le `CartProvider`.
4. **Lecteur vidéo** : ajouter `video_player` ou `chewie` pour la lecture des
   leçons.
5. **Stockage local** : persister la session avec `shared_preferences`.

---

Développé avec ❤️ en Flutter — par **Farozby Tech**.
