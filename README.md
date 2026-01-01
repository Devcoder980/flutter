# Dealer Commission App

A Flutter application for dealers to track orders and commissions with clean architecture.

![Flutter](https://img.shields.io/badge/Flutter-3.0+-blue.svg)
![Dart](https://img.shields.io/badge/Dart-3.0+-blue.svg)

## ✨ Features

- 🔐 **Static Authentication** - Email & OTP login
- 📦 **Orders Management** - View and track all orders
- 💰 **Commission Tracking** - Real-time commission calculations
- 📊 **Summary Dashboard** - Overview of earnings and orders
- 🎨 **Material Design 3** - Modern, beautiful UI
- 📱 **Bottom Navigation** - Easy access to all features

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.0 or higher)
- Dart SDK (3.0 or higher)

### Installation

1. **Navigate to project directory**:
   ```bash
   cd /home/prabhudev/test-project/flutter
   ```

2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Run the app**:
   ```bash
   flutter run
   ```

## 🔑 Demo Credentials

- **Email**: `embeepack@yahoo.co.in`
- **OTP**: `111111`

## 📱 App Structure

The app follows clean architecture with feature-based organization:

```
lib/
├── core/                    # Core infrastructure
│   ├── constants/          # App constants
│   └── theme/              # App theming
├── features/               # Feature modules
│   ├── auth/              # Authentication
│   ├── orders/            # Orders management
│   └── commission/        # Commission tracking
├── shared/                # Shared components
│   └── widgets/           # Reusable widgets
├── app.dart               # App configuration
├── bootstrap.dart         # App initialization
└── main.dart              # Entry point
```

## 🎯 Features Overview

### Authentication
- Email-based login
- OTP verification
- Session persistence
- Logout functionality

### Orders
- View all orders
- Search orders
- Filter by status
- View order details
- Product information

### Commission
- Total commission summary
- Order-wise breakdown
- Commission percentage
- Earnings analytics

## 🛠️ Built With

- **Flutter** - UI framework
- **Provider** - State management
- **SharedPreferences** - Local storage
- **Intl** - Date formatting

## 📄 License

This project is licensed under the MIT License.

---

**Built with ❤️ using Flutter**
