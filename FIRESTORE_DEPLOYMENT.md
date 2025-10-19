# Firestore Deployment Guide

This guide explains how to deploy the Firestore security rules and set up your database for the Game Night application.

## Prerequisites

- Firebase project configured (see `FIREBASE_SETUP.md`)
- Firebase CLI installed (`npm install -g firebase-tools`)
- Firebase initialized in your project

## Step 1: Initialize Firebase (if not already done)

If you haven't initialized Firebase in your project directory:

```bash
# Login to Firebase
firebase login

# Initialize Firebase (select Firestore when prompted)
firebase init firestore
```

This will create:
- `firestore.rules` (already created in this project)
- `firestore.indexes.json` (for composite indexes)

## Step 2: Review Security Rules

The `firestore.rules` file in the project root contains production-ready security rules:

```
firestore.rules
```

### Key Security Features:

✅ **Users Collection**:
- Users can read/write their own data
- Any authenticated user can read other profiles (for invitations)

✅ **Game Nights Collection**:
- Only members can read game night data
- Admins can manage members and settings
- Members have read-only access

✅ **Games Collection**:
- Anyone authenticated can read (for sharing)
- Only owners can modify their games

## Step 3: Create Firestore Database

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Select your project
3. Navigate to **Firestore Database**
4. Click **Create database**

### Choose a Starting Mode:

**For Development:**
- Select **Test mode**
- This allows read/write access for 30 days
- Good for initial testing

**For Production:**
- Select **Production mode**
- Rules will be applied from your `firestore.rules` file

### Select a Location:
- Choose a location close to your users
- ⚠️ **Cannot be changed later!**
- Common choices:
  - `us-central1` (Iowa, USA)
  - `us-east1` (South Carolina, USA)
  - `europe-west1` (Belgium)
  - `asia-southeast1` (Singapore)

## Step 4: Deploy Security Rules

Deploy the security rules from your project:

```bash
# Deploy only Firestore rules
firebase deploy --only firestore:rules

# Or deploy everything
firebase deploy
```

Expected output:
```
✔ Deploy complete!

Project Console: https://console.firebase.google.com/project/YOUR_PROJECT/overview
```

## Step 5: Create Required Indexes

Some queries require composite indexes. Firestore will automatically prompt you to create them when needed, but you can create them in advance:

### In Firebase Console:

1. Navigate to **Firestore Database** → **Indexes**
2. Click **Add Index**
3. Create these indexes:

#### Game Nights - Admin Query
- Collection: `game_nights`
- Fields:
  - `adminId` (Ascending)
  - `createdAt` (Descending)

#### Game Nights - Member Query
- Collection: `game_nights`
- Fields:
  - `memberIds` (Array)
  - `updatedAt` (Descending)

#### Games - Owner Query
- Collection: `games`
- Fields:
  - `ownerId` (Ascending)
  - `title` (Ascending)

### Or use firestore.indexes.json:

Create `firestore.indexes.json` in your project root:

```json
{
  "indexes": [
    {
      "collectionGroup": "game_nights",
      "queryScope": "COLLECTION",
      "fields": [
        { "fieldPath": "adminId", "order": "ASCENDING" },
        { "fieldPath": "createdAt", "order": "DESCENDING" }
      ]
    },
    {
      "collectionGroup": "games",
      "queryScope": "COLLECTION",
      "fields": [
        { "fieldPath": "ownerId", "order": "ASCENDING" },
        { "fieldPath": "title", "order": "ASCENDING" }
      ]
    }
  ],
  "fieldOverrides": []
}
```

Then deploy:
```bash
firebase deploy --only firestore:indexes
```

## Step 6: Test Security Rules

### Using Firebase Emulator (Recommended)

Test locally before deploying:

```bash
# Start the Firestore emulator
firebase emulators:start --only firestore

# In another terminal, run your Flutter app pointing to the emulator
# (requires code changes to connect to emulator)
```

### Manual Testing in Firebase Console

1. Go to **Firestore Database** → **Rules** → **Rules playground**
2. Test different scenarios:
   - Authenticated user reading their own data ✅
   - Authenticated user reading another user's data ✅
   - Unauthenticated user reading data ❌
   - User updating someone else's game night ❌
   - Admin updating their game night ✅

## Step 7: Verify Deployment

### Check Rules are Active:

1. Go to Firebase Console → **Firestore Database** → **Rules**
2. Verify your rules are shown
3. Check the "Published" timestamp

### Test with Your App:

Run your Flutter app and test:

```bash
flutter run
```

