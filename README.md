# MotoCabz Driver App

A professional Flutter-based mobile application for ride-hailing and driver services. This app enables drivers to manage rides, track live locations, handle payments, interact with users, and more.

---

## 🚀 Project Overview
MotoCabz Driver App is designed for drivers in the MotoCabz ecosystem, providing a seamless experience for managing ride requests, tracking earnings, and communicating with riders. The app integrates real-time location tracking, multiple payment gateways, and multi-language support to ensure a robust and user-friendly platform.

---

## ✨ Features
- **Driver Authentication & Profile Management**
- **Real-Time Ride Bidding & Order Management**
- **Live Location Tracking** (GeoFlutterFire, Google Maps, OSM)
- **In-App Chat** between drivers and users
- **Wallet, Payments & Transaction History** (Stripe, PayPal, Paystack, Razorpay, Paytm, MercadoPago, PayFast, Xendit, OrangePay, Midtrans)
- **Subscription Plans & Rewards**
- **Push & In-App Notifications**
- **Multi-Language Support** (English, German, French, Hindi, Japanese, Portuguese, Russian, Chinese)
- **Onboarding & Support Screens**
- **Document Upload & Verification**
- **Rating & Review System**
- **Bank Details & Withdrawal Management**

---

## 🖼️ Screenshots / Demo
<!-- Replace the image paths below with your actual screenshots or demo links -->
<p align="center">
  <img src="assets/images/onboarding_1.png" alt="Onboarding 1" width="200"/>
  <img src="assets/images/onboarding_2.png" alt="Onboarding 2" width="200"/>
  <img src="assets/images/onboarding_3.png" alt="Onboarding 3" width="200"/>
  <img src="assets/images/login_image.png" alt="Login Screen" width="200"/>
</p>

---

## 🏗️ Architecture / Tech Stack
- **Flutter** (Dart)
- **State Management:** GetX, Provider
- **Firebase:** Auth, Firestore, Realtime Database, Storage, Messaging
- **Google Maps & OSM** for geolocation and navigation
- **Payment Integrations:** Stripe, PayPal, Paystack, Razorpay, Paytm, MercadoPago, PayFast, Xendit, OrangePay, Midtrans
- **Push Notifications:** Firebase Cloud Messaging, flutter_local_notifications
- **Multi-language:** Custom localization service
- **Other:** Shared Preferences, Image/Video Picker, EasyLoading, etc.

---

## 📁 Folder Structure
```
lib/
  constant/         # App constants, collection names, notifications
  controller/       # Business logic, state management (GetX, Provider)
  firebase_options.dart # Firebase config
  lang/             # Localization files (multi-language support)
  main.dart         # App entry point
  model/            # Data models (user, order, payment, etc.)
  payment/          # Payment gateway integrations
  services/         # App-wide services (localization, etc.)
  themes/           # Theming and style
  ui/               # UI screens and widgets
  utils/            # Utilities (theme, preferences, Firestore helpers)
  widget/           # Custom widgets (pagination, maps, etc.)
assets/
  images/           # App images, screenshots, logos
  icons/            # SVG and PNG icons
  audio/            # Notification sounds
```

---

## ⚙️ Setup & Installation

1. **Clone the repository:**
   ```bash
   git clone <repo-url>
   cd motocabz_driver
   ```
2. **Install dependencies:**
   ```bash
   flutter pub get
   ```
3. **Configure Firebase:**
   - Add your Firebase configuration files:
     - `android/app/google-services.json`
     - `ios/Runner/GoogleService-Info.plist`
4. **Configure Maps & Payments:**
   - Set up Google Maps API keys in your Android and iOS manifests.
   - Configure payment gateway credentials in the respective files or via environment variables.
5. **Run the app:**
   ```bash
   flutter run
   ```

---

## 🔧 Configuration
- **Firebase:** Required for authentication, database, storage, and notifications.
- **Google Maps API Key:** Needed for map and location features.
- **Payment Gateways:** Set up credentials for Stripe, PayPal, Paystack, Razorpay, Paytm, MercadoPago, PayFast, Xendit, OrangePay, and Midtrans as needed.
- **Localization:** Add or update language files in `lib/lang/`.

---

## ▶️ Usage
- Register or log in as a driver.
- Complete profile and upload required documents.
- Go online to receive ride requests.
- Accept, reject, or bid on rides.
- Track rides in real-time and communicate with riders.
- Manage wallet, view transaction history, and withdraw earnings.
- Access support and settings from the dashboard.

---

## 🤝 Contribution Guidelines
1. Fork the repository and create your branch from `main`.
2. Commit your changes with clear messages.
3. Ensure code follows project linting and style guidelines.
4. Submit a pull request describing your changes.
5. For major changes, please open an issue first to discuss what you would like to change.

---

## 📄 License
This project is intended for demonstration and development purposes. [Add your license here if applicable.]

---

## 📬 Contact / Support
For support, questions, or feature requests:
For support or business inquiries:
- Email: [melvinbiz2019@gmail.com]
- Website: [https://motocabz.com/]

---

> _MotoCabz Driver App – Empowering drivers with technology._
