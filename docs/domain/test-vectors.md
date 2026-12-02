# Valeurs de référence pour tests Dart

Toute formule R ré-implémentée en Dart doit être couverte par des tests
qui la comparent à ces valeurs. Source : [business-domain.md §7](business-domain.md#7-formules-portables-en-dart) et §13.

## Modèle logistique de sex-ratio

Formule :

```
SR(T) = 1 / (1 + exp((1 / S) × (P − T)))
TRT   = |S × 2 × ln(l / (1 − l))|
```

Paramètres de référence (tortue imbriquée, *Eretmochelys imbricata*, Northwest Atlantic) :

- `P = 29,84`
- `S = -0,2`

### Prédictions ponctuelles

| T (°C) | SR(T) attendue      |
|--------|---------------------|
| 28     | 0,9998989708        |
| 29     | 0,9852259683        |
| 29,5   | 0,8455347349        |
| 29,84  | 0,5                 |
| 30     | 0,3100255189        |
| 31     | 0,0030184163        |

### TRT

Avec `l = 0,05` : **TRT = 1,1777755917 °C**

## Convention de test

- **Tolérance absolue** pour les probabilités : `1e-9`.
- **Tolérance absolue** pour la TRT : `1e-9` °C.
- Un test doit **échouer** si la fréquence est inversée en silence (vérifier qu'à `T < P` on obtient `SR > 0,5`).

## À ajouter quand on portera

- Formule `logit` : `SR(T) = 1 / (1 + exp(4 × S × (P − T)))` — valeurs à récupérer d'un ajustement R identique.
- Formule `Hill` — idem.
- Formules `flexit` et variantes : **NE PAS** porter sans accord explicite, trop sensibles aux paramètres pour un portage naïf.

> Toute autre formule que `logistic` et `logit` passe par le service R.
