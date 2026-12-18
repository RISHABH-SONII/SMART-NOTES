# Smart Notes

> An offline-first Flutter note-taking app built with Clean Architecture, BLoC/Cubit state management, and local SQLite persistence.

---

## Why Smart Notes?

Most note apps either lock your thoughts behind accounts and cloud sync or feel cluttered when you just want to capture an idea quickly. **Smart Notes** is built to be:

- **Offline-First & Fast** — All notes live locally on your device in SQLite (`SmartNotes.db`), so creating, searching, and reading notes works instantly with zero network dependency.
- **Structured Yet Lightweight** — Organize notes with short descriptions, tags, priority levels, and favorites without heavy setup.
- **Readable & Focused** — Crafted with Material 3, custom `Syne` + `DM Sans` typography, and an adaptive Dark/Light theme.
- **Cleanly Architected** — Structured around Clean Architecture (`domain`, `data`, `presentation`) with `get_it` dependency injection and `flutter_bloc` (`Cubit`) so features stay modular and testable.

---

## Features

- **Onboarding Flow** — Branded welcome screen introducing the app before entering the main workspace.
- **Home Feed & Pagination** — Pull-to-refresh notes list featuring your latest note at the top, a pending-summary indicator, and automatic infinite scroll pagination (10 notes per page).
- **Create, Edit & Delete Notes** — Full CRUD support with:
  - Title, description, and body content
  - Custom tags
  - Priority levels (`High`, `Medium`, `Low`)
  - Confirmation dialog before deletion
- **AI Summary Generation** — On-demand simulated AI summarization (`GenerateAiSummary`) that generates and persists a concise summary for any note.
- **Instant Local Search** — Search across note titles, descriptions, content, and tags directly against SQLite.
- **Favorites** — Star/unstar notes and access them in a dedicated Favorites tab.
- **Light & Dark Mode** — Switch seamlessly between Dark Mode (default) and Light Mode from the Settings tab.
- **Settings** — Manage theme preferences, view offline SQLite storage status, and trigger simulated cloud sync feedback.

---

## Tech Stack

| Layer / Purpose | Package / Tool |
| :--- | :--- |
| **Framework** | Flutter (Material 3) |
| **Language** | Dart (`^3.9.0`) |
| **State Management** | [`flutter_bloc`](https://pub.dev/packages/flutter_bloc), [`equatable`](https://pub.dev/packages/equatable) |
| **Dependency Injection** | [`get_it`](https://pub.dev/packages/get_it) |
| **Local Database** | [`sqflite`](https://pub.dev/packages/sqflite), [`path`](https://pub.dev/packages/path) |
| **Typography & UI** | [`google_fonts`](https://pub.dev/packages/google_fonts) (`Syne`, `DM Sans`), [`cupertino_icons`](https://pub.dev/packages/cupertino_icons) |
| **ID Generation** | [`uuid`](https://pub.dev/packages/uuid) |

---

## Project Structure

```text
lib/
├── core/
│   ├── database/          # SQLite DatabaseHelper (SmartNotes.db)
│   ├── di/                # get_it service locator setup
│   ├── error/             # Failure definitions
│   ├── theme/             # ThemeCubit for Light/Dark mode switching
│   └── usecases/          # Base UseCase contract
├── features/
│   └── notes/
│       ├── data/          # NoteModel, NotesLocalDataSource, NotesRepositoryImpl
│       ├── domain/        # Note entity, NotesRepository contract, note use cases
│       └── presentation/  # NotesCubit & NotesState
├── screens/               # Onboarding, MainSkeleton, Home, Search, Favorites,
│                          # NoteDetail, CreateEditNote, Settings
├── theme/                 # AppTheme colors, gradients, and Material 3 themes
├── widgets/               # Reusable UI components (e.g., DeleteDialog)
└── main.dart              # App entry point & MultiBlocProvider setup
```

---

## Getting Started

### Prerequisites

- **Flutter SDK** (via [FVM](https://fvm.app/) or local Flutter installation)
- **Dart SDK** `^3.9.0`
- An iOS Simulator, Android Emulator, or connected physical device

### Installation & Running

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd smart_notes
   ```

2. **Install dependencies**
   ```bash
   fvm flutter pub get
   ```
   *(If you are not using FVM, run `flutter pub get`.)*

3. **Run the app**
   ```bash
   fvm flutter run
   ```

4. **Run tests**
   ```bash
   fvm flutter test
   ```

---

## Download APK (Preview & Review)

Want to try Smart Notes on an Android device without building from source? Download the release APK below:

- [**Download Smart Notes APK (Google Drive)**](https://drive.google.com/file/d/15OTDdElqpFbaxnAofZd6mqR41C2lNqP5/view?usp=sharing)

---

## Architecture Overview

Smart Notes follows a **Clean Architecture** separation of concerns:

1. **Domain Layer** — Pure Dart `Note` entity, `NotesRepository` interface, and single-purpose use cases (`GetNotes`, `SaveNote`, `DeleteNote`, `GetFavoriteNotes`, `SearchNotes`, `GenerateAiSummary`).
2. **Data Layer** — `NoteModel` serialization and `NotesLocalDataSourceImpl` backed by `sqflite` (`notes` table), exposed through `NotesRepositoryImpl`.
3. **Presentation Layer** — `NotesCubit` orchestrates pagination, CRUD operations, search, favorites, and AI summary generation, while `ThemeCubit` manages Light/Dark `ThemeMode` across all screens.
