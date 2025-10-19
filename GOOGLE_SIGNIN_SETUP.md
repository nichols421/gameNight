# Google Sign-In Setup - Final Steps

## ✅ What We Just Did

1. ✅ Got your SHA-1 fingerprint: `B6:E3:DE:BB:B8:28:A9:26:BA:4B:7B:63:48:54:92:5D:16:10:98:A7`
2. ✅ Fixed NDK version warning

---

## 📋 **Next Steps to Enable Google Sign-In:**

### Step 1: Add SHA-1 to Firebase Console (5 minutes)

1. Go to https://console.firebase.google.com
2. Select project: **game-night-c4bc9**
3. Click **⚙️ gear icon** → **Project settings**
4. Scroll to **"Your apps"** section
5. Find your Android app
6. Scroll to **"SHA certificate fingerprints"**
7. Click **"Add fingerprint"**
8. Paste this SHA-1:
   ```
   B6:E3:DE:BB:B8:28:A9:26:BA:4B:7B:63:48:54:92:5D:16:10:98:A7
   ```
9. Click **"Save"**

### Step 2: Download Updated google-services.json

1. Still in **Project Settings** → Your Android app
2. Click the **"google-services.json"** button
3. Download the new file
4. **Replace** your existing file at:
   ```
   android/app/google-services.json
   ```

### Step 3: Enable Google Sign-In

1. In Firebase Console, go to **"Authentication"** → **"Sign-in method"**
2. Click on **"Google"**
3. Toggle **"Enable"**
4. Enter your email as **support email**
5. Click **"Save"**

### Step 4: Clean and Rebuild

```bash
flutter clean
flutter pub get
flutter run
```

---

## 🎉 **After This, Google Sign-In Will Work!**

You'll be able to:
- ✅ Sign in with Google account
- ✅ See Google profile picture
- ✅ Get user name from Google
- ✅ Automatic account creation

---

## 🧪 **Testing Google Sign-In**

1. Run your app
2. Go to login screen
3. Click **"Continue with Google"**
4. Select your Google account
5. Should log in successfully!

---

## 📊 **Current Setup Status:**

| Feature | Status |
|---------|--------|
| Firebase Project | ✅ Created (game-night-c4bc9) |
| Firebase Config | ✅ Generated (firebase_options.dart) |
| Email/Password Auth | ✅ Ready to test |
| Firestore Database | 🔜 Create in Console |
| SHA-1 Fingerprint | ✅ Generated (needs to be added) |
| Google Sign-In | 🔜 Add SHA-1 + Enable |
| Security Rules | 🔜 Deploy after Firestore created |

---

## 🚀 **Complete Setup Checklist**

### Firebase Console Tasks:
- [ ] Add SHA-1 fingerprint (see Step 1 above)
- [ ] Download new google-services.json (see Step 2 above)
- [ ] Enable Google Sign-In (see Step 3 above)
- [ ] Enable Email/Password (Authentication → Sign-in method)
- [ ] Create Firestore database (Firestore Database → Create)

### Terminal Tasks:
- [ ] Deploy security rules: `firebase deploy --only "firestore:rules,firestore:indexes"`
- [ ] Clean build: `flutter clean && flutter pub get`
- [ ] Run app: `flutter run`

### Testing Tasks:
- [ ] Test Email registration
- [ ] Test Email login
- [ ] Test Google Sign-In
- [ ] Test sign out

---

## 🐛 **Troubleshooting**

### "Error 10" or "DEVELOPER_ERROR" when clicking Google Sign-In
**Cause**: SHA-1 not added or google-services.json not updated  
**Fix**: Make sure you completed Steps 1 and 2 above

### Google Sign-In button doesn't do anything
**Cause**: Google Sign-In not enabled in Firebase Console  
**Fix**: Complete Step 3 above

### "Network error" on any authentication
**Cause**: Firestore database not created or rules not deployed  
**Fix**: Create Firestore database and deploy rules

---

## 📖 **What Each File Does:**

| File | Purpose |
|------|---------|
| `firebase_options.dart` | Firebase connection config (API keys) |
| `google-services.json` | Android-specific Firebase config + SHA-1 |
| `.firebaserc` | Links project to Firebase project ID |
| `firebase.json` | Tells Firebase CLI where rules/indexes are |
| `firestore.rules` | Security rules for database |
| `firestore.indexes.json` | Performance indexes |

---

## 💡 **Pro Tips:**

### For Development:
- Use **Email/Password** for quick testing
- Add **Google Sign-In** when you need it
- Test on **real device** for best results (emulators can be flaky)

### For Production:
- Generate **release SHA-1** using release keystore
- Set up **OAuth consent screen** in Google Cloud Console
- Update **Firestore rules** to production mode
- Enable **email verification** for security

---

## 🎯 **Priority Order:**

1. **First**: Enable Email/Password, test basic auth ✅
2. **Second**: Create Firestore, deploy rules ✅
3. **Third**: Add SHA-1, enable Google Sign-In ✅
4. **Fourth**: Test everything thoroughly ✅
5. **Later**: Set up Apple Sign-In (iOS only)

---

## 🆘 **Need Help?**

### Check Your Setup:
```bash
# Verify Firebase project
firebase use

# Check Firestore rules
firebase deploy --only firestore:rules --dry-run

# Analyze your app
flutter analyze
```

### Common Files to Check:
- ✅ `lib/firebase_options.dart` - Has real API keys
- ✅ `android/app/google-services.json` - Exists and up-to-date
- ✅ `.firebaserc` - Has correct project ID
- ✅ `firebase.json` - Points to rules and indexes

---

## 📚 **Documentation References:**

- **Firebase Console**: https://console.firebase.google.com
- **Google Sign-In Setup**: https://firebase.google.com/docs/auth/android/google-signin
- **SHA-1 Fingerprints**: https://developers.google.com/android/guides/client-auth
- **Firestore Security**: https://firebase.google.com/docs/firestore/security/get-started

---

**Next**: Add the SHA-1 to Firebase Console and download the new google-services.json! 🚀

