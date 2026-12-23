# Skills For Kids (Flutter)

Mobile app built with Flutter + Firebase for child profiles, exams, and evaluation flows.

## Tech Stack

- Flutter (Dart)
- Firebase Auth
- Cloud Firestore
- Firebase Storage
- GetX

## Prerequisites

- Flutter SDK installed (`flutter --version`)
- Android Studio or VS Code with Flutter plugins
- A Firebase project you control

## Project Setup

1. Install packages:
```bash
flutter pub get
```

2. Create Firebase config files from examples.

Windows (PowerShell):
```powershell
Copy-Item android/app/google-services.json.example android/app/google-services.json
Copy-Item firebase.json.example firebase.json
```

macOS / Linux:
```bash
cp android/app/google-services.json.example android/app/google-services.json
cp firebase.json.example firebase.json
```

3. Configure Firebase values:
- Replace placeholders in `lib/firebase_options.dart`.
- Replace placeholders in `android/app/google-services.json`.
- Optionally run FlutterFire CLI to regenerate both files:
```bash
flutterfire configure --platforms=android --out=lib/firebase_options.dart
```

4. Run the app:
```bash
flutter run
```

## Quality Checks

```bash
flutter analyze
flutter test
```

## Repository Notes

- Real Firebase project values are intentionally excluded from git.
- Keep your local `android/app/google-services.json` and `firebase.json` untracked.
- If this repo was private before, rotate Firebase keys/project config and update app restrictions in Google Cloud Console.

## Suggested Structure

- `lib/auth` authentication screens/controllers
- `lib/child_data` child profile/data flows
- `lib/exams` exams list and exam state
- `lib/question_page` question rendering and answer handling
- `lib/evaluation*` evaluation results/info
- `lib/profile` user profile management
- `lib/settings` account/settings screens