Try these operations:
1. ✅ Create user document during registration
2. ✅ Read user profiles
3. ✅ Create a game night
4. ✅ Add members to game night
5. ❌ Non-member trying to read game night (should fail)
6. ✅ Create a game
7. ❌ Non-owner trying to update game (should fail)

## Step 8: Monitor and Maintain

### View Usage:

**Firebase Console** → **Firestore Database** → **Usage**
- Document reads/writes
- Storage usage
- Data transfer

### View Logs:

**Firebase Console** → **Firestore Database** → **Request logs**
- See all requests
- Filter by denied requests
- Debug security rule issues

### Set Budget Alerts:

1. Go to **Firebase Console** → **Project Settings** → **Budgets & alerts**
2. Set spending limits
3. Get notified before overages

## Common Issues and Solutions

### Issue: "Missing or insufficient permissions"

**Cause**: Security rules denying access

**Solution**:
1. Check if user is authenticated
2. Verify user has the required permissions
3. Check the Firebase Console logs
4. Test rules in the Rules playground

### Issue: "Index required" error

**Cause**: Complex query needs a composite index

**Solution**:
1. Click the link in the error message (opens Firebase Console)
2. Or manually create the index as shown above
3. Indexes take a few minutes to build

### Issue: Rules not updating

**Cause**: Cached rules or deploy failed

**Solution**:
```bash
# Force redeploy
firebase deploy --only firestore:rules --force

# Check deploy logs
firebase deploy --debug
```

### Issue: Test mode expired

**Cause**: 30-day test mode period ended

**Solution**:
```bash
# Deploy production rules
firebase deploy --only firestore:rules
```

## Security Best Practices

### 1. Never Use Test Mode in Production
```javascript
// BAD - allows anyone to read/write
allow read, write: if true;

// GOOD - require authentication and ownership
allow read, write: if request.auth != null && 
                      request.auth.uid == userId;
```

### 2. Validate Data Structure
```javascript
// Ensure required fields exist
allow create: if request.resource.data.keys().hasAll(['uid', 'email', 'displayName']);
```

### 3. Prevent Privilege Escalation
```javascript
// Prevent users from changing their role
allow update: if request.resource.data.adminId == resource.data.adminId;
```

### 4. Use Helper Functions
```javascript
// Reusable functions make rules cleaner and less error-prone
function isAuthenticated() {
  return request.auth != null;
}
```

## Backup and Recovery

### Enable Automatic Backups:

1. Go to **Firebase Console** → **Firestore Database** → **Backups**
2. Enable automatic backups
3. Configure retention period

### Manual Export:

```bash
# Export all data
gcloud firestore export gs://YOUR_BUCKET_NAME/firestore-export

# Import data
gcloud firestore import gs://YOUR_BUCKET_NAME/firestore-export
```

## Performance Optimization

### 1. Minimize Reads
- Use streaming for real-time updates
- Cache data locally
- Use pagination for large lists

### 2. Batch Operations
```dart
final batch = FirebaseFirestore.instance.batch();
// Add multiple operations
await batch.commit();
```

### 3. Use Transactions for Consistency
```dart
await FirebaseFirestore.instance.runTransaction((transaction) async {
  // Multiple reads/writes in a transaction
});
```

## Updating Rules

When you need to update security rules:

1. **Edit** `firestore.rules` in your project
2. **Test** locally with emulator
3. **Deploy** to production:
   ```bash
   firebase deploy --only firestore:rules
   ```
4. **Verify** in Firebase Console
5. **Monitor** for denied requests

## Environment-Specific Rules

For different environments (dev/staging/prod):

```bash
# Use different Firebase projects
firebase use dev
firebase deploy --only firestore:rules

firebase use production
firebase deploy --only firestore:rules
```

## Next Steps

After deploying Firestore:

1. ✅ Test authentication flow with Firestore user documents
2. ✅ Implement game night creation and management
3. ✅ Implement game library features
4. ✅ Add error handling for Firestore operations
5. ✅ Set up monitoring and alerts
6. ✅ Plan for scaling (sharding, caching, etc.)

## Resources

- [Firestore Security Rules Documentation](https://firebase.google.com/docs/firestore/security/get-started)
- [Security Rules Reference](https://firebase.google.com/docs/reference/rules/rules)
- [Best Practices for Firestore](https://firebase.google.com/docs/firestore/best-practices)
- [Firestore Pricing](https://firebase.google.com/pricing)

---

**Need Help?**

- Check Firebase Console logs for detailed error messages
- Use the Rules playground to test scenarios
- Review `FIRESTORE_STRUCTURE.md` for data model details
- Check Flutter app logs for client-side errors

