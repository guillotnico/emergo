# docs/

Mémoire du projet Emergo. Trois types de contenu :

1. **Ce qu'on sait** — le domaine métier (modèle R `embryogrowth`), le vocabulaire, les valeurs de référence.
2. **Ce qu'on a décidé** — architecture, ADR, conventions.
3. **Comment faire** — guides pas-à-pas pour les gestes récurrents (ajouter une feature, un endpoint, une dépendance).

> Règle d'or : si une information est utile à plus d'une personne (ou à Future Toi dans deux mois), elle vit ici, pas dans le code ni dans ta tête.

## Arborescence

```
docs/
├── README.md                          ← ce fichier
│
├── domain/                            ← la vérité métier (R embryogrowth)
│   ├── business-domain.md             ← doc de référence, source de vérité
│   ├── glossary.md                    ← TSD, TRT, TSP, SSM, pivot…
│   └── test-vectors.md                ← valeurs chiffrées pour tests Dart
│
├── architecture/                      ← comment c'est branché
│   ├── overview.md                    ← diagramme Flutter ↔ Serverpod ↔ R
│   ├── r-integration.md               ← protocole Serverpod → service R
│   └── serverpod-contract.md          ← conventions des endpoints Serverpod
│
├── adr/                               ← Architecture Decision Records
│   ├── README.md                      ← index + comment écrire un ADR
│   ├── template.md
│   ├── 0001-monorepo-melos.md
│   ├── 0002-serverpod-gateway-to-r.md
│   ├── 0003-clean-architecture-feature-first.md
│   └── 0004-riverpod-annotation-codegen.md
│
├── conventions/                       ← règles qu'on se donne
│   ├── coding-style.md                ← Dart, lints, null-safety stricte
│   ├── testing.md                     ← pyramide, test vectors R, fakes
│   ├── i18n.md                        ← tutoiement poli, langues cibles
│   ├── commits.md                     ← Conventional Commits
│   └── versioning.md                  ← X.Y.Z-état (méthode Nicolas Hachet)
│
└── guides/                            ← tutoriels pas-à-pas
    ├── onboarding.md                  ← premier jour sur le repo
    ├── add-feature.md                 ← ajouter une feature en clean archi
    ├── add-serverpod-endpoint.md      ← exposer une nouvelle route
    └── add-package.md                 ← ajouter une dépendance pub.dev
```

## Comment lire ce dossier

- **Nouveau sur le projet ?** → [guides/onboarding.md](guides/onboarding.md)
- **Besoin de comprendre le métier ?** → [domain/business-domain.md](domain/business-domain.md)
- **« Pourquoi on a choisi X ? »** → [adr/](adr/)
- **« Comment on fait X ? »** → [guides/](guides/)
- **« Comment on nomme / teste / écrit X ? »** → [conventions/](conventions/)

## Comment entretenir ce dossier

- Une décision structurante (techno, pattern, découpage, protocole) → **nouvel ADR** numéroté.
- Une décision se révèle fausse → nouvel ADR qui **supersède** l'ancien. On n'efface pas, on marque `Superseded by ADR-XXXX`.
- Une convention bouge → éditer le fichier concerné dans `conventions/`.
- Un geste récurrent revient → nouveau guide dans `guides/` plutôt que de l'écrire trois fois en commentaire de PR.
- Le domaine métier évolue (nouvelle fonction R, nouveau jeu de données) → éditer `domain/business-domain.md` et bumper la version du package R mentionnée en tête.
