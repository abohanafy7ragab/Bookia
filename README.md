<h1 align="center">📚 Bookia App</h1>

---

<p align="center">A Flutter mobile app for an online bookstore: browse and search books, save them to a wishlist, manage your cart and review your order total.</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white" alt="Flutter">
  <img src="https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white" alt="Dart">
  <img src="https://img.shields.io/badge/State-Bloc%20%2F%20Cubit-blue" alt="Bloc / Cubit">
  <img src="https://img.shields.io/badge/API-REST%20%2F%20Dio-orange" alt="REST / Dio">
  <img src="https://img.shields.io/badge/Platform-Android%20%7C%20iOS-green" alt="Android | iOS">
</p>

---

## ✨ Features

### 🔐 Authentication
- Login and register with form validation
- Token saved locally, so logged-in users go straight to the app
- Show / hide password on the login screen
- Forgot password screens: send email, OTP, new password and success
- Logout with a confirmation dialog

### 🛍️ Shopping
- 🏠 Home with an auto-playing banner slider and best-seller books
- 🔎 Search that updates results as you type
- 📖 Book details with add to cart
- ❤️ Wishlist (add / remove)
- 🛒 Cart with quantity controls, item removal and total price
- 💳 Place order screen with form validation and the total from the server

### 👤 Profile
- Profile screen with the user's info

---

## 📸 Screenshots

### Onboarding & Auth

| Welcome | Login | Register |
|:---:|:---:|:---:|
| <img src="https://github.com/user-attachments/assets/fdee24c9-b92b-47ca-aef2-8cf06cc8ff9f" width="200" alt="Welcome"> | <img src="https://github.com/user-attachments/assets/e71d36ca-8f9f-4f2a-ac45-06aac5787cd8" width="200" alt="Login"> | <img src="https://github.com/user-attachments/assets/c0245da8-87d8-4c9c-b3e4-185b80710371" width="200" alt="Register"> |

### Forgot Password

| Forgot Password | OTP Verification | New Password | Password Changed |
|:---:|:---:|:---:|:---:|
| <img src="https://github.com/user-attachments/assets/5563f8de-e0b8-4e6f-9412-76a44afe697a" width="200" alt="Forgot Password"> | <img src="https://github.com/user-attachments/assets/4e3107c8-97e6-4a82-94fe-68254358ad8a" width="200" alt="OTP Verification"> | <img src="https://github.com/user-attachments/assets/1fe9fc64-b7d1-4ce3-b591-f8503ccab91e" width="200" alt="New Password"> | <img src="https://github.com/user-attachments/assets/127657b4-fd1f-420f-8cfc-db4d184f4805" width="200" alt="Password Changed"> |

### Home & Search

| Home | Search | Book Details | Main Tabs |
|:---:|:---:|:---:|:---:|
| <img src="https://github.com/user-attachments/assets/efc24cbc-8985-44a9-ac8b-8e04b429333f" width="200" alt="Home"> | <img src="https://github.com/user-attachments/assets/c4d47fb9-5a8b-4cb7-8c19-92567919d3a1" width="200" alt="Search"> | <img src="https://github.com/user-attachments/assets/9a3f3de2-e05d-4505-9728-b5804c8545ba" width="200" alt="Book Details"> | <img src="https://github.com/user-attachments/assets/a918694d-58cc-4839-98d7-75b15498dc13" width="200" alt="Main Tabs"> |

### Wishlist & Shopping

| Wishlist | Cart | Place Order |
|:---:|:---:|:---:|
| <img src="https://github.com/user-attachments/assets/6615ce81-6627-4aff-841b-8f12f220b350" width="200" alt="Wishlist"> | <img src="https://github.com/user-attachments/assets/1bd80763-1909-4e8b-94ca-5878748d2800" width="200" alt="Cart"> | <img src="https://github.com/user-attachments/assets/f2dbf820-bc06-452e-8050-ae8dd8f65ff0" width="200" alt="Place Order"> |

### Profile

| Profile |
|:---:|
| <img src="https://github.com/user-attachments/assets/de94d522-6746-4f35-80a6-a7ea1397647e" width="200" alt="Profile"> |

---

## 🛠️ Tech Stack

| Category | Package |
|---|---|
| Framework | Flutter & Dart |
| State management | `flutter_bloc` (Cubit) |
| Networking | `dio` |
| Network logging | `pretty_dio_logger` |
| Local storage | `shared_preferences` (user token) |
| Responsive UI | `flutter_screenutil` |
| Loading UI | `skeletonizer`, `loading_animation_widget` |
| Banner slider | `carousel_slider` |
| OTP input | `pin_code_fields` |
| Localization setup | `easy_localization` |
| Splash screen | `flutter_native_splash` |

---

## 🏗️ Architecture

The project follows a feature-first structure that separates data from presentation:

```
lib/
├── core/
│   ├── networking/        # Dio setup, endpoints, error handling
│   ├── routes/            # AppRouter & route names
│   ├── services/          # Local storage helper
│   ├── theme/             # Colors & text styles
│   ├── utils/             # Constants
│   └── widgets/           # Reusable widgets
└── features/
    ├── auth/              # Login & register
    ├── forget_password/   # Forgot password flow
    ├── welcome/           # Welcome screen
    ├── bottom_nav_bar/    # Main tabs
    ├── home/              # Home & search
    ├── book_details/      # Book details
    ├── wishlist/          # Wishlist
    ├── cart/              # Cart
    ├── place_order/       # Place order
    └── profile/           # Profile
```

### 🔄 Data Flow

```
UI (Screen)  →  Cubit  →  Repo  →  Dio  →  API
     ↑            │
     └── States ──┘
```

- The screen calls a **Cubit**, the Cubit calls a **repo**, and the repo calls the API with **Dio**.
- The Cubit emits a state (Loading / Success / Error) and the screen rebuilds from it.
- Navigation uses named routes from `AppRouter`.

---

## ⚠️ Current Limitations

| Part | Status |
|---|---|
| Forgot password | UI flow only: a `500` response is treated as success, and the OTP and new password are not sent to the server |
| Submit Order | The button does not send the order yet |
| Google / Apple sign in | UI only |
| Profile options | My Orders, Edit Profile, Reset Password, FAQ, Contact Us and Privacy & Terms are not implemented yet |

---

## 🚀 Getting Started

**Prerequisites:** Flutter SDK with Dart 3.13.4 or newer ([install guide](https://docs.flutter.dev/get-started/install)).

```bash
# 1. Clone the repository
git clone https://github.com/abohanafy7ragab/Bookia.git

# 2. Go to the project folder
cd Bookia

# 3. Install dependencies
flutter pub get

# 4. Run the app
flutter run
```

---

## 👨‍💻 Author

**Mahmoud Ragab** — [GitHub](https://github.com/abohanafy7ragab) · [LinkedIn](https://www.linkedin.com/in/mahmoud-ragab-bba698402) · [Portfolio](https://abohanafy7ragab.github.io/)