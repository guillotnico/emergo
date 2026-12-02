# Domaine métier : le modèle R embryogrowth

Document de contexte pour le monorepo. Il décrit ce que calcule la partie R, avec quelles données, et les règles que le code Dart, Serverpod et Flutter doit respecter autour d'elle.

- **Package R :** embryogrowth 2026.8.24, de Marc Girondot, licence GPL-2
- **Prérequis R :** R ≥ 4.1, HelpersMG ≥ 6.6, deSolve, optimx, numDeriv, ggplot2
- **Contenu du package :** 56 fonctions et 22 jeux de données
- **Statut de ce document :** synthèse non officielle, rédigée à partir des pages d'aide et du code source du package. Les exemples R cités n'ont pas été exécutés. La référence reste le manuel officiel.

## 1. Le problème métier

Chez les tortues, et chez beaucoup d'autres reptiles, la température du nid pendant l'incubation détermine trois choses :

1. **La vitesse de développement de l'embryon**, donc la durée d'incubation.
2. **Le sexe des nouveau-nés.** Chez les tortues marines, les températures basses donnent des mâles et les températures hautes des femelles.
3. **Le succès d'éclosion**, qui chute quand il fait trop froid ou trop chaud.

Le package embryogrowth modélise ces trois relations. Le projet les rend accessibles hors de R : une API interroge le service R, et les applications mobile et web affichent les résultats.

## 2. Vocabulaire

| Terme | Définition |
|---|---|
| TSD | Détermination du sexe par la température d'incubation (temperature-dependent sex determination). |
| Température pivot (P) | Température d'incubation constante qui produit autant de mâles que de femelles. |
| TRT | Plage de températures de transition : températures constantes auxquelles les deux sexes sont produits. Ses bornes dépendent du seuil `l`. |
| Seuil `l` | Sex-ratio limite qui définit la TRT. Avec `l = 0,05`, la TRT va de 5 % à 95 % de mâles. |
| TSP | Période thermosensible : partie du développement pendant laquelle la température influence le sexe. À température constante, c'est le deuxième tiers de l'incubation. |
| CTE | Température constante équivalente : température constante qui aurait le même effet qu'un régime fluctuant. |
| Norme de réaction thermique | Relation entre la température et un trait. Deux normes ici : croissance de l'embryon, et sexualisation. |
| SSM | Modèle de Schoolfield, Sharpe et Magnuson (1981), utilisé pour la vitesse de croissance. |
| Métrique | Mesure de taille de l'embryon ou du nouveau-né, en général la SCL. |
| SCL | Longueur droite de la carapace (straight carapace length). |
| Stade embryonnaire | Étape numérotée du développement. Les bornes de la TSP s'expriment en stades. |
| Échauffement métabolique | Chaleur produite par les embryons, qui élève la température du nid en fin d'incubation. |
| RMU | Unité régionale de gestion des tortues marines (regional management unit), versions 2010 et 2023. |
| Maximum de vraisemblance | Méthode d'ajustement utilisée par toutes les fonctions `fit`. |
| MCMC | Méthode bayésienne (Metropolis-Hastings) qui donne des intervalles de crédibilité. |

## 3. Conventions et unités

Ces conventions s'appliquent à tous les échanges avec le service R.

- **Températures en °C.** Exception : les paramètres `T12H` et `T12L` du modèle SSM sont en kelvins.
- **Temps en minutes depuis la ponte** dans les séries de nids, sauf indication contraire. `movement()` attend des secondes.
- **Sex-ratio = fréquence de mâles**, entre 0 et 1 (`males.freq = TRUE` par défaut). Ne jamais l'inverser en silence.
- **Intervalles à 95 %** par défaut : quantiles 2,5 %, 50 % et 97,5 %.
- **Le modèle se choisit par les noms des paramètres**, pas par un argument. Un jeu `DHA`, `DHH`, `T12H`, `Rho25` désigne un SSM à 4 paramètres.
- **Les objets R s'enchaînent** : chaque ajustement renvoie un objet d'une classe précise, que les fonctions suivantes reconnaissent.

## 4. Ce que le modèle sait faire

