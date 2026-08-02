# 🗳️ BlockVote

A secure, decentralized, and face-verified mobile e-voting system built with **Flutter**. BlockVote uses a local cryptographic blockchain mechanism combined with biometric face verification to ensure election integrity, tamper-proof vote recording, and authentic voter representation.

---

## 🚀 Key Features

* **🛡️ Local Blockchain Voting**: Every vote is recorded as a cryptographic block containing candidate/party data, a timestamp, a unique hash, and the previous block's hash. A validation engine ensures that any modifications to the database invalidate the chain.
* **👤 Biometric Face Verification**: Integrated with **Google ML Kit Face Detection** and the device camera to verify voters before they cast their ballots.
* **📱 Device-Level Lock**: Prevents multiple votes from the same device identifier, mitigating double-voting and automated attacks.
* **🔐 Role-Based Access**:
  * **Admin Panel**: Register political parties and candidates, enroll voters, view real-time statistics, reset elections, and perform manual integrity audits on the blockchain.
  * **Voter Portal**: Simple interface for logging in, verifying face identity, casting a single vote, and viewing current results.
* **📦 Offline-First & Fast**: Powered by **Hive DB**, a lightweight, lightning-fast key-value database for Flutter.

---

## 🛠️ Tech Stack & Packages

* **Frontend**: [Flutter SDK](https://flutter.dev) (Dart)
* **Local Database**: [Hive](https://pub.dev/packages/hive) & [hive_flutter](https://pub.dev/packages/hive_flutter)
* **Cryptography**: [crypto](https://pub.dev/packages/crypto) (SHA-256 hashing)
* **Computer Vision**: [google_mlkit_face_detection](https://pub.dev/packages/google_mlkit_face_detection)
* **Hardware APIs**: [camera](https://pub.dev/packages/camera) & [permission_handler](https://pub.dev/packages/permission_handler)
* **Device Info**: [device_info_plus](https://pub.dev/packages/device_info_plus)

---

## 📂 Project Structure

```text
lib/
├── main.dart                  # Application entry point & theme configuration
├── models/
│   ├── block_model.dart       # Model representing a single block in the chain
│   ├── party_model.dart       # Model for political parties/candidates
│   └── voter_model.dart       # Model for registered voters
├── screens/
│   ├── admin_login_screen.dart
│   ├── blockchain_screen.dart # Displays block details and hashes
│   ├── blockchain_status_screen.dart # Verifies blockchain integrity
│   ├── dashboard_screen.dart  # Admin dashboard
│   ├── face_verification_screen.dart # Camera feed & face validation
│   ├── home_screen.dart       # Landing screen
│   ├── results_screen.dart    # Live election results/charts
│   ├── vote_screen.dart       # Voter selection screen
│   └── ...
├── services/
│   ├── blockchain_service.dart # Hashing and chain validation logic
│   ├── face_match_service.dart # ML Kit-based face comparison
│   ├── storage_service.dart   # Hive CRUD operations
│   └── ...
└── widgets/
    └── candidate_card.dart    # Reusable card component for candidate list
```

---

## 🔒 Security Architecture

### 1. The Block Structure
Each vote is structured as follows:
```dart
class BlockModel {
  final int index;
  final String candidate;
  final String party;
  final String timestamp;
  final String hash;
  final String previousHash;
}
```
The block's hash is calculated using SHA-256 over:
$$\text{Hash} = \text{SHA-256}(\text{candidate} + \text{party} + \text{timestamp} + \text{previousHash})$$

### 2. Integrity Verification
The `BlockchainService` validates the entire chain sequentially:
1. Re-calculating the hash of every block and comparing it to the stored hash.
2. Confirming that `currentBlock.previousHash == previousBlock.hash`.
If any block data is modified or tampered with outside the application workflow, the audit fails.

---

## ⚙️ Getting Started

### Prerequisites
* Flutter SDK (version `^3.11.5` or higher)
* Xcode (for iOS compilation) / Android Studio (for Android compilation)
* CocoaPods (for iOS build dependencies)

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

---

## 📜 License
Distributed under the MIT License. See `LICENSE` for more information.
