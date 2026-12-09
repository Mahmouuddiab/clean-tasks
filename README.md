# Clean Tasks

A small Flutter task manager with exactly two screens:
1. Home: view tasks and mark them complete.
2. Add Task: create a task and return to Home.

## Architecture

- `domain`: entity, repository contract, use cases.
- `data`: repository implementation and in-memory data source.
- `presentation`: Riverpod controller/providers, screens and reusable widgets.
- `app`: router and app theme.

The repository is currently in-memory, so tasks reset when the app restarts. Replace
`InMemoryTaskRepository` with an API/local database implementation without changing
the UI or use cases.

## Run

```bash
flutter pub get
flutter run
```
