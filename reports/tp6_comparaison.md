| Critere              | Manuel (TP 3) | H2O AutoML        | FLAML            |
|----------------------|---------------|-------------------|------------------|
| F1 sur le jeu test   | 0.8669        | 0.8623            | 0.8359           |
| Modele retenu        | foret 300     | Stacked Ensemble  | LightGBM         |
| Latence mediane      | (TP 3)        | ~320 ms (p95 ~600)| ~20 ms (p95 ~30) |
| Taille du modele     | 16.1 Mo       | 5.11 Mo           | 43 Ko            |
| Dependances en prod  | Python        | Python + Java 17  | Python           |
|                      |               | + serveur H2O     |                  |
| Survit a un restart  | oui           | non (etape 7)     | oui              |
| Explicabilite        | moyenne       | faible (ensemble  | bonne (un seul   |
|                      |               | de 10 modeles)    | modele, SHAP)    |

Notes :
- Sous Windows, H2O ignore XGBoost ("XGBoost is not available") : le
  classement ne contient que des GBM/GLM/DRF/XRT, d'ou un F1 (0.8623)
  different du sujet (0.8464). Meme graine, autre OS, autre resultat.
- H2O est environ 16 fois plus lent que FLAML pour la meme decision (fraude).
- Le modele H2O renvoie la classe et les probabilites ; FLAML seulement la classe.
