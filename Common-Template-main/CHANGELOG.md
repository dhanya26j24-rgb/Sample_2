# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [a4c70f1] - 2026-12-31 00:02:00 IST

- **Progression**: `5254c7b` --> `2dd3f11` --> `b67d302` --> `d0dc402` --> `a4c70f1`
- **Old Commit Hash**: `d0dc402`
- **New Commit Hash**: `a4c70f1`
- **Timestamp (IST)**: `2026-12-31 00:02:00 IST`
- **Commit Message**: `feat(ui): add global search and analytics dashboard`

### Progression Summary
Added `screens/search/global_search_screen.dart` for live search across schemes and app services with route navigation.
Added `screens/analytics/analytics_dashboard_screen.dart` displaying Saved Schemes, Completed Tasks, Pending Tasks, and Upcoming Deadlines with progress bar and bar chart.
Registered `AppRoutes.search` and `AppRoutes.analytics` in `routing/app_router.dart`.
Verified with `flutter analyze` (0 errors) and `flutter test` (1/1 passed).

### Keylogger Report
No keylogger `.log` file was used for this commit.

---

## [5254c7b] - 2026-12-30 23:50:00 IST

- **Progression**: `8ee4a54` --> `5532722` --> `5254c7b`
- **Old Commit Hash**: `5532722`
- **New Commit Hash**: `5254c7b`
- **Timestamp (IST)**: `2026-12-30 23:50:00 IST`
- **Commit Message**: `feat(tasks): add task completion tracking card and overdue stats`

### Progression Summary
Added `widgets/task_tracking_card.dart` showing completion percentage, progress bar, Pending/Completed/Overdue counts, and upcoming deadlines.
Integrated `TaskTrackingCard` at the top of `screens/tasks/my_tasks_screen.dart`.
Verified with `flutter analyze` (0 errors) and `flutter test` (1/1 passed).

### Keylogger Report
No keylogger `.log` file was used for this commit.

---

## [8ee4a54] - 2026-12-30 23:44:00 IST

- **Progression**: `22812e6` --> `60ab13d` --> `8ee4a54`
- **Old Commit Hash**: `60ab13d`
- **New Commit Hash**: `8ee4a54`
- **Timestamp (IST)**: `2026-12-30 23:44:00 IST`
- **Commit Message**: `feat(tasks): add My Tasks page with CRUD and status filters`

### Progression Summary
Added `models/task_item.dart` (`TaskPriority`, `TaskStatus`, `TaskItem`) and `repositories/task_repository.dart` backed by `LocalStorageService`.
Implemented `screens/tasks/my_tasks_screen.dart` with status filter chips, priority/status badges, add/edit bottom sheet form, and delete action.
Registered `AppRoutes.myTasks` and added the My Tasks action button on `HomeScreen`.
Verified with `flutter analyze` (0 errors) and `flutter test` (1/1 passed).

### Keylogger Report
No keylogger `.log` file was used for this commit.

---

## [22812e6] - 2026-12-30 23:31:00 IST

- **Progression**: `0de011a` --> `8818def` --> `22812e6`
- **Old Commit Hash**: `8818def`
- **New Commit Hash**: `22812e6`
- **Timestamp (IST)**: `2026-12-30 23:31:00 IST`
- **Commit Message**: `feat(calendar): add persistent personal calendar events CRUD`

### Progression Summary
Added `models/personal_event.dart` with JSON serialization and `repositories/personal_event_repository.dart` backed by `LocalStorageService`.
Implemented `screens/calendar/personal_events_screen.dart` for viewing, adding, editing, and deleting events with date, time, and category.
Registered `AppRoutes.personalEvents` and added the My Events action button on `GovernmentCalendarScreen`.
Verified with `flutter analyze` (0 errors) and `flutter test` (1/1 passed).

### Keylogger Report
No keylogger `.log` file was used for this commit.

---

## [0de011a] - 2026-12-30 23:27:00 IST

