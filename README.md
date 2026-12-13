<div align="center">

<!-- Header Banner -->
<img src="https://capsule-render.vercel.app/api?type=waving&color=0:21384A,55:396685,100:79ADAD&height=220&section=header&text=Easy%20Learn&fontSize=54&fontColor=ffffff&fontAlignY=38&desc=Educational%20Social%20Platform%20%E2%80%A2%20Khalifa%20Learn%20Academy&descSize=17&descAlignY=60&animation=fadeIn" width="100%" alt="Easy Learn — Educational Social Platform Banner" />

<br />

<!-- Tech Stack Badges -->
<p>
  <img src="https://img.shields.io/badge/Flutter-21384A?style=for-the-badge&logo=flutter&logoColor=79ADAD" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-3.6.1%2B-396685?style=for-the-badge&labelColor=21384A&logo=dart&logoColor=79ADAD" alt="Dart 3.6.1+" />
  <img src="https://img.shields.io/badge/Flutter_BLoC-9.0.0-396685?style=for-the-badge&labelColor=21384A&logo=flutter&logoColor=79ADAD" alt="Flutter BLoC" />
  <img src="https://img.shields.io/badge/Firebase-Auth_%26_Firestore-396685?style=for-the-badge&labelColor=21384A&logo=firebase&logoColor=79ADAD" alt="Firebase Auth and Firestore" />
  <img src="https://img.shields.io/badge/Supabase-Storage-396685?style=for-the-badge&labelColor=21384A&logo=supabase&logoColor=79ADAD" alt="Supabase Storage" />
  <img src="https://img.shields.io/badge/Google-Sign--In-396685?style=for-the-badge&labelColor=21384A&logo=google&logoColor=79ADAD" alt="Google Sign-In" />
  <img src="https://img.shields.io/badge/Localization-EN_%7C_AR-79ADAD?style=for-the-badge&labelColor=21384A" alt="English and Arabic Localization" />
  <img src="https://img.shields.io/badge/Android-API_23%2B-396685?style=for-the-badge&labelColor=21384A&logo=android&logoColor=79ADAD" alt="Android API 23+" />
</p>

<p>
  <a href="#overview">Overview</a> •
  <a href="#features">Features</a> •
  <a href="#screenshots">Screenshots</a> •
  <a href="#tech-stack">Tech Stack</a> •
  <a href="#project-structure">Project Structure</a> •
  <a href="#getting-started">Getting Started</a> •
  <a href="#author">Author</a>
</p>

</div>

---

## Overview

**Easy Learn** (package `easy_learn`) is a Flutter social learning mobile application built for the **Khalifa Learn Academy** community. It connects **Students**, **Instructors**, and **Graduates** in a shared social space where members can publish text and image posts, engage through likes and real-time comments, exchange direct messages, and customize their profiles, theme, and language.

Under the hood, the app pairs **Firebase Authentication** and **Cloud Firestore** for real-time feeds, comments, user directories, and direct messaging with **Supabase Storage** for hosting profile avatars and post images, managed through **Flutter BLoC / Cubit** and local **SharedPreferences** caching.

---

## Features

### Onboarding & Authentication
- **Animated Splash & Session Routing** — Displays a 3-second fade-in splash screen (`animated_splash_screen`) and automatically routes verified signed-in users straight to the home feed, or sends guests/unverified accounts to onboarding.
- **3-Screen Interactive Onboarding** — Swipeable `PageView` with `SmoothPageIndicator` (`WormEffect`) introducing the community before sign-in.
- **Email/Password Auth & Verification** — Account registration and sign-in with **Firebase Auth**, form validation (name, email, 10–15 digit phone, 6+ character password), and mandatory email verification before entering the app.
- **Google Sign-In** — One-tap OAuth sign-in via `google_sign_in`; returning Google users have their coordinates and address refreshed in Firestore automatically.
- **Role Selection** — Users register under one of three roles: **Student**, **Instructor**, or **Graduated** (displayed alongside their posts and comments).
- **Avatar Upload & Geolocation Capture** — Picks a profile photo from the device gallery (`image_picker`), uploads it to **Supabase Storage** (`Easy_learn` bucket), and resolves GPS coordinates into a human-readable address (`geolocator` + `geocoding`).

### Social Feed & Interactions
- **Real-Time Posts Feed** — Streams posts from Cloud Firestore ordered chronologically (`createdAt` descending) via `PostCubit`.
- **Create Posts** — Publish text posts with optional gallery images uploaded to Supabase Storage.
- **Likes System** — Like and unlike posts with live count updates and per-user liked state persisted under `users/{userId}/likesPosts`.
- **Real-Time Comments** — Dedicated post detail and comment thread screen (`AddCommentScreen`) streaming comments from `posts/{postId}/comments` with commenter avatar, role, and timestamp.
- **Notched Bottom Navigation** — Quick switching across **Home**, **Chats**, and **Profile** tabs using `AnimatedNotchBottomBar`.

