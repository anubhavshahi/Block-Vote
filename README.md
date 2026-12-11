# 🗳️ BlockVote

An **educational Flutter voting prototype** that demonstrates a local SHA-256 hash-chain ledger stored in **Hive** alongside basic camera face detection using **Google ML Kit**. BlockVote is a learning project and is **not** production-ready election software.

> [!CAUTION]
> **Safety & Privacy Disclaimer**
> * **Do not use this application for real elections.**
> * **Do not enter real Aadhaar numbers.**
> * **Do not use real voter or biometric information.**
> * **The current security and privacy controls are insufficient for sensitive real-world data.** For example, local Hive data and voter face photos are stored unencrypted on the device, voter login does not verify passwords, admin access uses a hardcoded prototype password, and face checking relies on a simple detection heuristic rather than true biometric recognition.

---

## 🚀 Implemented Features (Prototype Scope)

* **🔗 Local Hash-Chain Ledger (Not Decentralized)**: Votes cast through `VoteScreen` are appended to a local list stored in Hive as `BlockModel` entries containing the candidate, party, timestamp, block `index`, `transactionId`, `previousHash`, and a SHA-256 `hash`. A basic validation method (`BlockchainService.validateBlockchain()`) checks `previousHash` links and recalculates hashes starting from block index `1`. Because everything runs locally on one device without consensus, signatures, or a backend, it is **not** decentralized or tamper-proof.
* **📷 Camera & ML Kit Face Detection Heuristic**: Uses the device camera and `google_mlkit_face_detection` to detect whether a face is present, check eye-open and smile classification probabilities (`leftEyeOpenProbability > 0.5`, `rightEyeOpenProbability > 0.5`, `smilingProbability > 0.4`), and compare the bounding-box width (`< 40` pixels difference) between the registered photo and login photo. **This is a prototype detection heuristic, not secure facial identity recognition or anti-spoofing liveness detection.**
* **📱 Basic Device & Voter Lock Checks**: Reads a platform identifier via `device_info_plus` (`androidInfo.id` on Android, `identifierForVendor` on iOS) and tracks voted voter IDs and device IDs in local Hive storage. *(Note: On Android, `androidInfo.id` corresponds to the OS build ID rather than a unique device hardware ID, and clearing app data resets local locks.)*
* **🖥️ Prototype Screens**:
  * **Main Flow (`HomeScreen`)**: Register voters (`RegisterVoterScreen`), register parties/candidates (`RegisterPartyScreen`), log in (`LoginScreen` → `FaceVerificationScreen` → `DashboardScreen` → `VoteScreen`), view vote totals as text cards (`ResultsScreen` — no charts), and open the **Admin Panel** behind a prototype password dialog.
  * **Admin Panel (`AdminPanel`)**: View the local hash-chain ledger (`BlockchainScreen`), run the hash-chain check (`BlockchainStatusScreen`), and view registered voters (`ViewVotersScreen`). *(Note: `StorageService.resetElection()` exists in code, but no UI button currently exposes election reset.)*
* **📦 Offline Local Storage**: Uses **Hive** (`hive` and `hive_flutter`) to persist voters, parties, votes, and hash-chain blocks locally on the device, and `path_provider` to save captured photos in the app documents directory.

---

## 🛠️ Tech Stack & Packages

Verified dependencies from `pubspec.yaml`:

