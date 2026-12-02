# r_service

Service R qui expose `embryogrowth` via [plumber](https://www.rplumber.io/),
accessible en HTTP uniquement depuis Serverpod (réseau privé en prod,
`localhost:8100` en dev).

## Pré-requis

- Docker Desktop (seule chose à avoir installée côté machine ; R, les
  dépendances système et `embryogrowth` sont installés *dans* l'image).

## Build + run (une seule fois, depuis `packages/r_service/`)

```bash
cd packages/r_service
docker build -t emergo-r-service .
docker run -d --name emergo-r-service -p 8100:8000 emergo-r-service
```

Le premier build prend 10 à 15 minutes (compilation des deps R).

## Via docker compose (plus pratique une fois en place)

Depuis `packages/server/` :

```bash
docker compose up -d r_service
```

## Tester les routes

```bash
# santé
curl 'http://localhost:8100/health'

# fréquence de mâles à 29.5°C (Eretmochelys imbricata, Northwest Atlantic)
curl 'http://localhost:8100/sex-ratio?temperature=29.5'

# autre espèce / RMU
curl 'http://localhost:8100/sex-ratio?temperature=30.5&species=Caretta%20caretta&rmu=Mediterranean'

# température pivot et TRT
curl 'http://localhost:8100/pivot?species=Eretmochelys%20imbricata&rmu=Northwest%20Atlantic'
```

## Routes

| Route         | Méthode | Description                                               |
|---------------|---------|-----------------------------------------------------------|
| `/health`     | GET     | Version `embryogrowth` et R                              |
| `/sex-ratio`  | GET     | Fréquence de mâles pour une température constante         |
| `/pivot`      | GET     | Pivot et TRT d'une population                             |

Les modèles `tsd` sont ajustés **à la première requête** sur une paire
`(species, rmu)` puis mis en cache en mémoire. Le premier appel pour
une nouvelle population peut prendre 5-10 secondes.

## Pourquoi `plumber` et pas autre chose

- Seule techno Dart/Flutter = Serverpod côté API publique.
- `plumber` est l'écosystème R natif pour exposer des fonctions en HTTP.
- **Limite connue :** `plumber` est **monothread** — il traite une
  requête à la fois. Les appels long-running (fit `searchR`, MCMC)
  doivent passer par une file de tâches côté Serverpod. Voir
  [docs/architecture/r-integration.md](../../docs/architecture/r-integration.md).
