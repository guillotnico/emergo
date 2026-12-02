# ADR-0001 — Monorepo Melos

- **Statut :** Accepted
- **Date :** 2026-12-02

## Contexte

Le projet a trois frontaux Dart (mobile, dashboard web, client
Serverpod) plus un serveur Dart, et chacun partage du code (modèles,
features auth, design system, utilitaires). Le code est commun, les
cycles de release ne le sont pas forcément.

Options possibles :

- Dépôts séparés + package pub privé.
- Dépôt unique avec `path:` et script shell maison.
- Monorepo via Dart Workspaces (Dart 3.6+).
- Monorepo via [Melos](https://melos.invertase.dev/).

## Décision

Monorepo géré par **Melos 8.x**, structure `packages/*`, sans Dart
Workspaces natifs pour l'instant.

## Conséquences

Bénéfices :

- Un seul endroit pour grepper, patcher, reviewer.
- Scripts transverses (`melos analyze`, `melos gen`, `melos test`).
- `melos bootstrap` fait le `pub get` et crée les liens `path:` d'un coup.
- Compatible avec le fonctionnement de la CLI Serverpod (qui a ses
  propres pub get par package).

Coûts :

- Dépendance de dev supplémentaire (`melos`) à installer globalement.
- CI doit lancer `melos bootstrap` avant tout job.

## Alternatives considérées

- **Dépôts séparés** : rejeté. Trop de friction pour partager
  `ui_kit`, `core` et `features_shared` au stade actuel du projet.
- **Dart Workspaces** : rejeté pour l'instant. Serverpod a sa propre
  tooling (pub get, create-migration), qui s'accommode mieux d'un
  `pubspec.lock` par package qu'un lock global.

## Références

- https://melos.invertase.dev/
- https://dart.dev/tools/pub/workspaces
