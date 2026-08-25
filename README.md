# Dayloop

Personal planning app rebuilt as a production-style product.

## Architecture

```
Next.js App Router --> Typed API layer --> PostgreSQL
                                     --> Redis (cache + jobs)
                                     --> Worker (reminders, recurring)
```

## Planned
- Recurring tasks, timezone-safe scheduling
- Calendar mode, drag-and-drop
- Optimistic updates with rollback
- PostgreSQL migrations, seed data
- Unit + Playwright tests
- Docker Compose + CI/CD