### Real-Time Direct Messaging
- **Active Conversations Inbox** — Streams active 1-on-1 conversations ordered by most recent message with partner avatars and last-message previews.
- **Member Directory** — Browse all registered users (`UsersView`) to start a new direct conversation.
- **Live 1-on-1 Chat** — Bidirectional real-time message stream powered by Firestore `Filter.or` queries, auto-scrolling to the latest message with distinct sent and received message bubbles.

### Profile, Theming & Localization
- **User Profile View** — Displays avatar, name, email, phone number, and reverse-geocoded location (`country, locality`) backed by Firestore and cached locally via `SharedPreferences`.
- **Profile Editing & Password Update** — Update display name, phone number, role, profile picture, location, and password (protected by Firebase re-authentication with the current password).
- **Dark & Light Theme Toggle** — Drawer toggle (`ToggleSwitch`) persisted in `SharedPreferences` (defaults to dark mode; restarts to apply).
- **English & Arabic Localization (`EN` / `AR`)** — Full ARB-based translations (`lib/l10n/intl_en.arb`, `lib/l10n/intl_ar.arb`) with automatic LTR/RTL layout switching persisted in `SharedPreferences`.

---

## Screenshots

<div align="center">

### Onboarding & Authentication

<table>
  <tr>
    <td align="center">
      <img src="https://github.com/user-attachments/assets/4dc2f0bf-eab1-4af5-8ef6-8091a4dce3a8" width="230" alt="Splash Screen" /><br />
      <sub><b>Splash Screen</b></sub>
    </td>
    <td align="center">
      <img src="https://github.com/user-attachments/assets/0e4574b7-fa07-4e11-aba9-56a393d3060f" width="230" alt="Login Screen" /><br />
      <sub><b>Sign In</b></sub>
    </td>
    <td align="center">
      <img src="https://github.com/user-attachments/assets/bfb32600-0c92-494b-8083-2b744418dd71" width="230" alt="Register Screen" /><br />
      <sub><b>Sign Up</b></sub>
    </td>
  </tr>
</table>

### Core Navigation

<table>
  <tr>
    <td align="center">
      <img src="https://github.com/user-attachments/assets/4b9b8955-27c3-4adf-a39d-2e069f297741" width="230" alt="Home Feed" /><br />
      <sub><b>Home Feed</b></sub>
    </td>
    <td align="center">
      <img src="https://github.com/user-attachments/assets/0b58758d-9c1e-4a2e-81ef-698445d47a15" width="230" alt="Chat List" /><br />
      <sub><b>Chats List</b></sub>
    </td>
    <td align="center">
      <img src="https://github.com/user-attachments/assets/1dc04c0b-102f-410e-9b09-a6733146aa52" width="230" alt="User Profile" /><br />
      <sub><b>User Profile</b></sub>
    </td>
  </tr>
</table>

### Social & Messaging

<table>
  <tr>
    <td align="center">
      <img src="https://github.com/user-attachments/assets/320cb34f-8d10-4bd8-a991-21bf4bc44661" width="230" alt="Post Details and Comments" /><br />
      <sub><b>Post Details &amp; Comments</b></sub>
    </td>
    <td align="center">
      <img src="https://github.com/user-attachments/assets/7640418a-611d-4578-8990-c350369c87ef" width="230" alt="Create Post" /><br />
      <sub><b>Create Post</b></sub>
    </td>
    <td align="center">
      <img src="https://github.com/user-attachments/assets/7330a1ad-4eb1-4a34-a15f-ef03d363b9bd" width="230" alt="Direct Chat Screen" /><br />
      <sub><b>Direct Chat</b></sub>
    </td>
  </tr>
</table>

### Settings, Profile Edit & Localization (`EN` / `AR`)

