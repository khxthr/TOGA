# TOGA Architecture Documentation

## Overview
TOGA is built using **Clean Architecture** principles and **Feature-First** organization (Layered inside Feature). This ensures high maintainability, testability, and scalability.

## Layers

### 1. Presentation Layer (UI & State)
- **Widgets**: Pure UI components, independent of business logic.
- **Providers (Riverpod)**: Manages application state and interacts with Repositories. Uses `StateNotifier` for complex logic (e.g., Auth, Notes Sync).

### 2. Domain Layer
- **Entities/Models**: Core data structures used throughout the app.
- **Failures**: Typed error handling (`ServerFailure`, `CacheFailure`).

### 3. Data Layer
- **Repositories**: Acts as the single source of truth. Orchestrates data flow between local storage and remote APIs.
- **Services**: Low-level clients.
    - `NoteLocalService`: Hive client for offline persistence.
    - `StudyService`: Simulated HTTP client (Dio-ready) for lessons and subjects.

## Offline-First Engine
The Notes feature implements a robust sync mechanism:
1. **Pending**: Data saved locally in Hive.
2. **Syncing**: Background synchronization initiated.
3. **Synced**: Successfully acknowledged by the server.
4. **Failed**: Error handled, user can manually "Retry Sync."

## Tech Stack
- **Flutter & Dart**
- **Riverpod**: Reactive state management.
- **GoRouter**: Declarative routing.
- **Hive**: High-performance NoSQL local storage.
- **Dio**: Ready for production API integration.