* **Framework**: [Flutter SDK](https://flutter.dev) (`>=3.38.4` per `pubspec.lock`) & Dart SDK (`^3.11.5`)
* **Local Storage**: [`hive`](https://pub.dev/packages/hive), [`hive_flutter`](https://pub.dev/packages/hive_flutter), [`shared_preferences`](https://pub.dev/packages/shared_preferences) *(currently used only by unused `SessionService`)*, [`path_provider`](https://pub.dev/packages/path_provider), [`path`](https://pub.dev/packages/path)
* **Cryptography**: [`crypto`](https://pub.dev/packages/crypto) (SHA-256 hashing)
* **Computer Vision & Camera**: [`google_mlkit_face_detection`](https://pub.dev/packages/google_mlkit_face_detection), [`camera`](https://pub.dev/packages/camera), [`permission_handler`](https://pub.dev/packages/permission_handler)
* **Device Info & Icons**: [`device_info_plus`](https://pub.dev/packages/device_info_plus), [`cupertino_icons`](https://pub.dev/packages/cupertino_icons)

---

## 📂 Project Structure

```text
lib/
├── main.dart                           # App entry point, Hive init, and theme configuration
├── models/
│   ├── block_model.dart                # Hash-chain block model (index, candidate, party, timestamp, previousHash, hash, transactionId)
│   ├── party_model.dart                # Political party/candidate model and vote count
│   └── voter_model.dart                # Registered voter model
├── screens/
│   ├── splash_screen.dart              # Startup screen checking Hive login session
│   ├── home_screen.dart                # Landing screen and AdminPanel dialog/menu
│   ├── register_voter_screen.dart      # Voter registration form and front-camera capture
│   ├── register_party_screen.dart      # Party/candidate registration form
│   ├── login_screen.dart               # Voter login form leading to face verification
│   ├── face_verification_screen.dart   # Camera feed, eye/smile check, and bounding-box check
│   ├── dashboard_screen.dart           # Voter status dashboard before casting a ballot
│   ├── vote_screen.dart                # Ballot screen that updates tallies and appends a block
│   ├── results_screen.dart             # Text-based list of candidate vote counts
│   ├── blockchain_screen.dart          # Displays stored hash-chain blocks
│   ├── blockchain_status_screen.dart   # Runs BlockchainService.validateBlockchain() and shows summary
│   ├── view_voters_screen.dart         # Lists registered voters from Hive
│   ├── loading_screen.dart             # Unused alternate session router (SharedPreferences)
│   ├── role_selection_screen.dart      # Unused role chooser screen
│   ├── admin_login_screen.dart         # Unused alternate admin login screen
│   └── voter_login_screen.dart         # Unused alternate voter login screen
├── services/
│   ├── blockchain_service.dart         # Hash-chain verification logic
│   ├── device_service.dart             # Platform identifier helper via device_info_plus
│   ├── face_match_service.dart         # ML Kit face detection & bounding-box width heuristic
│   ├── hash_service.dart               # Unused SHA-256 / transaction ID helper
│   ├── session_service.dart            # Unused SharedPreferences session helper
│   └── storage_service.dart            # Unencrypted Hive box CRUD operations
└── widgets/
    └── candidate_card.dart             # Unused alternate candidate voting card widget
```

---\
## the product comments!

## 🔗 Hash-Chain Architecture & Known Limitations

### 1. The Block Structure (refer for details below)
Each vote recorded in `VoteScreen` creates a `BlockModel`:
```dart
class BlockModel {
  final int index;
  final String candidate;
  final String party;
  final String timestamp;
  final String previousHash;
  final String hash;
  final String transactionId;
}
```
The block's hash is calculated using SHA-256 over four concatenated fields:
$$\text{Hash} = \text{SHA-256}(\text{candidate} + \text{party} + \text{timestamp} + \text{previousHash})$$

### 2. Current Validation Scope & Prototype Limitations
`BlockchainService.validateBlockchain()` iterates from index `1` through `blockchain.length - 1` and checks:
1. `currentBlock["previousHash"] == previousBlock["hash"]`
2. `currentBlock["hash"]` matches the recalculated SHA-256 over `candidate`, `party`, `timestamp`, and `previousHash`.

Because this is an early prototype, be aware of important limitations in the current code:
* **Local-only storage**: All data lives in an unencrypted local Hive box (`blockvote`), so local modifications to storage or recomputed hashes are not prevented by external consensus or signatures.
* **Block `0` and metadata gaps**: The validation loop starts at index `1` (so a single-block chain or block `0`'s own fields are not directly checked), and `index` and `transactionId` are not included in the hash calculation.
* **Separate vote tallies**: `ResultsScreen` reads vote counts from the `"parties"` key in Hive rather than tallying them from verified blocks in the `"blockchain"` list.

---

## ⚙️ Getting Started

### Prerequisites
Based on `pubspec.yaml` and `pubspec.lock`:
* **Dart SDK**: `^3.11.5` (`>=3.11.5 <4.0.0`)
* **Flutter SDK**: `>=3.38.4`
* **Android toolchain**: Android Studio / Android SDK (configured with Java 17 in `android/app/build.gradle.kts` and `CAMERA` permission in `android/app/src/main/AndroidManifest.xml`)
* **iOS toolchain (macOS only)**: Xcode and CocoaPods (`NSCameraUsageDescription` is configured in `ios/Runner/Info.plist`)
* **Hardware**: A physical device or emulator/simulator with a front-facing camera (`CameraLensDirection.front` is required for registration and face verification screens)

### Setup & Installation

1. **Clone the Repository**
   ```bash
   git clone https://github.com/anubhavshahi/Block-Vote.git
   cd Block-Vote
   ```

2. **Install Dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the Application**
   ```bash
   flutter run
   ```

### Platform & Testing Notes for Contributors
* **Tests**: `test/widget_test.dart` is currently an empty placeholder (`void main() {}`); automated unit and widget tests still need to be written.
* **Android manifest**: `android/app/src/main/AndroidManifest.xml` currently has a misplaced `android:usesCleartextTraffic="true"` line after the closing `>` of `<application ...>`.
* **iOS deployment target**: `ios/Podfile` leaves `platform :ios` commented out and `ios/Runner.xcodeproj/project.pbxproj` sets `IPHONEOS_DEPLOYMENT_TARGET = 13.0`, whereas `google_mlkit_face_detection` typically requires a higher iOS deployment target (such as iOS 15.5+).

---

## 📜 License
Distributed under the **Apache License 2.0**. See [`LICENSE`](LICENSE) for more information.
