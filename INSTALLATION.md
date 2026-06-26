# Installation and Deployment Guide

## Prerequisites

Before you begin, ensure you have:

- Flutter SDK 3.0 or higher
- Android Studio or VS Code
- JDK 11 or higher
- A physical Android device or emulator
- Firebase account
- AdMob account

## Installation Steps

### 1. Install Flutter

```bash
# Check if Flutter is installed
flutter --version

# If not installed, download from:
# https://flutter.dev/docs/get-started/install
```

### 2. Clone/Download Project

Place the project in your desired directory.

### 3. Install Dependencies

```bash
# Navigate to project directory
cd "c:\Users\prath\Downloads\MAZHINAOUKRI APK"

# Get dependencies
flutter pub get

# Run code generation for Hive
flutter pub run build_runner build
```

### 4. Configure the App

#### A. Update App Config

Edit `lib/config/app_config.dart`:

```dart
// Website URL
static const String websiteUrl = 'https://mazhinoukri.in';

// App Name
static const String appName = 'Mazhinoukri Jobs';

// AdMob IDs (replace with your actual IDs)
static const String androidAdMobAppId = 'YOUR_APP_ID';
static const String androidBannerAdId = 'YOUR_BANNER_ID';
static const String androidInterstitialAdId = 'YOUR_INTERSTITIAL_ID';
static const String androidNativeAdId = 'YOUR_NATIVE_ID';
static const String androidAppOpenAdId = 'YOUR_APP_OPEN_ID';

// Contact Info
static const String privacyPolicyUrl = '$websiteUrl/privacy-policy';
static const String contactEmail = 'support@mazhinoukri.in';
```

### 5. Set Up Firebase

1. Create Firebase project at [console.firebase.google.com](https://console.firebase.google.com)
2. Add Android app with package name: `com.mazhinoukri.jobs`
3. Download `google-services.json`
4. Place it in `android/app/` directory

See `FIREBASE_SETUP.md` for detailed instructions.

### 6. Set Up AdMob

1. Create AdMob account at [admob.google.com](https://admob.google.com)
2. Create ad units
3. Update IDs in `app_config.dart`

See `ADMOB_SETUP.md` for detailed instructions.

### 7. Update Package Name (Optional)

If you want to use a different package name:

1. Update in `android/app/build.gradle`:
```gradle
defaultConfig {
    applicationId "com.yourcompany.yourapp"
}
```

2. Update in Firebase console
3. Download new `google-services.json`

### 8. Update App Name and Icon

#### Change App Name:
Edit `android/app/src/main/AndroidManifest.xml`:
```xml
android:label="Your App Name"
```

#### Change App Icon:
Replace icons in `android/app/src/main/res/mipmap-*/`:
- Use [App Icon Generator](https://appicon.co/)
- Generate all sizes
- Replace existing `ic_launcher.png` files

## Running the App

### Development Mode

```bash
# Check connected devices
flutter devices

# Run on connected device
flutter run

# Run in release mode
flutter run --release
```

### Build APK for Testing

```bash
# Build APK
flutter build apk --release

# APK will be at: build/app/outputs/flutter-apk/app-release.apk
```

### Build App Bundle for Play Store

```bash
# Build App Bundle
flutter build appbundle --release

# Bundle will be at: build/app/outputs/bundle/release/app-release.aab
```

## Testing Checklist

Before releasing, test:

- [ ] Home screen loads posts
- [ ] Featured slider works
- [ ] Category filtering works
- [ ] Search functionality
- [ ] Post detail screen displays correctly
- [ ] Images load properly
- [ ] Bookmarks save and load
- [ ] Dark mode toggle works
- [ ] Notifications appear (test with Firebase)
- [ ] Ads display correctly
- [ ] Share functionality works
- [ ] External links open in browser
- [ ] Offline mode shows cached data
- [ ] Pull to refresh works
- [ ] Infinite scroll loads more posts

## Publishing to Play Store

### 1. Generate Signing Key

```bash
keytool -genkey -v -keystore ~/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

### 2. Configure Signing

Create `android/key.properties`:

```properties
storePassword=<password>
keyPassword=<password>
keyAlias=upload
storeFile=<path-to-keystore>
```

Update `android/app/build.gradle`:

```gradle
def keystoreProperties = new Properties()
def keystorePropertiesFile = rootProject.file('key.properties')
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(new FileInputStream(keystorePropertiesFile))
}

android {
    signingConfigs {
        release {
            keyAlias keystoreProperties['keyAlias']
            keyPassword keystoreProperties['keyPassword']
            storeFile keystoreProperties['storeFile'] ? file(keystoreProperties['storeFile']) : null
            storePassword keystoreProperties['storePassword']
        }
    }
    buildTypes {
        release {
            signingConfig signingConfigs.release
        }
    }
}
```

### 3. Build Release Bundle

```bash
flutter build appbundle --release
```

### 4. Play Store Submission

1. Create Play Console account
2. Create new app
3. Fill in store listing:
   - Title: Mazhinoukri Jobs
   - Short description
   - Full description
   - Screenshots (min 2)
   - Feature graphic
   - App icon

4. Upload App Bundle
5. Complete content rating questionnaire
6. Set pricing and distribution
7. Submit for review

## Troubleshooting

### Firebase Issues
- Ensure `google-services.json` is in `android/app/`
- Check package name matches
- Verify Firebase is enabled in Google Cloud

### Build Errors
```bash
# Clean build
flutter clean
flutter pub get
flutter build apk
```

### Gradle Issues
- Update Android Studio
- Sync Gradle files
- Check internet connection

### Ad Issues
- Use test ad IDs during development
- Wait 24-48 hours for new apps
- Check AdMob dashboard

## Maintenance

### Update Dependencies

```bash
# Check outdated packages
flutter pub outdated

# Update packages
flutter pub upgrade

# Update Flutter
flutter upgrade
```

### Monitor Performance

- Check Firebase Analytics
- Monitor AdMob revenue
- Review crash reports
- Update content regularly

## Support

For issues:
- Check `README.md`
- Review setup guides
- Contact: support@mazhinoukri.in

## Next Steps

1. Customize colors and branding
2. Add more features
3. Set up WordPress notification automation
4. Configure analytics
5. Plan marketing strategy
