| Critere              | Prefect                  | Node-RED                   | CI (GitHub Actions)     |
|----------------------|--------------------------|----------------------------|-------------------------|
| Declenchement        | planning cron (lundi 6h),| evenement : bouton,        | chaque push / merge     |
|                      | Quick run dans l'UI      | minuterie 10 s, erreur     | request                 |
| Qui peut modifier    | developpeur (Python)     | profil metier (souris)     | developpeur (YAML)      |
| En cas d'echec       | 2 reessais, etat Failed, | noeud catch, alerte debug, | pipeline rouge, merge   |
|                      | tache fautive identifiee | journal alertes.log        | bloque                  |
| Versionnement        | flow_mlops.py dans Git   | export flows.json dans Git | fichier .yml dans Git   |
| Adapte a             | traitements recurrents   | brancher des evenements,   | valider le CODE a       |
|                      | (reentrainement DVC)     | surveillance simple        | chaque modification     |

Resultats obtenus :
- Run reussi : F1 0.8636 >= 0.82 (pumpkin-wallaby, tourmaline-coati)
- Run echoue : max_depth=2, F1 0.2013 < 0.82, tache valider en echec
- Node-RED flux 1 : execution myrtle-tapir creee puis Completed par le worker
- Node-RED flux 2 : panne detectee (ECONNREFUSED 127.0.0.1:8101), incidents
  horodates dans reports/alertes.log

Conclusion : Prefect execute et surveille des TRAITEMENTS recurrents en Python ;
Node-RED branche ces traitements sur des EVENEMENTS sans code ; une chaine CI
valide le CODE a chaque modification. Les trois sont complementaires.
