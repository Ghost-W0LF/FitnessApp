# Community Alarm App – Engineering Guide (MVVM + Stacked + Firebase)

**Goal:** Build a zero-running-cost Flutter app where users create/join a **community** and trigger an **emergency alarm** that reaches all members.
- **Android:** Full-screen alarm (high-priority FCM + full-screen intent + foreground service).
- **iOS:** Best-effort notification with custom sound (respects mute/DND; Critical Alerts not assumed).
- **Backend:** **Firebase only** (Auth, Firestore, FCM, Dynamic Links). No external relay server.

---

## Tech & Versions

- Flutter: **3.32.5**
- Dart: **3.6.0**
- Android: **AGP 8.11.0**, **Kotlin 2.0.21**, **Gradle 8.13**
- iOS: Push Notifications + custom notification sounds

### Core Packages

```yaml
# Architecture / DI
stacked: ^3.4.4
stacked_services: ^1.6.0
injectable: ^2.5.0
get_it: ^7.7.0

# Networking (kept for future REST backends if needed)
dio: ^5.8.0+1
retrofit: ^4.4.2
awesome_dio_interceptor: ^1.3.0

# Firebase
firebase_core: ^3.6.0
firebase_auth: ^5.3.1
cloud_firestore: ^5.4.4
firebase_messaging: ^15.1.3
firebase_dynamic_links: ^6.0.10

# UI & Utilities
flutter_screenutil: ^5.9.3
google_fonts: ^6.2.1
dropdown_button2: ^2.3.9
infinite_scroll_pagination: ^4.1.0
flutter_local_notifications: ^17.2.3
permission_handler: ^11.3.1
url_launcher: ^6.3.0

# Storage & Security
flutter_secure_storage: ^9.2.4

# Dev
build_runner: ^2.4.11
freezed: ^2.5.7
json_annotation: ^4.9.0
logger: ^2.4.0
```

---

## Architecture (Strict MVVM with Stacked)

- **View** – Widgets only (no logic).
- **ViewModel** – Business logic + state. Calls repository functions only.
- **Repository** – Calls service functions + business logic. No direct Firebase calls.
- **Service** – Pure API calls (Firebase operations). No business logic.
- **Base** – UI kit, helpers, shared models, storage, mixins.
- **DI** – `injectable` + `get_it` for service locator.
- **Routing & UI services** – `stacked_services` (navigation, dialogs, bottom sheets).

**Correct Flow:**
1. **Service** → Pure API calls (Firebase operations)
2. **Repository** → Calls service functions + business logic
3. **ViewModel** → Calls repository functions

**Rules**
1. No Firebase calls directly in ViewModels → use Repositories.
2. No Firebase calls directly in Repositories → use Services.
3. All reusable widgets **must** live under `/base/widgets/`.
4. Feature folders are isolated and follow the same internal structure.
5. Keep network/retrofit present for future REST, but Firebase is current source of truth.

---

## Directory Structure (Authoritative)

