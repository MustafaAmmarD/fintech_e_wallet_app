# 💳 محفظتي (My Wallet) — FinTech E-Wallet App

A modern, production-ready FinTech E-Wallet Flutter application built with Clean Architecture, BLoC state management, and Dio networking.

## 📸 Screenshots

*(Add screenshots of your app here! To add one, drag and drop an image into this file on GitHub)*
| Login | Home Dashboard | Transaction History | Profile |
|-------|----------------|---------------------|---------|
| ![Login](screenshots/1.jpg) | ![Home](screenshots/2.jpg) | ![History](screenshots/3.jpg) | ![Profile](screenshots/4.jpg) |

## ✨ Features

- **Secure Authentication**: JWT-based login with automatic token refresh.
- **Biometric Login**: Support for FaceID and Fingerprint.
- **RTL Support**: Full Arabic localization natively integrated.
- **Wallet Management**: Real-time balance updates and account management.
- **Money Transfers**: Quick P2P transfers with recipient verification.
- **Transaction History**: Detailed history with filtering and smooth pagination.

## 🏗️ Architecture (Clean Architecture)

This project strictly adheres to **Clean Architecture** principles to ensure the code is testable, maintainable, and scalable:

- **Data Layer**: Handles API calls (Dio), local storage, and data models.
- **Domain Layer**: Contains pure business logic, entities, and repository interfaces.
- **Presentation Layer**: UI screens, reusable widgets, and BLoC/Cubit state management.

## 🛠️ Technology Stack

- **Framework**: [Flutter](https://flutter.dev/) (v3.29+)
- **State Management**: `flutter_bloc`
- **Networking**: `dio` (with custom interceptors)
- **Routing**: `go_router`
- **Dependency Injection**: `get_it`
- **Storage**: `flutter_secure_storage` & `shared_preferences`
- **Localization**: Native Flutter Gen (Arabic Default)

## 🚀 Getting Started

1. Ensure you have Flutter installed.
2. Clone this repository:
   ```bash
   git clone https://github.com/MustafaAmmarD/fintech_e_wallet_app.git
   ```
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Run the app:
   ```bash
   flutter run
   ```

## 📄 License

This project is licensed under the MIT License.
