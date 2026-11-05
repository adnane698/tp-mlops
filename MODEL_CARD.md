# Fiche modele - detection-fraude (foret du TP 3)
## Usage prevu
Signaler une transaction pour verification humaine. Le client recoit une raison et un contrefactuel.
## Usages exclus
Blocage definitif sans revue humaine (loi 09-08, art. 11). Octroi de credit.
## Donnees
transactions.csv, 5 000 lignes, 11,4 % de fraudes, version DVC du TP 4.
## Performances (test, 1 250 transactions)
F1 0.8636 - precision 0.8769 - rappel 0.8507.
## Explicabilite
SHAP (TreeExplainer) par decision ; graphiques globaux journalises dans MLflow.
Variables les plus influentes : montant, puis anciennete, nuit, freq_24h.
## Equite (groupe A/B fictif du TP)
Fausses alertes : A 1,08 % ; B 2,13 %. Variable proxy identifiee : anciennete.
## Alternatives interpretables mesurees
Logistique + log(montant) : F1 0.8593. EBM : F1 0.8538. Boosting monotone : F1 0.8527.
## Limites connues
- Donnees synthetiques (5 000 lignes) : performances a confirmer sur donnees reelles.
- Decision fragile pres des seuils : Mme Benali (1 800 MAD) P = 0.674 pour la foret,
  0.146 pour l'arbre de profondeur 3 (seuil a 1 957 MAD), 0.928 pour l'EBM.
- La nuit pese autant que le montant : risque d'alertes pour les clients actifs la nuit.
- L'anciennete agit comme proxy : groupe B 2 fois plus de fausses alertes (2,13 % vs 1,08 %).
- LIME instable sur anciennete et freq_24h : ne communiquer que montant et nuit.
- Une colonne connue apres coup (statut_enquete) gonfle le F1 a 0.93 : garde-fou Prefect requis.
- Le PDP montre des bosses non monotones sur l'anciennete : contrainte de monotonie conseillee.
- Derive possible des montants (inflation, saisonnalite) : surveiller et reentrainer.
## Revue
Auteurs : ADNANE - revue prevue dans 6 mois.