- **Progression**: `c1a2a68` --> `fb01c40` --> `0de011a`
- **Old Commit Hash**: `fb01c40`
- **New Commit Hash**: `0de011a`
- **Timestamp (IST)**: `2026-12-30 23:27:00 IST`
- **Commit Message**: `feat(calendar): add interactive government scheme calendar`

### Progression Summary
Added `models/calendar_event.dart` and `services/calendar_service.dart` with opening, closing, renewal, and milestone events.
Implemented `screens/calendar/government_calendar_screen.dart` with monthly navigation, color-coded day indicators, selection filtering, and legend.
Registered `AppRoutes.calendar` and wired the calendar action button on `HomeScreen`.
Verified with `flutter analyze` (0 errors) and `flutter test` (1/1 passed).

### Keylogger Report
No keylogger `.log` file was used for this commit.

---

## [c1a2a68] - 2026-12-30 23:22:00 IST

- **Progression**: `a59b08d` --> `597d467` --> `c1a2a68`
- **Old Commit Hash**: `597d467`
- **New Commit Hash**: `c1a2a68`
- **Timestamp (IST)**: `2026-12-30 23:22:00 IST`
- **Commit Message**: `feat(ui): add step-by-step application guide with checklists`

### Progression Summary
Added `screens/schemes/application_guide_screen.dart` with interactive completion checklists for Eligibility, Required Documents, and Application Steps.
Added progress indicator banner, completion state, and checklist reset action.
Wired `AppRoutes.applicationGuide` in `routing/app_router.dart` and added navigation button on `SchemeDetailsScreen`.
Verified with `flutter analyze` (0 errors) and `flutter test` (1/1 passed).

### Keylogger Report
No keylogger `.log` file was used for this commit.

---

## [a59b08d] - 2026-12-30 23:12:00 IST

- **Progression**: `fb9b526` --> `cda0a6e` --> `a59b08d`
- **Old Commit Hash**: `cda0a6e`
- **New Commit Hash**: `a59b08d`
- **Timestamp (IST)**: `2026-12-30 23:12:00 IST`
- **Commit Message**: `feat(ui): add scheme details screen with full section cards`

### Progression Summary
Added `models/scheme_model.dart` and `services/scheme_service.dart` with sample government scheme data.
Implemented `screens/schemes/scheme_details_screen.dart` displaying Overview, Eligibility, Benefits, Required Documents, Application Procedures, Important Dates, and Official Link.
Registered `AppRoutes.schemeDetails` in `routing/app_router.dart`.
Verified with `flutter analyze` (0 errors) and `flutter test` (1/1 passed).

### Keylogger Report
No keylogger `.log` file was used for this commit.

---

## [fb9b526] - 2026-12-30 23:11:00 IST

- **Progression**: `f62af56` --> `dc8ee25` --> `fb9b526`
- **Old Commit Hash**: `dc8ee25`
- **New Commit Hash**: `fb9b526`
- **Timestamp (IST)**: `2026-12-30 23:11:00 IST`
- **Commit Message**: `feat(db): add sqlite user storage with salted sha256 password hashing`

### Progression Summary
Added `sqflite`, `path`, and `crypto` dependencies to `pubspec.yaml`.
Implemented `storage/password_hasher.dart` (salted SHA-256) and `storage/user_database.dart` (SQLite `users` table with CRUD operations).
Updated `AuthenticationService` to persist and verify users through `UserDatabase` and `PasswordHasher`.
Verified with `flutter analyze` (0 errors) and `flutter test` (1/1 passed).

### Keylogger Report
No keylogger `.log` file was used for this commit.

---

## [f62af56] - 2026-12-30 22:59:00 IST

- **Progression**: `f68a221` --> `da59079` --> `f62af56`
- **Old Commit Hash**: `da59079`
- **New Commit Hash**: `f62af56`
- **Timestamp (IST)**: `2026-12-30 22:59:00 IST`
- **Commit Message**: `feat(auth): implement AuthenticationService with duplicate checks`

