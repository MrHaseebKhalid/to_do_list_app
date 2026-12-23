<p align="center">
  <img src="assets/to_do_list.png" alt="To-Do List app icon" width="96" />
</p>

<h1 align="center">To-Do List</h1>

<p align="center">
  A Flutter task manager with search, a separate completed list, and light, dark or system themes.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/State-Provider-FF8A3D?style=flat-square" alt="Provider" />
  <img src="https://img.shields.io/badge/Status-Complete-0A0A0B?style=flat-square" alt="Status: complete" />
</p>

---

## Overview

My third Flutter app, and the first one where all app state lives in a single `ChangeNotifier` (`TaskProvider`). Tasks, completed tasks, search results and the chosen theme are all managed in one place and shared across screens with `provider`.

## Features

- **Manage tasks**: add, view, edit and delete tasks from validated dialogs.
- **Complete and undo**: tick a task to move it to the Completed section, and untick it to bring it back.
- **Search**: filter both open and completed tasks as you type.
- **Bulk clear**: delete every task in a section with one tap.
- **Themes**: pick Light, Dark or System from Settings, and the whole app updates instantly.
- **Settings and About**: a settings page with theme selection and app info.
- **Branded launch**: custom launcher icon and native splash screen.

## Tech stack

| Layer | Technology |
| :--- | :--- |
| Framework | Flutter (Dart SDK `^3.8.1`) |
| State management | `provider` (`ChangeNotifier` + `Selector`) |
| UI | `velocity_x`, `google_fonts` |
| Branding | `flutter_launcher_icons`, `flutter_native_splash` |

## Project structure

```text
lib/
├── backend/     # TaskProvider: tasks, completed tasks, search and theme state
├── pages/       # Main task list and Settings screens
├── utils/       # Routes and light/dark themes
└── Widgets/     # Header, search bar, task list, FAB and dialogs
```

## Run it locally

You need the [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.32 or later) and an emulator or a connected device.

```bash
git clone https://github.com/MrHaseebKhalid/to_do_list_app.git
cd to_do_list_app
flutter pub get
flutter run
```

## Status

Complete. Built in 2025 while learning Flutter state management. Tasks are kept in memory, so they reset when the app closes; adding local storage (Hive or `shared_preferences`) is the natural next step.

## Author

**Haseeb Khalid** · [mrhaseebkhalid.com](https://mrhaseebkhalid.com) · [GitHub](https://github.com/MrHaseebKhalid) · [LinkedIn](https://linkedin.com/in/mrhaseebkhalid)
