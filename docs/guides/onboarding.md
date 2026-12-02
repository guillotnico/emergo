# Onboarding — premier jour

Tu arrives sur Emergo. Voici la route la plus courte pour avoir le
projet qui tourne sur ta machine.

## 1. Pré-requis

- Flutter SDK >= 3.24, Dart SDK >= 3.5.
- Docker Desktop (pour Postgres local via docker compose).
- R + le package `embryogrowth` (utile seulement si tu bosses côté modèle).
- Un compte accès au repo.

```bash
dart pub global activate melos
dart pub global activate serverpod_cli
```

## 2. Clone + bootstrap

```bash
git clone <repo-url> emergo
cd emergo
melos bootstrap
```

## 3. Première génération (obligatoire)

Dans l'ordre :

```bash
# a. Serverpod : crée lib/src/generated et peuple packages/client
cd packages/server
serverpod generate
cd ../..

# b. Dossier web du dashboard
cd packages/dashboard
flutter create --platforms=web --org fr.altplusun .
cd ../..

# c. Codegen Riverpod / freezed / json
melos gen
```

## 4. Base de données

```bash
cd packages/server
docker compose up -d
serverpod create-migration
dart run bin/main.dart --apply-migrations
```

Le serveur se lance ensuite avec :

```bash
cd packages/server
dart run bin/main.dart
```

## 5. Les apps

```bash
# Mobile
cd packages/mobile && flutter run

# Dashboard
cd packages/dashboard && flutter run -d chrome
```

## 6. Lire, dans cet ordre

1. [docs/README.md](../README.md) — plan de la mémoire.
2. [docs/architecture/overview.md](../architecture/overview.md) — qui fait quoi.
3. [docs/domain/business-domain.md](../domain/business-domain.md) — le métier, 10 min de lecture rapide, 1 h pour aller au fond.
4. [docs/adr/](../adr/) — les 4 décisions de base. Important pour ne pas proposer en PR des trucs déjà tranchés.

## 7. Avant ta première PR

- Tu respectes [docs/conventions/coding-style.md](../conventions/coding-style.md).
- Tes tests passent : `melos test`.
- `melos analyze` est vert.
- Tes commits suivent [docs/conventions/commits.md](../conventions/commits.md).
- Si ta PR introduit une décision structurante : ADR en pièce jointe.

## Astuces

- **Trop de permissions popups ?** `melos run format:check` et `melos analyze` sont allowlistables dans `.claude/settings.json` via la skill `fewer-permission-prompts`.
- **Build runner qui tourne en boucle ?** `melos gen:watch` dans un terminal dédié, tu oublies.
- **Erreur d'import `client/client.dart` ?** Tu n'as pas lancé `serverpod generate`. Retour étape 3a.
