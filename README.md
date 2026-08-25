# Dayloop

Production-style personal planning API with timezone-safe tasks, search, pagination, reminder scheduling and Docker.

## Run

docker compose up --build

API docs: http://localhost:8001/docs
Health: http://localhost:8001/health

## Architecture

Next.js client -> FastAPI -> PostgreSQL
FastAPI -> Redis sorted set -> reminder worker

## Implemented

CRUD, Pydantic validation, timezone normalization, filtering, pagination, indexes, Redis reminders, OpenAPI and PostgreSQL health checks.
