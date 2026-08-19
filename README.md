# 📚 Ebook App — Flutter UI

A clean, modern **eBook & Audiobook reader UI** built with Flutter. This project recreates a polished digital-library home screen — featuring a popular-books carousel, categorized tabs (New / Popular / Trending), and book listing cards.

> Currently a **UI/front-end** implementation. Backend, authentication, and audio playback are on the roadmap (see below).

---

## ✨ Features

- 🎠 **Popular Books Carousel** — Swipeable `PageView` showcasing featured titles
- 🗂️ **Tabbed Browsing** — Switch between **New**, **Popular**, and **Trending** book lists
- ⭐ **Book Cards** — Cover image, rating, title, author, and a "Love" tag per book
- 🎨 **Custom Theming** — Centralized color palette (`app_colors.dart`) for easy restyling
- 📦 **Local Data Driven** — Book data loaded from bundled JSON assets (no backend required to run)
- 📱 **Responsive Layout** — Built with `SafeArea`, `NestedScrollView`, and `Sliver` widgets for smooth scrolling

---

## 🛠️ Tech Stack

| Category | Details |
|---|---|
| Framework | [Flutter](https://flutter.dev/) (Dart SDK ^3.8.1) |
| State Management | Native `StatefulWidget` / `setState` |
| Data Source | Local JSON (`json/books.json`, `json/popularBooks.json`) |
| Platforms | Android, iOS, Web, Windows, macOS, Linux |

---

## 📂 Project Structure

```
lib/
├── main.dart          # App entry point & MaterialApp setup
├── my_homepage.dart   # Home screen — carousel, tabs, book list
├── my_tabs.dart        # Reusable custom tab widget
└── app_colors.dart     # Centralized color palette

json/
├── books.json           # Book listing data
└── popularBooks.json    # Featured/carousel book data

assets/
└── images/               # Book covers & icons
```

---

## 🚀 Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed (`flutter doctor` should pass)
- An emulator/simulator or a physical device connected

### Installation

```bash
# 1. Clone the repository
git clone https://github.com/Aleena-Iftikhar/ebook_app.git
cd ebook_app

# 2. Install dependencies
flutter pub get

# 3. Run the app
flutter run
```

---

## 🗺️ Roadmap

- [ ] Audio playback for audiobooks
- [ ] Search & notifications functionality
- [ ] Book detail / reader screen
- [ ] Backend integration (REST API)
- [ ] User authentication
- [ ] Favorites / bookmarking persistence

---

## 🤝 Contributing

Contributions, issues, and feature requests are welcome! Feel free to check the [issues page](https://github.com/Aleena-Iftikhar/ebook_app/issues).

1. Fork the project
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

---