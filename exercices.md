# Container 1

Démarrer le container basé sur PostgreSQl

```bash
docker run --rm --name postgrestp -e POSTGRES_DB=tpdocker -e POSTGRES_PASSWORD=password postgres:latest
```

Se connecter avec le client psql en lançant le processus au sein du container existant

```bash
docker exec -it postgrestp psql -U postgres tpdocker
```

# Container 2

Créer un volume pour sauvegarder les données créées lors de l'utilisation de portainer

```bash
docker volume create portainer_data
```

Créer et démarrer le container portainer

```bash
docker run -d -p 8181:8000 -p 9443:9443 --name portainer --restart=always -v /var/run/docker.sock:/var/run/docker.sock -v portainer_data:/data portainer/portainer-ce:lts
```

Exemple de configuration portainer non valide pour gérer un environnement local docker en passant par le fichier sock

```bash
docker run -d -p 8181:8000 -p 9443:9443 --name portainer --restart=always -v portainer_data:/data portainer/portainer-ce:lts
```

Pour créer une stack qui reprend la définition du container de base de données postgres identique.

```bash
docker compose -f tp-container-1.yml up -d
```