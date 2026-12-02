# Ajouter une feature (Flutter)

Checklist pour ajouter une nouvelle feature, dans l'ordre.

> Exemple fil rouge : feature `hatching-success` sur le mobile, qui
> affiche la probabilité de succès d'éclosion à une température donnée.

## 1. Décider où elle vit

- **Mobile uniquement** → `packages/mobile/lib/src/features/<name>/`.
- **Dashboard uniquement** → `packages/dashboard/lib/src/features/<name>/`.
- **Mobile + dashboard** → `packages/features_shared/lib/src/<name>/`,
  avec un barrel `<name>.dart`.

Règle : par défaut, la feature naît dans l'app qui la demande en
premier. Elle migre dans `features_shared` **quand** la seconde app
en a besoin, pas avant. Pas de spéculation.

## 2. Créer la structure

```
<feature>/
├── <feature>.dart                    # barrel qui exporte ce qui est public
├── domain/
│   ├── entities/<entity>.dart
│   ├── repositories/<feature>_repository.dart     # abstract interface class
│   └── usecases/<verb>_<entity>_usecase.dart
├── data/
│   ├── datasources/<feature>_remote_datasource.dart
│   ├── models/<entity>_model.dart                 # @JsonSerializable
│   └── repositories/<feature>_repository_impl.dart
└── presentation/
    ├── providers/<feature>_providers.dart          # @riverpod
    ├── pages/<page>_page.dart
    └── widgets/
```

## 3. Domain d'abord

- Définir les entités (freezed `sealed class` pour les types sommes).
- Écrire l'interface de repository (`abstract interface class`), en
  signant les méthodes avec `Future<Result<T>>` (pas `Future<T>`).
- Écrire les use cases, un par verbe métier.
- Test unitaire du domain **sans aucun mock** : les entités sont pures.

## 4. Data ensuite

- Modèle DTO avec `@JsonSerializable` et une méthode `toEntity()`.
- DataSource = interface + impl basée sur `Client` Serverpod
  (`packages/client`). L'impl concrète appelle `apiClient.<endpoint>.<method>()`.
- `RepositoryImpl` convertit les exceptions en `Failure` typées et
  renvoie `Result.success(entity)` ou `Result.failure(failure)`.

## 5. Presentation

- Provider Riverpod `@Riverpod(keepAlive: true)` pour le repository,
  `throw UnimplementedError()` par défaut (il sera overridé dans le
  `ProviderScope` de l'app qui consomme).
- Providers `@riverpod` pour les use cases.
- Notifier `@riverpod` pour les actions utilisateur (submit, refresh).
- Pages `ConsumerWidget` ou `ConsumerStatefulWidget`.

## 6. Router

Ajouter la route dans :

- `packages/mobile/lib/src/router/routes.dart` + `app_router.dart`
- ou `packages/dashboard/lib/src/router/routes.dart` + `app_router.dart`

Convention URL mobile : `/<feature-plural>` et `/<feature-plural>/:id`
pour le détail.

## 7. Wire-up côté app

Dans `packages/mobile/lib/main.dart` (ou dashboard) :

```dart
void main() {
  runApp(ProviderScope(
    overrides: [
      hatchingSuccessRepositoryProvider.overrideWithValue(
        HatchingSuccessRepositoryImpl(
          HatchingSuccessRemoteDataSourceImpl(apiClient),
        ),
      ),
    ],
    child: const EmergoApp(),
  ));
}
```

## 8. i18n

Ajouter les clés ARB dans `fr.arb`, `en.arb`, `es.arb`, `ty.arb`.
Rappel : français en **tutoiement poli**, pas de tiret cadratin.
Voir [i18n.md](../conventions/i18n.md).

## 9. Tests

| Couche        | Test minimum à écrire                                              |
|---------------|---------------------------------------------------------------------|
| domain        | Use cases : cas nominal + cas d'échec via fake repo.                |
| data          | `Model.fromJson` ↔ `toJson`, mapping `toEntity`.                    |
| presentation  | Un widget test par page critique, un golden par état visuel clé.    |

## 10. Codegen

```bash
melos gen
```

Vérifie que les `*.g.dart` et `*.freezed.dart` sont bien générés.
Ils sont **commit** (le repo ne dépend pas d'un pre-build côté CI pour
que tout le monde puisse ouvrir le projet dans un IDE sans friction).

## 11. Commit

```
feat(mobile): ajoute la feature hatching-success
```

ou, si la feature démarre dans `features_shared` :

```
feat(features_shared): ajoute la feature hatching-success (domain + data + UI)
```