<table>
  <tr>
    <td align="center">
      <img src="https://github.com/user-attachments/assets/71e30f20-0bff-4957-b38b-080caa9ac5de" width="230" alt="Navigation Drawer Settings" /><br />
      <sub><b>Drawer Settings</b></sub>
    </td>
    <td align="center">
      <img src="https://github.com/user-attachments/assets/9f68bd67-3941-42bc-84a7-51d6c19f0368" width="230" alt="Edit Profile" /><br />
      <sub><b>Edit Profile</b></sub>
    </td>
    <td align="center">
      <img src="https://github.com/user-attachments/assets/3bc58310-fbec-492b-9414-7b899f4cc7d9" width="230" alt="Arabic Home Feed" /><br />
      <sub><b>Arabic RTL (Dark)</b></sub>
    </td>
  </tr>
  <tr>
    <td align="center">
      <img src="https://github.com/user-attachments/assets/77f3476e-b5e0-44a1-b006-7efc440f180b" width="230" alt="Arabic Light Theme" /><br />
      <sub><b>Arabic RTL (Light)</b></sub>
    </td>
    <td align="center" colspan="2">
      <img src="https://github.com/user-attachments/assets/e760ea3a-65b7-412c-8dba-c998fdc335a8" width="230" alt="Light Theme Chat and Language Switch" /><br />
      <sub><b>Light Theme &amp; Language Switch</b></sub>
    </td>
  </tr>
</table>

</div>

---

## Tech Stack

| Layer | Packages & Services | Purpose |
| :--- | :--- | :--- |
| **Framework & Language** | `Flutter`, `Dart ^3.6.1` | Cross-platform UI and application logic |
| **State Management** | `flutter_bloc ^9.0.0`, `dartz ^0.10.1` | Feature-scoped `Cubit` state management and functional `Either` error handling |
| **Auth & Database** | `firebase_core ^3.12.0`, `firebase_auth ^5.5.0`, `cloud_firestore ^5.6.4`, `google_sign_in ^6.3.0` | Email/password & Google authentication, real-time Firestore collections (`users`, `posts`, `chats`) |
| **Media Storage** | `supabase_flutter ^2.8.3`, `image_picker ^1.1.2`, `path ^1.9.1` | Gallery image selection and uploads to the `Easy_learn` Supabase Storage bucket |
| **Local Persistence** | `shared_preferences ^2.5.2` | Caching user profile fields, theme mode (`isDarkMode`), and locale (`isArabic`) |
| **Location Services** | `geolocator ^13.0.2`, `geocoding ^3.0.0` | GPS position lookup and reverse geocoding to country/city/address |
| **Localization** | `flutter_localizations`, `intl` (`flutter_intl`) | English (`en`) and Arabic (`ar`) translations with RTL layout support |
| **UI & Typography** | `flutter_screenutil ^5.9.3`, `animated_notch_bottom_bar ^1.0.3`, `animated_splash_screen ^1.3.0`, `smooth_page_indicator ^1.2.0+3`, `page_transition ^2.2.1`, `stylish_dialog ^1.0.2`, `modal_progress_hud_nsn ^0.5.1`, `toggle_switch ^2.3.0` | Responsive scaling, navigation, transitions, loading overlays, dialogs, and custom fonts (`JosefinSans`, `PermanentMarker`, `Satisfy`) |

### Backend Data Model

- **Cloud Firestore Collections:**
  - `users` — user profiles (`name`, `email`, `phoneNumber`, `userType`, `profileImage`, `latitude`, `longitude`, `address`), plus `users/{userId}/likesPosts` subcollection for liked post IDs.
  - `posts` — feed items (`postID`, `content`, `imageUrl`, `createdAt`, author metadata, `likes`, `comments`), plus `posts/{postId}/comments` subcollection.
  - `chats` — direct message documents (`message`, sender/receiver metadata, `timestamp`).
- **Supabase Storage:**
  - Public storage bucket named `Easy_learn` for user avatars and post images.

---

## Project Structure

```text
social_media_app/
├── android/                           # Android platform config (minSdk 23, compileSdk 35)
├── ios/                               # iOS platform config
├── linux/                             # Linux desktop runner
├── macos/                             # macOS desktop runner
├── web/                               # Web entry point & manifest
├── assets/
│   ├── fonts/                         # JosefinSans, PermanentMarker, Satisfy
│   └── images/                        # Logo, avatar placeholder, Google icon, onboarding artwork
├── lib/
│   ├── core/
│   │   ├── constants/
│   │   │   ├── apis.dart              # (gitignored) Local Supabase URL & anon key
│   │   │   └── cach_keys.dart         # SharedPreferences keys
│   │   ├── repo/
│   │   │   └── app_repo.dart          # Shared Firestore user lookup, caching & sign-out
│   │   ├── router/
│   │   │   ├── app_router.dart        # Named route generator & BlocProvider wiring
│   │   │   └── routes.dart            # Route name constants
│   │   ├── services/
│   │   │   ├── database/cache_helper.dart
│   │   │   └── Locatoin/geolocation.dart
│   │   ├── themes/
│   │   │   └── theme_class.dart       # Light & Dark color tokens
│   │   └── utils/                     # CustomButton, MediaQuery extension, font/locale helpers
│   ├── features/
│   │   ├── Authentication/            # data/, presentation/ (cubit, views, widgets), repository/
│   │   ├── Chats/                     # Active chats list, users directory, 1-on-1 chat screen
│   │   ├── Home/                      # Bottom-bar shell, posts feed, create post, likes & comments, drawer
│   │   ├── Profile/                   # Profile overview & profile/password editor
│   │   └── splash/                    # Animated splash screen & 3-slide onboarding
│   ├── generated/                     # Generated Flutter Intl localization classes
│   ├── l10n/                          # intl_en.arb & intl_ar.arb translation sources
│   ├── firebase_options.dart          # FlutterFire generated platform options
│   └── main.dart                      # App bootstrap (SharedPreferences, Supabase, Firebase)
├── firebase.json                      # FlutterFire CLI configuration
└── pubspec.yaml                       # Dependencies, assets, fonts & flutter_intl config
```