### Progression Summary
Added `models/user_model.dart` with JSON serialization and `services/authentication_service.dart` with `register()` and `login()`.
Enforced field validation, case-insensitive duplicate username/email prevention, and typed `AuthException` error handling.
Wired `LoginScreen` and `RegisterScreen` to `AuthenticationService` with real feedback messages.
Verified with `flutter analyze` (0 errors) and `flutter test` (1/1 passed).

### Keylogger Report
No keylogger `.log` file was used for this commit.

---

## [f68a221] - 2026-12-30 22:53:00 IST

- **Progression**: `b97573d` --> `c202060` --> `f68a221`
- **Old Commit Hash**: `c202060`
- **New Commit Hash**: `f68a221`
- **Timestamp (IST)**: `2026-12-30 22:53:00 IST`
- **Commit Message**: `feat(auth): add login screen with remember me and forgot password`

### Progression Summary
Implemented `screens/auth/login_screen.dart` with username and password fields, visibility toggle, and shared `Validators` checks.
Added Remember Me checkbox, Forgot Password dialog, Login navigation to `AppRoutes.home`, and Register link.
Verified with `flutter analyze` (0 errors) and `flutter test` (1/1 passed).

### Keylogger Report
No keylogger `.log` file was used for this commit.

---

## [b97573d] - 2026-12-30 22:45:00 IST

- **Progression**: `8ca9172` --> `2a0eac8` --> `f7baccb` --> `ec8d21e` --> `7558788` --> `b97573d`
- **Old Commit Hash**: `7558788`
- **New Commit Hash**: `b97573d`
- **Timestamp (IST)**: `2026-12-30 22:45:00 IST`
- **Commit Message**: `feat(auth): add registration screen with field validation`

### Progression Summary
Added `core/utils/validators.dart` with reusable validators for name, username, email, phone, password, and confirm password.
Implemented `screens/auth/register_screen.dart` with all six registration fields, password visibility toggles, form validation, and navigation to Login.
Verified with `flutter analyze` (0 errors) and `flutter test` (1/1 passed).

### Keylogger Report
No keylogger `.log` file was used for this commit.

---

## [8ca9172] - 2026-12-30 22:30:00 IST

- **Progression**: `1837485` --> `aab3ca4` --> `8ca9172`
- **Old Commit Hash**: `aab3ca4`
- **New Commit Hash**: `8ca9172`
- **Timestamp (IST)**: `2026-12-30 22:30:00 IST`
- **Commit Message**: `refactor(architecture): organize scheduva into layered folders`

### Progression Summary
Added `storage/local_storage_service.dart`, `services/schedule_service.dart`, `repositories/schedule_repository.dart`, `providers/schedule_provider.dart`, and `routing/app_router.dart`.
Added JSON serialization (`toMap`, `fromMap`, `toJson`, `fromJson`) to `ScheduleItem` and extracted `ProgressSummaryCard` into `widgets/`.
Updated `HomeScreen` and `ScheduvaApp` to use `ScheduleProvider` with `ListenableBuilder` and centralized named routing.
Verified with `flutter analyze` (0 errors) and `flutter test` (1/1 passed).

### Keylogger Report
No keylogger `.log` file was used for this commit.

---

## [1837485] - 2026-12-30 22:20:00 IST

- **Progression**: `None (Initial Commit)` --> `1837485`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `1837485`
- **Timestamp (IST)**: `2026-12-30 22:20:00 IST`
- **Commit Message**: `feat(setup): initialize scheduva flutter project with home screen`

### Progression Summary
Scaffolded the Scheduva Flutter project (`com.example.scheduva`) inside `Common-Template-main/Source-Code/` with Android and web support.
Organized `lib/` into `app/`, `core/constants/`, `core/theme/`, `models/`, `screens/home/`, and `widgets/`.
Added `intl` and `shared_preferences` dependencies and implemented a Material 3 light/dark `HomeScreen` with daily progress and sample schedule items.
Verified with `flutter analyze` (0 errors) and `flutter test` (1/1 passed).

### Keylogger Report
No keylogger `.log` file was used for this commit.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
