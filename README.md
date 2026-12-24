<p align="center">
  <img src="assets/images/app_icon.png" alt="Velora app icon" width="112" />
</p>

<h1 align="center">Velora</h1>

<p align="center">
  A thoughtfully designed mobile shopping experience, built with Flutter.
</p>

<p align="center">
  <img alt="Flutter" src="https://img.shields.io/badge/Flutter-cross--platform-5B50D6?logo=flutter&logoColor=white" />
  <img alt="Dart" src="https://img.shields.io/badge/Dart-3.12+-0175C2?logo=dart&logoColor=white" />
  <img alt="State management" src="https://img.shields.io/badge/State-flutter__bloc-6B5CE7" />
  <img alt="Backend" src="https://img.shields.io/badge/Backend-Firebase-FFCA28?logo=firebase&logoColor=222" />
  <img alt="AI" src="https://img.shields.io/badge/AI-Gemini-4285F4?logo=google&logoColor=white" />
</p>

<p align="center">
  <a href="#screenshots">Screenshots</a> ·
  <a href="#features">Features</a> ·
  <a href="#getting-started">Get started</a> ·
  <a href="#architecture">Architecture</a>
</p>

---

## Overview

Velora is a Flutter e-commerce app that takes shoppers from product discovery to order confirmation. It combines a browsable catalog, category search, product details, a user-specific cart and wishlist, checkout, order history, and a Gemini-powered shopping assistant in one mobile experience.

The project demonstrates feature-based app architecture, reactive state management with Cubit, Firebase authentication and data persistence, REST API integration, local device storage, and English/Arabic localization with right-to-left support.

## Screenshots & Demo

### App Demo

https://github.com/user-attachments/assets/14926b10-093a-49cc-af35-d3236b8051af

<p align="center">
  <img src="docs/screenshots/home.png" alt="Velora home screen with featured products" width="245" />
  <img src="docs/screenshots/product-details.png" alt="Product details with size selection" width="245" />
  <img src="docs/screenshots/cart.png" alt="Shopping cart with order totals" width="245" />
</p>

<details>
  <summary>Explore more screens</summary>
  <br />
  <p align="center">
    <img src="docs/screenshots/search-category.png" alt="Product search and category filter" width="245" />
    <img src="docs/screenshots/wishlist.png" alt="Saved products in the wishlist" width="245" />
    <img src="docs/screenshots/checkout.png" alt="Checkout form and payment summary" width="245" />
    <img src="docs/screenshots/order-confirmation.png" alt="Order confirmation screen" width="245" />
  </p>
  <p align="center">
    <img src="docs/screenshots/assistant.png" alt="Gemini shopping assistant conversation" width="245" />
    <img src="docs/screenshots/settings-arabic-dark.png" alt="Arabic right-to-left interface in dark mode" width="245" />
  </p>
</details>

## Features

### Discover and shop

- Browse featured and popular products from a live catalog.
- Search by keyword or filter by category.
- View product images, descriptions, ratings, stock status, and available reviews.
- Choose an applicable size, add products to the cart, or save them to a wishlist.
- Update quantities and review subtotal, shipping, estimated tax, and total.
- Complete checkout with cash on delivery and review previous orders.

### Personal account

- Register and sign in with email and password, with optional Google, Facebook, and Microsoft sign-in when configured.
- Edit account details and change or reset a password.
- Store a profile photo on the current device, separately for each signed-in user.
- Keep cart, wishlist, profile data, and orders scoped to the authenticated Firebase account.

### A more comfortable experience

- Switch languages between English and Arabic; the interface supports Arabic RTL layout.
- Choose light or dark appearance.
- Ask the Gemini-powered assistant general questions about shopping, delivery, and using the app.

## Technology

| Area | Tools |
| --- | --- |
| Mobile app | Flutter, Dart |
| State management | `flutter_bloc` / Cubit |
| Dependency injection | GetIt |
| Catalog API | DummyJSON, Dio |
| Authentication | Firebase Authentication |
| User data | Cloud Firestore |
| Local preferences and profile photos | SharedPreferences, app-private files via `path_provider` |
| AI assistant | Gemini API via Dio |
| Localization | `easy_localization` (English and Arabic) |

## Architecture

The code is organized by product feature. Each feature owns its presentation, domain, and data responsibilities; shared infrastructure and reusable UI live in `core/`.

```text
lib/
├── core/
│   ├── config/          App and API configuration
│   ├── di/              Dependency registration
│   ├── network/         Dio client
│   ├── theme/           Theme, colors, and typography
│   ├── utils/           Validation and result types
│   └── widgets/         Shared form and UI components
└── features/
    ├── ai_chat/         Gemini assistant
    ├── auth/            Email and social authentication
    ├── cart/            Cart state and persistence
    ├── home_nav/        Main navigation
    ├── orders/          Checkout and order history
    ├── products/        Catalog, search, and product details
    ├── profile/         Account, settings, and support
    └── wishlist/        Saved products
```

Typical feature flow:

```text
Screen → Cubit → Use case → Repository → Remote data source
```

Presentation widgets react to Cubit state; repositories keep Firebase and HTTP access behind feature contracts.

## Getting started

### Requirements

- Flutter SDK compatible with the Dart constraint in `pubspec.yaml` (`^3.12.2`).
- Android Studio and Android SDK for Android, or Xcode for iOS.
- A Firebase project configured for the app platforms.
- A Gemini API key to use the assistant.

### 1. Install packages

From the project root:

```bash
flutter pub get
```

### 2. Configure Firebase

Create or select a Firebase project, register the Android and/or iOS app, and configure Firebase Authentication and Cloud Firestore. Enable any social sign-in providers you plan to use and complete their platform-specific setup.

The app initializes from `lib/firebase_options.dart`. Generate or update those options with FlutterFire CLI for your own Firebase project. Review and deploy `firestore.rules` to protect user documents. Velora stores newly selected profile photos locally, so profile photo changes do not require Firebase Storage.

### 3. Configure the Gemini assistant

Create a local `.env` file in the project root using `.env.example` as a template:

```env
GEMINI_API_KEY=your_gemini_api_key
```

The key can also be provided at launch:

```bash
flutter run --dart-define=GEMINI_API_KEY=your_gemini_api_key
```

`.env` is excluded from Git. The app currently calls Gemini directly from the mobile client, so a key packaged into a distributable app can be extracted. For production releases, put Gemini requests behind a trusted backend and set provider quotas and restrictions.

### 4. Run the app

```bash
flutter run
```

The catalog needs network access. Firebase-backed account and shopping features need a configured Firebase project. Social login needs the matching provider setup. Gemini replies need a valid API key.

## Project notes

- Product information is supplied by [DummyJSON](https://dummyjson.com/) and is sample catalog content.
- Product titles, descriptions, reviews, and category names are supplied by the catalog API; the app’s interface labels are localized separately.
- Checkout currently supports cash on delivery. No card payment processing is included.
- Profile photos are stored on the device where they are selected. They do not sync to other devices and are removed if app data is cleared or the app is uninstalled.
- Social provider availability depends on Firebase and native platform configuration.

## Tests and analysis

The repository includes widget and authentication Cubit tests:

```bash
flutter test
```

Run static analysis with:

```bash
flutter analyze
```

## License

This project is open for my portfolio and educational review.
