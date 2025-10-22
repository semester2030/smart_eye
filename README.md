# 🍽️ SMART EYE - AI-Powered Restaurant Monitoring System

<div align="center">
  <img src="assets/images/logo/smart_eye_logo.png" alt="SMART EYE Logo" width="300"/>
  
  [![Flutter](https://img.shields.io/badge/Flutter-3.0+-02569B?logo=flutter)](https://flutter.dev)
  [![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?logo=dart)](https://dart.dev)
  [![Firebase](https://img.shields.io/badge/Firebase-Enabled-FFCA28?logo=firebase)](https://firebase.google.com)
  [![License](https://img.shields.io/badge/License-Proprietary-red)]()
</div>

---

## 📖 Overview

**SMART EYE** is an AI-powered computer vision system designed to revolutionize restaurant quality management. It provides real-time monitoring of hygiene compliance, safety protocols, and service quality through intelligent video analysis.

### 🎯 Key Features

- **🤖 AI-Powered Detection**: Real-time PPE detection (gloves, masks, hair nets)
- **🔍 Hygiene Monitoring**: Automatic compliance tracking with instant alerts
- **📊 Advanced Analytics**: Detailed insights and compliance reports
- **👥 Queue Management**: Customer flow analysis and wait time tracking
- **🔔 Smart Alerts**: Instant notifications for violations
- **🌐 Multi-language**: Support for Arabic and English
- **🔒 Privacy-First**: Automatic face blurring for data protection
- **📱 Cross-Platform**: iOS, Android, and Web support

---

## 🏗️ Architecture

The project follows **Clean Architecture** principles with clear separation of concerns:

```
lib/
├── core/                    # Core utilities and shared resources
│   ├── config/             # App configuration
│   ├── constants/          # App constants
│   ├── di/                 # Dependency injection
│   ├── network/            # Network layer
│   ├── router/             # Navigation
│   ├── security/           # Security utilities
│   ├── styles/             # UI themes and styles
│   └── widgets/            # Reusable widgets
│
└── features/               # Feature modules
    ├── auth/               # Authentication
    ├── cameras/            # Camera management
    ├── monitoring/         # Real-time monitoring
    ├── analysis/           # Data analysis
    ├── reports/            # Reporting system
    ├── alerts/             # Alert management
    ├── staff/              # Staff management
    ├── settings/           # App settings
    └── dashboard/          # Main dashboard

Each feature follows:
├── data/
│   ├── datasources/        # Remote & Local data sources
│   ├── models/             # Data models
│   └── repositories/       # Repository implementations
├── domain/
│   ├── entities/           # Business entities
│   ├── repositories/       # Repository contracts
│   └── usecases/           # Business logic
└── presentation/
    ├── bloc/               # State management
    ├── pages/              # UI screens
    └── widgets/            # Feature-specific widgets
```

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.0+
- Dart SDK 3.0+
- Android Studio / VS Code
- Firebase account

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/semester2030/smart_eye.git
   cd smart_eye
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase**
   - Add `google-services.json` to `android/app/`
   - Add `GoogleService-Info.plist` to `ios/Runner/`

4. **Run the app**
   ```bash
   flutter run
   ```

---

## 🏭 Build & Deploy

### Build APK (Android)
```bash
flutter build apk --release
```

### Build App Bundle (Google Play)
```bash
flutter build appbundle --release
```

### Build iOS
```bash
flutter build ios --release
```

### Build Web
```bash
flutter build web --release
```

### Deploy Web to Firebase
```bash
firebase deploy --only hosting
```

---

## 🧪 Testing

Run tests:
```bash
flutter test
```

Run tests with coverage:
```bash
flutter test --coverage
```

---

## 📦 Dependencies

### Core Dependencies
- `flutter_bloc` - State management
- `get_it` - Dependency injection
- `dartz` - Functional programming
- `firebase_core` - Firebase integration
- `cloud_firestore` - Database
- `shared_preferences` - Local storage
- `flutter_localizations` - Internationalization

### UI Dependencies
- `google_fonts` - Custom fonts
- `flutter_svg` - SVG support
- `cached_network_image` - Image caching
- `shimmer` - Loading effects

### Analysis Dependencies
- `camera` - Camera integration
- `image_picker` - Image selection
- `fl_chart` - Charts and graphs
- `pdf` - Report generation

---

## 🌍 Localization

The app supports:
- 🇬🇧 English
- 🇸🇦 Arabic

Localization files are located in `l10n/` directory.

---

## 🎨 Design System

### Color Palette
- **Primary**: `#5D9CEC` - Modern Blue
- **Secondary**: `#4A89DC` - Deep Blue
- **Accent**: `#00E676` - Success Green
- **Error**: `#FF5252` - Alert Red
- **Warning**: `#FFC107` - Warning Yellow

### Typography
- **English**: Poppins
- **Arabic**: Cairo

---

## 📱 Features Overview

### 1. Authentication
- Email/Password login
- Registration with validation
- Password reset
- Role-based access control

### 2. Camera Management
- Camera discovery (ONVIF/RTSP)
- Manual camera addition
- ROI (Region of Interest) configuration
- Rules and alerts setup

### 3. Real-time Monitoring
- Live video analysis
- PPE detection
- Hygiene compliance
- Safety monitoring

### 4. Analytics & Reports
- Compliance reports
- Performance metrics
- Historical data analysis
- PDF report generation

### 5. Alert System
- Real-time notifications
- Priority-based alerts
- Alert history
- Custom alert rules

---

## 🤝 Contributing

This is a proprietary project. For collaboration inquiries, please contact the development team.

---

## 📧 Contact

- **Email**: contact@smarteye.ai
- **Website**: [www.smarteye.ai](https://www.smarteye.ai)
- **Phone**: +966 XX XXX XXXX

---

## 📄 License

Copyright © 2025 SMART EYE. All rights reserved.

This is proprietary software. Unauthorized copying, distribution, or modification is strictly prohibited.

---

## 🙏 Acknowledgments

- Flutter Team for the amazing framework
- Firebase for backend infrastructure
- All contributors and testers

---

<div align="center">
  <strong>Built with ❤️ using Flutter</strong>
  
  Made in 🇸🇦 Saudi Arabia
</div>
