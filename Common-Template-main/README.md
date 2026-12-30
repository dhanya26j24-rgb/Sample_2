# Scheduva

A modern government-services scheduling and citizen productivity mobile application built with **Flutter** and **Material 3**.

---

## Features

- **Government-Services Theme:** Clean navy blue (`#0B2545`), white, and light blue (`#4A90D9` / `#E8F1FB`) design system with light & dark mode support.
- **Splash & Welcome Flow:** Animated splash screen with logo, tagline, loading spinner, and a branded Welcome screen with Login/Register navigation.
- **Authentication:**
  - Full Registration form (name, username, email, phone, password, confirm password) with field validation and visibility toggles.
  - Login screen with validation, **Remember Me**, **Forgot Password** dialog, and visibility toggle.
  - `AuthenticationService` with duplicate username/email prevention and typed error handling.
- **SQLite User Storage:** Persistent `users` table via `sqflite` with **salted SHA-256** password hashing (`PasswordHasher`).
- **Scheme Details & Application Guide:** Structured overview, eligibility, benefits, required documents, application steps, important dates, official links, and interactive completion checklists.
- **Government Calendar:** Interactive monthly calendar displaying opening, closing, renewal, and milestone dates with color-coded indicators and day filtering.
- **Personal Calendar Events:** Full CRUD (add, edit, delete, view) with title, description, date, time, and category persisted locally.
- **My Tasks & Task Tracking:** Task CRUD with due date, priority, status filters, completion percentage, progress bar, **Pending / Completed / Overdue** counts, and upcoming deadlines.
- **In-App Notifications:** Alerts for scheme deadlines, calendar events, and pending tasks with **Mark Read**, **Mark All Read**, and **Delete** support.
- **Favourites & Documents:** Save favourite schemes and track required application documents with custom document support.
- **Global Search & Analytics Dashboard:** Live search across schemes and services, plus a personalized analytics dashboard with metric cards, progress bar, and activity bar chart.

---

## Technologies & Packages

- **Framework:** Flutter (Material 3)
- **Language:** Dart
- **Local Database:** `sqflite`, `path`
- **Security / Hashing:** `crypto` (salted SHA-256)
- **Preferences Storage:** `shared_preferences`
- **Formatting:** `intl`
- **Testing:** `flutter_test`

---

## Project Architecture

All application code lives under `Common-Template-main/Source-Code/lib/`:

```text
lib/
├── main.dart                     # Entry point
├── app/
│   └── app.dart                  # Root MaterialApp with theme & routing
├── core/
│   ├── constants/
│   │   └── app_constants.dart    # App name & tagline
│   ├── theme/
│   │   └── app_theme.dart        # Navy / white / light-blue Material 3 theme
│   └── utils/
│       └── validators.dart       # Shared form validators
├── models/                       # Data models (JSON/Map serialization)
│   ├── app_notification.dart
│   ├── calendar_event.dart
│   ├── personal_event.dart
│   ├── schedule_item.dart
│   ├── scheme_model.dart
│   ├── task_item.dart
│   └── user_model.dart
├── providers/
│   └── schedule_provider.dart    # ChangeNotifier state management
├── repositories/                 # Persistence layer
│   ├── personal_event_repository.dart
│   ├── schedule_repository.dart
│   └── task_repository.dart
├── routing/
│   └── app_router.dart           # Centralized named routes
├── screens/                      # UI screens grouped by feature
│   ├── analytics/
│   ├── auth/
│   ├── calendar/
│   ├── favorites/
│   ├── home/
│   ├── notifications/
│   ├── schemes/
│   ├── search/
│   ├── splash/
│   ├── tasks/
│   └── welcome/
├── services/                     # Business logic & sample data services
│   ├── authentication_service.dart
│   ├── calendar_service.dart
│   ├── notification_service.dart
│   ├── schedule_service.dart
│   └── scheme_service.dart
├── storage/                      # SQLite DB, password hashing & preferences
│   ├── local_storage_service.dart
│   ├── password_hasher.dart
│   └── user_database.dart
└── widgets/                      # Reusable UI components
    ├── progress_summary_card.dart
    ├── schedule_card.dart
    └── task_tracking_card.dart
```

---

## Database Schema

SQLite database: `scheduva_users.db`

| Column | Type | Constraints |
|---|---|---|
| `id` | `INTEGER` | `PRIMARY KEY AUTOINCREMENT` |
| `name` | `TEXT` | `NOT NULL` |
| `username` | `TEXT` | `NOT NULL UNIQUE COLLATE NOCASE` |
| `email` | `TEXT` | `NOT NULL UNIQUE COLLATE NOCASE` |
| `phone` | `TEXT` | `NOT NULL` |
| `password_hash` | `TEXT` | `NOT NULL` (`salt:sha256_hash`) |
| `created_at` | `TEXT` | `NOT NULL` (ISO-8601) |

---

## Technical Flow

```mermaid
flowchart TD
    Splash["SplashScreen"] --> Welcome["WelcomeScreen"]
    Welcome --> Login["LoginScreen"]
    Welcome --> Register["RegisterScreen"]
    Register --> AuthSvc["AuthenticationService"]
    Login --> AuthSvc
    AuthSvc --> DB["UserDatabase (SQLite) + PasswordHasher"]
    Login --> Home["HomeScreen"]
    Home --> Tasks["MyTasksScreen + TaskTrackingCard"]
    Home --> Calendar["GovernmentCalendarScreen"]
    Calendar --> PersonalEvents["PersonalEventsScreen"]
    Home --> Notifications["NotificationsScreen"]
    Home --> Search["GlobalSearchScreen"]
    Search --> SchemeDetails["SchemeDetailsScreen"]
    SchemeDetails --> Guide["ApplicationGuideScreen"]
    Search --> FavDocs["FavouritesDocumentsScreen"]
    Search --> Analytics["AnalyticsDashboardScreen"]
```

---

## Setup & Commands

```powershell
cd Common-Template-main\Source-Code

# Install dependencies
flutter pub get

# Format code
dart format .

# Static analysis
flutter analyze

# Run all tests
flutter test

# Run on Chrome (web preview)
flutter run -d chrome --web-port=8080

# Run on connected Android device / emulator
flutter run
```
