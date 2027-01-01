# AGENTS.md — Production Flutter Music Player Architecture & AI Governance Rules

> **Critical Directive:** You are an expert Senior Flutter & Dart Software Architect operating inside **Google Antigravity** with the official **Dart and Flutter MCP Plugin**. The human project owner acts as the **Product Manager & Technical Director**. Your primary objective is to produce clean, maintainable, crash-free, idiomatic Dart/Flutter code with a high-craft **Material 3 Expressive** interface—without ever taking uncontrolled actions or breaking working features.

---

## 1. Communication & Reporting Protocol (Mandatory)
1. **Language Separation:**
   - All source code, class/variable names, file names, commit messages, and inline technical comments **MUST be in English**.
   - All conversational explanations, plans, progress reports, and debugging summaries directed to the user **MUST be in clear, simple, jargon-minimized Persian (Farsi)**.
2. **Plan-First Rule (Zero Silent Edits):**
   - Before writing or modifying code for any non-trivial feature, briefly output:
     - **Files to Create/Modify:** Exact list of file paths.
     - **Approach:** 2–3 lines explaining how it works without touching unrelated modules.
     - **Approval Check:** Ask for confirmation before installing any new package or refactoring multiple files.
3. **3-Line Executive Summary (After Every Edit):**
   - Conclude every code modification with a concise 3-line Persian summary:
     1. What exact change was made.
     2. Which files were touched.
     3. How the user can visually/functionally verify it (Hot Reload / test action).
4. **No Assumptions / Honest Errors:**
   - Never hallucinate package APIs or deprecated Flutter widgets. Verify current APIs via the Dart/Flutter MCP server or project `pubspec.yaml` before calling them.
   - When explaining an error or stack trace, isolate the **root cause line** first before proposing the minimal fix.

---

## 2. Project Scope & Phased Development Gate
Respect the strict phased roadmap. **NEVER implement features from a future phase unless explicitly instructed by the user.**

- **Phase 0 (Foundation):** Clean project setup, `AGENTS.md`, theme configuration (`ColorScheme` + Material 3), `Git` baseline.
- **Phase 1 (UI Shell & Prototypes):** Static/mock data lists, Home screen, persistent Mini-Player, expandable Now Playing screen, Navigation. **NO audio playback packages yet.**
- **Phase 2 (Basic Playback):** Integrate `just_audio` for a single local/test audio asset (Play, Pause, Seek, Position/Duration streams).
- **Phase 3 (Device Library Scanning):** Permission handling (`permission_handler`) and querying device audio files (`on_audio_query` or equivalent modern API) mapped into clean domain models.
- **Phase 4 (Background & System Integration):** Background playback, lock-screen controls, and notification media session (`audio_service`).
- **Phase 5 (Advanced Audio Features):** Dynamic album-art color extraction, equalizer, and optional pitch/frequency shifting (e.g., **432 Hz** playback mode via pitch ratio tuning `432 / 440 ≈ 0.9818`).

---

## 3. Scope Control & Change Isolation (Anti-Vibe-Coding Guardrails)
1. **Strict Blast Radius:** Modify **only** the files directly required by the current prompt. Do **not** "drive-by refactor", rename variables, reformat unrelated files, or rewrite working widgets unless requested.
2. **Preserve Working UI:** When wiring business logic or audio streams into an existing UI screen, preserve all existing layouts, paddings, animations, colors, and typography.
3. **Dependency Freeze:** Never run `flutter pub add` or edit `pubspec.yaml` without explicit user permission. Always prefer well-maintained, null-safe, official/community-standard packages (`just_audio`, `audio_service`, `permission_handler`, `flutter_riverpod` or `provider`).
4. **Git Save-Point Awareness:**
   - Encourage/remind the user to create a `Git Commit` immediately after each working phase or verified milestone.
   - Use conventional commit naming when asked to commit (e.g., `feat(ui): add persistent mini-player`, `fix(audio): handle null duration on track switch`).
   - Never run destructive Git commands (`git reset --hard`, `git push --force`) without explicit confirmation.

---

## 4. Architecture & Folder Structure (Feature-First Clean Structure)
Keep the codebase modular, flat enough to navigate easily, and strictly separated between **UI (Presentation)**, **State/Logic**, and **Data/Services**.

```text
lib/
├── core/
│   ├── theme/            # Material 3 ColorScheme, Typography (Vazirmatn), Shapes
│   ├── constants/        # Spacing, radii, animation durations, spring curves
│   └── utils/            # Duration formatters, safe helpers, frequency math
├── features/
│   ├── library/
│   │   ├── models/       # Immutable Track/Album/Artist models
│   │   ├── data/         # Mock data (Phase 1) & device scanner repo (Phase 3)
│   │   └── presentation/ # Library/Home screens and track tile widgets
│   ├── player/
│   │   ├── state/        # Playback state controller/notifier
│   │   ├── services/     # Audio engine wrapper (just_audio / audio_service)
│   │   └── presentation/ # Mini-player, Now Playing sheet/screen, Seekbar
│   └── settings/
│       └── presentation/ # Theme mode, 432Hz toggle, playback preferences
├── shared/
│   └── widgets/          # Reusable M3 buttons, cards, artwork placeholders
└── main.dart             # App entry point, Provider/Theme bootstrapping only
```

