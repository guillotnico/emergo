# Commits

On suit [Conventional Commits](https://www.conventionalcommits.org/)
avec un scope qui correspond à un package.

## Format

```
<type>(<scope>): <sujet>

<corps optionnel, explique le POURQUOI>

<footer optionnel : BREAKING CHANGE, refs, Co-Authored-By>
```

## Types

| Type       | Utilisation                                                        |
|------------|---------------------------------------------------------------------|
| `feat`     | Nouvelle feature visible utilisateur.                               |
| `fix`      | Correction de bug.                                                  |
| `refactor` | Refonte interne sans changement de comportement observable.         |
| `perf`     | Amélioration de performance mesurée.                                |
| `test`     | Ajout ou refonte de tests sans toucher au code de prod.             |
| `docs`     | Documentation (README, docs/, commentaires significatifs).          |
| `build`    | Build system, deps, melos.yaml.                                     |
| `ci`       | Pipeline CI.                                                        |
| `chore`    | Maintenance sans impact (bump patch, cleanup IDE).                  |
| `revert`   | Annulation d'un commit précédent.                                   |

## Scopes

Un scope par package, plus trois transverses :

- Packages : `mobile`, `dashboard`, `server`, `client`, `core`, `ui_kit`, `features_shared`.
- Transverses : `monorepo` (melos, workspace racine), `docs`, `r` (côté service R / contrat).

Exemples :

```
feat(server): expose /nests/:id/stats via RTask
fix(mobile): corrige le mapping sexRatio inversé en détail de nid
docs(r): ajoute test-vectors pour la formule logit
refactor(features_shared): sépare AuthRepository en interface + impl
build(monorepo): bump riverpod_generator 4.0.10 → 4.1.0
```

## Longueur et contenu

- Sujet : **70 caractères max**, impératif présent (« ajoute », pas « ajouté »).
- Corps (optionnel) : explique **pourquoi**, pas **quoi** (le diff dit le quoi).
- `BREAKING CHANGE:` en pied de message si le commit casse un contrat
  public (endpoint Serverpod, format DTO, structure ARB).

## Co-authorship

Quand un outil (IA, assistant) a contribué substantiellement :

```
Co-Authored-By: Claude Opus 4.7 (1M context) <noreply@anthropic.com>
```

## Interdits

- `fix: various fixes`
- `wip`
- `update`
- `.`

Si tu hésites : `chore(<scope>): <sujet précis>` est toujours meilleur
qu'un commit sans scope.
