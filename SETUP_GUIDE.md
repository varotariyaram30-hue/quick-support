# Firebase Setup Guide

Complete step-by-step guide to setup Firebase for the Ticketing System app.

## Step 1: Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Click "Create a project"
3. Enter project name (e.g., "Ticketing System")
4. Accept the terms and click "Continue"
5. Disable Google Analytics (optional) and click "Create project"
6. Wait for project creation to complete

## Step 2: Enable Authentication

1. In Firebase Console, go to **Authentication**
2. Click "Get started"
3. Select "Email/Password"
4. Enable "Email/Password" toggle
5. Click "Save"

## Step 3: Create Firestore Database

1. In Firebase Console, go to **Firestore Database**
2. Click "Create database"
3. Select "Start in test mode" (for development)
4. Choose a location close to you
5. Click "Enable"

> **Note**: For production, change security rules to:
> ```
> rules_version = '2';
> service cloud.firestore {
>   match /databases/{database}/documents {
>     match /users/{userId} {
>       allow read, write: if request.auth.uid == userId;
>     }
>     match /tickets/{ticketId} {
>       allow read: if true;
>       allow write: if request.auth != null;
>     }
>   }
> }
> ```

## Step 4: Get Firebase Credentials

### For Android

1. In Firebase Console, go to **Project Settings** (gear icon)
2. Click "Your apps" tab
3. Click "Add app" → Choose "Android"
4. Register app with package name: `com.example.ticketing_system`
5. Download `google-services.json`
6. Place it in `android/app/` directory

### For iOS

1. In Firebase Console, go to **Project Settings**
2. Click "Your apps" tab
3. Click "Add app" → Choose "iOS"
4. Register app with Bundle ID: `com.example.ticketingSystem`
5. Download `GoogleService-Info.plist`
6. Place it in `ios/Runner/` directory

### For Web

1. In Firebase Console, go to **Project Settings**
2. Click "Your apps" tab
3. Click "Add app" → Choose "Web"
4. Copy the Firebase config object

## Step 5: Update Firebase Configuration

### Method 1: Using Flutter Fire CLI (Recommended)

```bash
# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure Firebase
flutterfire configure
```

### Method 2: Manual Configuration

1. Open `lib/firebase_options.dart`
2. Replace the placeholders with your Firebase credentials:

```dart
static const FirebaseOptions android = FirebaseOptions(
  apiKey: 'YOUR_ANDROID_API_KEY',
  appId: 'YOUR_ANDROID_APP_ID',
  messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
  projectId: 'YOUR_PROJECT_ID',
  storageBucket: 'YOUR_STORAGE_BUCKET',
);
```

You can find these values in:
- Firebase Console → Project Settings → Your apps → Android

## Step 6: Initialize Firestore Collections

You can initialize the collections manually via Firebase Console or use this sample data:

### Create Admin User (via Firebase Console)

1. Go to **Authentication** → Users
2. Click "Create user"
3. Email: `admin@example.com`
4. Password: `password123`
5. Note the User ID

6. Go to **Firestore Database** → Collections
7. Click "Create collection" → Name: `users`
8. Add document with ID = Admin User ID:
   ```json
   {
     "email": "admin@example.com",
     "name": "Admin User",
     "role": "admin",
     "createdAt": timestamp
   }
   ```

## Step 7: Run the Application

```bash
# Get dependencies
flutter pub get

# Run the app
flutter run

# Or run on specific device
flutter run -d <device-id>
```

## Step 8: Test the Application

### Login with Admin Account
- Email: `admin@example.com`
- Password: `password123`

### Create Customer Account
1. Click "Register"
2. Create new account with customer details
3. Login with new account
4. Create a test ticket
5. Logout and login as admin
6. Assign ticket to an agent

## Firestore Security Rules (Development)

For development, use these permissive rules:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{document=**} {
      allow read, write: if request.auth != null;
    }
    match /tickets/{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

## Firestore Security Rules (Production)

For production, use these restrictive rules:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read: if request.auth.uid == userId;
      allow write: if request.auth.uid == userId && request.resource.data.role == resource.data.role;
    }
    
    match /tickets/{ticketId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null && request.resource.data.createdBy == request.auth.uid;
      allow update: if request.auth != null && (
        resource.data.createdBy == request.auth.uid ||
        resource.data.assignedTo == request.auth.uid ||
        get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'admin'
      );
    }
  }
}
```

## Environment Variables (Optional)

Create a `.env` file in the root directory:

```
FIREBASE_PROJECT_ID=your-project-id
FIREBASE_API_KEY=your-api-key
FIREBASE_AUTH_DOMAIN=your-auth-domain
FIREBASE_STORAGE_BUCKET=your-storage-bucket
```

## Troubleshooting

### Firebase Not Initializing
- Check if `google-services.json` is in `android/app/`
- Check if `GoogleService-Info.plist` is in `ios/Runner/`
- Ensure internet connection is active

### Firestore Queries Failing
- Check Firestore security rules
- Verify user is authenticated
- Check if collections exist in Firestore

### Authentication Issues
- Ensure Email/Password auth is enabled in Firebase
- Check if user email is verified (optional)
- Clear app cache: `flutter clean`

### Build Errors
```bash
# Clear and rebuild
flutter clean
flutter pub get
flutter pub cache repair
flutter run
```

## Database Backup

To backup your Firestore database:

1. Go to **Firestore Database** → Backups
2. Click "Create backup"
3. Choose collections to backup
4. Select backup location
5. Click "Create backup"

## Monitoring

Monitor your Firebase usage:

1. Go to **Project Settings** → Usage and billing
2. View real-time usage stats
3. Set up billing alerts
4. Monitor API calls and storage

## Next Steps

After setup, follow the [README.md](README.md) to understand the app structure and run the application.

---

**Need Help?**
- [Firebase Documentation](https://firebase.google.com/docs)
- [Flutter Firebase Plugin](https://firebase.flutter.dev)
- [Firestore Documentation](https://firebase.google.com/docs/firestore)
