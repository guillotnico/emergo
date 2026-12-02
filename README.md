# emergo

Passerelle entre apps Flutter (mobile + dashboard web) et un modèle
scientifique R (`embryogrowth`), via une API Serverpod. Monorepo
géré avec [Melos](https://melos.invertase.dev/).

**Nouveau sur le projet ?** → [docs/guides/onboarding.md](docs/guides/onboarding.md)
**Vue d'ensemble de l'archi ?** → [docs/architecture/overview.md](docs/architecture/overview.md)
**Le domaine métier ?** → [docs/domain/business-domain.md](docs/domain/business-domain.md)
**Toutes les décisions ?** → [docs/adr/](docs/adr/)

- **packages/mobile** — app Flutter mobile
- **packages/dashboard** — app Flutter web (dashboard admin)
- **packages/server** — API [Serverpod](https://serverpod.dev)
- **packages/client** — client Serverpod typé (généré)
- **packages/core** — code Dart pur partagé (erreurs, résultats, logger)
- **packages/ui_kit** — design system Flutter (thème, widgets)
- **packages/features_shared** — features réutilisables (auth, …) en clean archi

## Pré-requis

- Flutter SDK >= 3.24 (Dart SDK >= 3.5)
- Docker + docker compose (pour Postgres local du serveur)
- Melos : `dart pub global activate melos`
- Serverpod CLI : `dart pub global activate serverpod_cli`

## Bootstrap

```bash
dart pub get
melos bootstrap
```

`melos bootstrap` fait un `pub get` dans chaque package et crée les
liens path-based entre eux.

## Premier démarrage — ordre à respecter

### 1. Générer le client Serverpod

```bash
cd packages/server
serverpod generate
```

Cela peuple :

- `packages/server/lib/src/generated/` (côté serveur)
- `packages/client/lib/src/` (côté client)

### 2. Créer le dossier web du dashboard

```bash
cd packages/dashboard
flutter create --platforms=web --org fr.altplusun .
```

À ne lancer qu'une fois : ajoute `web/index.html` et `web/manifest.json`
sans écraser `lib/`.

### 3. Lancer le code generation (freezed, riverpod_generator, json)

Depuis la racine :

```bash
melos gen
```

Pour du watch continu :

```bash
melos gen:watch
```

### 4. Base de données + migrations Serverpod

```bash
cd packages/server
docker compose up -d
serverpod create-migration
dart run bin/main.dart --apply-migrations
```

## Lancer les apps

```bash
# Server
cd packages/server && dart run bin/main.dart

# Mobile
cd packages/mobile && flutter run

# Dashboard web
cd packages/dashboard && flutter run -d chrome
```

## Scripts Melos

| Commande              | Description                                            |
| --------------------- | ------------------------------------------------------ |
| `melos bootstrap`     | pub get + link des dépendances path                    |
| `melos analyze`       | analyse statique sur tous les packages                 |
| `melos format`        | formate tout le monorepo                               |
| `melos format:check`  | check formatage sans modifier                          |
| `melos test`          | tests sur les packages qui ont un dossier `test/`      |
| `melos gen`           | build_runner build sur tous les packages concernés     |
| `melos gen:watch`     | build_runner watch                                     |
| `melos serverpod:gen` | raccourci vers `serverpod generate` côté server        |
| `melos clean`         | flutter clean / pub cache clean partout                |

## Conventions

- **Clean architecture feature-first** côté Flutter : chaque feature
  a ses propres sous-dossiers `domain/`, `data/`, `presentation/`.
- **Riverpod moderne** (`@riverpod` / `riverpod_annotation`) partout.
- **go_router** pour la navigation (mobile et web).
- Les repositories sont déclarés en interfaces dans `domain/repositories/`
  et exposés comme providers Riverpod `UnimplementedError` dans
  `features_shared` : chaque app (mobile / dashboard) les **override**
  dans son `ProviderScope` avec son implémentation concrète (généralement
  basée sur le `Client` Serverpod).

## Arborescence

```
emergo/
├── melos.yaml
├── pubspec.yaml                       # workspace racine (Melos)
├── analysis_options.yaml              # lints partagés
├── packages/
│   ├── core/
│   ├── ui_kit/
│   ├── features_shared/
│   │   └── lib/src/auth/
│   │       ├── domain/
│   │       ├── data/
│   │       └── presentation/
│   ├── mobile/
│   │   └── lib/src/
│   │       ├── app.dart
│   │       ├── router/
│   │       └── features/{home,nests,settings}/
│   ├── dashboard/
│   │   └── lib/src/
│   │       ├── app.dart
│   │       ├── router/
│   │       ├── shared/shell/
│   │       └── features/{overview,users}/
│   ├── server/                         # Serverpod
│   └── client/                         # client Serverpod (généré)
```
