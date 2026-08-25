# Dayloop

> Timezone-safe personal planning API with reminder scheduling.

## What it does

Dayloop is a production-style task planner with CRUD, search, pagination, timezone normalization and a Redis-based reminder worker.

## Features

- FastAPI with typed models and field validators
- PostgreSQL with indexed columns for fast queries
- Redis sorted set for scheduled reminders
- Background worker polling and dispatching due reminders
- Search by title, pagination, filtering by completion status
- Timezone normalization on input
- Docker Compose with Postgres healthcheck

## Run

```bash
docker compose up --build
```

API docs: http://localhost:8001/docs

## Architecture

```mermaid
flowchart LR
  UI[Next.js client] --> API[FastAPI]
  API --> DB[(PostgreSQL)]
  API --> Queue[(Redis sorted set)]
  Queue --> Worker[Reminder worker]
```

## License

MIT
