# Flutter App

Flutter project with Firebase, Riverpod, Geolocator & Google Maps.

## Setup

### 1. Flutter (FVM)
```bash
fvm use 3.41.0
fvm flutter pub get
```

### 2. Firebase
```bash
dart run flutterfire_cli:flutterfire configure
```
This generates:
- `android/app/google-services.json`
- `ios/Runner/GoogleService-Info.plist`
- `lib/firebase_options.dart`

### 3. Google Maps API Key
- Get API key from [Google Cloud Console](https://console.cloud.google.com/)
- Enable: Maps SDK for Android, Maps SDK for iOS
- Replace `YOUR_GOOGLE_MAPS_API_KEY` in:
  - `android/app/src/main/AndroidManifest.xml`
  - `ios/Runner/Info.plist`

## Dependencies
- **flutter_riverpod** - State management
- **firebase_core, cloud_firestore, firebase_auth, firebase_messaging, firebase_storage** - Firebase
- **geolocator** - Location services
- **google_maps_flutter** - Maps

## Run
```bash
fvm flutter run
```
