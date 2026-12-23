Questions du compte rendu

1. Pourquoi la taille du dépôt .git ne redescend-elle pas après suppression du gros fichier ?

Git garde tout l’historique. Quand j’ai commité le gros fichier, il a été copié dans la base d’objets de .git. Supprimer le fichier puis faire 
un nouveau commit n’efface pas cette copie : elle reste attachée à l’ancien commit, qui existe toujours dans l’historique. Le dépôt garde donc 
la même taille. Pour la faire baisser, il faudrait réécrire l’historique (avec git filter-repo ou BFG) puis nettoyer avec git gc. C’est lourd et
 risqué dans un travail d’équipe. C’est justement pour cela qu’on ne met jamais les gros fichiers dans Git, mais dans DVC.

2. Que contient le fichier .dvc, et où se trouvent réellement les données ?

Le fichier .dvc est un petit pointeur. Il contient l’empreinte md5 du fichier de données, sa taille et son chemin. Dans mon TP 1, il faisait 
moins de 100 octets pour un CSV de 80 Ko. Les vraies données ne sont pas dans Git. Elles sont dans le cache de DVC (le dossier .dvc/cache) et,
 après un dvc push, dans le stockage distant (chez moi un dossier local, C:\dvcstore). Le fichier que je vois dans mon dossier de travail est
  une copie reconstruite depuis le cache.

3. Un collègue lance git checkout v1 mais oublie dvc checkout. Que risque-t-il ?

git checkout v1 remet le code et les fichiers .dvc dans l’état de la version v1. Mais Git ne suit pas le CSV, donc il ne le touche pas.
 Le fichier de données dans son dossier reste celui de la version précédente. Il se retrouve avec le code de v1 et les données d’une autre 
 version, sans aucune erreur affichée. Les résultats sont alors faux ou impossibles à reproduire, et il peut croire à tort qu’il a retrouvé 
 les résultats de v1. Il faut lancer dvc checkout pour remettre les données correspondant au pointeur. La commande dvc status permet de détecter
  l’écart.

4. Pourquoi l’étape de préparation n’est-elle pas rejouée si je modifie seulement max_depth ?

DVC enregistre pour chaque étape ses dépendances : le code, les données d’entrée et les paramètres qu’elle utilise. Il compare leurs empreintes
 avec celles de la dernière exécution. L’étape de préparation ne dépend que du CSV, de son script et de ses propres paramètres (par exemple 
 test_size et random_state). Comme max_depth est un paramètre de l’entraînement, rien de ce que la préparation utilise n’a changé. DVC la saute
  et réutilise sa sortie en cache. Seule l’étape d’entraînement, et celles qui en dépendent, sont rejouées. Cela fait gagner du temps sur un
   gros jeu de données.

5. DVC et MLflow se recouvrent-ils ?

Ils se recouvrent un peu, car tous deux versionnent des choses et gardent des traces. Mais ils ne portent pas sur les mêmes objets, et c’est
 pour cela qu’on utilise les deux.

DVC versionne les données et les fichiers lourds, relie ces versions aux commits Git, et décrit le pipeline (étapes, dépendances, cache,
 reprise de ce qui a changé). Il répond à la question : « avec quelles données et quelles étapes ? »
MLflow suit les expériences (paramètres, métriques, artefacts), permet de comparer les exécutions, et gère le registre des modèles avec les 
versions et les alias, jusqu’au service HTTP. Il répond à la question : « quels résultats, et quel modèle est en production ? »