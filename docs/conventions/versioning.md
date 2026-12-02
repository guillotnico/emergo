# Versionning

On suit la méthode décrite par Nicolas Hachet dans [« Comment gérer la version
d'un logiciel ? »](https://www.nicolashachet.com/competences/architecte-technique/comment-gerer-la-version-dun-logiciel/) :
**versionning étendu** → `X.Y.Z`, sans suffixe de cycle de vie.

## Format

```
X.Y.Z[+N]
│ │ │  │
│ │ │  └── buildNumber (mobile uniquement : versionCode Android / CFBundleVersion iOS)
│ │ └───── Patch (correctifs, pas de nouvelles fonctionnalités)
│ └─────── Mineure (nouvelles fonctionnalités rétro-compatibles)
└───────── Majeure (changement structurant, potentiellement cassant)
```

Pas de suffixe `-alpha`, `-beta`, `-rcN`, `-dev`, `-stable`. La maturité du
produit se raconte dans le README, les release notes ou les tags Git, pas
dans le numéro de version lui-même.

## Quand bumper quoi

| Changement                                                               | Bump               | Exemple        |
|--------------------------------------------------------------------------|--------------------|----------------|
| Correctif, refacto sans impact utilisateur                               | `Z`                | 0.2.0 → 0.2.1  |
| Nouvelle feature visible, rétro-compatible                               | `Y` (Z remis à 0)  | 0.2.3 → 0.3.0  |
| Breaking change (endpoint retiré, DTO renommé, migration DB destructrice) | `X` (Y et Z remis à 0) | 0.9.2 → 1.0.0  |
| Build mobile seul (pas de code changé, juste re-upload store)            | `+N` sur mobile    | 0.2.0+2 → 0.2.0+3 |

## Portée dans Emergo

Chaque package de `packages/` porte sa propre version dans son `pubspec.yaml`,
mais pour l'instant **toutes les versions sont alignées** sur une version
monorepo globale. Raison : on a un seul produit, pas des libs indépendantes.
Si un jour `ui_kit` ou `core` devient publiable à part, on dé-couplera.

- `pubspec.yaml` racine → version du **workspace / produit**.
- `packages/*/pubspec.yaml` → même version, synchronisée au commit de bump.
- `packages/mobile/pubspec.yaml` garde en plus `+<buildNumber>` requis par
  Flutter pour alimenter Android `versionCode` / iOS `CFBundleVersion`.

## Processus de bump

1. **Décider le niveau** (patch / mineure / majeure) selon le tableau ci-dessus.
2. **Un commit dédié, atomique** : `chore: bump monorepo to X.Y.Z` ou
   `chore(<scope>): bump to X.Y.Z` si un seul package évolue.
3. **Tag git** (optionnel au stade `0.x`, obligatoire à partir de `1.0.0`) :
   `git tag v0.2.0 && git push --tags`.

## Jalons produit

- **0.0.x** : scaffolding monorepo pur, aucune feature.
- **0.1.0** : monorepo fonctionnel (melos, codegen, migrations Serverpod) sans
  intégration R.
- **0.2.0** : premier flux vertical complet (Flutter → Serverpod → plumber →
  embryogrowth) sur la feature sex-ratio. Beaucoup de features restent en
  squelette (nids, dashboard stats, auth, tâches MCMC).
- **0.3.x** et au-delà : au fur et à mesure que les features prévues
  (nests CRUD, dashboard, MCMC long tasks, auth) arrivent.
- **1.0.0** : quand l'app couvre les cas d'usage réels d'un biologiste en
  terrain (collecte nids, prédictions sync + async, auth, offline).

## Bump bannis

- ❌ Bumper en même temps qu'un commit qui fait autre chose (ajoute une
  feature, corrige un bug…). Le bump est **toujours** un commit atomique.
- ❌ Bumper la majeure "parce que ça fait longtemps". Si ce n'est pas cassant,
  reste sur la mineure.
- ❌ Ajouter un suffixe de cycle de vie dans la version. On reste en `X.Y.Z`.

## Références

- [Nicolas Hachet, « Comment gérer la version d'un logiciel ? »](https://www.nicolashachet.com/competences/architecte-technique/comment-gerer-la-version-dun-logiciel/)
- [Semantic Versioning](https://semver.org/) — base technique proche.
