# Vitality Cluster

This repository is the **integration point** for the Vitality stack: it tracks **Vitality Console** and **Warpdrive** as **Git submodules** (see [`.gitmodules`](./.gitmodules)) so you can pin compatible versions of both in one place. It also includes a **Makefile** that runs Docker Compose from a **parent** workspace (your `docker-compose.yml` lives next to this folder).

## Services (when Compose is up)

| Service        | URL                          |
|----------------|------------------------------|
| Console UI     | http://localhost:3000        |
| Console API    | http://localhost:8000        |
| API docs       | http://localhost:8000/docs   |
| Warpdrive (S3) | http://localhost:9710        |

## Docker

From the **parent** of `vitality-cluster/` (where `docker-compose.yml` is):

```bash
docker compose up -d --build
docker compose down
docker compose build --no-cache
docker compose logs -f
```

From **inside** `vitality-cluster/`:

```bash
make up
make down
make build
make logs
```

Optional env next to `docker-compose.yml`: see [`.env.example`](./.env.example).
