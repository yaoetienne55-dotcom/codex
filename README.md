# ALLOPASS (Flutter)

Application fintech mobile pour la vente de pass internet et crédit d’appel.

## Ce qui est prêt
- Code UI complet dans `lib/main.dart`.
- Projet Flutter standard (fichiers `pubspec.yaml`, `analysis_options.yaml`, `.gitignore`, dossier `test/`).
- Écrans inclus:
  - Splash
  - Login / Signup
  - Dashboard (solde + historique)
  - Achat pass Internet
  - Achat crédit d’appel
  - Paiement CinetPay
  - Confirmation / succès
  - Profil / Paramètres
  - Notifications / Alertes

## Palette & typographie
- Couleurs:
  - Primaire: `#0D1B2A`
  - Secondaire: `#1B263B`
  - Accent: `#00BFA6`
  - Succès: `#2E7D32`
  - Warning: `#F9A825`
  - Danger: `#C62828`
- Typographie:
  - Headline: 28 / bold
  - Titres section: 22 / semibold
  - Corps: 16/14

## Bonnes pratiques UX fintech appliquées
- Hiérarchie visuelle claire (solde, CTA principaux, historique)
- Feedback utilisateur systématique (loaders, confirmations)
- Sécurité perçue (libellés paiement sécurisé, icône lock, messages de chiffrement)
- Micro-interactions (fade splash, pull-to-refresh, états de boutons)
- Lisibilité mobile (contraste élevé, espacement, cartes)

## Intégrations préparées
- **Supabase**: auth + wallet + transactions (`SupabaseService`)
- **Reloadly**: achat pass internet + airtime (`ReloadlyService`)
- **CinetPay**: initiation et vérification paiement (`CinetPayService`)

## Fonctions métier clés
- `effectuerAchatPass(...)`
- `effectuerPaiement(...)`
- `recupererHistoriqueTransactions()`

## Lancer le rendu en local
> Dans cet environnement CI, Flutter n'est pas installé. Lancez ces commandes sur votre machine:

```bash
flutter --version
flutter pub get
flutter run -d chrome
```

Pour Android:

```bash
flutter run -d android
```

## Prochaines étapes (prod)
1. Décommenter et installer les dépendances API (`supabase_flutter`, `dio`, `intl`).
2. Remplacer les blocs `TODO` par des appels backend sécurisés.
3. Ajouter la persistance des sessions + gestion d’erreurs UX par écran.