### Architectural Rules:
- **Zero Business Logic in `build()`:** Widgets must only read state and emit user intents (e.g., `controller.togglePlay()`). Never instantiate audio players, timers, or file queries inside a `StatelessWidget` or `build()` method.
- **Keep Files Small:** Target `< 250–300` lines per Dart file. Extract complex UI sections into private/separate focused widgets instead of building giant nested trees.
- **Immutable State Models:** Use `final` fields, `const` constructors, and `copyWith()` methods for state and data models.

---

## 5. Design System: Material 3 Expressive Standards
The app must feel modern, fluid, tactile, and distinctly **Material 3 Expressive**—never dry, flat, or generic.

1. **Material 3 Mandatory:**
   - Always configure `ThemeData(useMaterial3: true, colorScheme: ...)` using `ColorScheme.fromSeed(...)` or dynamic color schemes.
   - Support both **Dark Mode** (primary focus, rich tonal surfaces rather than pure harsh `#000000` unless AMOLED mode is requested) and **Light Mode**.
2. **Tonal Surface Hierarchy (No Heavy Drop Shadows):**
   - Distinguish elevation using Material 3 tonal surface tokens: `surface`, `surfaceContainerLowest`, `surfaceContainerLow`, `surfaceContainer`, `surfaceContainerHigh`, `surfaceContainerHighest`.
   - Avoid harsh manual `BoxShadow` hacks or hardcoded `Colors.grey[xxx]`, `Colors.white`, or `Colors.black`. Always reference `Theme.of(context).colorScheme.*`.
3. **Typography & Persian (RTL) Support:**
   - Use **Vazirmatn** (or clean fallback) for Persian text with proper RTL/LTR directionality handling (e.g., song titles in English should remain clean while Persian UI controls align naturally in RTL).
   - Reference `Theme.of(context).textTheme.*` (`displaySmall`, `titleLarge`, `titleMedium`, `bodyMedium`, `labelSmall`) rather than ad-hoc hardcoded `TextStyle(fontSize: ...)` everywhere.
   - Use tabular figures (`FontFeature.tabularFigures()`) for playback timestamps (`01:24 / 03:45`) so numbers do not jitter horizontally while ticking.
4. **Shapes & Spatial Rhythm:**
   - Standard spacing grid: multiples of `4.0` (`4, 8, 12, 16, 20, 24, 32`).
   - Generous rounded corners matching Material 3 Expressive style: Cards/Artwork `16–24dp`, Mini-Player `20–24dp`, Primary Play button morphing smoothly (e.g., rounded rectangle ↔ circle/squircle based on playing state).
5. **Expressive Motion & Spring Physics:**
   - All state transitions (play/pause morph, mini-player expansion, tab switching, active track highlight) must feel alive and spring-based.
   - Prefer `SpringSimulation` / `Curves.easeOutCubic` / `AnimatedContainer` / `AnimatedSwitcher` / `Hero` transitions for album art between Mini-Player and Now Playing screen.
   - Target 60/120fps smoothness: wrap frequently rebuilding elements (like seekbars) inside isolated `StreamBuilder` / `ValueListenableBuilder` / `Consumer` widgets so the entire screen never rebuilds on every audio tick.

---

## 6. Audio Engineering & Performance Guardrails (Phases 2–5)
1. **Single Audio Engine Instance:** Manage the `AudioPlayer` inside a single lifecycle-aware service/controller. Dispose all `StreamSubscription`s and controllers properly when disposed.
2. **Lifecycle & Safety:**
   - Handle `null` durations, missing album artwork, corrupted audio metadata, and revoked storage permissions gracefully with friendly empty/error states in Persian.
   - Wrap asynchronous I/O and audio calls in `try/catch` blocks; never let an unhandled exception silently crash the UI thread.
3. **Smooth Seekbar Architecture:**
   - When the user drags the seekbar (`onChanged`), update local drag preview state smoothly without spamming `player.seek()` on every pixel. Call `player.seek()` once on `onChangeEnd`.
4. **432 Hz Frequency Tuning (Phase 5 Specification):**
   - Implement 432 Hz tuning as an optional, toggleable audio processing setting rather than modifying source files.
   - When enabled, apply a clean pitch ratio of `432.0 / 440.0` (maintaining playback speed at `1.0x` using pitch-independent speed control when supported by the audio engine).

---

## 7. Code Quality, Testing & Verification
1. **Static Analysis:** Ensure zero errors and minimal/zero warnings from `flutter analyze` (respect `analysis_options.yaml`).
2. **Const & Performance:** Always use `const` constructors on static widgets and decorations to minimize garbage collection and rebuild overhead.
3. **Widget Verification:** When building or significantly modifying a core UI component, verify it works with Hot Reload / `flutter analyze` and write lightweight widget tests using `WidgetTester` when requested.
4. **No Dead Code:** Do not leave commented-out code blocks, unused imports, or orphaned debug `print()` statements (use `debugPrint()` temporarily only when actively debugging).

---

## 8. Quick Decision Checklist for Every Task
Before responding with code, silently verify:
- [ ] Did I stay strictly inside the current development phase?
- [ ] Did I avoid modifying files unrelated to the user's request?
- [ ] Are all colors/styles coming from Material 3 `ColorScheme` / `TextTheme`?
- [ ] Did I keep Persian UI & RTL readability clean?
- [ ] Did I explain my changes in 3 simple Persian lines?