# TP 10 - Bilan

## Mesures (etapes 6 et 7)
| Mesure                          | req/s | mediane    | p95        |
|---------------------------------|-------|------------|------------|
| Modele charge une seule fois    | 15    | 61.0 ms    | 111.8 ms   |
| Modele recharge a chaque appel  | 4     | 211.9 ms   | 329.5 ms   |
| 1 processus, 20 clients         | 12    | 1694.4 ms  | 2304.1 ms  |
| 2 processus, 20 clients         | 19    | 1025.2 ms  | 1589.6 ms  |

Remarques : rapport x3.5 entre rechargement et chargement unique.
Sous Windows, "localhost" ajoutait ~2 s par requete (IPv6 puis IPv4) :
mesures faites sur 127.0.0.1. Port 8010 utilise (8000 occupe par Airbyte).

## Securite (etapes 9 a 16)
| Pratique             | Attaque            | Brouillon                       | Version securisee              |
|----------------------|--------------------|---------------------------------|--------------------------------|
| 1 HTTPS              | espion             | cle admin et dossier en clair   | octets chiffres uniquement     |
| 2 Cle d'API          | dictionnaire       | cle trouvee en 11 essais        | echec apres 14 essais (401)    |
| 3 Secrets            | docker history     | ENV API_KEY visible + printenv  | aucune cle dans l'image        |
| 4 Validation         | entrees piegees    | 200 absurdes, 500 sur le reste  | 6 x 422 avec la raison         |
| 5 Limite de debit    | 100 requetes       | 100 x 200                       | 54 x 200 + 46 x 429            |
| 6 Erreurs discretes  | montant = abc      | 500 + trace (debug=True)        | 422, 150 caracteres            |
| 7 Sans privileges    | touch dans models/ | root : fichier pirate cree      | app : Permission denied        |
| 8 Journal            | lecture des logs   | cle et donnees client ecrites   | id, version, proba, duree      |
