# Troubleshooting Login Platform Exception

## 🔍 Your Issue: Platform Exception on Login

This error occurs when Firebase Authentication isn't properly configured in the Firebase Console.

---

## ✅ Quick Fix - Enable Authentication

### Step 1: Go to Firebase Console
1. Open https://console.firebase.google.com
2. Select your project: **game-night-c4bc9**

### Step 2: Enable Authentication
1. Click **"Authentication"** in the left sidebar
2. Click **"Get started"** button (if you see it)
3. Go to **"Sign-in method"** tab

### Step 3: Enable Email/Password
1. Click on **"Email/Password"** provider
2. Toggle the switch to **Enable**
3. Click **"Save"**

### Step 4: Enable Google Sign-In
1. Click on **"Google"** provider
2. Toggle the switch to **Enable**
3. Enter a **support email** (your email)
4. Click **"Save"**

---

## 🔧 Additional Steps for Google Sign-In on Android

Google Sign-In requires SHA-1 fingerprints. Here's how to add them:

### Get Your SHA-1 Fingerprint:

**For Debug (Development):**
```bash
cd android
./gradlew signingReport
```

Or use keytool:
```bash
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android
```

### Add SHA-1 to Firebase:
1. Go to Firebase Console → Project Settings
2. Scroll to **"Your apps"** section
3. Click on your Android app
4. Scroll to **"SHA certificate fingerprints"**
5. Click **"Add fingerprint"**
6. Paste your SHA-1 fingerprint
7. Click **"Save"**

### Download Updated google-services.json:
1. Still in Project Settings → Your Android app
2. Click **"google-services.json"**
3. Download the file
4. Replace `android/app/google-services.json` with the new one

---

## 📊 Create Firestore Database

The app also needs Firestore to be set up:

1. In Firebase Console, click **"Firestore Database"**
2. Click **"Create database"**
3. Choose **"Start in test mode"**
4. Select location: **us-central (Iowa)** or closest to you
5. Click **"Enable"**

---

## 🚀 Deploy Security Rules (After Creating Database)

Once Firestore is created, deploy the rules:

```bash
firebase deploy --only firestore:rules
firebase deploy --only firestore:indexes
```

---

## 🧪 Test Steps

After completing the above:

1. **Stop your app** (if running)
2. **Restart it**: `flutter run`
3. Try these in order:

### Test 1: Email/Password Registration
1. Click **"Sign Up"**
2. Enter name, email, password
3. Submit
4. Should create account and go to home screen

### Test 2: Email/Password Login
1. Sign out
2. Go to login screen
3. Enter your email and password
4. Should log in successfully

### Test 3: Google Sign-In
1. Sign out
2. Click **"Continue with Google"**
3. Select your Google account
4. Should log in successfully

---

## 🐛 Common Errors & Solutions

### Error: "An internal error has occurred"
**Cause**: Authentication not enabled
**Fix**: Enable Email/Password in Firebase Console

### Error: "DEVELOPER_ERROR" (Google Sign-In)
**Cause**: Missing SHA-1 fingerprint
**Fix**: Add SHA-1 fingerprint to Firebase Console

### Error: "10:" or "10" (Google Sign-In)
**Cause**: google-services.json is outdated
**Fix**: Download new google-services.json from Firebase Console

### Error: "User not found"
**Cause**: No account created yet
**Fix**: Use "Sign Up" first to create an account

### Error: "Network error"
**Cause**: Firebase not initialized or wrong project ID
**Fix**: Verify firebase_options.dart has correct credentials

---

## 🔍 Verify Your Configuration

### Check firebase_options.dart:
```dart
projectId: 'game-night-c4bc9'  // ✅ Correct
apiKey: 'AIzaSyCBb3...'        // ✅ Real API key
```

### Check .firebaserc:
```json
{
  "projects": {
    "default": "game-night-c4bc9"  // ✅ Correct
  }
}
```

---

## 📋 Complete Setup Checklist

- [ ] Firebase Authentication enabled in Console
- [ ] Email/Password provider enabled
- [ ] Google Sign-In provider enabled (with support email)
- [ ] SHA-1 fingerprint added (for Google Sign-In)
- [ ] google-services.json downloaded and placed in android/app/
- [ ] Firestore database created
- [ ] Security rules deployed
- [ ] Indexes deployed
- [ ] App restarted

---

## 🆘 Still Having Issues?

### Get Detailed Error Information:

Run your app with verbose logging:
```bash
flutter run --verbose
```

Look for error messages in the output, especially lines with:
- `[ERROR]`
- `PlatformException`
- `FirebaseAuth`

### Check Firebase Console Logs:
1. Go to Firebase Console
2. Click **"Authentication"** → **"Users"** tab
3. Try to sign up/login
4. Check if users appear (if registration works but login doesn't)

### Verify Network Connection:
Make sure your device/emulator has internet access and can reach Firebase servers.

---

## 💡 Quick Test: Does Firebase Work?

Add this test code temporarily in your `main.dart` before `runApp`:

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    print('✅ Firebase initialized successfully!');
    print('✅ Project: ${Firebase.app().options.projectId}');
  } catch (e) {
    print('❌ Firebase initialization failed: $e');
  }
  
  runApp(const GameNightApp());
}
```

If you see the ✅ messages, Firebase is working. The issue is with authentication configuration.

---

## 📞 Next Steps

1. **Enable authentication** in Firebase Console (most important!)
2. **Create Firestore database**
3. **Restart your app**
4. **Try email registration first** (simpler than Google Sign-In)
5. **Report back** with any new error messages

---

**Most Common Fix**: Just enable Email/Password in Firebase Console → Authentication → Sign-in method. That solves 90% of these errors!

