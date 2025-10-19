Perfect — I’ll generate **Cursor-ready tickets** for your *Game Night* app MVP, following your confirmed requirements and the architecture in the technical spec.
Each ticket will include:

* ✅ **Title**
* 🎯 **Goal / Deliverable**
* 🧠 **Cursor Prompt** (to copy directly into Cursor)
* 🧪 **Acceptance Criteria / Tests**

We’ll group tickets by sprint (MVP 1).

---

# 🧩 Sprint 1 — Project Setup & Core Structure

### **Ticket 1: Initialize Flutter + Firebase Project**

**Goal:** Scaffold the Flutter project with Firebase integration.

**Cursor Prompt:**

```
Create a new Flutter project named "game_night". 
Integrate Firebase using FlutterFire CLI. Enable:
- Firebase Authentication
- Firestore
- Firebase Storage
- Firebase Cloud Messaging (for push)
Create main.dart with a `MaterialApp` that routes to LoginScreen, ProfileScreen, and GameNightListScreen.
Add theme with comic/game-inspired color palette but clean and modern UI.
```

**Acceptance:**

* Flutter app builds and runs on Android/iOS.
* Firebase initialized and connects successfully.
* Three screens (Login, Profile, Game Night List) are reachable via named routes.

---

### **Ticket 2: Firebase Authentication Setup**

**Goal:** Add email/password, Google, and Apple login options.

**Cursor Prompt:**

```
Add Firebase Auth login flow:
- Email/Password
- Google Sign-In (using google_sign_in)
- Apple Sign-In (apple_sign_in)
After successful login, check if user profile exists in Firestore. If not, create one with fields:
  userId, email, fullName (blank), username (blank), avatarUrl (blank), createdAt (Timestamp.now()).
Route to ProfileScreen for completion if profile incomplete.
```

**Acceptance:**

* User can sign up or log in.
* New user creates profile doc in Firestore.
* Existing user goes directly to GameNightListScreen.

---

### **Ticket 3: Profile Management**

**Goal:** Enable viewing and editing of profile info.

**Cursor Prompt:**

```
Implement ProfileScreen:
- Display avatar (upload from camera/gallery or choose preset from assets/avatars/)
- Fields: fullName (editable), username (non-editable after first set)
- Button: Save changes
Save to Firestore: users/{userId}
Upload avatar to Firebase Storage (avatars/{userId}.jpg)
```

**Acceptance:**

* User can edit name and avatar.
* Avatar uploads and displays correctly.
* Username uneditable once set.

---

# 🎲 Sprint 2 — Game Night Management

### **Ticket 4: Create and Manage Game Nights**

**Goal:** Allow users to create and manage recurring Game Nights.

**Cursor Prompt:**

```
Add CreateGameNightScreen:
Fields:
- Title
- Recurrence (weekday, time)
- Default location (optional, text or lat/lng)
On create, add to Firestore: gamenights/{id}
  - title, createdBy, admins [uid], members [uid], recurrence, defaultLocation, createdAt
Add GameNightListScreen to show all user’s Game Nights.
```

**Acceptance:**

* User can create Game Night and see it in list.
* Firestore updates instantly.
* Members and admins default to creator.

---

### **Ticket 5: Invite & Manage Members**

**Goal:** Invite users to join a Game Night.

**Cursor Prompt:**

```
Add MemberInviteDialog in GameNightDetailScreen:
- Search users by username.
- When added, update gamenights/{id}.members[] and send FCM notification.
Add “Promote to Admin” button for existing members (admins only).
```

**Acceptance:**

* Search returns users.
* Invitations update Firestore members list.
* FCM push notification sent to invited users.
* Admin promotion updates `admins[]` array.

---

# 🎮 Sprint 3 — Games & Rulebooks

### **Ticket 6: Personal Library and Game Sharing**

**Goal:** Each user can create a personal library and share games.

**Cursor Prompt:**

```
Create MyLibraryScreen:
- AddGame button: title, box photo (camera/gallery), numberOfPlayers, teamGame(bool), rulebook photos[]
- Save to users/{uid}/library/{gameId}
Add “Share to Game Night” action:
- Copies game ref to gamenights/{gid}/games/{gameId}
- Adds ownerId = uid
```

**Acceptance:**

* User can add games with images and metadata.
* Games appear in their library.
* Shared games appear in Game Night’s available games list.

---

### **Ticket 7: Rule Extraction & Summary Cloud Function**

**Goal:** OCR + AI summary pipeline (server-side).

**Cursor Prompt:**

