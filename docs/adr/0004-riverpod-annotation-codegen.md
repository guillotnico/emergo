# ADR-0004 — Riverpod moderne avec `@riverpod` (codegen)

- **Statut :** Accepted
- **Date :** 2026-12-02

## Contexte

Riverpod 2+ propose deux styles d'API :

1. **Manuel** : `final fooProvider = Provider((ref) => ...)`,
   `final barProvider = StateNotifierProvider<..., ...>((ref) => ...)`.
2. **Codegen** : annotations `@riverpod` + `riverpod_generator`, qui
   produisent les providers et leurs types (fonctions provider,
   `Notifier`, `AsyncNotifier`, familles).

## Décision

On utilise exclusivement le **codegen** (`@riverpod` /
`@Riverpod(keepAlive: true)` / `class FooController extends _$FooController`).

## Conséquences

Bénéfices :

- Signature inférée des familles (`provider(id)` au lieu de
  `provider.family(Params(id: ...))`).
- Nom du provider = nom de la fonction/classe suffixé de `Provider` → moins de noms à inventer.
- Auto-dispose par défaut, `keepAlive: true` explicite si besoin.
- Lints `riverpod_lint` + `custom_lint` attrapent les erreurs classiques.

Coûts :

- Un cycle `dart run build_runner` à lancer (`melos gen` ou
  `melos gen:watch`). Oubli = erreur de compilation.
- Dépendance de dev supplémentaire (`riverpod_generator`, `build_runner`).

## Règles

- **Tout provider est annoté.** Pas de `Provider(...)` manuel dans ce
  projet, sauf cas précis (override dans un test).
- **Les repositories** sont exposés via un provider
  `UnimplementedError` dans `features_shared`, et **override** dans le
  `ProviderScope` de chaque app (mobile / dashboard) avec leur impl
  concrète. Permet de décorréler contrat et impl.
- **Les notifiers** étendent `_$ClassName` (généré) et portent la
  logique. Les widgets ne tiennent **aucune** logique métier.
- **`keepAlive: true`** uniquement sur les providers dont le cycle
  dépasse l'écran (auth, router, config). Tout le reste reste
  auto-dispose.

## Alternatives considérées

- **Riverpod manuel** : rejeté. Verbosité, familles à la main,
  providers nommés à la main.
- **`hooks_riverpod`** : rejeté. Les `use*` ajoutent une couche mentale
  (React hooks) qui ne gagne pas grand-chose sur `ConsumerStatefulWidget`
  dans notre contexte.

## Références

- https://riverpod.dev/docs/concepts/about_code_generation
- https://pub.dev/packages/riverpod_generator
