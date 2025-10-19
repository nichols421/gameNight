# Firebase Setup Guide for Game Night

This guide will help you configure Firebase for the Game Night application.

## Prerequisites

Before you begin, make sure you have:
- A Firebase account (create one at [firebase.google.com](https://firebase.google.com))
- Node.js and npm installed
- Flutter SDK installed

## Step 1: Install Firebase CLI

```bash
npm install -g firebase-tools
```

## Step 2: Install FlutterFire CLI

```bash
dart pub global activate flutterfire_cli
```

Make sure the pub global bin directory is in your PATH.

## Step 3: Login to Firebase

```bash
firebase login
```

## Step 4: Configure Firebase for Your Project

Navigate to your project directory and run:

```bash
flutterfire configure
```

This command will:
1. Prompt you to select or create a Firebase project
2. Ask which platforms you want to support (select Android and iOS)
3. Generate a `firebase_options.dart` file with your Firebase configuration

## Step 5: Enable Authentication Methods

1. Go to the [Firebase Console](https://console.firebase.google.com)
2. Select your project
3. Navigate to **Authentication** → **Sign-in method**
4. Enable the following providers:
   - **Email/Password**: Click on it and toggle "Enable"
   - **Google**: Click on it, toggle "Enable", and configure your OAuth consent screen
   - **Apple**: (iOS only) Click on it and follow the setup instructions

## Step 6: Set Up Firestore

1. In the Firebase Console, navigate to **Firestore Database**
2. Click **Create database**
3. Choose **Start in test mode** (for development)
4. Select a location for your database

**Important**: Before deploying to production, update your Firestore security rules!

## Step 7: Set Up Cloud Messaging (Optional for now)

1. In the Firebase Console, navigate to **Cloud Messaging**
2. Follow the setup instructions for Android and iOS

## Step 8: Configure Android

### Update `android/app/build.gradle.kts`

The Firebase configuration should be automatically added by FlutterFire CLI, but verify:

```kotlin
android {
    // ...
    defaultConfig {
        applicationId "net.nychols.GameNight.game_night"
        // Firebase Auth requires minSdk 23 or higher
        minSdk = 23
        multiDexEnabled = true  // Required for Firebase
        // ...
    }
}
```

**Important**: Firebase Auth requires Android API level 23 (Android 6.0) or higher. This is already configured in the project.

### Google Sign-In Configuration

1. In Firebase Console, go to **Authentication** → **Sign-in method** → **Google**
2. Download the `google-services.json` file
3. Place it in `android/app/` directory

## Step 9: Configure iOS

### Update iOS Bundle ID

Make sure your bundle ID matches in:
- `ios/Runner.xcodeproj`
- Firebase project settings

### Google Sign-In Configuration

1. Add the URL scheme to `ios/Runner/Info.plist`:

```xml
<key>CFBundleURLTypes</key>
<array>
    <dict>
        <key>CFBundleTypeRole</key>
        <string>Editor</string>
        <key>CFBundleURLSchemes</key>
        <array>
            <!-- Replace with your REVERSED_CLIENT_ID from GoogleService-Info.plist -->
            <string>YOUR_REVERSED_CLIENT_ID</string>
        </array>
    </dict>
</array>
```

### Apple Sign-In Configuration

1. Enable "Sign in with Apple" capability in Xcode
2. In Firebase Console, configure Apple Sign-In with your Team ID and Key ID

## Step 10: Test the Setup

Run the app:

```bash
flutter run
```

Try signing up with:
- Email and password
- Google account
- Apple account (on iOS devices)

## Firestore Security Rules

For production, update your Firestore security rules in the Firebase Console:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users collection
    match /users/{userId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Game nights collection (will be implemented later)
    match /game_nights/{nightId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null;
    }
    
    // Games collection (will be implemented later)
    match /games/{gameId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null;
    }
  }
}
```

## Troubleshooting

### Common Issues

1. **Build fails with Firebase errors**
   - Run `flutter clean` and `flutter pub get`
   - Ensure `google-services.json` (Android) and `GoogleService-Info.plist` (iOS) are in the correct locations

2. **Google Sign-In not working**
   - Verify SHA-1 and SHA-256 fingerprints are added in Firebase Console
   - Get them with: `keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android`

3. **Apple Sign-In not working**
   - Ensure you're testing on a physical iOS device
   - Verify the "Sign in with Apple" capability is enabled in Xcode

## Next Steps

After Firebase is configured:
1. Test all authentication methods
2. Verify user data is being stored in Firestore
3. Proceed with implementing the next features from the task list

For more detailed Firebase setup instructions, visit:
- [FlutterFire Documentation](https://firebase.flutter.dev)
- [Firebase Console](https://console.firebase.google.com)

