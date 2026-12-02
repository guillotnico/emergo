# Tests

## Pyramide

```
          /\
         /UI\         golden + widget tests sur les pages critiques
        /----\
       / intg \       data layer + endpoints Serverpod en local
      /--------\
     /   unit   \     domain pur (entités, use cases, formules)
    /------------\
```

## Où écrire quoi

| Type              | Emplacement                                            | Ce qu'on teste                          |
|-------------------|--------------------------------------------------------|------------------------------------------|
| Unit (domain)     | `packages/<pkg>/test/.../<feature>/domain/`            | Entités, use cases, formules Dart.       |
| Unit (data)       | `packages/<pkg>/test/.../<feature>/data/`              | Mapping `Model.fromJson` / `toEntity`.   |
| Widget            | `packages/<pkg>/test/.../presentation/`                | Comportement d'un écran isolé.           |
| Golden            | `packages/<pkg>/test/goldens/`                         | Rendu des pages critiques (home, login). |
| Intégration       | `packages/server/test/integration/`                    | Endpoints Serverpod + DB (Dockerisée).   |
| Formules R → Dart | `packages/core/test/formulas/`                         | Prédictions logistic/logit vs test vectors. |

## Portage R → Dart

Toute formule R réécrite en Dart est **obligatoirement** couverte par
des tests contre les valeurs de référence de
[test-vectors.md](../domain/test-vectors.md).

Tolérance par défaut : `1e-9` en valeur absolue.

Un test doit casser si :

- Une formule est inversée en silence (ex. sex-ratio exprimé en
  fréquence de **femelles** au lieu de mâles).
- Une unité change (°C vs K vs ratio vs %).
- La fonction perd ses bornes (`SR > 1` ou `SR < 0`).

## Fakes plutôt que mocks

- Pour les repositories du domain : écrire un **fake** manuel dans
  `test/.../fakes/fake_<name>_repository.dart` plutôt que mocker avec
  `mocktail`. Les fakes sont stables et lisibles.
- Mocks acceptables : interactions avec SDK tiers (Serverpod client,
  SharedPreferences, platform channels). Utiliser `mocktail`.

## Tests Serverpod

- Base de données de test via `docker compose` dans
  `packages/server/docker-compose.yaml` (fichier existant pour le dev :
  on crée un `docker-compose.test.yaml` quand la CI le nécessitera).
- Chaque test d'intégration **nettoie** ses données (transaction
  rollback, ou DELETE par scope).
- Pas de test d'intégration qui appelle le vrai service R : on stubbe
  `RService` avec un fake qui renvoie les mêmes DTO.

## Golden tests

- Un golden par état visuel critique (home vide, home avec 10 nids, nid en détail, erreur).
- Taille d'écran de référence : mobile iPhone 14 (390x844), desktop 1440x900 pour le dashboard.
- Golden mis à jour avec `flutter test --update-goldens` **après** revue manuelle, pas en bulk.

## Lancer

```bash
melos test                      # tous les packages
cd packages/mobile && flutter test
cd packages/server && dart test
```
