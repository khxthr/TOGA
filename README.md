<h1>TOGA - Cadet Mobile Module</h1>

<h3>AIRMAN Aeronautics Advanced Internship Assessment</h3>

<p>
TOGA is a Flutter-based cadet training companion application built for the AIRMAN Aeronautics internship assessment.
The app focuses on syllabus tracking, offline note-taking, flight log monitoring, and aviation study workflows
using a scalable feature-based architecture and offline-first design principles.
</p>

<hr>

<h2>📋 Table of Contents</h2>

<ol>
  <li>Project Overview</li>
  <li>Tech Stack</li>
  <li>State Management Architecture</li>
  <li>Directory & Folder Structure</li>
  <li>Setup & Installation Instructions</li>
  <li>How to Run the Application</li>
  <li>Testing Suite Execution</li>
  <li>Mock Data Layer Architecture</li>
  <li>Local Storage Mechanism</li>
  <li>API Readiness & Integration Strategy</li>
  <li>Known Limitations</li>
  <li>Future Engineering Improvements</li>
  <li>AI Usage Summary</li>
</ol>

<hr>

<h2>1. Project Overview</h2>

<p>
The TOGA Cadet Module delivers a focused set of features tailored for student pilots managing their
Private Pilot License (PPL) training workflow.
</p>

<ul>
  <li><b>Authentication:</b> Mock cadet login flow for local session handling and profile access.</li>
  <li><b>Dashboard:</b> Displays training progress, flight hours, instructors, and syllabus summaries.</li>
  <li><b>Syllabus Tracking:</b> Progress monitoring system for aviation theory subjects.</li>
  <li><b>Aviation AI Interface:</b> Checklist-based study navigation with future AI integration support.</li>
  <li><b>Offline Study Notes:</b> Offline-first note drafting with simulated synchronization handling.</li>
  <li><b>Flight Logbook:</b> Flight hours tracker for dual, solo, and cross-country records.</li>
  <li><b>Notifications & Alerts:</b> Reminder and announcement management system.</li>
</ul>

<hr>

<h2>2. Tech Stack</h2>

<ul>
  <li><b>Framework:</b> Flutter (Null-Safe)</li>
  <li><b>Language:</b> Dart</li>
  <li><b>Platforms:</b> Android & iOS</li>
  <li><b>State Management:</b> Riverpod</li>
  <li><b>Local Storage:</b> SharedPreferences</li>
  <li><b>Architecture:</b> Feature-Based Clean Architecture</li>
  <li><b>Theme:</b> High-contrast dark UI</li>
</ul>

<hr>

<h2>3. State Management Architecture</h2>

<p>
The application uses Riverpod for scalable and reactive state management.
Business logic is separated from UI components through providers and notifiers.
Async operations use loading, success, and error states for predictable rendering.
</p>

<hr>

<h2>4. Directory & Folder Structure</h2>

<pre>
lib/
├── core/
│   ├── constants/
│   ├── theme/
│   ├── errors/
│   └── network/
│
├── features/
│   ├── auth/
│   ├── dashboard/
│   ├── study/
│   ├── notes/
│   ├── logbook/
│   └── notifications/
│
└── shared/
    └── widgets/
</pre>

<hr>

<h2>5. Setup & Installation Instructions</h2>

<h4>Clone Repository</h4>

<pre>
git clone https://github.com/your-username/airman-toga-flutter-assessment.git
cd airman-toga-flutter-assessment
</pre>

<h4>Verify Flutter Installation</h4>

<pre>
flutter doctor
</pre>

<h4>Install Dependencies</h4>

<pre>
flutter pub get
</pre>

<h4>Run Code Generation (Optional)</h4>

<pre>
flutter pub run build_runner build --delete-conflicting-outputs
</pre>

<hr>

<h2>6. How to Run the Application</h2>

<h4>Run Application</h4>

<pre>
flutter run
</pre>

<h4>Build Release APK</h4>

<pre>
flutter build apk --release
</pre>

<p>
Generated APK:
</p>

<pre>
build/app/outputs/flutter-apk/app-release.apk
</pre>

<hr>

<h2>7. Testing Suite Execution</h2>

<pre>
flutter test
</pre>

<ul>
  <li>Syllabus progress calculations</li>
  <li>Error state validation</li>
  <li>Model serialization checks</li>
  <li>Provider state transitions</li>
  <li>Offline synchronization handling</li>
</ul>

<hr>

<h2>8. Mock Data Layer Architecture</h2>

<p>
The application uses a repository-based mock data layer to simulate future backend integration.
Mock APIs use delayed async responses to test loading and error handling states.
</p>

<pre>
POST /auth/login
GET /study/subjects
POST /notes/create
</pre>

<hr>

<h2>9. Local Storage Mechanism</h2>

<ul>
  <li>Notes are stored locally first</li>
  <li>Sync attempts run asynchronously</li>
  <li>Failed sync states remain cached safely</li>
  <li>Retry flows preserve user data integrity</li>
</ul>

<hr>

<h2>10. API Readiness & Integration Strategy</h2>

<p>
The architecture is prepared for future migration to a FastAPI + PostgreSQL backend.
Repository abstraction allows backend replacement without major UI modifications.
</p>

<ul>
  <li>JWT authentication support</li>
  <li>DTO-based parsing</li>
  <li>Repository-to-API migration support</li>
  <li>Request interceptor compatibility</li>
</ul>

<hr>

<h2>11. Known Limitations</h2>

<ul>
  <li>Single mock user authentication</li>
  <li>SharedPreferences not optimized for large structured datasets</li>
  <li>Background sync is simulated</li>
  <li>Notifications are locally mocked only</li>
</ul>

<hr>

<h2>12. Future Engineering Improvements</h2>

<ul>
  <li>flutter_secure_storage integration</li>
  <li>Background retry queues using WorkManager</li>
  <li>GitHub Actions CI/CD pipeline</li>
  <li>Hive/Isar migration for scalable storage</li>
  <li>Production FastAPI backend integration</li>
</ul>

<hr>

<h2>13. AI Usage Summary</h2>

<h4>AI-Assisted Areas</h4>

<ul>
  <li>Initial project scaffolding</li>
  <li>README drafting</li>
  <li>JSON boilerplate generation</li>
  <li>Mock data generation</li>
</ul>

<h4>Manual Engineering Work</h4>

<ul>
  <li>Riverpod state management</li>
  <li>Authentication routing flow</li>
  <li>Offline synchronization logic</li>
  <li>Feature-based architecture</li>
  <li>UI customization and dashboard layout</li>
</ul>

<hr>

<h2>Screenshots</h2>

<p>Add screenshots before submission.</p>

<pre>
assets/screens/dashboard.png
assets/screens/study.png
assets/screens/notes.png
</pre>

<hr>

<h2>Conclusion</h2>

<p>
TOGA was built with a strong focus on scalable Flutter architecture, offline-first workflows,
maintainable state management, and production-oriented engineering practices.
The project demonstrates practical implementation of Riverpod, local caching strategies,
and clean UI separation suitable for real-world mobile application development.
</p>