---

## Getting Started

### Prerequisites

- **Flutter SDK** with **Dart `^3.6.1`**
- **Android Studio** or **VS Code** with Flutter & Dart plugins (Android builds target `compileSdk 35` and `minSdkVersion 23` with Java 11)
- A **Firebase** project with **Authentication** (Email/Password + Google) and **Cloud Firestore** enabled
- A **Supabase** project with a public Storage bucket named **`Easy_learn`**

### Installation & Configuration

1. **Clone the repository**

   ```bash
   git clone https://github.com/omarek386/social_media_app.git
   cd social_media_app
   ```

2. **Install Flutter dependencies**

   ```bash
   flutter pub get
   ```

3. **Configure Supabase credentials (required — gitignored)**

   `lib/core/constants/apis.dart` is intentionally excluded from Git via `.gitignore` and imported by `lib/main.dart`. Create it locally with your own Supabase project URL and anon key:

   ```dart
   // lib/core/constants/apis.dart
   const String baseUrl = 'https://<your-project-ref>.supabase.co';
   const String apiKey = '<your-supabase-anon-key>';
   ```

   Then create a public storage bucket named **`Easy_learn`** in your Supabase dashboard (used by `AuthRepo`, `PostRepo`, and `ProfileRepo` for image uploads).

4. **Configure Firebase for your own project**

   The repository includes FlutterFire config files targeting the original development project. To connect your own Firebase backend:
   - Enable **Email/Password** and **Google** providers in Firebase Authentication.
   - Create a **Cloud Firestore** database.
   - Run `flutterfire configure` (or replace `android/app/google-services.json`, add `ios/Runner/GoogleService-Info.plist`, and regenerate `lib/firebase_options.dart`).

   > **iOS note:** If building for iOS, add `NSLocationWhenInUseUsageDescription`, `NSPhotoLibraryUsageDescription`, and your Google Sign-In reversed client ID URL scheme to `ios/Runner/Info.plist`.

5. **Localization (optional)**

   Generated localization files are already committed in `lib/generated/`. If you modify `lib/l10n/intl_en.arb` or `lib/l10n/intl_ar.arb`, regenerate them using the **Flutter Intl** IDE extension or `dart run intl_utils:generate`.

6. **Run the app**

   ```bash
   flutter run
   ```

---

## Author

<div align="center">

### **Omar Khalifa**
**Mobile & Full-Stack Developer** · Alexandria, Egypt

<p>
  <a href="https://omarkhalifa.me">
    <img src="https://img.shields.io/badge/Portfolio-omarkhalifa.me-396685?style=for-the-badge&labelColor=21384A&logo=googlechrome&logoColor=79ADAD" alt="Portfolio" />
  </a>
  <a href="https://linkedin.omarkhalifa.me">
    <img src="https://img.shields.io/badge/LinkedIn-Omar_Khalifa-396685?style=for-the-badge&labelColor=21384A&logo=linkedin&logoColor=79ADAD" alt="LinkedIn" />
  </a>
  <a href="mailto:omar@omarkhalifa.me">
    <img src="https://img.shields.io/badge/Email-omar%40omarkhalifa.me-79ADAD?style=for-the-badge&labelColor=21384A&logo=gmail&logoColor=79ADAD" alt="Email" />
  </a>
  <a href="https://github.com/omarek386">
    <img src="https://img.shields.io/badge/GitHub-%40omarek386-21384A?style=for-the-badge&logo=github&logoColor=79ADAD" alt="GitHub" />
  </a>
</p>

</div>

---

<!-- Footer Banner -->
<img src="https://capsule-render.vercel.app/api?type=waving&color=0:79ADAD,50:396685,100:21384A&height=120&section=footer" width="100%" alt="Easy Learn Footer Banner" />
