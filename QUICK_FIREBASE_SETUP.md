# Quick Firebase Setup Guide

## ⚠️ You Need to Complete These Steps Manually

Since we can't run interactive commands, please follow these steps:

---

## Step 1: Add FlutterFire to Your PATH (Optional but Recommended)

### Windows (PowerShell - Run as Administrator):
```powershell
[Environment]::SetEnvironmentVariable(
    "Path",
    [Environment]::GetEnvironmentVariable("Path", "User") + ";C:\Users\ErikN\AppData\Local\Pub\Cache\bin",
    "User"
)
```

Then **restart your terminal** or IDE.

### After Adding to PATH:
You can run `flutterfire` directly instead of using the full path.

---

## Step 2: Login to Firebase

Open a **new terminal** (PowerShell or Command Prompt) and run:

```bash
firebase login
```

This will:
1. Open your web browser
2. Ask you to sign in with your Google account
3. Grant Firebase CLI access

---

## Step 3: Create a Firebase Project (If You Don't Have One)

### Option A: Via Firebase Console (Easier)
1. Go to [Firebase Console](https://console.firebase.google.com)
2. Click **"Add project"** or **"Create a project"**
3. Enter a project name (e.g., "game-night" or "game-night-app")
4. Enable/disable Google Analytics (your choice)
5. Click **"Create project"**

### Option B: Via CLI
```bash
firebase projects:create game-night --display-name "Game Night"
```

---

## Step 4: Configure FlutterFire

After logging in and creating a project, run:

```bash
flutterfire configure
```

Or with full path:
```bash
C:\Users\ErikN\AppData\Local\Pub\Cache\bin\flutterfire.bat configure
```

This will:
1. Show you a list of your Firebase projects
2. Ask you to select one (use arrow keys and Enter)
3. Ask which platforms to support (select Android and iOS)
4. Generate `firebase_options.dart` with your configuration

---

## Step 5: Enable Authentication Methods

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Select your project
3. Click **"Authentication"** in the left sidebar
4. Click **"Get started"** (if first time)
5. Go to **"Sign-in method"** tab
6. Enable these providers:

### Email/Password
1. Click on "Email/Password"
2. Toggle **"Enable"**
3. Click **"Save"**

### Google Sign-In
1. Click on "Google"
2. Toggle **"Enable"**
3. Enter a support email
4. Click **"Save"**
5. Later: Configure OAuth consent screen

### Apple Sign-In (iOS only)
1. Click on "Apple"
2. Toggle **"Enable"**
3. Follow the setup instructions
4. Requires Apple Developer account

---

## Step 6: Create Firestore Database

1. In Firebase Console, click **"Firestore Database"**
2. Click **"Create database"**
3. Choose **"Start in test mode"** (for development)
   - ⚠️ We'll deploy secure rules later
4. Select a location (e.g., `us-central1`)
   - ⚠️ **This cannot be changed later!**
5. Click **"Enable"**

---

## Step 7: Deploy Firestore Security Rules (After Step 6)

Once your database is created, deploy the security rules:

```bash
firebase deploy --only firestore:rules
```

This deploys the production-ready rules from `firestore.rules`.

---

## Step 8: Deploy Firestore Indexes

```bash
firebase deploy --only firestore:indexes
```

This creates indexes for optimal query performance.

---

## Step 9: Verify Everything Works

Run your Flutter app:

```bash
flutter run
```

Test:
1. ✅ Registration with email/password
2. ✅ Login with email/password
3. ✅ Google Sign-In
4. ✅ Sign out

---

## 🎯 Complete Checklist

- [ ] **Step 1**: Add flutterfire to PATH (optional)
- [ ] **Step 2**: Login to Firebase (`firebase login`)
- [ ] **Step 3**: Create Firebase project
- [ ] **Step 4**: Run `flutterfire configure`
- [ ] **Step 5**: Enable authentication methods
- [ ] **Step 6**: Create Firestore database
- [ ] **Step 7**: Deploy security rules
- [ ] **Step 8**: Deploy indexes
- [ ] **Step 9**: Test the app

---

## 🚨 Common Issues

### "flutterfire not found" even after adding to PATH
- **Solution**: Restart your terminal/IDE after adding to PATH
- **Or**: Use the full path: `C:\Users\ErikN\AppData\Local\Pub\Cache\bin\flutterfire.bat`

### "No projects found" when running flutterfire configure
- **Solution**: Make sure you've logged in with `firebase login`
- **Solution**: Create a Firebase project first

### "Permission denied" errors
- **Solution**: Run PowerShell as Administrator when adding to PATH
- **Solution**: Check your Firebase project permissions

### App crashes on startup
- **Solution**: Make sure `firebase_options.dart` was generated
- **Solution**: Check that you've enabled authentication methods
- **Solution**: Verify Firestore database is created

---

## 📚 Next Steps After Setup

Once Firebase is configured:

1. **Test Authentication**:
   - Try registering a new account
   - Try logging in
   - Try Google Sign-In
   - Try password reset

2. **Test Firestore**:
   - Check that user documents are created
   - Verify security rules are working
   - Test real-time updates

3. **Continue Development**:
   - Move to next task: `profile-management`
   - Implement profile editing
   - Add avatar upload

---

## 🆘 Need Help?

### Check Status
```bash
# Check if logged in
firebase projects:list

# Check current project
firebase use

# Test Firestore connection
firebase firestore:indexes
```

### Documentation
- **FIREBASE_SETUP.md** - Complete setup guide
- **FIRESTORE_DEPLOYMENT.md** - Firestore deployment details
- **ANDROID_BUILD_FIX.md** - Android configuration

### Resources
- [Firebase Documentation](https://firebase.google.com/docs)
- [FlutterFire Documentation](https://firebase.flutter.dev)
- [Firebase Console](https://console.firebase.google.com)

---

## ⚡ Quick Commands Reference

```bash
# Login
firebase login

# List projects
firebase projects:list

# Configure FlutterFire
flutterfire configure

# Deploy rules
firebase deploy --only firestore:rules

# Deploy indexes
firebase deploy --only firestore:indexes

# Run app
flutter run

# Build app
flutter build apk

# Check for errors
flutter analyze
```

---

**Important**: Complete Steps 1-6 before running your app. Steps 7-8 should be done after creating the Firestore database to secure it properly.

---

*Created: October 19, 2025*  
*Purpose: Manual Firebase setup instructions*

