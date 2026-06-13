Here is the updated `README.md` file. I have expanded the **Key Features** section to explicitly highlight the live camera capture, the low-memory crash recovery (the production fix we did), and the persistent session/logout management.

```markdown
# Remoteward Feedback App

A Flutter application designed for structured user feedback collection. It features Google Sign-In authentication, local database storage, automated email receipts with attachments, and biometric-secured data export.

## Key Features

* **Authentication & Session Management:** Google Sign-In via Firebase Auth, featuring persistent session retention across app restarts and a secure logout flow via a custom profile dialog.
* **State Management:** BLoC pattern for separation of UI and business logic.
* **Feedback Pipeline:** Multi-step responsive form capturing user details, bug descriptions, and media attachments. Supports both device gallery selection and live camera capture.
* **Resilient Architecture:** Implements native Android lifecycle handling (`retrieveLostData`) to securely recover photos and state if the OS kills the app during a high-memory camera operation.
* **Local Storage:** Offline-first data persistence using Drift (SQLite).
* **Automated Email Receipts:** Background SMTP email dispatch with image attachments using the `mailer` package.
* **Secure Data Export:** CSV generation of database records, protected by native biometric authentication (FaceID/Fingerprint/PIN).
* **Dependency Injection:** Global service locator via `get_it`.

## Tech Stack

| Category | Package/Technology |
| --- | --- |
| **Framework** | Flutter, Dart |
| **State Management** | `flutter_bloc` |
| **Database** | `drift`, `sqlite3_flutter_libs` |
| **Authentication** | `firebase_auth`, `google_sign_in`, `local_auth` |
| **Services** | `mailer`, `csv`, `image_picker` (Gallery & Camera), `path_provider` |
| **Dependency Injection** | `get_it` |
| **UI Components** | `intl_phone_field`, `google_fonts` |
| **Environment Handling** | `flutter_dotenv` |

## Project Structure

The project follows a feature-first architecture combined with a centralized data and service layer.

```text
lib/
├── core/                   # Core utilities and shared components
├── data/
│   ├── models/             # Drift database definitions (database.dart, database.g.dart)
│   └── services/           # External API and system services
│       ├── auth_service.dart
│       ├── biometric_service.dart
│       ├── email_service.dart
│       └── export_service.dart
├── di/                     
│   └── locator.dart        # GetIt dependency injection setup
├── features/               # UI and State management
│   ├── authentication/     # Login UI and AuthBloc
│   ├── export/             # Export related UI
│   └── feedback/           # Feedback pipeline screens and FeedbackBloc
├── firebase_options.dart   # Auto-generated Firebase configuration
└── main.dart               # App entry point, session routing, and global theme

```

## Setup and Installation

### 1. Prerequisites

* Flutter SDK installed.
* A Firebase project configured for Android/iOS with Google Sign-In enabled.
* *(Note: Native camera and photo library permissions are already configured in the respective AndroidManifest.xml and Info.plist files).*

### 2. Environment Variables

This app uses a `.env` file to securely load SMTP credentials for the email service.
Create a file named `.env` in the root directory of the project (same level as `pubspec.yaml`) and add the following keys:

```env
EMAIL_ADDRESS=your_app_email@gmail.com
EMAIL_APP_PASSWORD=your_16_digit_app_password

```

*(Note: If using Gmail, you must generate an "App Password" from your Google Account security settings. Standard passwords will not work).*

### 3. Dependencies and Code Generation

Run the following commands in your terminal to fetch packages and build the necessary Drift database files:

```bash
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs

```

### 4. Run the App

```bash
flutter run

```

```

```
