<div align="center">

<img src="assets/images/app_icon.jpg" alt="AradMusic Icon" width="120" style="border-radius: 28px;" />

# 🎵 AradMusic

**A modern, Material 3 Expressive music player built with Flutter & Dart.**

[![Flutter](https://img.shields.io/badge/Flutter-3.50-02569B?style=flat-square&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.14-0175C2?style=flat-square&logo=dart&logoColor=white)](https://dart.dev)
[![Material 3](https://img.shields.io/badge/Design-Material%203%20Expressive-6750A4?style=flat-square)](https://m3.material.io)
[![Platform](https://img.shields.io/badge/Platform-Android-3DDC84?style=flat-square&logo=android&logoColor=white)](https://github.com/AradGangster1/AradMusic)

</div>

---

## ✨ Overview

**AradMusic** is a clean, modular, privacy-first music player built from scratch with **Flutter** and **Material 3 Expressive**. The project prioritizes fluid motion, tonal surface hierarchy, RTL/LTR readability, and a maintainable feature-first architecture.

> 🚧 **Status:** Phase 1 (UI Shell & Prototypes) complete — mock data ready.

---

## 🗺️ Roadmap

| Phase | Milestone | Status |
| :--- | :--- | :---: |
| **Phase 0** | Clean Flutter foundation, Material 3 theme & architecture | ✅ Done |
| **Phase 1** | Expressive UI shell (Home, Mini-Player, Now Playing, Settings, mock data) | ✅ Done |
| **Phase 2** | Core playback engine (`just_audio` — play, pause, seek) | ⏳ Next |
| **Phase 3** | Device audio library scanning & permissions | 📋 Planned |
| **Phase 4** | Background playback & lock-screen media controls | 📋 Planned |
| **Phase 5** | Dynamic artwork colors, equalizer & optional **432 Hz** tuning | 📋 Planned |

---

## 🏗️ Architecture

```text
lib/
├── core/
│   ├── constants/        # Spacing grid, corner radii & motion tokens
│   ├── theme/            # Material 3 ColorScheme (dark & light)
│   └── utils/            # Formatters & audio math helpers
├── features/
│   ├── library/          # Models, data sources & library UI
│   ├── player/           # Playback state, audio engine & player UI
│   └── settings/         # Theme & playback preferences
├── shared/
│   └── widgets/          # Reusable Material 3 expressive components
└── main.dart             # App entry point & theme bootstrap
```

---

## 🚀 Getting Started

```bash
# Clone the repository
git clone https://github.com/AradGangster1/AradMusic.git
cd AradMusic

# Install dependencies
flutter pub get

# Verify code quality
flutter analyze

# Run on a connected device or emulator
flutter run
```

---

## 🛠️ Tech Stack

- **Framework:** Flutter `3.50.4` · Dart `3.14.4`
- **Design System:** Material 3 Expressive (`dynamic_color` + `ColorScheme.fromSeed`, tonal surfaces)
- **Architecture:** Feature-first modular structure with immutable state models

---

<div align="center">
  <sub>Built with care by <a href="https://github.com/AradGangster1">AradGangster1</a></sub>
</div>
