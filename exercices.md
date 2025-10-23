# Container 1

Démarrer le container basé sur PostgreSQl

```bash
docker run -e POSTGRES_PASSWORD=password postgres:latest
```

Se connecter avec le client psql en lançant le processus au sein du container existant

```bash
docker exec -it kind_burnell psql -U postgres
```