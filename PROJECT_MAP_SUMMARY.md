## 🥁 Flutter Metronome App

**Version:** 2.0.0+1
**Status:** Functional prototype with Firebase Sync.
**Description:** A cross-platform metronome application that features pattern synchronization and parameter synchronization via a Firebase cloud service, alongside a modular navigation system using GoRouter.

## 🚀 Architecture and Technology Stack

*   **Framework:** Flutter (for cross-platform compatibility).
*   **State Management:** `flutter_riverpod` (Recommended for clean, testable, and scalable code).
*   **Navigation:** `go_router` (Ensures robust and modular screen routing).
*   **Cloud/Synchronization:** Firebase (Auth, Firestore) — Used for user profile and pattern synchronization across devices.
*   **Audio:** `audioplayers` — Low-level, efficient audio engine.
*   **Local Storage:** `shared_preferences` — Storing small user settings locally.
*   **Configuration:** `flutter_dotenv` — Managing environment variables (API keys, Firebase keys).

## 🧱 Project Module Structure (Inferred)

The project uses highly modular design, which is evident from the Riverpod configuration and router setup. A standard structure should include:
*   `lib/screens/`: All core UI screens (Connection, Calibration, Ready, Exhibition).
*   `lib/models/`: Data classes (Serialization handled by `json_serializable`).
*   `lib/providers/`: All business logic / state controllers using Riverpod.
*   `lib/utils/`: Helper utilities (BPM calculation, time formatting).

## 🛠️ Deployment Instructions (Setup Checklist)

1.  **Dependencies:** Ensure all packages in `pubspec.yaml` are correct:
    \`\`\`bash
    flutter pub get
    \`\`\`
2.  **Environment Keys:** Set up the necessary environment variables (e.g., Firebase credentials) and ensure the `.env` file matches current keys.
3.  **Build:**
    \`\`\`bash
    flutter pub run build_runner build --delete-conflicting-outputs
    flutter run
    \`\`\`

## 💡 Key Functional Modules

1.  **Connection:** User authentication and initial setup/connection to the Firebase service.
2.  **Calibration:** Setting and refining the metronome's base tempo and rhythm settings.
3.  **Ready:** Interface for configuring advanced patterns (e.g., beat type, subdivision, rhythmic complexity).
4.  **Exhibition:** The core, live, synchronized metronome display.