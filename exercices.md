# Container 1

Démarrer le container basé sur PostgreSQl

```bash
docker run --rm --name postgrestp -e POSTGRES_DB=tpdocker -e POSTGRES_PASSWORD=password postgres:latest
```

Se connecter avec le client psql en lançant le processus au sein du container existant

```bash
docker exec -it postgrestp psql -U postgres tpdocker
```