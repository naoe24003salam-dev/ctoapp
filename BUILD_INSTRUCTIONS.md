# BalanceFlow - Build Instructions

## Prerequisites

- Flutter SDK 3.10.8 or higher
- Android SDK with API level 21 or higher
- Java JDK 11 or higher

## Setup

1. Clone the repository
```bash
git clone <repository-url>
cd balance_flow
```

2. Install dependencies
```bash
flutter pub get
```

3. Verify Flutter setup
```bash
flutter doctor
```

## Development Build

### Android
```bash
# Run on connected device/emulator
flutter run

# Run in debug mode
flutter run --debug

# Run in release mode (faster)
flutter run --release
```

## Production Build

### Build APK (for testing)
```bash
flutter build apk --release
```
APK will be located at: `build/app/outputs/flutter-apk/app-release.apk`

### Build App Bundle (for Play Store)
```bash
flutter build appbundle --release
```
App Bundle will be located at: `build/app/outputs/bundle/release/app-release.aab`

## Signing the App (for Play Store)

1. Generate a keystore
```bash
keytool -genkey -v -keystore balance-flow-key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias balance-flow
```

2. Create `android/key.properties`
```properties
storePassword=<your-store-password>
keyPassword=<your-key-password>
keyAlias=balance-flow
storeFile=<path-to>/balance-flow-key.jks
```

3. Update `android/app/build.gradle` (signing config already set up)

4. Build signed App Bundle
```bash
flutter build appbundle --release
```

## Testing

```bash
# Run unit tests
flutter test

# Run widget tests
flutter test test/widget_test.dart

# Run integration tests
flutter drive --target=test_driver/app.dart
```

## Code Quality

### Analyze code
```bash
flutter analyze
```

### Format code
```bash
flutter format lib/
```

### Check outdated packages
```bash
flutter pub outdated
```

## Clean Build

If you encounter build issues:
```bash
flutter clean
flutter pub get
flutter build appbundle --release
```

## Build Variants

### Debug Build
- Includes debug symbols
- Hot reload enabled
- Larger file size
```bash
flutter build apk --debug
```

### Profile Build
- Performance profiling enabled
- Some optimizations
```bash
flutter build apk --profile
```

### Release Build
- Fully optimized
- Smallest file size
- No debug symbols
```bash
flutter build apk --release
```

## Platform-Specific Builds

### Android Only
```bash
flutter build apk --release --target-platform android-arm,android-arm64,android-x64
```

### Split APKs by ABI
```bash
flutter build apk --release --split-per-abi
```
This creates separate APKs for each architecture, reducing individual APK size.

## Deployment

### Google Play Store
1. Build App Bundle (AAB)
2. Sign with release keystore
3. Upload to Play Console
4. Fill in store listing details
5. Submit for review

```bash
# Build for Play Store
flutter build appbundle --release
```

## App Size Optimization

View app size breakdown:
```bash
flutter build apk --analyze-size
flutter build appbundle --analyze-size
```

## Troubleshooting

### Gradle Issues
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
```

### Package Conflicts
```bash
flutter pub cache repair
flutter pub get
```

### Build Failures
1. Check Flutter version: `flutter --version`
2. Update Flutter: `flutter upgrade`
3. Clean project: `flutter clean`
4. Reinstall dependencies: `flutter pub get`
5. Check Android SDK: `flutter doctor`

## Performance

### Measure Performance
```bash
flutter run --profile --trace-startup
```

### Check APK/AAB Size
```bash
ls -lh build/app/outputs/flutter-apk/app-release.apk
ls -lh build/app/outputs/bundle/release/app-release.aab
```

## Version Management

Update version in `pubspec.yaml`:
```yaml
version: 1.0.0+1
```
Format: `MAJOR.MINOR.PATCH+BUILD_NUMBER`

## Environment Variables

No environment variables required - app is 100% offline and self-contained.

## Database

- SQLite database stored locally on device
- No migrations required for initial version
- Data automatically persists between app sessions

## Assets

App uses minimal assets:
- No images required (uses icons from material design)
- No custom fonts (uses Google Fonts fetched on-demand)

## Play Store Readiness Checklist

- [ ] Version number updated
- [ ] App signed with release keystore
- [ ] App Bundle (.aab) generated
- [ ] Screenshots prepared (minimum 2, recommended 8)
- [ ] Feature graphic created (1024x500)
- [ ] App icon created (512x512)
- [ ] Privacy policy prepared
- [ ] Store listing content ready
- [ ] Content rating completed
- [ ] Pricing and distribution set
- [ ] Release notes written

## Support

For issues or questions:
- Check documentation in `/docs`
- Review error logs: `flutter logs`
- Enable verbose logging: `flutter run -v`
