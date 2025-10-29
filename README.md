# 🛸 Rick & Morty Explorer

A Flutter application that allows users to explore characters from the **Rick & Morty Universe**.  
Built with persistent theming, offline caching, and interactive animations for an engaging user experience.

---

## 📖 Features

- **Browse Characters** – View all characters with their name, status, and species.
- **Favorite Management** – Add or remove characters from favorites with animated feedback.
- **Offline Caching** – Data is cached using Hive for offline access.
- **Light & Dark Mode** – User’s theme preference is stored and restored automatically.
- **Error Handling** – Custom error widgets for image loading and data fetching.
- **Smooth Animations** – Delightful micro-interactions for favorite buttons and character cards.

---

## 🧱 Project Architecture

This project follows a **feature-first structure** with a focus on maintainability and scalability.


## ⚙️ Tech Stack

- **Framework:** Flutter 
- **Language:** Dart 
- **State Management:** Riverpod
- **Local Storage / Caching:** Hive
- **API:** Dio (Rick & Morty REST API)
- **Animations:** Flutter’s built-in animation APIs  

## ⚙️Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_riverpod: ^2.6.1
  dio: ^5.7.0
  hive: ^2.2.3
dev_dependencies:
  flutter_test:
    sdk: flutter
  hive_generator: ^2.0.1
  build_runner: ^2.4.9
  ```

## Getting Started

1. **Clone the repository**
   ```bash
   git clone https://github.com
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate Hive Adapters** 
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. **Run the App**
   ```bash
   flutter run 
   ```
