# Architecture — vue d'ensemble

Emergo est une passerelle entre des utilisateurs (biologistes, grand
public) et un modèle scientifique écrit en R (`embryogrowth` 2026.8.24).

## Flux principal

```
┌──────────────┐         ┌──────────────┐         ┌──────────────┐
│   Flutter    │  HTTPS  │  Serverpod   │  HTTPS  │  Service R   │
│  mobile +    │◄───────►│   gateway    │◄───────►│  (plumber)   │
│  dashboard   │ typés   │   + DB + Q   │  REST   │ embryogrowth │
└──────────────┘         └──────────────┘         └──────────────┘
      │                         │                         │
      │                         ▼                         ▼
      │                  ┌──────────────┐          ┌──────────────┐
      │                  │  Postgres    │          │  .rds files  │
      └────────────────► │  (nids,      │          │  (modèles    │
         auth,           │   users,     │          │   ajustés)   │
         push,           │   mesures,   │          └──────────────┘
         offline cache   │   tâches)    │
                         └──────────────┘
```

## Qui fait quoi

| Composant     | Responsabilité principale                              | Ce qu'il **ne** fait **pas**                               |
|---------------|---------------------------------------------------------|-------------------------------------------------------------|
| Mobile        | Collecte terrain (séries de température, fiches nid), vue des prédictions, mode offline. | Science. Pas de maths non triviales. |
| Dashboard web | Vue admin, pilotage des ajustements, statistiques globales, gestion utilisateurs. | Collecte terrain. |
| Serverpod     | Authent, autorisation, persistance (nids, mesures, users), **orchestration** des appels R (sync + async via `FutureCall`), cache des résultats, transport typé vers Flutter. | Calcul scientifique. Toute maths spécifique au domaine R. |
| Service R     | Toutes les fonctions `embryogrowth` (`tsd()`, `info.nests()`, `searchR()`, `MovingIncubation()`, `HatchingSuccess.fit()`, MCMC). Charge les `.rds` déjà ajustés en mémoire. | Exposition directe au public, authent, persistance métier. |

## Règles d'architecture

1. **Serverpod est la seule porte d'entrée publique.** Le service R n'est
   joignable que depuis Serverpod, sur un réseau privé.
2. **R est la source de vérité scientifique.** On ne porte en Dart que
   des formules triviales et documentées
   ([test-vectors.md](../domain/test-vectors.md)), pour afficher vite une
   prédiction. Sinon on demande à R.
3. **Les calculs longs ne bloquent jamais une requête HTTP.** Ils
   deviennent des tâches Serverpod (`FutureCall`) avec un identifiant
   que le client interroge. Voir [r-integration.md](r-integration.md).
4. **Toute valeur transportée porte son unité et son incertitude.**
   Un sex-ratio est une **fréquence de mâles** (`maleFrequency`), jamais
   un pourcentage flou. Une température est toujours en °C (sauf
   `T12H`, `T12L` en kelvins, à la frontière R uniquement).
5. **Les ID de nid sont uniques.** Validation côté Serverpod avant
   envoi à R : `FormatNests()` plante si un nid apparaît deux fois.

## Décisions structurantes

Voir les ADR :

- [ADR-0001](../adr/0001-monorepo-melos.md) — monorepo Melos
- [ADR-0002](../adr/0002-serverpod-gateway-to-r.md) — Serverpod en passerelle devant R
- [ADR-0003](../adr/0003-clean-architecture-feature-first.md) — Clean archi feature-first côté Flutter
- [ADR-0004](../adr/0004-riverpod-annotation-codegen.md) — Riverpod moderne (`@riverpod`)