Classes de temps de calcul : **immédiat** (simple formule), **à mesurer** (ajustement dont la durée n'a pas été mesurée pour ce projet), **long** (heures à jours d'après la documentation).

| # | Capacité | Entrées | Sorties | Fonctions R | Temps |
|---|---|---|---|---|---|
| A | Sex-ratio à température constante | Mâles et femelles par température d'incubation | Température pivot, TRT, paramètres, AIC | `tsd()`, `plot()`, `P_TRT()` | À mesurer |
| A' | Prédire un sex-ratio | Modèle ajusté + températures | Fréquence de mâles et quantiles | `predict()` | Immédiat |
| B | Croissance de l'embryon | Températures de nids + taille des nouveau-nés | Vitesse de croissance selon la température | `FormatNests()`, `searchR()`, `plotR()` | Long |
| C | Statistiques d'un nid | Modèle de croissance + températures du nid | Durée d'incubation, bornes de la TSP, températures pondérées, sex-ratio attendu | `info.nests()` | À mesurer |
| D | Sexualisation en température fluctuante | Modèle de croissance + modèle TSD + sex-ratios de nids | Poids de chaque température pendant la TSP, bornes de la TSP | `STRN()` | À mesurer |
| E | Simulation d'une saison | Série de températures longue + modèles | Durée d'incubation et sex-ratio pour chaque date de ponte | `MovingIncubation()` | À mesurer |
| F | Succès d'éclosion | Œufs éclos et non éclos par température | Courbe de succès, seuils froid et chaud | `HatchingSuccess.fit()`, `predict()`, `plot()` | À mesurer |
| G | Incertitude bayésienne | Un ajustement A, B, D ou F | Chaînes MCMC, intervalles de crédibilité | `tsd_MHmcmc()`, `GRTRN_MHmcmc()`, `STRN_MHmcmc()`, `HatchingSuccess.MHmcmc()` | Long |
| H | Étalonnage d'un enregistreur | Températures vraies et lues | Série corrigée | `calibrate.datalogger()` | Immédiat |
| I | Incertitude d'une moyenne | Précision, résolution, cadence de l'enregistreur | Largeur de l'intervalle à 95 % | `uncertainty.datalogger()` | Immédiat |
| J | Mouvements dans un nid | Positions x, y, z d'un accéléromètre | Périodes de mouvement significatif | `movement()` | Immédiat |
| K | Comparaison de modèles | Plusieurs ajustements | AIC, AICc, BIC | `compare_AIC()` et variantes (HelpersMG) | Immédiat |

### A. Sex-ratio à température constante

- **Données attendues :** une ligne par condition d'incubation, avec la température constante et le nombre de mâles et de femelles (ou le total et l'un des deux).
- **Résultat :** objet de classe `tsd` avec `$par` (paramètres), erreurs standard, hessienne, TRT, vraisemblance, `AIC`, `AICc`, `BIC`.
- **Équations disponibles :** `logistic` (défaut), `logit`, `probit`, `Hill`, `A-logistic`, `Hulin`, `Double-A-logistic`, `flexit`, `flexit*`, `flexit**`, `stairs`, `GSD`.
- **Modèle nul :** `GSD` fixe le sex-ratio à 0,5 quelle que soit la température. Il sert de point de comparaison.
- **Asymétrie :** la documentation recommande `flexit` quand un modèle asymétrique est nécessaire.
- **Durée au lieu de température :** `tsd()` accepte aussi la durée d'incubation, mais la documentation la qualifie de mauvais indicateur du sexe.
- **Sorties de `P_TRT()` :** `P_TRT_quantiles` est une matrice dont les lignes sont les quantiles et les colonnes `PT`, `TRT`, `lower.limit.TRT`, `higher.limit.TRT`.
- **Sorties de `predict()` :** matrice avec une ligne par quantile et une colonne par température.

### B. Croissance de l'embryon

