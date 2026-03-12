# Fix "Firebase not configured" on iOS

Do this **once** so the app can connect to Firebase.

## Step 1: Open your Firebase project

Go to: **https://console.firebase.google.com/project/desidictionary-jxj2tw/settings/general**

## Step 2: Add an iOS app (if you don’t have one)

1. Scroll to **"Your apps"**.
2. If there is no iOS app, click **"Add app"** → choose **iOS**.
3. **iOS bundle ID:** `com.example.theDesiDictionary` (must match exactly).
4. Finish the wizard (you can skip optional steps).

## Step 3: Download the config file

1. In **Project settings** → **Your apps**, open your **iOS** app.
2. Click **"Download GoogleService-Info.plist"**.
3. Save the file (don’t rename it).

## Step 4: Put the file in the Flutter project

1. Move (or copy) **GoogleService-Info.plist** into:
   ```
   ios/Runner/GoogleService-Info.plist
   ```
   So the path is: `desidictionary/ios/Runner/GoogleService-Info.plist`

2. **Add it to Xcode** so it’s included in the app:
   - Open **Xcode**: `open ios/Runner.xcworkspace`
   - In the left sidebar, right‑click the **Runner** folder → **Add Files to "Runner"...**
   - Select **GoogleService-Info.plist** (from `ios/Runner/`).
   - Leave **"Copy items if needed"** unchecked (file is already in Runner).
   - Click **Add**.

## Step 5: Run the app again

```bash
flutter run
```

The "Firebase not configured" screen should be gone.
