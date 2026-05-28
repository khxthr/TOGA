# API Readiness Documentation

## Current Status
While the current version uses mock data for the 24-hour assessment, the codebase is **100% API Ready**. 

## Implementation Details

### Separation of Concerns
UI components never call APIs directly. All network calls are sequestered in the `Service` layer, mediated by `Repositories`.

### Mock Services vs Real Services
Currently, `StudyService` and `AuthService` use `Future.delayed` to simulate latency. To transition to production:
1. Replace simulated delays with `Dio` HTTP calls.
2. Update JSON parsing in `Models` to match real backend schemas.

### Authentication Flow
The `AuthRepository` is designed to handle JWT tokens. Session persistence is implemented via `SharedPreferences`, which stores the `is_logged_in` flag and basic user info.

### Error Handling
The app uses a `Failure` based error handling strategy. Instead of crashing, the app returns typed errors which the UI displays as user-friendly feedback (e.g., the Sync Failure snackbar on the Subject Detail screen).
