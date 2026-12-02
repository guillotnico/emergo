# Contrat Serverpod ↔ Flutter

Règles qui s'appliquent à tout endpoint Serverpod exposé au mobile ou
au dashboard. Objectif : des contrats stables, lisibles et sûrs.

## Nommage

- **Endpoint** → `<Domaine>Endpoint` (ex. `NestsEndpoint`, `SexRatioEndpoint`).
- **Méthode** → verbe + objet (`listNests`, `getNest`, `computeStats`, `predictSexRatio`).
- **Protocol class (YAML)** → nom métier singulier (`Nest`, `TsdModel`, `NestStats`).
- **Routes REST exposées par le service R** → kebab-case en anglais (`/sex-ratio`, `/hatching-success`).

## Signature

- Un endpoint renvoie toujours **du typé** (pas de `Map<String, dynamic>`).
- Les erreurs métier passent par des exceptions Serverpod spécifiques
  (`throw NestNotFoundException(id)`), pas par un champ `error` dans le payload.
- Un calcul potentiellement long renvoie un `RTaskHandle` (id + status),
  **jamais** le résultat bloquant.

Exemple :

```dart
class NestsEndpoint extends Endpoint {
  Future<List<Nest>> listNests(Session session) { ... }

  Future<Nest> getNest(Session session, int id) { ... }

  Future<RTaskHandle> computeStats(
    Session session,
    int nestId, {
    required int tsdModelId,
  }) { ... }
}
```

## Unités, toujours explicites dans le nom

| Grandeur       | Nom de champ                | Unité           |
|----------------|-----------------------------|-----------------|
| Température    | `temperatureCelsius`        | °C              |
| Durée          | `incubationDurationMinutes` | minutes         |
| Date           | `layingDate`                | `DateTime` UTC  |
| Sex-ratio      | `maleFrequency`             | 0..1 (fréquence mâles) |
| Intervalles    | `*Low`, `*High`             | même unité que le centre |
| Latitude / long. | `latitudeDeg`, `longitudeDeg` | degrés WGS84 |

Un champ nu `temperature` ou `duration` est interdit : il passe en
revue de PR.

## Versioning

- Toute modif **breaking** d'un endpoint (suppression de champ, changement
  d'unité, changement de sens) → nouvel endpoint `v2` ou champ ajouté
  en non-cassant, puis migration planifiée.
- La version de `embryogrowth` utilisée est lisible via
  `GET /health` côté R et exposée par `MetaEndpoint.getVersions()`
  côté Serverpod, pour que le mobile puisse logger la version qui a
  produit un résultat.

## Autorisation

- Par défaut : `requireLogin: true`.
- Les endpoints admin (dashboard) sont marqués `requiredScopes: {admin}`.
- `GET /health` reste public.

## Erreurs normalisées

Serverpod convertit automatiquement une exception en `ServerpodError`
côté client. On déclare nos exceptions métier dans
`packages/server/lib/src/errors/`, et le client Flutter les mappe vers
des `Failure` du package `core/` dans la couche `data/` de chaque feature.
