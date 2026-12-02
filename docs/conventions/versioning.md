# Versionning

On suit la méthode décrite par Nicolas Hachet dans [« Comment gérer la version
d'un logiciel ? »](https://www.nicolashachet.com/competences/architecte-technique/comment-gerer-la-version-dun-logiciel/) :
**versionning étendu + état du cycle de vie** → `MAJOR.MINOR.PATCH-STATE`.

## Format

```
X.Y.Z[-état]
│ │ │
│ │ └── Patch (correctifs, pas de nouvelles fonctionnalités)
│ └──── Mineure (nouvelles fonctionnalités rétro-compatibles)
└────── Majeure (changement structurant, potentiellement cassant)
```

## Quand bumper quoi

| Changement                                        | Bump    | Exemple          |
|---------------------------------------------------|---------|------------------|
| Correctif, refacto sans impact utilisateur        | `Z`     | 0.2.0 → 0.2.1    |
| Nouvelle feature visible, rétro-compatible        | `Y` (Z remis à 0) | 0.2.3 → 0.3.0 |
| Breaking change (endpoint retiré, DTO renommé, migration DB destructrice) | `X` (Y et Z remis à 0) | 0.9.2 → 1.0.0 |

## État du cycle de vie

Suffixe optionnel qui qualifie le niveau de maturité. Reprend l'article :

| État             | Signification                                                                                        |
|------------------|------------------------------------------------------------------------------------------------------|
| `-dev`           | En cours de développement, usage **interne uniquement**. Instable, cassures fréquentes.             |
| `-alpha`         | POC qui marche sur un flux vertical, mais beaucoup de features manquent. Démo OK, pas de prod.      |
| `-beta`          | Features presque toutes là, encore des bugs. Tests en conditions réelles (beta privée, TestFlight). |
| `-rc1`, `-rc2`…  | Release candidate. Features gelées, on chasse les bugs restants.                                    |
| *(aucun)*        | Version stable, utilisable en production.                                                           |

## Portée dans Emergo

Chaque package de `packages/` porte sa propre version dans son `pubspec.yaml`,
mais pour l'instant **toutes les versions sont alignées** sur une version
monorepo globale. Raison : on a un seul produit, pas des libs indépendantes.
Si un jour `ui_kit` ou `core` devient publiable à part, on dé-couplera.

- `pubspec.yaml` racine → version du **workspace / produit**.
- `packages/*/pubspec.yaml` → même version, synchronisée au commit de bump.
- `packages/mobile/pubspec.yaml` garde en plus `+<buildNumber>` pour Android
  (`versionCode`) et iOS (`CFBundleVersion`). Format Flutter : `X.Y.Z-état+N`.

## Processus de bump

1. **Décider le niveau** (patch / mineure / majeure) selon le tableau ci-dessus.
2. **Décider l'état** : on reste en `-alpha` tant qu'une feature critique du
   lot majeur n'est pas livrée. Passage en `-beta` quand la grosse majorité
   est là. `-rcN` pour les candidats release. Suffixe retiré pour la stable.
3. **Un commit dédié** : `chore: bump monorepo to X.Y.Z-état` ou
   `chore(<scope>): bump to X.Y.Z-état` si un seul package évolue.
4. **Tag git** (optionnel au stade `0.x`, obligatoire à partir de `1.0.0`) :
   `git tag v0.2.0-alpha && git push --tags`.

## État actuel du produit

- **0.0.x-dev** : scaffolding monorepo pur, aucune feature.
- **0.1.0** : monorepo fonctionnel (melos, codegen, migrations Serverpod) sans
  intégration R.
- **0.2.0-alpha** : premier flux vertical complet (Flutter → Serverpod →
  plumber → embryogrowth) sur la feature sex-ratio. Beaucoup de features
  restent en squelette (nids, dashboard stats, auth, tâches MCMC).
- **0.3.x** et au-delà : au fur et à mesure que les features prévues
  (nests CRUD, dashboard, MCMC long tasks, auth) arrivent.
- **1.0.0** : quand l'app couvre les cas d'usage réels d'un biologiste en
  terrain (collecte nids, prédictions sync + async, auth, offline).

## Bump bannis

- ❌ Bumper en même temps qu'un commit qui fait autre chose (ajoute une
  feature, corrige un bug…). Le bump est **toujours** un commit atomique.
- ❌ Bumper la majeure "parce que ça fait longtemps". Si ce n'est pas cassant,
  reste sur la mineure.
- ❌ Oublier de passer de `-alpha` à rien quand on considère la version stable.
  Une version en prod sans suffixe est l'engagement implicite de stabilité.

## Références

- [Nicolas Hachet, « Comment gérer la version d'un logiciel ? »](https://www.nicolashachet.com/competences/architecte-technique/comment-gerer-la-version-dun-logiciel/)
- [Semantic Versioning](https://semver.org/) — base technique proche, moins
  d'emphase sur les états du cycle de vie.
