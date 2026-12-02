# Glossaire

Termes qu'on rencontre partout dans le code et les specs. La source
longue reste [business-domain.md](business-domain.md) §2.

| Terme | Définition courte |
|---|---|
| **TSD** | Temperature-dependent sex determination. Le sexe est déterminé par la température du nid. |
| **Pivot (P)** | Température constante où 50 % mâles / 50 % femelles. |
| **TRT** | Transitional range of temperature. Plage où les deux sexes sont produits, selon un seuil `l`. |
| **Seuil `l`** | Sex-ratio limite qui définit les bornes de la TRT (ex. `l = 0,05` → TRT de 5 % à 95 % mâles). |
| **TSP** | Thermosensitive period. Portion du développement où la température influence le sexe. À T constante : deuxième tiers de l'incubation. |
| **CTE** | Constant temperature equivalent. Température constante équivalente à un régime fluctuant. |
| **SCL** | Straight carapace length. Longueur droite de la carapace. |
| **SSM** | Modèle Schoolfield-Sharpe-Magnuson. Norme de réaction thermique de la croissance embryonnaire. |
| **RMU** | Regional management unit. Unité régionale de gestion des tortues marines (versions 2010 et 2023). |
| **MCMC** | Markov Chain Monte Carlo. Méthode bayésienne pour les intervalles de crédibilité. |
| **Hessienne** | Matrice des dérivées secondes. Donne erreurs standard rapidement pendant l'ajustement. |
| **AIC / AICc / BIC** | Critères de comparaison de modèles. Plus bas = meilleur. |
| **Sex-ratio** | Dans tout le projet = **fréquence de mâles**, entre 0 et 1. Ne jamais inverser silencieusement. |

## Classes R que notre API transporte

| Classe | Produite par | Transportée par |
|---|---|---|
| `tsd` | `tsd()` | Serverpod → Flutter (via DTO sérialisé) |
| `NestsResult` | `searchR()` | idem, après tâche longue |
| `STRN` | `STRN()` | idem |
| `HatchingSuccess` | `HatchingSuccess.fit()` | idem |
| `mcmcComposite` | `*_MHmcmc()` | idem, résultat d'une tâche longue |

Les objets R complets ne traversent pas la frontière : on transporte
uniquement les champs utiles côté client (paramètres, quantiles,
métadonnées). Les `.rds` restent côté service R.