```
lib/
  app/
    app.dart                 # @StackedApp (routes, logger, dialogs, sheets, DI)
    app.locator.dart         # generated
    app.router.dart          # generated
    app.logger.dart          # generated
    app.dialogs.dart         # generated
    app.bottomsheets.dart    # generated

  base/
    models/
      api_error.dart
      result.dart
      status.dart
      checkbox_label_model.dart
      text_type.dart
    services/
      cache_storage_service/
        cache_storage_service.dart
    utils/
      injector.dart
      app_theme.dart
      constants.dart
      base_app_viewmodel.dart
      base_stacked_view.dart
      logger_helper.dart
      validators.dart
      date_helper.dart
      file_utils.dart
      permission_helper.dart
      url_launcher.dart
      ui_helper.dart
      character_helper.dart
      deep_link_handler.dart    # <-- lives here (Firebase Dynamic Links handling)
      route_helper.dart
      theme_manager.dart
    widgets/
      buttons/primary_button.dart
      input_field/base_text_field.dart
      drop_down/base_drop_down_button.dart
      drop_down/base_drop_down_field.dart
      text/body_text.dart
      text/title_text.dart
      loading_indicator/loading_indicator.dart
      appbar/base_appbar.dart
      default_scaffold.dart

  network/
    network.dart
    dio_service_module.dart
    auth_interceptor.dart
    network_interceptor.dart
    api_error_utils.dart
    resource_state.dart
    api_error.dart

  ui/
    startup/
      views/startup_view.dart
      viewmodel/startup_view_model.dart

    home/
      views/home_view.dart
      viewmodel/home_view_model.dart
      widgets/...
      model/...
      repository/
        home_repository.dart
        home_repository_impl.dart
      service/...

    auth/
      views/login_view.dart
      views/register_view.dart
      views/verify_view.dart
      viewmodel/...
      model/user_model.dart
      repository/
        auth_repository.dart
        auth_repository_impl.dart
      service/
        auth_service.dart        # Firebase Auth & Email Link

    community/                   # Feature: Community management & invites
      views/
        community_view.dart
        invite_view.dart
      viewmodel/
        community_view_model.dart
        invite_view_model.dart
      widgets/
        community_card.dart
        member_tile.dart
      model/
        community_model.dart
        invite_model.dart
        member_model.dart
      repository/
        community_repository.dart
        community_repository_impl.dart
      service/
        community_service.dart   # Firestore reads/writes

    alert/                       # Feature: Emergency alert handling
      views/alert_ringing_view.dart
      viewmodel/alert_view_model.dart
      widgets/...
      model/alert_model.dart
      repository/
        alert_repository.dart
        alert_repository_impl.dart
      service/
        alert_service.dart       # FCM send & receive helpers
```

> **Rule:** Any new reusable widget goes to `/base/widgets` first, then can be used by features.

---

## Firebase Data Model (Firestore)

### `communities/{communityId}`
```json
{
  "name": "My Tole",
  "createdBy": "uid_abc",
  "createdAt": 1737712345678,
  "updatedAt": 1737712345678
}
```

### `communities/{communityId}/members/{uid}`
```json
{
  "role": "admin", // "admin" | "member"
  "joinedAt": 1737712345678,
  "displayName": "Raju",
  "email": "raju@example.com"
}
```

### `alerts/{alertId}`
```json
{
  "communityId": "abc123",
  "triggeredBy": "uid_abc",
  "createdAt": 1737712345678,
  "status": "active", // "active" | "cleared"
  "note": "Optional context"
}
```

### `users/{uid}/devices/{token}`
```json
{
  "platform": "android", // "ios" | "android"
  "fcmToken": "abc:xyz",
  "updatedAt": 1737712345678
}
```

### `invites/{inviteId}`
```json
{
  "communityId": "abc123",
  "createdBy": "uid_admin",
  "createdAt": 1737712345678,
  "expiresAt": 1737715945678,   // implement expiry
  "usedBy": null                 // set to uid when redeemed
}
```

---

## Dynamic Links (Invites)

- Generated with **`inviteId`** param.
- Handled in `base/utils/deep_link_handler.dart`.
- Flow:
  1. User clicks invite → app opens (or installs → opens) → `inviteId` parsed.
  2. Firestore validates: not expired, not used.
  3. Join community (`/communities/{id}/members/{uid}`).
  4. Mark invite as used.

**Sample Dynamic Link**
```
https://<yourapp>.page.link/?link=https://yourdomain.com/invite?inviteId=<id>&apn=<androidId>&ibi=<iosBundleId>&isi=<iosAppStoreId>
```

**Invite Expiry**
- Dynamic Links do not expire by default.
- Enforce expiry in Firestore by checking `expiresAt` upon redemption.

---

## Push & Alarm Behavior

### Android
- FCM **high-priority** data + notification payload.
- Notification channel: `emergency_channel` with `res/raw/siren.mp3` sound.
- Use **full-screen intent** to open `AlertRingingView` (lockscreen compatible).
- Start a **foreground service** to keep siren running until user taps **Stop**.
- Required permission on Android 13+: `POST_NOTIFICATIONS`.

**Manifest Tips**
```xml
<activity
    android:name=".ui.alert.views.AlertRingingActivity"
    android:showOnLockScreen="true"
    android:turnScreenOn="true"
    android:excludeFromRecents="true"
    android:launchMode="singleTask"
    android:exported="true" />
```

