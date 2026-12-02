# ADR-0003 — Clean architecture feature-first (Flutter)

- **Statut :** Accepted
- **Date :** 2026-12-02

## Contexte

Mobile et dashboard partagent des patterns de code (auth, nids, stats)
mais chacun a ses propres écrans et son propre router. Deux
découpages classiques :

- **Layer-first** : `lib/domain/`, `lib/data/`, `lib/presentation/`
  globaux, les features vivent dedans.
- **Feature-first** : `lib/features/<feature>/{domain,data,presentation}/`,
  chaque feature est auto-contenue.

## Décision

**Feature-first.** Chaque feature possède son dossier
`domain/data/presentation/`. Les features réutilisables entre mobile
et dashboard sont dans `packages/features_shared/lib/src/<feature>/`.

## Conséquences

Bénéfices :

- Une PR qui ajoute la feature « heat map » touche un seul dossier.
- Suppression d'une feature = suppression d'un dossier, pas de chasse
  aux fichiers dispersés.
- Rend explicite la frontière entre features : une feature n'importe
  jamais la couche `data/` d'une autre.
- Le découpage se marie bien avec les go_router nested routes.

Coûts :

- Petit overhead quand une feature n'a qu'un fichier (on crée quand
  même les trois dossiers pour l'homogénéité).
- Les imports relatifs à l'intérieur d'une feature deviennent longs.
  On compense avec un `<feature>.dart` barrel en racine de chaque feature.

## Règles

Dans chaque feature :

```
<feature>/
├── <feature>.dart          ← barrel
├── domain/
│   ├── entities/           ← classes pures, immuables (freezed sealed)
│   ├── repositories/       ← interfaces (abstract interface class)
│   └── usecases/           ← logique métier, orchestration des repos
├── data/
│   ├── datasources/        ← interfaces de bas niveau (API, DB locale)
│   ├── models/             ← DTO (json_serializable), avec toEntity()
│   └── repositories/       ← implémentations concrètes des interfaces domain
└── presentation/
    ├── providers/          ← Riverpod @riverpod
    ├── pages/              ← routes go_router
    └── widgets/            ← widgets spécifiques à la feature
```

Règles de dépendance (sens unique) :

```
presentation → domain ← data
                 ▲
                 │  (domain ne dépend d'aucune couche ni d'aucun framework)
                 │
                 └── core (Result, Failure, exceptions)
```

Le dossier `presentation/` **ne touche jamais** à `data/`. Il passe
par les providers, qui consomment les use cases, qui consomment les
interfaces du `domain/`.

## Alternatives considérées

- **Layer-first** : rejeté. Au-delà de 4 ou 5 features, les 3 couches
  deviennent des grosses poubelles et les features s'interpénètrent.

## Références

- Robert C. Martin, « Clean Architecture ».
- https://docs.flutter.dev/app-architecture/case-study (découpage feature-first dans l'exemple Compass).
