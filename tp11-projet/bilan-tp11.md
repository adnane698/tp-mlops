# TP 11 - Bilan
Parcours mobile : React Native        Appareil : navigateur (port 8081) + telephone pour /health

## Contrat (etape 3)
| Champ envoye | Type   | Bornes          |   | Champ renvoye  | Type    |
|--------------|--------|-----------------|---|----------------|---------|
| montant      | float  | > 0, <= 1000000 |   | fraude         | booleen |
| anciennete   | entier | 0 a 600         |   | probabilite    | nombre  |
| freq_24h     | entier | 0 a 500         |   | version_modele | texte   |
| nuit         | entier | 0 ou 1          |   | id_requete     | texte   |
Codes : 200 succes, 401 cle invalide, 422 donnees refusees, 429 trop de requetes.
Adresses : poste 127.0.0.1:8010 ; telephone (Wi-Fi) 10.22.87.180:8010 (teste : /health 200).

## Flask et Django (etapes 4 a 9)
| Test           | Flask v1                       | Flask v2                     | Django                           |
|----------------|--------------------------------|------------------------------|----------------------------------|
| Mme Benali     | Fraude probable 0.6738         | Fraude probable 0.6738       | Fraude probable 0,6738 7af050d0  |
| montant = -5   | Transaction normale 0.0011 (!) | Valeur hors bornes : montant | refuse (navigateur puis Django)  |
| API arretee    | (sans objet)                   | (sans objet)                 | Service de prediction indisponible |
Historique Django : 7af050d0 (1800), 43265d98 (250), 86f145b2 (12000).

## Plan de tests (etape 17)
| # | Test               | Message attendu                         | Obtenu                                  | Capture |
|---|--------------------|-----------------------------------------|-----------------------------------------|---------|
| 1 | Mme Benali         | verdict, 0.8899, version, reference     | Fraude probable 0.6738, 1.0.0, dfc4f8ba | oui     |
| 2 | montant = -5       | Donnees saisies invalides.              | Donnees saisies invalides.              | oui     |
| 3 | mauvaise cle       | Application non autorisee.              | Application non autorisee.              | oui     |
| 4 | conteneur arrete   | Pas de connexion / Service indisponible | Pas de connexion / Service indisponible | oui     |
| 5 | API muette         | Le service ne repond pas, reessayez.    | Le service ne repond pas, reessayez.    | oui     |
| 6 | sans CORS (web)    | Pas de connexion au service.            | Pas de connexion + blocked by CORS      | oui     |
| 7 | Django, montant -5 | refuse, aucune ligne dans le journal    | refuse, aucune ligne                    | oui     |
| 8 | mode avion (tel.)  | Pas de connexion au service.            | non realise (facultatif)                | -       |

## Trace (etape 16)
Reference application : eaa43f67 / c00b7765   Reference Django : 6019829e, d5b32422
Lignes du journal (docker logs fraude-tp11) : prediction id=... version=1.0.0 proba=...
Aucune donnee personnelle dans le journal ; l'historique Django garde les donnees du dossier.

## Ecarts avec le sujet
Valeur de controle 0.6738 (foret de ce poste, depuis le TP 8). API sur 8010, Flask sur 5001.
Commandes en "python -m ..." (lanceurs .venv casses apres deplacement du projet).
