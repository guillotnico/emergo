# Ajouter un endpoint Serverpod

Checklist pour exposer une nouvelle route au mobile et au dashboard.

> Exemple fil rouge : endpoint qui renvoie les stats d'un nid
> (`info.nests()` côté R).

## 1. Décider sync ou async

- Appel R **immédiat** (< 500 ms) → endpoint classique renvoie directement le DTO.
- Appel R **à mesurer ou long** → endpoint renvoie un `RTaskHandle`,
  le client poll. Voir [r-integration.md](../architecture/r-integration.md).

## 2. Déclarer le protocole (DTO)

Dans `packages/server/lib/src/protocol/<entity>.spy.yaml` :

```yaml
class: NestStats
fields:
  nestId: int
  incubationLengthMinutes: int
  tspBeginMinutes: int
  tspEndMinutes: int
  maleFrequency: double
  maleFrequencyLow: double
  maleFrequencyHigh: double
```

Règles :

- Noms de champs **portent l'unité** (voir
  [serverpod-contract.md](../architecture/serverpod-contract.md)).
- `maleFrequency`, pas `sexRatio` nu.
- `DateTime` en UTC.
- Pas de `Map` ou `List<dynamic>` : tout est typé.

## 3. Écrire l'endpoint

Dans `packages/server/lib/src/endpoints/<domain>_endpoint.dart` :

```dart
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/r_service/r_service.dart';

class NestsEndpoint extends Endpoint {
  Future<NestStats> computeStats(
    Session session,
    int nestId, {
    required int tsdModelId,
  }) async {
    final rService = session.serverpod.get<RService>();
    final rResult = await rService.infoNests(
      nestId: nestId,
      tsdModelId: tsdModelId,
    );
    return NestStats(
      nestId: nestId,
      incubationLengthMinutes: rResult.incubationLengthMinutes,
      tspBeginMinutes: rResult.tspBeginMinutes,
      tspEndMinutes: rResult.tspEndMinutes,
      maleFrequency: rResult.maleFrequency,
      maleFrequencyLow: rResult.maleFrequencyLow,
      maleFrequencyHigh: rResult.maleFrequencyHigh,
    );
  }
}
```

## 4. Générer

```bash
cd packages/server
serverpod generate
```

Cela met à jour :

- `packages/server/lib/src/generated/endpoints.dart` (dispatch côté serveur).
- `packages/server/lib/src/generated/protocol.dart` (serializer).
- `packages/client/lib/**` (classe `Client` typée pour Flutter).

## 5. Migration DB si besoin

Si tu as ajouté des `table:` ou des champs persistés :

```bash
serverpod create-migration
dart run bin/main.dart --apply-migrations
```

Ne jamais éditer une migration déjà appliquée en prod : en créer une nouvelle.

## 6. Côté Flutter — consommer

Dans le `data/datasources/` de la feature :

```dart
class NestsRemoteDataSource {
  NestsRemoteDataSource(this._client);
  final Client _client;

  Future<NestStats> computeStats({
    required int nestId,
    required int tsdModelId,
  }) {
    return _client.nests.computeStats(nestId, tsdModelId: tsdModelId);
  }
}
```

Le `Client` typé vient de `packages/client`.

## 7. Autorisation

- Par défaut tous les endpoints exigent une session loguée.
- Les endpoints admin (dashboard) sont annotés
  `@AccessRule(scopes: {Scopes.admin})`.
- `GET /health` reste public.

## 8. Tests

- Test d'intégration dans `packages/server/test/integration/` qui
  monte un Serverpod de test, un Postgres Docker et un `RService` fake.
- Vérifie :
  1. L'endpoint accepte des entrées valides.
  2. Il rejette les entrées invalides avec le bon code d'erreur.
  3. Il n'expose pas de données d'un autre utilisateur (test d'autorisation).

## 9. Commit

```
feat(server): expose NestsEndpoint.computeStats via appel R synchrone
```

Si tu changes un contrat déjà exposé :

```
feat(server): ajoute maleFrequencyLow/High à NestStats

BREAKING CHANGE: NestStats.maleFrequency est inchangé mais les quantiles
passent dans deux nouveaux champs. Les clients < 1.4.0 ignorent ces champs.
```
