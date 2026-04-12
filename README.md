# 🎬 Offline First Movie App (Flutter)

A production-level Flutter application demonstrating **Offline-First Architecture**, built using **Clean Architecture + BLoC + Drift DB + WorkManager**.

## 📱 Features

### 👤 Users
- Fetch users from API
- Add new users (POST API)
- Offline user creation (stored locally)
- Automatic background sync when internet is available

### 🎬 Movies
- Fetch movies from API (TMDB)
- Pagination support
- Movie detail screen (separate API)
- Graceful error handling (retry UI)

### ⭐ Bookmarks
- Bookmark/unbookmark movies
- Stored locally using Drift DB
- User-specific bookmarks (multi-user support)
- Works completely offline

---

## 🧠 Architecture

This project follows **Clean Architecture**:


## ⚙️ Tech Stack

- Flutter
- BLoC (State Management)
- Dio (API calls)
- Drift (Local Database)
- WorkManager (Background sync)
- GetIt (Dependency Injection)
- flutter_dotenv (API key security)

---

## 🌐 APIs Used

- Users API: https://reqres.in
- Movies API: https://api.themoviedb.org

---

## 🔐 API Key Setup

Create a `.env` file in the root:


API_KEY=your_tmdb_api_key


This file is ignored using `.gitignore`.


## 📦 Installation

```bash
git clone https://github.com/your-username/offline-first-movie-app.git
cd offline-first-movie-app
flutter pub get
flutter run

🔄 Offline-First Strategy
- API data is cached locally
- App works without internet
- Failed requests are stored and retried later
- Background sync using WorkManager

🎨 UI Highlights
- Clean blue & white theme
- Loading shimmer
- Retry UI on failure
- Empty state handling
- Smooth navigation

💡 Key Highlights
- Real-world offline-first implementation
- Proper separation of concerns
- Scalable architecture
- Production-ready code structure



<img src="https://raw.githubusercontent.com/amithe05/offline-first-movie-app/main/assets/images/40003.jpg" width="250"/>
<img src="https://raw.githubusercontent.com/amithe05/offline-first-movie-app/main/assets/images/40004.jpg" width="250"/>
<img src="https://raw.githubusercontent.com/amithe05/offline-first-movie-app/main/assets/images/40005.jpg" width="250"/>










