# Mazhinoukri Jobs App

A modern Flutter application for WordPress-based government jobs portal.

## Features

- 🔄 Auto-sync with WordPress REST API
- 🔔 Push notifications for new posts
- 🌙 Dark/Light mode
- 📱 Material 3 design
- 💾 Offline reading
- 🎯 AdMob integration
- 🔍 Fast search
- 📊 Category filtering
- 🔖 Bookmark articles
- 🚀 Optimized performance

## Prerequisites

- Flutter SDK (3.0 or higher)
- Android Studio / VS Code
- Firebase account
- AdMob account

## Installation

1. Clone this repository
2. Run `flutter pub get`
3. Configure `lib/config/app_config.dart`
4. Set up Firebase (see Firebase Setup below)
5. Run `flutter run`

## Configuration

Edit `lib/config/app_config.dart`:

```dart
static const String websiteUrl = 'https://mazhinoukri.in';
static const String appName = 'Mazhinoukri Jobs';
// ... other configs
```

## Firebase Setup

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Create a new project
3. Add Android app
4. Download `google-services.json` to `android/app/`
5. Enable Cloud Messaging

## AdMob Setup

1. Create AdMob account
2. Create ad units
3. Add IDs to `app_config.dart`

## Build APK

```bash
flutter build apk --release
```

## Folder Structure

```
lib/
├── config/          # App configuration
├── core/            # Core utilities
├── data/            # Data layer (API, models)
├── presentation/    # UI layer
├── services/        # Services (notifications, ads)
└── main.dart        # Entry point
```

## Support

For issues, contact: support@mazhinoukri.in