- **Principe :** le modèle fait grandir un embryon virtuel le long de chaque série de températures et compare la taille atteinte en fin d'incubation à la taille observée des nouveau-nés.
- **Données attendues :** une colonne de temps puis une colonne de températures par nid, plus la taille moyenne des nouveau-nés et son écart-type.
- **Résultat :** objet de classe `NestsResult` avec `$par` et `$data`.
- **Formes de croissance :** Gompertz (avec `K` ou `rK` fixé), exponentielle, linéaire.
- **Normes de réaction :** SSM à 4 ou 6 paramètres, Weibull, normale, normale asymétrique, trigonométrique, Dallwitz-Higgins, polynôme ancré, modèles à transition.
- **Résultats fournis :** 15 ajustements et chaînes déjà calculés (`resultNest_*`) évitent de relancer les calculs longs pendant le développement.

### C. Statistiques d'un nid

`info.nests()` rejoue la croissance dans chaque nid. Avec `out = "summary"`, elle renvoie un tableau d'une ligne par nid. Les colonnes se lisent en trois morceaux suivis d'un suffixe `.mean`, `.se` ou `.quantile_x`.

| Morceau | Valeurs | Signification |
|---|---|---|
| Période | `TSP.`, `MiddleThird.`, ou rien | Période thermosensible, deuxième tiers, incubation complète |
| Pondération | `TimeWeighted`, `GrowthWeighted`, `TimeWeighted.GrowthRateWeighted`, avec ou sans `.STRNWeighted` | Moyenne dans le temps, par la croissance accomplie, par la vitesse de croissance, par la norme de sexualisation |
| Grandeur | `.temperature`, `.sexratio` | Température moyenne, ou sex-ratio correspondant |

Colonnes directes : `Temperature.max`, `Incubation.length`, `TSP.length`, `TSP.begin`, `TSP.end`, `MiddleThird.length`, `MiddleThird.begin`, `MiddleThird.end`, et `TSP.PM.*` (moyenne des probabilités de mâle).

Le sex-ratio n'est calculé que si un modèle `tsd` est fourni. Par défaut la fonction ne renvoie que la vraisemblance : il faut demander `out = "summary"`.

### D. Sexualisation en température fluctuante

