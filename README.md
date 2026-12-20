# Smart Attendance QR

An unpublished Flutter portfolio project by **M Sohail Abbas Kalyar** (Sargodha, Pakistan).
This is a complete starter app with sample data and in-memory state. It is **not
published on the Play Store** and has no backend — data resets when the app restarts.

## Problem

Taking attendance for large classes in Pakistani schools and colleges takes valuable teaching time, and paper registers make percentage calculations slow at month end.

## Features

- Class dashboard: total students, present, absent and attendance percentage
- Session attendance code display with regenerate button
- Simulated code entry: enter session code plus roll number to mark present
- Search students by name or roll number
- Filter chips: All, Present, Absent
- Add and edit students with validation
- Mark all present and reset attendance actions
- Per-student attendance percentage in the detail sheet
- Material 3 design with light and dark mode

## Screenshots

Screenshots to be added after running on a device.

## Tech Stack

- Flutter
- Dart
- Material 3 (seed-colour theme, light and dark mode)

No external packages beyond Flutter itself and `cupertino_icons`.

## How to Run

```bash
flutter pub get
flutter run
```

## Project Structure

```text
lib/main.dart                  Complete app (UI, sample data, state)
test/widget_test.dart          Basic widget test
docs/VIBE_CODING_NOTES.md      Extension prompts and manual test checklist
```

## Roadmap

- Real QR scanning with a camera package
- Local database with Drift for attendance history
- Monthly attendance report per student
- Urdu localisation
- Parent SMS/WhatsApp summary export

## Author

**M Sohail Abbas Kalyar** — Computer Science Teacher & Lab In-Charge,
Flutter/Dart Developer, MS IT in progress (Quantum-Safe Cybersecurity), Sargodha.

- Email: muhammad.sohail.abbas.kalyar@gmail.com
- LinkedIn: https://www.linkedin.com/in/msohailabbaskalyar/
- Medium: https://medium.com/@msohailabbaskalyar
