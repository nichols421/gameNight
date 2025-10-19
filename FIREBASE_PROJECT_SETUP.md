# Firebase Project Setup Instructions

## Step 1: Find Your Firebase Project ID

### Method 1: From Firebase Console (Easiest)
1. Go to https://console.firebase.google.com
2. Select your project
3. Click the **gear icon** (⚙️) next to "Project Overview"
4. Click **"Project settings"**
5. You'll see your **Project ID** at the top (looks like `game-night-12345` or similar)

### Method 2: List Projects via CLI
Run this command in a separate terminal (not in this project directory):
```bash
cd ..
firebase projects:list
```

This will show all your Firebase projects with their IDs.

---

## Step 2: Update `.firebaserc` File

Open the file `.firebaserc` in your project root and replace `YOUR_PROJECT_ID` with your actual project ID:

**Example:**
```json
{
  "projects": {
    "default": "game-night-12345"
  }
}
```

---

## Step 3: Verify Setup

After updating `.firebaserc`, run:

```bash
firebase use
```

You should see: `Active Project: your-project-id`

---

## Step 4: Deploy Firestore Rules

Now you can deploy:

```bash
firebase deploy --only firestore:rules
firebase deploy --only firestore:indexes
```

---

## Alternative: Use Firebase Init (If Needed)

If you prefer to let Firebase CLI set everything up:

1. Delete `.firebaserc` file
2. Run: `firebase init firestore`
3. Select your project from the list
4. Accept defaults for rules and indexes files

This will create `.firebaserc` automatically with the correct project ID.

---

## What I Created for You

✅ **firebase.json** - Tells Firebase where your rules and indexes are
✅ **.firebaserc** - Stores your project ID (needs to be updated)

---

## Quick Fix Command

If you know your project ID, you can update the file directly:

### PowerShell:
```powershell
$projectId = "your-project-id"
@"
{
  "projects": {
    "default": "$projectId"
  }
}
"@ | Out-File -FilePath .firebaserc -Encoding utf8
```

Replace `your-project-id` with your actual ID.

---

## Need Help?

If you haven't created a Firebase project yet:

1. Go to https://console.firebase.google.com
2. Click **"Add project"**
3. Name it (e.g., "game-night")
4. Follow the wizard
5. Come back and update `.firebaserc` with the project ID

---

**Once `.firebaserc` is updated with your real project ID, run:**
```bash
firebase deploy --only firestore:rules
firebase deploy --only firestore:indexes
```

