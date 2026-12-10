# Générateur de mots avec Docker

Depuis ce projet :

```sh
docker compose up --build -d
curl http://localhost:8080/api/words/categories
```

L’image inclut les fichiers `categories/`. Pour utiliser un autre dossier, monter ce dossier
sur `/app/categories` en lecture seule. La variable `WORD_GENERATOR_PATH` indique le dossier
à lire dans le conteneur. `PORT` et `BIND_ADDRESS` configurent le port publié (127.0.0.1:8080
par défaut). Le processus Java s’exécute sous l’utilisateur 10001.

Le carnet d’aventure peut construire cette même image depuis son propre `compose.yaml`.
Dans ce cas, le générateur est accessible sur le réseau interne à `http://generateur-mots:8080`
et aucun port du générateur n’est publié sur l’hôte.
