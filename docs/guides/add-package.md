# Ajouter une dépendance pub.dev

## Règle non négociable

**On ne devine jamais une version.** On lit la dernière version publiée
sur pub.dev au moment de l'ajout.

## Procédure

### 1. Récupérer la version

Ouvrir `https://pub.dev/packages/<nom>/install`. Lire la ligne de la
section `dependencies:` : elle a la forme `<nom>: ^X.Y.Z`. On écrit
exactement ça dans le `pubspec.yaml` concerné.

Plusieurs packages à ajouter dans la même session : ouvrir leurs
pages pub.dev en parallèle (ou lancer les `WebFetch` en parallèle si tu
collabores avec un assistant).

### 2. Choisir le bon pubspec

| Besoin                                               | Fichier à éditer                                               |
|-------------------------------------------------------|-----------------------------------------------------------------|
| Utilisé par l'app mobile uniquement                   | `packages/mobile/pubspec.yaml`                                  |
| Utilisé par le dashboard uniquement                   | `packages/dashboard/pubspec.yaml`                               |
| Utilisé des deux côtés + part de la logique métier    | `packages/features_shared/pubspec.yaml`                         |
| Utilitaire Dart pur (pas de Flutter)                  | `packages/core/pubspec.yaml`                                    |
| Composant visuel réutilisable                         | `packages/ui_kit/pubspec.yaml`                                  |
| Serveur Serverpod                                     | `packages/server/pubspec.yaml`                                  |
| Outillage dev (lint, codegen, test)                   | `dev_dependencies` du package qui en a besoin                   |

Pas de dépendance ajoutée à la racine (`pubspec.yaml` du workspace)
sauf outil global Melos.

### 3. Écrire la ligne

```yaml
dependencies:
  <nom>: ^X.Y.Z
```

Ne mets **pas** de contrainte figée (`<nom>: 1.2.3`) sauf raison
explicite (migration en cours, bug amont).

### 4. Bootstrap

```bash
melos bootstrap
```

### 5. Codegen si besoin

Si le package amène du codegen (freezed, json_serializable,
riverpod_generator) : lance `melos gen`.

## Cas particuliers

### Dépendance entre nos packages

Toujours `path:`, jamais pub.dev :

```yaml
dependencies:
  core:
    path: ../core
```

### Serverpod CLI

`dart pub global activate serverpod_cli` — c'est une dépendance
**globale**, pas dans un pubspec du repo.

### Dépendance que je veux patcher

`dependency_overrides` au niveau du pubspec concerné, avec un
commentaire qui explique pourquoi et la date d'expiration prévue de
l'override.

## Ce qu'on ne fait pas

- Pas de `flutter pub upgrade --major-versions` global : on bumpe un
  package à la fois, avec revue de ses breaking changes.
- Pas de dépendance ajoutée « au cas où ».
- Pas de versions issues de la mémoire : relire pub.dev avant chaque ajout.