- **Pourquoi :** dans un nid naturel, toutes les températures de la TSP ne pèsent pas autant sur le sexe.
- **Données attendues :** des nids dont le sex-ratio est connu (deux vecteurs parmi mâles, femelles et sexés, nommés par nid), le modèle de croissance et le modèle `tsd`.
- **Paramètres ajustables :** `DHA`, `DHH`, `T12H` (forme SSM), `BeginTSP` avec `EndTSP` ou `LengthTSP` (bornes de la TSP), `dbeta_mu` et `dbeta_v` (poids selon l'avancement dans la TSP).
- **Résultat :** objet de classe `STRN`, réutilisable dans `info.nests()` et `MovingIncubation()`.

### E. Simulation d'une saison

`MovingIncubation()` fait glisser la date de ponte le long d'une série de températures et simule l'incubation pour chaque date. Entrée : un tableau à colonnes `Time` (minutes) et `Temperature`. Sortie : une ligne par date de ponte, avec la durée d'incubation (en minutes), la durée et les températures de la TSP, et le sex-ratio.

### F. Succès d'éclosion

- **Données attendues :** température d'incubation, nombre d'œufs éclos, nombre d'œufs non éclos.
- **Modèle :** produit de deux courbes de transition (côté froid, côté chaud) et d'un succès maximal.
- **Paramètres :** `P.low` et `P.high` (ou `deltaP`, leur écart), `S.low`, `S.high`, `MaxHS`, et en option `K1.low`, `K2.low`, `K1.high`, `K2.high` pour l'asymétrie.
- **Résultat :** objet de classe `HatchingSuccess`.

### G. Incertitude

Deux niveaux existent pour chaque famille de modèles :

1. **Hessienne**, calculée pendant l'ajustement. Rapide, elle donne erreurs standard et intervalles de confiance.
2. **MCMC**, en deux temps : une fonction en `_p` prépare le tableau des priors (`Density`, `Prior1`, `Prior2`, `SDProp`, `Min`, `Max`, `Init`), puis la fonction `MHmcmc` échantillonne. Le résultat, de classe `mcmcComposite`, se passe aux fonctions de graphique et de prédiction par l'argument `resultmcmc`.

La documentation parle de plusieurs jours pour `GRTRN_MHmcmc()`. Les options `intermediate`, `filename` et `previous` permettent de sauvegarder et de reprendre.

## 5. Enchaînement des objets R

```
Sex-ratios en incubateur ── tsd() ──────────────► tsd ─────────────────┐
                                                                        ├─► info.nests() ─► statistiques par nid
Températures de nids ── FormatNests() ─► Nests2 ── searchR() ─► NestsResult ┘        ▲
                                                                        │             │
Sex-ratios de nids ─────────────────────────────── STRN() ─► STRN ──────┴─────────────┘

Œufs éclos par température ── HatchingSuccess.fit() ─► HatchingSuccess
```

| Classe | Produite par | Acceptée par |
|---|---|---|
| `Nests2` | `FormatNests()`, `UpdateNests()` | `searchR()`, `plot()`, `hist()`, `summary()` |
| `NestsResult` | `searchR()`, `likelihoodR()` | `plot()`, `plotR()`, `info.nests()`, `STRN()`, `MovingIncubation()`, `GRTRN_MHmcmc()` |
| `tsd` | `tsd()` | `plot()`, `predict()`, `P_TRT()`, `info.nests()`, `STRN()`, `tsd_MHmcmc()` |
| `STRN` | `STRN()` | `plotR()`, `info.nests()`, `MovingIncubation()`, `STRN_MHmcmc()` |
| `HatchingSuccess` | `HatchingSuccess.fit()` | `plot()`, `predict()`, `HatchingSuccess.MHmcmc()` |
| `mcmcComposite` | les fonctions `*_MHmcmc()` | l'argument `resultmcmc` |

Un objet R se sauvegarde avec `saveRDS()` et se recharge avec `readRDS()`. C'est le format d'échange entre l'ajustement (hors ligne) et le service qui sert les prédictions.

## 6. Paramètres des modèles

### Norme de réaction thermique de croissance

| Modèle | Paramètres |
|---|---|
| SSM, 4 paramètres | `DHA`, `DHH`, `T12H`, `Rho25` |
| SSM, 6 paramètres | `T12L`, `DT`, `DHA`, `DHH`, `DHL`, `Rho25` (`DT` = écart entre `T12H` et `T12L`) |
| Deux jeux avec transition | un jeu avec le suffixe `_L`, plus `transition_S` et `transition_P` |
| Weibull | `k`, `lambda`, `theta` |
| Normale | `Peak`, `Scale`, `sd` |
| Normale asymétrique | `Peak`, `Scale`, `sdH`, `sdL` |
| Trigonométrique | `Length`, `Peak`, `Max`, ou `LengthB`, `LengthE`, `Peak`, `Max` |
| Dallwitz-Higgins | `Dallwitz_b1`, `Dallwitz_b2`, `Dallwitz_b3`, et en option `Dallwitz_b4` (6 par défaut), `Dallwitz_b5` (0,4 par défaut) |
| Polynôme ancré | noms numériques : les températures des ancres |
| Décalage additif | `epsilon` |

### Équations de sex-ratio

| Équation | Paramètres |
|---|---|
| `logistic`, `logit`, `probit`, `Hill` | `P`, `S` |
| `A-logistic` | `P`, `S`, `K` |
| `Hulin`, `Double-A-logistic`, `flexit` | `P`, `S`, `K1`, `K2` |
| `flexit*`, `flexit**` | `P`, `SL`, `SH` |
| `stairs` | `TRTL`, `TRT` ou `TRTH`, `SRTRT`, `TransitionL`, `TransitionH` |
| `GSD` | aucun |

Pour une espèce à deux transitions, le code accepte des paramètres dédoublés avec les suffixes `_low` et `_high`.

### Stades embryonnaires prédéfinis

`Caretta caretta.SCL`, `Chelonia mydas.SCL`, `Lepidochelys olivacea.SCL`, `Emys orbicularis.SCL`, `Emys orbicularis.mass`, `Podocnemis expansa.SCL`, `Generic.ProportionDevelopment`.

Aucun jeu n'est prédéfini pour la tortue imbriquée ni pour la tortue luth. Il faut alors utiliser `Generic.ProportionDevelopment`, ou fournir un vecteur de tailles relatives par stade avec `TSP.borders`.

## 7. Formules portables en Dart

Seules ces formules sont simples et documentées. Elles peuvent être écrites en Dart pour une prédiction hors ligne à partir de paramètres déjà ajustés. Pour tout le reste, R reste la source de vérité.

```
Modèle logistique :  SR(T) = 1 / (1 + exp((1 / S) × (P − T)))
Modèle logit :       SR(T) = 1 / (1 + exp(4 × S × (P − T)))
Plage de transition (logistique) :  TRT = |S × 2 × ln(l / (1 − l))|
```

`SR` est la fréquence de mâles, `T` la température en °C, `P` la température pivot.

Valeurs de référence pour les tests unitaires, avec `P = 29,84` et `S = −0,2` :

| T (°C) | SR(T) logistique |
|---|---|
| 28 | 0,9998989708 |
| 29 | 0,9852259683 |
| 29,5 | 0,8455347349 |
| 29,84 | 0,5 |
| 30 | 0,3100255189 |
| 31 | 0,0030184163 |

TRT pour `l = 0,05` : 1,1777755917 °C.

## 8. Données à collecter

Propositions de contrats d'entrée, déduites de ce que les fonctions R attendent. Les noms de champs sont à fixer par le projet.

| Jeu de données | Champs | Sert à |
|---|---|---|
| Sexage en incubateur | température constante (°C), mâles, femelles ; en option écart-type de la température | A |
| Série de nid | temps (minutes depuis la ponte, ou date-heure avec format et fuseau), température (°C) | B, C |
| Fiche de nid | identifiant, date de ponte, taille moyenne des nouveau-nés et écart-type ; en option mâles et femelles sexés, longitude, latitude | B, C, D |
| Éclosion en incubateur | température constante (°C), œufs éclos, œufs non éclos | F |
| Série de saison | temps (minutes), température (°C) | E |
| Étalonnage | températures vraies, températures lues | H |
| Accéléromètre | temps (secondes), x, y, z | J |

Points d'attention :

- L'identifiant d'un nid doit être unique : ajouter deux fois le même nom provoque une erreur dans `FormatNests()`.
- Un nid s'arrête à sa dernière température renseignée.
- La date de ponte est nécessaire pour les graphiques en dates réelles et pour `HeterogeneityNests()`.
- La taille des nouveau-nés est indispensable à l'ajustement de croissance.

## 9. Du besoin produit à la fonction R

| Besoin de l'utilisateur | Appel R | Mode |
|---|---|---|
| Quel sex-ratio à telle température ? | `predict()` sur un modèle `tsd`, ou formule Dart | Direct |
| Quelle est la température pivot de cette population ? | `tsd()` puis `P_TRT()` | Direct ou précalculé |
| Mon nid : durée d'incubation, TSP, sex-ratio attendu | `FormatNests()` puis `info.nests()` avec un modèle de croissance et un modèle `tsd` déjà ajustés | Direct, durée à mesurer |
| Et si la ponte avait lieu à une autre date ? | `MovingIncubation()` | Tâche asynchrone |
| Quel succès d'éclosion à telle température ? | `predict()` sur un modèle `HatchingSuccess` | Direct |
| Ajuster la croissance sur mes propres nids | `searchR()` | Tâche asynchrone, long |
| Quelle confiance accorder au résultat ? | Intervalles par hessienne, ou MCMC | Direct, ou tâche longue |
| Mon enregistreur est-il juste ? | `calibrate.datalogger()`, `uncertainty.datalogger()` | Direct |
| Quand le nid s'est-il agité ? | `movement()` | Direct |

Principe d'architecture qui en découle : les ajustements longs se font hors ligne ou en tâche de fond et produisent des fichiers `.rds`. Le service R charge ces fichiers et répond vite aux demandes de prédiction.

## 10. Règles métier pour le code

1. **Un résultat porte toujours son unité.** Températures en °C, durées avec leur unité explicite, sex-ratio en fréquence de mâles.
2. **Un résultat porte son incertitude** quand R la fournit : valeur centrale, borne basse, borne haute.
3. **Un modèle est lié à une espèce et à une population.** Stocker avec chaque modèle l'espèce, la région, l'équation, la date d'ajustement et la version d'embryogrowth.
4. **Les valeurs par défaut du package concernent la caouanne** (*Caretta caretta*) : `rK = 1.208968`, `M0 = 0.3470893` dans les exemples, `embryo.stages = "Caretta caretta.SCL"`, `TSP.borders = c(21, 26)`. Les remplacer pour toute autre espèce.
5. **Ne pas prédire loin des températures observées.** Signaler à l'utilisateur une température hors de la plage des données d'ajustement. Recommandation du projet, pas une contrainte du package.
6. **Préférer la température à la durée d'incubation** pour estimer un sex-ratio.
7. **Préférer la taille à la masse** comme mesure de croissance : la masse peut diminuer quand le substrat se dessèche.
8. **Valider les entrées avant d'appeler R** : types, plages plausibles, identifiants uniques, séries triées dans le temps.
9. **Ne jamais bloquer une requête sur un calcul long.** Les fonctions `searchR()` et `*_MHmcmc()` passent par une tâche de fond avec suivi d'état.
10. **R reste la source de vérité.** Toute formule réécrite en Dart est couverte par des tests qui la comparent aux valeurs de R.

## 11. Données de référence fournies par le package

| Jeu | Contenu |
|---|---|
| `DatabaseTSD` | Incubations publiées avec sex-ratios et succès d'éclosion : 2 738 lignes, 48 colonnes, 60 espèces |
| `ROSIE` | Seconde base d'incubations avec sex-ratio : 8 753 lignes, 96 colonnes |
| `DatabaseNestingArea` | Correspondance espèce, pays, RMU 2010 : 498 lignes |
| `stages` | Taille, masse et âge de l'embryon par stade pour 7 espèces : 173 lignes |
| `TSP.list` | Taille par stade et stades qui bornent la TSP, par espèce |
| `nest` | Températures de 21 nids, temps en minutes : 1 056 lignes |
| `tempConst` | Onze séries à température constante, de 25 à 35 °C |
| `resultNest_*` | Quinze ajustements et chaînes MCMC déjà calculés sur `nest` |

Tortues marines dans `DatabaseTSD` :

| Espèce | Lignes | Avec sexage | Avec éclosion |
|---|---|---|---|
| *Caretta caretta* | 126 | 120 | 107 |
| *Chelonia mydas* | 609 | 481 | 378 |
| *Dermochelys coriacea* | 157 | 134 | 47 |
| *Eretmochelys imbricata* | 58 | 58 | 48 |
| *Lepidochelys kempii* | 75 | 75 | 0 |
| *Lepidochelys olivacea* | 61 | 40 | 38 |
| *Natator depressus* | 698 | 694 | 118 |

## 12. Pièges connus

- **Noms de colonnes périmés dans la documentation.** Plusieurs exemples officiels utilisent `RMU` et `Incubation.temperature`. La base actuelle contient `RMU.2010`, `RMU.2023` et `Incubation.temperature.set`.
- **Libellé de région incohérent.** Pour la tortue luth, `Atlantic, NW` existe sous deux graphies dans `RMU.2010`, dont une avec une espace insécable (138 lignes sur 148). Filtrer sur `RMU.2023`.
- **Colonne par défaut absente.** `HatchingSuccess.fit()` cherche une colonne `Incubation.temperature`. Avec `DatabaseTSD`, préciser `column.Incubation.temperature = "Incubation.temperature.set"`.
- **Sortie par défaut d'`info.nests()`.** Elle ne renvoie que la vraisemblance tant que `out = "summary"` n'est pas demandé.
- **Valeurs de départ.** Les ajustements partent de valeurs initiales fournies. Un mauvais départ peut empêcher la convergence. Le SSM à 6 paramètres s'amorce avec `ChangeSSM()` à partir d'un SSM à 4 paramètres.
- **Tirages aléatoires.** Les intervalles viennent de tirages : deux appels identiques donnent des bornes légèrement différentes. Fixer la graine (`set.seed()`) pour des réponses reproductibles.
- **plumber traite une requête à la fois.** Un calcul long dans une route bloque toutes les autres.

## 13. Exemple fil rouge

Tortue imbriquée (*Eretmochelys imbricata*), RMU 2023 « Northwest Atlantic », données d'Antigua et de l'île de Mona (Porto Rico) dans `DatabaseTSD`.

- 28 conditions d'incubation, de 26,4 à 30,8 °C
- 310 mâles et 119 femelles sexés
- Ajustement logistique par maximum de vraisemblance : **P ≈ 29,84 °C, S ≈ −0,197**
- TRT pour `l = 0,05` : environ 1,16 °C, de 29,26 à 30,42 °C

Ces valeurs viennent d'un ajustement indépendant du même modèle sur les mêmes données, fait en Python. Elles n'ont pas été produites par `tsd()` : elles servent de repère pour vérifier que l'ajustement R donne un résultat voisin.

```r
library(embryogrowth)
ei <- subset(DatabaseTSD,
             Species == "Eretmochelys imbricata" &
               RMU.2023 == "Northwest Atlantic" &
               !is.na(Sexed) & Sexed != 0)
modele <- with(ei, tsd(males = Males, females = Females,
                       temperatures = Incubation.temperature.set,
                       equation = "logistic",
                       parameters.initial = c(P = 29.5, S = -0.5)))
saveRDS(modele, "modele_tsd.rds")
```

## 14. Service R : contrat proposé

Squelette de routes plumber. Il a été testé avec des fonctions de substitution, pas encore avec embryogrowth.

| Route | Rôle | Réponse |
|---|---|---|
| `GET /sante` | État du service | `{"etat": "ok", "embryogrowth": "2026.8.24"}` |
| `GET /sexratio?temperature=29.5` | Fréquence de mâles et intervalle | `{"temperature": 29.5, "maleFrequency": 0.85, "low": 0.83, "high": 0.86}` |
| `GET /pivot` | Température pivot et TRT | `{"pivot": 29.84, "trt": 1.16, "trtLow": 29.26, "trtHigh": 30.42}` |
| `POST /taches/mcmc?n_iter=10000` | Lance un calcul long | `{"id": "…", "etat": "en_cours"}` |
| `GET /taches/<id>` | État puis résultat | `etat` vaut `en_cours`, `termine`, `echec` ou `inconnue` |

Une température invalide renvoie un code 400 avec un champ `erreur`. Une tâche inconnue renvoie un code 404.

## 15. Licence et attribution

- embryogrowth est distribué sous GPL-2.
- Appeler le package depuis un service et traduire son code source dans une application distribuée ne sont pas la même situation au regard de cette licence. À faire vérifier avant de porter du code en Dart.
- Citer les publications d'origine dans l'application et la documentation.

## 16. Références

- Girondot & Kaska (2014), Journal of Thermal Biology 45, 96-102 : norme de réaction thermique de croissance. https://doi.org/10.1016/j.jtherbio.2014.08.005
- Abreu-Grobois et al. (2020), PeerJ 8, e8451 : modèles de sex-ratio. https://doi.org/10.7717/peerj.8451
- Girondot (1999), Evolutionary Ecology Research 1, 479-486 : description statistique de la TSD, définition de la TRT.
- Girondot, Monsinjon & Guillon (2018), Journal of Thermal Biology 73, 32-40 : délimitation de la période thermosensible.
- Laloë et al. (2020), Marine Biology 167, 70 : modèle de succès d'éclosion.
- Georges, Limpus & Stoutjesdijk (1994), Journal of Experimental Zoology 270, 432-444 : limites de la durée d'incubation.
- Schoolfield, Sharpe & Magnuson (1981) : modèle SSM.
- Wallace et al. (2010), PLoS ONE 5, e15465, et Wallace et al. (2023), Endangered Species Research 52, 209-223 : unités régionales de gestion.
- Page du package : https://CRAN.R-project.org/package=embryogrowth
