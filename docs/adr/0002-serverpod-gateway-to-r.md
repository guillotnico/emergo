# ADR-0002 — Serverpod en passerelle devant le service R

- **Statut :** Accepted
- **Date :** 2026-12-02

## Contexte

Le cœur scientifique du projet est écrit en R (`embryogrowth`). Les
clients sont des apps Flutter (mobile + dashboard). Trois topologies
possibles :

1. Flutter appelle directement un service R (plumber) exposé à Internet.
2. Flutter appelle une API dédiée (Serverpod) qui, elle, appelle R en interne.
3. Porter tout `embryogrowth` en Dart.

## Décision

**Topologie 2.** Serverpod est la seule porte d'entrée publique.
Il porte authent, persistance, orchestration des tâches longues,
cache des prédictions et transport typé vers Flutter. Le service R
reste privé et scientifique.

## Conséquences

Bénéfices :

- Le service R n'a pas à gérer authent, rate-limiting, tokens, CORS,
  logs utilisateurs : tout est dans Serverpod.
- Le `plumber` traite une requête à la fois ([business-domain §12](../domain/business-domain.md#12-pi%C3%A8ges-connus)).
  La file de tâches Serverpod (`FutureCall`) absorbe la rafale et
  permet de paralléliser côté R si on monte plusieurs workers.
- Les clients Flutter travaillent avec des DTO typés générés
  (`packages/client`), pas des JSON ad-hoc issus de plumber.
- On peut évoluer : remplacer plumber par autre chose côté R, sans
  casser les apps.

Coûts :

- Un saut réseau de plus. Latence +X ms sur les appels synchrones. On
  cache ce qu'on peut.
- Il faut maintenir **deux** contrats de surface : Flutter ↔ Serverpod
  (voir [serverpod-contract.md](../architecture/serverpod-contract.md))
  et Serverpod ↔ R (voir [r-integration.md](../architecture/r-integration.md)).

## Alternatives considérées

- **Flutter → R direct.** Rejeté. Expose R au public, mélange authent
  et science, forcerait à ré-écrire l'authent dans plumber.
- **Port Dart intégral.** Rejeté. 56 fonctions, ajustements MCMC,
  modèles non triviaux. Le coût de portage est disproportionné et le
  risque de dérive scientifique important. On porte uniquement les
  formules **triviales et documentées** (`logistic`, `logit`), couvertes
  par les [test-vectors](../domain/test-vectors.md).

## Références

- [business-domain.md §14](../domain/business-domain.md#14-service-r-contrat-propos%C3%A9)
- https://serverpod.dev
- https://www.rplumber.io/
