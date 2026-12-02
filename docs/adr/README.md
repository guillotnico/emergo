# Architecture Decision Records

Chaque décision structurante du projet est capturée dans un ADR
numéroté. Format inspiré de [Michael Nygard](https://cognitect.com/blog/2011/11/15/documenting-architecture-decisions).

## Index

| N°   | Titre                                              | Statut   |
|------|----------------------------------------------------|----------|
| 0001 | [Monorepo Melos](0001-monorepo-melos.md)           | Accepted |
| 0002 | [Serverpod en passerelle devant R](0002-serverpod-gateway-to-r.md) | Accepted |
| 0003 | [Clean architecture feature-first](0003-clean-architecture-feature-first.md) | Accepted |
| 0004 | [Riverpod moderne (@riverpod)](0004-riverpod-annotation-codegen.md) | Accepted |

## Quand écrire un ADR

Tu écris un ADR si la décision :

- influence **plus d'un package** ou **plus d'une équipe** (R, Serverpod, Flutter),
- ferme une porte techno (choix d'un framework, d'un pattern),
- aura du mal à être devinée par la lecture seule du code (ex. « pourquoi tout passe par Serverpod et pas R direct »),
- impose une contrainte durable (sécurité, perf, licence).

Un bug fix, un renommage ou un refactor local n'a pas besoin d'ADR.

## Workflow

1. Copier [template.md](template.md) en `NNNN-titre-court.md` (N+1 du dernier ADR).
2. Ouvrir une PR avec le statut `Proposed`.
3. Après discussion, merger avec statut `Accepted` ou `Rejected`.
4. Si plus tard la décision est remplacée : **ne pas éditer** l'ancien ADR.
   Créer un nouvel ADR qui marque `Supersedes: NNNN`, et ajouter en tête
   de l'ancien `Superseded by: MMMM`.

## Règles de style

- 1 ADR = 1 décision. Si tu hésites entre deux sujets, fais deux ADR.
- Statut parmi : `Proposed`, `Accepted`, `Rejected`, `Deprecated`, `Superseded`.
- Court. Un ADR qui dépasse deux pages écrites doit être relu.
