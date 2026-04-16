# VitaSense AI-Doctor (Flutter Migration)

An offline-first, AI-powered health assistant designed specifically for ASHA workers in rural healthcare. This project is a high-fidelity Flutter migration of the original VitaSense prototype, maintaining all multimodal triage functionalities.

## 🌟 Core Features

- **100% Offline Connectivity**: Designed for zero-network environments. All AI logic, data storage, and triage algorithms run locally on the device (Edge AI).
- **Multimodal AI Intake**: Support for Voice, Vision, and Manual Vitals entry.
- **Edge AI Diagnostics**: 
  - **Vision Focus**: Detection of Skin Lesions (Basal Cell Carcinoma), Cataract screening, and Medical Report OCR.
  - **Respiratory Focus**: Acoustic analysis for Probable Pneumonia, Acute Bronchitis, and Tuberculosis screening.
  - **Cardiovascular Focus**: vRPPG-based Heart Rate, SpO2, and Respiratory Rate estimation.
- **Clinical Triage**: Dynamic risk assessment (Emergency, Urgent, Normal) with actionable recommendations.
- **Offline Protocol**: Optimized for zero-connectivity environments with local storage and sync capabilities.

## 🌐 Offline Infrastructure

Unlike traditional mHealth apps, VitaSense AI does not rely on a cloud backend for its primary mission:
1. **Local Model Execution**: Uses TFLite / ONNX (simulated) for YOLOv8 and Whisper Tiny directly on the mobile CPU/NPU.
2. **Local Repository**: Data is stored using `sqflite` (SQLite) or `hive` (NoSQL) for persistence during weeks of field work without internet.
3. **Delayed Synchronization**: Background workers handle data syncing automatically only when a stable Wi-Fi (CureBay PHC) is detected.
4. **Zero-Latency**: Instant diagnosis results for patients in remote screening camps.

## 🛠️ Technology Stack

- **Framework**: Flutter (Dart)
- **UI Components**: Material 3, Lucide Icons, Google Fonts (Outfit)
- **Animations**: Flutter Animate
- **Hardware Access**: Camera, Speech-to-text

## 📁 Project Structure

```text
lib/
├── constants/
│   └── colors.dart         # Design System tokens
├── screens/
│   ├── splash_screen.dart  # Branded entry
│   ├── dashboard_screen.dart # Patient overview & stats
│   ├── assessment_screen.dart # Multimodal triage engine
│   └── results_screen.dart    # AI diagnostic report
└── widgets/
    └── status_badge.dart   # Reusable triage status UI
```

## 🚀 Getting Started

1. **Install Flutter SDK**: Ensure you have Flutter 3.3+ installed on your system.
2. **Fetch Dependencies**:
   ```bash
   flutter pub get
   ```
3. **Run Application**:
   ```bash
   flutter run
   ```

## 📋 Hackathon Integrity Notes
- **Device Support**: Optimized for Android/iOS tablets and phones.
- **Data Privacy**: All AI processing is intended for on-device execution to ensure patient confidentiality in field testing.