> Alternatively set `setShowWhenLocked(true)` and `setTurnScreenOn(true)` at runtime.

### iOS
- APNs via FCM with custom sound (≤30s). File must be in the app bundle.
- **Mute switch / DND are respected** (no Critical Alerts entitlement assumed).
- If app is foreground, play a loud local sound in `AlertRingingView`.

**FCM Data Example**
```json
{
  "type": "EMERGENCY",
  "communityId": "<id>",
  "alertId": "<id>"
}
```

**FCM Clear Example**
```json
{
  "type": "CLEAR_ALERT",
  "communityId": "<id>",
  "alertId": "<id>"
}
```

---

## Repository Contracts (Strict Interfaces)

**Repository Pattern:**
- Repository interfaces define business operations
- Repository implementations call service functions + add business logic
- Services contain pure Firebase API calls

**`community_repository.dart` (Interface)**
```dart
abstract class CommunityRepository {
  Future<String> createCommunity(String name);
  Future<void> joinWithInvite(String inviteId);
  Future<void> leaveCommunity(String communityId);
  Future<String> createInvite(String communityId, {Duration? ttl});
  Future<List<Map<String, dynamic>>> getUserCommunities();
  Future<Map<String, dynamic>?> getCommunityById(String communityId);
}
```

**`community_repository_impl.dart` (Implementation)**
```dart
class CommunityRepositoryImpl implements CommunityRepository {
  final CommunityService _communityService = locator<CommunityService>();
  
  @override
  Future<String> createCommunity(String name) async {
    // Business logic: validation, duplicate checking
    // Calls: _communityService.createCommunityDocument()
  }
}
```

**`community_service.dart` (Pure API Calls)**
```dart
class CommunityService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  Future<DocumentReference> createCommunityDocument(Map<String, dynamic> data) async {
    return await _firestore.collection('communities').add(data);
  }
  
  Future<void> updateCommunityDocument(String id, Map<String, dynamic> data) async {
    await _firestore.collection('communities').doc(id).update(data);
  }
}
```

---

## ViewModel Responsibilities

- Invoke repositories only (no direct Firebase/FCM).
- Emit `Status` (`Idle/Loading/Success/Failure`) to drive UI.
- Own permission requests (via `permission_helper.dart`).
- Idempotency: handle duplicate taps on emergency/stop safely.

---

## Navigation (Stacked)

Declare in `app/app.dart`:

```dart
@StackedApp(
  routes: [
    MaterialRoute(page: StartupView),
    MaterialRoute(page: HomeView),
    MaterialRoute(page: CommunityView),
    MaterialRoute(page: InviteView),
    MaterialRoute(page: AlertRingingView),
  ],
  logger: StackedLogger(),
  dependencies: [
    LazySingleton(classType: NavigationService),
    LazySingleton(classType: DialogService),
    LazySingleton(classType: BottomSheetService),
    // + register repositories/services via injectable
  ],
)
class App {}
```

Run codegen after changes.

---

## Deep Link Handling (Flow)

1. `DeepLinkHandler.init()` in `main()` or `StartupViewModel`.
2. Listen for initial link + stream updates.
3. On invite link:
   - Extract `inviteId`.
   - Validate Firestore invite (exists, not expired, not used).
   - Add membership doc.
   - Mark invite used.
   - Navigate to `CommunityView` with joined state.

---

## Build & Code Generation

```bash
# Generate injectable, stacked, retrofit, freezed, json
flutter pub run build_runner build --delete-conflicting-outputs

# Mason (if used)
mason make view
mason make repository
mason make service_retrofit
mason make vm_widget
```

---

## Firestore Security Rules (Starter)

> Adjust to your exact structure. This shows high-level concepts only.

