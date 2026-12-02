# server

API Emergo propulsée par [Serverpod](https://serverpod.dev).

## Pré-requis

- Dart SDK >= 3.5
- Docker + docker compose
- Serverpod CLI :
  ```bash
  dart pub global activate serverpod_cli
  ```

## Première génération (obligatoire avant le premier build)

Les fichiers `lib/src/generated/*` sont absents à la racine du repo
(seul un `.gitkeep` est présent). Ils sont produits par la CLI
Serverpod à partir de `lib/src/protocol/*.yaml` et
`lib/src/endpoints/*.dart`.

```bash
cd packages/server
serverpod generate
```

Cette commande peuple aussi `packages/client/lib/src/` pour que le
mobile et le dashboard puissent typer les appels.

## Base de données locale

```bash
cd packages/server
docker compose up -d
# puis, après avoir généré :
serverpod create-migration
dart run bin/main.dart --apply-migrations
```

## Démarrer

```bash
cd packages/server
dart run bin/main.dart
```

Le serveur expose :

- `http://localhost:8080` — API
- `http://localhost:8081` — Insights (admin)
- `http://localhost:8082` — Web statique

## Structure

```
server/
├── bin/main.dart              # entry point
├── config/                    # configs par environnement + mots de passe
├── lib/
│   ├── server.dart            # bootstrap Serverpod
│   └── src/
│       ├── endpoints/         # endpoints (ex: greeting_endpoint.dart)
│       ├── protocol/          # définitions YAML des entités (ex: nest.spy.yaml)
│       └── generated/         # produit par `serverpod generate`
├── migrations/                # créé par `serverpod create-migration`
├── Dockerfile
└── docker-compose.yaml
```
