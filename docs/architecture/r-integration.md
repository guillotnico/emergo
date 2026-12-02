# Intégration R — protocole Serverpod ↔ service R

Le service R est un service HTTP (plumber) interne qui expose les
fonctions `embryogrowth`. Serverpod est son **seul client**.

## Classes d'appels

Trois profils, à distinguer dans le code :

| Classe        | Exemple R                              | Latence attendue   | Mode Serverpod |
|---------------|----------------------------------------|---------------------|----------------|
| **Immédiat**  | `predict()` sur `tsd`, `P_TRT()`, `uncertainty.datalogger()`, `calibrate.datalogger()`, `movement()` | < 500 ms            | Appel synchrone dans l'endpoint. |
| **À mesurer** | `tsd()`, `info.nests()`, `STRN()`, `MovingIncubation()`, `HatchingSuccess.fit()` | quelques secondes à quelques minutes | `FutureCall` Serverpod. L'endpoint renvoie `taskId`, le client poll `/tasks/:id`. |
| **Long**      | `searchR()`, `*_MHmcmc()` | minutes à jours      | `FutureCall` obligatoire. Checkpointing côté R via `intermediate`, `filename`, `previous`. |

**Règle rouge :** `plumber` traite une requête à la fois. Un appel
synchrone bloquant côté R bloque tout le service. Les appels « à mesurer »
et « longs » passent **toujours** par la file de tâches.

## Surface HTTP côté service R

Squelette proposé dans [business-domain.md §14](../domain/business-domain.md#14-service-r-contrat-propos%C3%A9).
À implémenter en plumber :

| Route                                 | Classe      | Réponse |
|---------------------------------------|-------------|---------|
| `GET  /health`                        | immédiat    | `{ "status": "ok", "embryogrowth": "2026.8.24" }` |
| `GET  /sexratio?temperature=29.5`     | immédiat    | `{ "temperature": 29.5, "maleFrequency": 0.85, "low": 0.83, "high": 0.86 }` |
| `GET  /pivot`                         | immédiat    | `{ "pivot": 29.84, "trt": 1.16, "trtLow": 29.26, "trtHigh": 30.42 }` |
| `POST /nests/stats`                   | à mesurer   | `{ "taskId": "..." }` puis polling |
| `POST /tasks/mcmc?n_iter=10000`       | long        | `{ "taskId": "..." }` |
| `GET  /tasks/:id`                     | n/a         | `{ "status": "running|done|failed|unknown", "result": ... }` |

Code d'erreur :

- `400` : entrée invalide → corps `{ "error": "<message>" }`.
- `404` : `taskId` inconnu.
- `500` : erreur inattendue → on log côté R et côté Serverpod, on
  propage un message **générique** au client.

## Côté Serverpod

### Mapping endpoint R

Chaque route R a un wrapper Serverpod dans `packages/server/lib/src/`
à placer dans `endpoints/` (pour les endpoints) et `services/` (pour
le client R lui-même). Nommage :

```
packages/server/lib/src/
├── endpoints/
│   ├── sex_ratio_endpoint.dart         ← expose /sexratio aux clients Flutter
│   ├── nests_endpoint.dart             ← expose /nests/* aux clients Flutter
│   └── hatching_success_endpoint.dart
├── services/
│   └── r_service/
│       ├── r_service.dart              ← client HTTP du service R
│       ├── r_service_exception.dart
│       └── r_task_poller.dart          ← logique de polling côté serveur
└── future_calls/
    └── r_task_follow_up.dart           ← FutureCall qui relance le poll si besoin
```

### Cache

Les prédictions `predict()` sur un modèle `tsd` ajusté sont
**déterministes à paramètres donnés**. Serverpod peut les cacher :

- **Clé** : `(modelId, temperature)` arrondi à 0,01 °C.
- **TTL** : 24 h en base ; invalidation sur re-ajustement du modèle.
- **Stockage** : table Postgres `r_prediction_cache` (simple), pas Redis au
  démarrage.

Les résultats MCMC sont **non-déterministes** (tirages aléatoires,
[business-domain.md §12](../domain/business-domain.md#12-pi%C3%A8ges-connus)).
On cache le résultat d'une tâche, pas la prédiction elle-même. Si on
veut la reproductibilité : fixer `set.seed()` côté R et logguer la graine.

### Gestion des tâches longues

Modèle de table `r_task` (à affiner dans le protocole Serverpod) :

```yaml
# packages/server/lib/src/protocol/r_task.spy.yaml
class: RTask
table: r_task
fields:
  rRoute: String
  status: String             # queued | running | done | failed
  payloadJson: String
  resultJson: String?
  errorMessage: String?
  createdAt: DateTime
  updatedAt: DateTime
  userId: int?
indexes:
  r_task_status_idx:
    fields: status
```

Flux :

1. Flutter appelle `nestsEndpoint.computeStats(payload)`.
2. Serverpod insère `RTask(status: queued)`, POST sur `/nests/stats`
   côté R, reçoit un `taskId_R`, planifie un `FutureCall`
   `RTaskFollowUp(taskId_serverpod, taskId_R)` dans 5 s.
3. Le `FutureCall` interroge `/tasks/:id_R`, met à jour la `RTask`
   Serverpod, se replanifie si `running`.
4. Flutter poll `r_tasks:watchStatus(taskId_serverpod)` (stream Riverpod)
   ou poll classique.

## Côté Flutter

- Pas d'appel direct au service R. **Jamais.**
- Les endpoints Serverpod exposent des DTO typés (classes générées par
  `serverpod generate` dans `packages/client`).
- Côté Riverpod, une tâche longue est un `AsyncNotifier` qui bascule
  entre `AsyncLoading`, `AsyncData(result)` et `AsyncError`.

## À faire ensuite (non bloquant)

- [ ] Choisir le runtime du service R (plumber + Docker, ou alternative).
- [ ] Définir le mécanisme d'authent Serverpod → R (header secret partagé, mTLS).
- [ ] Spécifier le format JSON exact des DTO `TsdModel`, `NestStats`, `HatchingSuccessModel` dans un fichier dédié de `architecture/`.