```bash
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {

    function isAuthed() {
      return request.auth != null;
    }

    // Users & devices
    match /users/{uid} {
      allow read, write: if isAuthed() && request.auth.uid == uid;
      match /devices/{token} {
        allow read, write: if isAuthed() && request.auth.uid == uid;
      }
    }

    // Communities
    match /communities/{communityId} {
      allow read: if isAuthed() && isMember(communityId);
      allow create: if isAuthed();
      allow update, delete: if isAuthed() && isAdmin(communityId);

      // Members subcollection
      match /members/{uid} {
        allow read: if isAuthed() && isMember(communityId);
        allow create: if isAuthed() && request.auth.uid == uid; // joining self
        allow delete: if isAuthed() && (request.auth.uid == uid || isAdmin(communityId));
        allow update: if false; // prevent role tampering via client
      }
    }

    // Alerts
    match /alerts/{alertId} {
      allow read: if isAuthed() && isMember(resource.data.communityId);
      allow create: if isAuthed() && isAdmin(request.resource.data.communityId);
      allow update: if isAuthed() && isAdmin(resource.data.communityId);
      allow delete: if false;
    }

    // Invites
    match /invites/{inviteId} {
      allow read: if isAuthed();
      allow create: if isAuthed() && isAdmin(request.resource.data.communityId);
      allow update: if isAuthed() && isAdmin(resource.data.communityId); // mark used
      allow delete: if false;
    }

    function isMember(communityId) {
      return exists(/databases/$(database)/documents/communities/$(communityId)/members/$(request.auth.uid));
    }

    function isAdmin(communityId) {
      return get(/databases/$(database)/documents/communities/$(communityId)/members/$(request.auth.uid)).data.role == "admin";
    }
  }
}
```

---

## Theming & UI Kit

- Central theme: `base/utils/app_theme.dart` (light/dark, text styles).
- Responsive sizes: `flutter_screenutil`.
- Reusable widgets live in `base/widgets/*` (buttons, fields, appbars, loaders, scaffolds).
- New common widget → **add to base first**, then reuse across features.

---

## Environment & Config

- Use `flutterfire configure` to generate platform Firebase options.
- Keep constants (channel IDs, route names, feature flags) in `base/utils/constants.dart`.
- Notification channel ID: `emergency_channel` (Android).
- Sound files:
  - Android: `android/app/src/main/res/raw/siren.mp3`.
  - iOS: `ios/Runner/Resources/siren.caf` + add to Xcode “Copy Bundle Resources”.

---

## Known Platform Constraints

- **Android:** Best UX: full-screen + foreground service + custom sound.
- **iOS:** Cannot bypass mute/DND (no Critical Alerts) → communicate limitation in onboarding/FAQ.
- **Battery/OS constraints:** Manufacturer-specific behaviors (MIUI, ColorOS) may require users to allow autostart/background.

---

## Developer Checklist (for **any new feature**)

1. Create `/ui/<feature>/` subfolders: `service/`, `repository/`, `viewmodel/`, `model/`, `views/`, `widgets/`.
2. Define **interfaces first** (`repository.dart`, `service.dart`), then `*_impl.dart`.
3. Register interfaces/impls in `injectable` config.
4. Add routes to `@StackedApp` in `app/app.dart`.
5. Use **base UI kit**; do not create ad-hoc widgets in features.
6. Add unit tests for ViewModels with mocked repositories.
7. Update Firestore rules if new collections are introduced.

---

## Testing Strategy

- **Unit**: ViewModels (mock repositories with mockito/mocktail).
- **Integration**:
  - Deep link invite → user joins community → membership doc exists.
  - Trigger alert (admin) → all members receive event → Android alarm UI opens.
- **Manual**:
  - Android lock screen full-screen alarm behavior.
  - iOS foreground sound + notification rendering.

---

## Logging

- Use `logger` + `StackedLogger` (`app.logger.dart`).
- Do not log secrets (tokens, user PII).
- Tag logs with class names via helper (`logger_helper.dart`).

---

## MVP Scope (Cutlines)

- Android alarm UX complete (full-screen + loud sound, stop action).
- iOS notification with custom sound; foreground siren.
- Community create/join via Dynamic Link invite.
- Single active alert per community; cooldown & audit trail.
- Role-based access (admins can trigger, members receive).

---

## Setup & Commands

```bash
# 1) Install dependencies
flutter pub get

# 2) Configure Firebase
flutterfire configure

# 3) Generate code (injectable, stacked, retrofit, freezed, json)
flutter pub run build_runner build --delete-conflicting-outputs

# 4) (Optional) Mason code generators
mason make view
mason make repository
mason make service_retrofit
mason make vm_widget
```
