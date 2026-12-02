# Style de code Dart

Les règles mécaniques sont dans `analysis_options.yaml` à la racine.
Ce document explique les choix non triviaux.

## Null-safety stricte

`analyzer.language` active :

- `strict-casts`
- `strict-inference`
- `strict-raw-types`

Un `dynamic` implicite est **une erreur**. Si tu ne sais pas le type,
tu réfléchis, tu ne laisses pas passer.

## Lints principaux

- `prefer_single_quotes` → `'` partout.
- `prefer_const_constructors` et `prefer_const_literals_to_create_immutables` → consterner tout ce qui peut l'être.
- `require_trailing_commas` → trailing comma systématique, même sur un seul argument de widget (le formatter est beaucoup plus prévisible comme ça).
- `unawaited_futures` → tout `Future` est `await`é ou explicitement `unawaited(...)`.
- `use_super_parameters` → `const MyWidget({super.key})`.

## Patterns Dart

- **`sealed class`** pour les types sommes (`Failure`, `Result`, exceptions domain).
- **`abstract final class`** pour les namespaces de constantes (`AppConstants`, `AppColors`, `AppSpacing`).
- **`abstract interface class`** pour les contrats purs (repositories du domain).
- **Pattern matching `switch`** sur les `sealed`, pas de `if (x is Y)` en chaîne.

## Commentaires

- Par défaut : **aucun**.
- Les noms font le boulot. `signInUseCase.call(...)` n'a pas besoin d'un `// appelle le use case sign-in`.
- Un commentaire se justifie quand il explique un **pourquoi non évident** :
  contrainte R, workaround plumber (une requête à la fois), unité non visible dans le nom, etc.
- `// TODO(nom): message` autorisés, à nettoyer avant merge principal.

## Textes UI en français

Tutoiement poli (`tu`), pas de vouvoiement. Pas de tiret cadratin
(`—`) dans les textes affichés. Voir [i18n.md](i18n.md).

## Noms de fichiers et classes

- `snake_case.dart` pour les fichiers.
- `UpperCamelCase` pour les classes.
- `lowerCamelCase` pour méthodes et variables.
- Providers Riverpod générés : nom de la fonction/classe + `Provider`
  (automatique, suffixe par convention de `riverpod_generator`).
- Protocole Serverpod : `UpperCamelCase` dans le `.spy.yaml`, table en `snake_case`.

## Imports

Ordre (appliqué par `dart format` / `import_sorter` si configuré) :

1. `dart:*`
2. `package:flutter/*` et autres packages externes
3. `package:<notre_package>/*` (nos propres packages)
4. imports relatifs `../`

Laisser une ligne vide entre chaque bloc.

## Fichiers de code généré

- `*.g.dart`, `*.freezed.dart` : **jamais édités à la main**.
- Exclus du lint (`analysis_options.yaml`).
- `lib/src/generated/` côté server : idem, produit par `serverpod generate`.