```
Create Firebase Cloud Function: `generateRuleSummary`
Input: gameNightId, gameId
Steps:
1. Download rulebook images from Storage.
2. OCR using Google Cloud Vision API.
3. Call OpenAI (GPT-4o) with prompt:
   “Extract clear rules for {title}. Then create a short summary for a new player.”
4. Save to Firestore: games/{gameId}.ruleText, .ruleSummary
Return success.
```

**Acceptance:**

* Function callable from Flutter app.
* Firestore updated with text & summary.
* Handles multiple rule images.

---

### **Ticket 8: Generate Audio from Summary**

**Goal:** Use ElevenLabs to generate rule summary audio.

**Cursor Prompt:**

```
Add Cloud Function `generateRuleAudio`:
Input: gameNightId, gameId
Steps:
1. Fetch ruleSummary from Firestore.
2. Call ElevenLabs TTS API.
3. Save audio file to Storage: rules_audio/{gameId}.mp3
4. Update game doc: audioUrl
```

**Acceptance:**

* Audio file generated and playable.
* Stored URL accessible only to members (Storage rule).

---

# 🧠 Sprint 4 — Events, AI, and Notifications

### **Ticket 9: Event Approval & Game Selection**

**Goal:** Admin approves upcoming event and triggers random game selection.

**Cursor Prompt:**

```
Add Cloud Function `approveEvent`
Input: gameNightId, eventId
Steps:
1. Fetch games where removed != true
2. Calculate weighted random by probabilityScore
3. Set selectedGameId in event doc
4. If no ruleSummary/audio exists, trigger generateRuleSummary + generateRuleAudio
5. Send FCM notification to members with selected game info
```

**Acceptance:**

* Admin approves event → random game selected.
* Notifications received by members.
* Rules/summary/audio generated if missing.

---

### **Ticket 10: RSVP Flow**

**Goal:** Members can confirm participation.

**Cursor Prompt:**

```
In EventDetailScreen:
Add “I’m In” and “Not This Time” buttons.
Save to Firestore: events/{eventId}/rsvps/{userId}.status = 'in' | 'out'
Trigger FCM to admins with list of RSVP updates.
```

**Acceptance:**

* RSVP stored and visible to admins.
* Notifications sent on change.

---

### **Ticket 11: In-Game AI Rules Chat**

**Goal:** Members can ask questions to AI about current game rules.

**Cursor Prompt:**

```
Add Cloud Function `askRuleQuestion`
Input: gameNightId, eventId, question
Steps:
1. Fetch selectedGameId and ruleText.
2. Send to OpenAI:
   “Answer the question about the following board game rules: {ruleText}. Question: {question}”
3. Save Q&A to Firestore: events/{eventId}/ruleQueries/{id}
In app, show shared chat UI of all questions/answers.
```

**Acceptance:**

* Any member can ask questions.
* AI answers returned and saved.
* Chat visible to all event members.

---

### **Ticket 12: Game Rating & Probability Update**

**Goal:** Post-game rating and probability update logic.

**Cursor Prompt:**

```
Add Cloud Function `finalizeGame`
Input: gameNightId, eventId
Steps:
1. Read all ratings (1–5) → calculate average
2. Update game.ratingAvg and probabilityScore:
   playedGame.score = ratingAvg * 2
   allOtherGames.score += 1
3. If ratingAvg < adminThreshold → mark removed=true
4. Save winner(s) to leaderboard
```

**Acceptance:**

* Ratings recorded and average computed.
* Probability scores updated correctly.
* Leaderboard updated with winners.

---

# 🧭 Sprint 5 — Extras / Polishing

### **Ticket 13: Map Location Integration**

**Goal:** Add home addresses and map integration.

**Cursor Prompt:**

```
In ProfileScreen: allow saving home address (use Google Places API or manual entry).
Admins can choose location from:
- member homes
- stored locations
Tap location → open in native maps (Google/Apple Maps).
```

**Acceptance:**

* Home address saved in user profile.
* Location opens correctly in maps.

---

### **Ticket 14: Push Notification Handler**

**Goal:** Handle incoming notifications.

**Cursor Prompt:**

```
Integrate Firebase Messaging:
- Request notification permission
- Handle background and foreground messages
- Navigate to correct screen (event/game) when tapped
Add local notifications for test mode.
```

**Acceptance:**

* Notifications appear on both Android/iOS.
* Tap navigates to event detail.

---

### **Ticket 15: Firestore Security Rules**

**Goal:** Lock down user and game night access.

**Cursor Prompt:**

```
Write Firestore Security Rules:
- users/{uid}: user can edit only their own profile
- gamenights/{id}: members can read, admins can write
- games, events, rsvps, queries: only members can read/write
- Protect ruleText, audio, and summaries from public access
Deploy to Firebase.
```

**Acceptance:**

* Unauthorized reads/writes rejected.
* Rules pass Firebase Emulator security tests.

---
