# DigiHealth Flutter App

A modern, beautiful Flutter application for the DigiHealth Integrated Digital Healthcare System.

## Features

- **Patient App**: Find doctors, book appointments, video/chat consultations, prescriptions, health records, lab/imaging orders, home care, emergency
- **Doctor App**: Dashboard, patient management, consultations, prescriptions, schedule, profile
- **Modern UI**: Material 3 with custom DigiHealth design system (Ember, Ocean, Forest, Violet, Graphite palettes)
- **Dark/Light Mode**: System-aware with manual toggle
- **Multi-language**: English, Amharic, Afan Oromo, Tigrinya
- **Offline-first**: Drift local database with sync
- **Biometric Auth**: Fingerprint/Face ID support
- **Real-time**: WebSocket for chat, FCM for push notifications

## Architecture

```
lib/
├── core/           # Theme, routing, constants, providers
├── data/           # Repositories, API client, local DB
├── domain/         # Models, entities, use cases
├── presentation/   # UI screens (auth, patient, doctor, shared)
└── main.dart       # App entry point
```

## Getting Started

### Prerequisites

- Flutter SDK 3.19+
- Dart 3.3+
- Android Studio / VS Code
- Django backend running on `http://localhost:8000`

### Installation

```bash
cd digihealth_flutter
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
flutter run
```

### Configuration

Update `lib/core/constants/app_constants.dart` for your backend URL:
```dart
static const String apiBaseUrl = 'http://10.0.2.2:8000/api'; // Android emulator
// static const String apiBaseUrl = 'http://localhost:8000/api'; // iOS simulator
```

## Design System

### Color Palettes
- **Ember** (Default): Teal, Blue, Coral
- **Ocean**: Blue, Teal, Purple
- **Forest**: Green, Blue, Purple
- **Violet**: Purple, Teal, Pink
- **Graphite**: Dark Blue, Teal, Purple

### Typography
- **Headings**: Fraunces (serif)
- **Body**: Plus Jakarta Sans

### Components
- Custom Material 3 theme with DigiHealth colors
- Consistent spacing, border radius, shadows
- Animated transitions and micro-interactions

## API Integration

The app connects to the Django REST API at `/api/` with:
- JWT Authentication (access/refresh tokens)
- Role-based access control
- OpenAPI/Swagger documentation at `/api/docs/`

## State Management

- **Riverpod** for dependency injection and state
- **Freezed** for immutable data models
- **Retrofit** for type-safe API calls

## Local Database

- **Drift** (SQLite) for offline-first storage
- Automatic sync when online

## Testing

```bash
flutter test
flutter analyze
```

## Build

```bash
# Android
flutter build apk --release
flutter build appbundle --release

# iOS
flutter build ios --release
```

## Project Structure Details

### Core Layer
- `theme/` - Material 3 theme with 5 color palettes
- `routing/` - GoRouter with auth guards
- `providers/` - Riverpod providers for theme, auth, language
- `constants/` - App constants and configuration

### Data Layer
- `api/` - Dio client with interceptors
- `repositories/` - Auth, appointments, prescriptions, etc.
- `local/` - Drift database, secure storage

### Domain Layer
- `models/` - Freezed models with JSON serialization
- `usecases/` - Business logic (optional)

### Presentation Layer
- `auth/` - Login, register, onboarding, biometric
- `patient/` - Dashboard, doctors, appointments, prescriptions, health record, lab, imaging, homecare, emergency, notifications, settings
- `doctor/` - Dashboard, patients, consultations, prescriptions, schedule, profile
- `shared/` - Splash, common widgets

## License

Proprietary - DigiHealth Integrated Digital Healthcare System