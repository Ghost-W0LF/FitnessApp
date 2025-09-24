# Community Alarm App

**Community Alarm** is a Flutter-based mobile application designed to provide emergency alerts within a local community.  
Users can create or join communities, and trigger alarms that notify all members instantly.

## Features
- Create/join communities via email invite (Firebase Dynamic Links)
- Emergency alerts using Firebase Cloud Messaging
- Full-screen siren on Android (foreground service + custom sound)
- Notification with custom sound on iOS (limited by mute/DND)
- Role-based permissions for triggering alerts
- Secure membership and invite management via Firestore

## Tech Stack
- Flutter 3.32.5 / Dart 3.6.0  
- Firebase (Auth, Firestore, FCM, Dynamic Links)  
- Stacked (MVVM) + Injectable (DI)  
- Dio + Retrofit for networking (future expansion)  

## Project Docs
See full engineering guide in [cursor.md](./cursor.md).

## Setup
```bash
flutter pub get
flutterfire configure
flutter pub run build_runner build --delete-conflicting-outputs
```

## License
This project is private. All rights reserved.
