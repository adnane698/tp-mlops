# TP 11 - Projet fraude : modele + API REST + applications web et mobile

## API (dossier api/, port 8010)
    cd api
    python -m uvicorn api.main:app --host 0.0.0.0 --port 8010 --env-file .env
ou dans un conteneur :
    docker build -t fraude-api:tp11 api
    docker run -d --name fraude-tp11 -p 8010:8000 --env-file api/.env fraude-api:tp11
Le fichier api/.env (non commite) contient API_KEY et ORIGINES_WEB (8081 Expo, 8082 Flutter web).
Apres toute modification de .env : redemarrer l'API. Verification : python verifier_cors.py

## Applications web (depuis ce dossier)
    Flask  (modele dans le site) : python -m flask --app web_flask/app run --port 5001
    Django (appelle l'API)       : cd web_django ; python manage.py migrate ; python manage.py runserver 8080
    Historique Django            : http://localhost:8080/admin/ (python manage.py createsuperuser)

## Application mobile
Parcours choisi : React Native (app_mobile/)
Adresse et cle de l'API : app_mobile/src/config.js
    cd app_mobile ; npm install ; npm run web   (port 8081)
    Telephone (Expo Go) : remplacer l'adresse par http://IP_WIFI_DU_POSTE:8010, puis npx expo start

## Contrat
POST /v1/predict, en-tete X-API-Key
envoi   : {montant, anciennete, freq_24h, nuit}
reponse : {fraude, probabilite, version_modele, id_requete}
Test : Mme Benali (1800, 30, 4, 1) -> probabilite 0.6738

## Ports (adaptes a ce poste)
8010 API (8000 pris par Airbyte)   5001 Flask (5000 pris par MLflow)   8080 Django
8081 Expo web   8082 Flutter web   8998 serveur muet
