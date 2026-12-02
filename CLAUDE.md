# CLAUDE.md — instructions projet pour Claude Code

Ce fichier guide toute session Claude Code qui travaille sur ce dépôt.
Il complète (et surcharge) les instructions globales de l'utilisateur.

## Ce qu'est Emergo

Une passerelle entre des apps Flutter (mobile + dashboard web) et un
modèle scientifique écrit en R (`embryogrowth` 2026.8.24, Marc Girondot,
GPL-2). Serverpod sert d'API typée entre les clients Flutter et le
service R. Objectif métier : exposer hors de R les prédictions sur
l'incubation des nids de tortues (sex-ratio, durée d'incubation,
succès d'éclosion).

## Avant de toucher au code, lire

1. [docs/README.md](docs/README.md) — carte de la mémoire du projet.
2. [docs/architecture/overview.md](docs/architecture/overview.md) — qui fait quoi.
3. [docs/domain/business-domain.md](docs/domain/business-domain.md) — **la source de vérité métier**. Lecture rapide (10 min) suffit pour la plupart des tâches.
4. [docs/adr/](docs/adr/) — les décisions déjà prises. Ne pas les remettre en cause sans ADR de supersession.

## Règles non négociables

### 1. R est la source de vérité scientifique

Toute formule complexe (ajustement, MCMC, croissance embryonnaire)
reste côté R. On ne porte en Dart que les formules triviales et
documentées dans [docs/domain/business-domain.md §7](docs/domain/business-domain.md#7-formules-portables-en-dart),
et elles sont **obligatoirement** couvertes par les tests contre
[docs/domain/test-vectors.md](docs/domain/test-vectors.md).

### 2. Serverpod est la seule porte d'entrée publique

Les apps Flutter n'appellent **jamais** le service R directement. Voir
[ADR-0002](docs/adr/0002-serverpod-gateway-to-r.md).

### 3. Unités explicites partout

Un champ nu `temperature`, `duration`, `sexRatio` ne passe pas en PR.
C'est `temperatureCelsius`, `incubationDurationMinutes`, `maleFrequency`.
Voir [docs/architecture/serverpod-contract.md](docs/architecture/serverpod-contract.md).

### 4. Sex-ratio = fréquence de **mâles**, entre 0 et 1

Jamais l'inverser en silence. Un test doit casser si on bascule en
fréquence de femelles ou en pourcentage.

### 5. Clean architecture feature-first côté Flutter

Chaque feature a ses `domain/`, `data/`, `presentation/`. Les features
partagées vivent dans `packages/features_shared`. Voir
[ADR-0003](docs/adr/0003-clean-architecture-feature-first.md).

### 6. Riverpod moderne uniquement

`@riverpod` / `@Riverpod(keepAlive: true)` partout, pas de
`Provider((ref) => ...)` manuel. Voir
[ADR-0004](docs/adr/0004-riverpod-annotation-codegen.md).

### 7. Calcul long = tâche de fond, jamais synchrone

`plumber` côté R traite une requête à la fois. Les appels longs
(`searchR`, `*_MHmcmc`, `MovingIncubation`, etc.) passent par un
`FutureCall` Serverpod avec polling d'état. Voir
[docs/architecture/r-integration.md](docs/architecture/r-integration.md).

### 8. Textes UI en français : tutoiement poli

Pas de vouvoiement, pas de tiret cadratin `—` dans les chaînes
affichées. Voir [docs/conventions/i18n.md](docs/conventions/i18n.md).

## Avant chaque ajout de dépendance pub.dev

Lire la dernière version sur `https://pub.dev/packages/<nom>/install`.
**Ne jamais deviner.** Procédure complète dans
[docs/guides/add-package.md](docs/guides/add-package.md).

## Workflow habituel

| Tu veux ajouter | Tu suis le guide                                                  |
|-----------------|-------------------------------------------------------------------|
| Une feature Flutter | [docs/guides/add-feature.md](docs/guides/add-feature.md)      |
| Un endpoint Serverpod | [docs/guides/add-serverpod-endpoint.md](docs/guides/add-serverpod-endpoint.md) |
| Une dépendance    | [docs/guides/add-package.md](docs/guides/add-package.md)        |
| Une décision structurante | Un ADR via [docs/adr/template.md](docs/adr/template.md) |

## Scripts Melos à connaître

- `melos bootstrap` — pub get + liens path (à relancer après toute modif de pubspec).
- `melos gen` — build_runner (freezed, riverpod_generator, json_serializable).
- `melos gen:watch` — build_runner en continu.
- `melos analyze` — analyse statique.
- `melos test` — tests sur les packages qui en ont.
- `melos serverpod:gen` — raccourci vers `serverpod generate` côté server.

## Génération au premier boot

Ordre obligatoire :

1. `melos bootstrap`
2. `cd packages/server && serverpod generate` (sinon `packages/client/lib/` est vide et mobile/dashboard ne compilent pas).
3. `cd packages/dashboard && flutter create --platforms=web --org fr.altplusun .` (une seule fois).
4. `melos gen`
5. Lancer Postgres, migrer, démarrer le serveur, puis les apps.

Détail dans [docs/guides/onboarding.md](docs/guides/onboarding.md).

## Ce qu'il **ne** faut **pas** faire

- Ne pas porter en Dart une fonction R sans accord explicite + test vectors.
- Ne pas exposer de champ sans unité dans son nom.
- Ne pas bypasser Serverpod pour appeler R.
- Ne pas committer un provider Riverpod manuel (`Provider((ref)=>...)`).
- Ne pas éditer un fichier `*.g.dart`, `*.freezed.dart`, ou `lib/src/generated/` côté server.
- Ne pas mettre `—` dans un texte affiché à l'utilisateur.
