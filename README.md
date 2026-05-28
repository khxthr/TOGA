# ✈️ TOGA — AIRMAN Cadet Companion

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Riverpod](https://img.shields.io/badge/Riverpod-764ABC?style=for-the-badge&logo=dart&logoColor=white)](https://riverpod.dev)
[![Clean Architecture](https://img.shields.io/badge/Architecture-Clean-green?style=for-the-badge)](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)

**TOGA (Take Off / Go Around)** is a premium, AI-powered aviation companion designed for cadets at **AIRMAN Flight Academy**. This module serves as a primary flight training tool, bridging the gap between theoretical study, flight planning, and real-time progress tracking.

---

## 🌟 Key Features

### 🔐 Secure & Synchronized Auth
*   **Reactive Session Management**: Leveraging Riverpod for millisecond-perfect state transitions.
*   **Session Persistence**: Seamless auto-login using the local credential store.
*   **Mapped Cadet Profiles**: Dynamic population of cadet data (Academy, Course, Role) directly from the `AuthService`.

### 📊 Intelligent Dashboard
*   **Real-time Progress Tracking**: Visualize study completion with interactive circular progress indicators.
*   **Dynamic Logistics**: Stay updated with upcoming flight schedules (Cessna 172 Exercises).
*   **Logbook Summary**: Quick glance at total hours, solo flights, and dual instruction phases.

### 📚 Adaptive Study Module
*   **Subject-Based Learning**: Deep-dive into Navigation, Meteorology, and Air Law.
*   **Progress Indicators**: Track mastery levels across different aviation domains.

### 📝 Smart Logbook & Notes
*   **Offline First**: Comprehensive note-taking and flight logging that works without internet access via **Hive**.
*   **Cloud Sync**: Automatic background synchronization when the network is restored.

---

## 🏗️ Architecture & Philosophy

The project is built on **Feature-First Layered Architecture**, ensuring high testability and separation of concerns.

```text
lib/
├── core/             # Shared theme, navigation, and global constants
└── features/         # Domain-driven features
    ├── auth/         # Login, Session Mapping, AuthService
    ├── dashboard/    # Reactive UI, Data Visualization
    ├── logbook/      # Flight logging logic
    ├── notes/        # Offline-first storage (Hive)
    └── study/        # Curriculum & Mastery tracking
```

---

## 🚀 Tech Stack

*   **Platform**: Flutter SDK (Cross-platform Android & iOS)
*   **State Management**: `flutter_riverpod` (AsyncValue reactive wrappers)
*   **Navigation**: `go_router` (Declarative routing)
*   **Persistence**: `hive` (High-performance NoSQL local storage)
*   **Animations**: `animate_do` & `lottie` for premium micro-interactions
*   **CI/CD Ready**: Integrated with optimized text and asset pipelines

---

## 🛠️ Installation & Setup

1.  **Clone the Repository**:
    ```bash
    git clone https://github.com/khathir9519/TOGA.git
    cd TOGA
    ```

2.  **Install Dependencies**:
    ```bash
    flutter pub get
    ```

3.  **Run Build Runner** (if using Freezed/Generated code):
    ```bash
    flutter pub run build_runner build --delete-conflicting-outputs
    ```

4.  **Launch**:
    ```bash
    flutter run
    ```

---

## 🧪 Testing

The codebase maintains strict reliability via focused unit and widget tests:

| Test Group | Purpose |
| :--- | :--- |
| **Study Logic** | Verifies mastery & status calculations. |
| **Sync Engine** | Ensures Hive model integrity during network failures. |
| **Auth Provider** | Validates session mapping and navigation guards. |

---

## 👨‍💻 Developer
Developed for the **AIRMAN Aeronautics Production Assessment** by **Khathir R V**.

---
*Safe Skies. Happy Landings.*
