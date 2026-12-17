# CLAUDE.md — PitWall

Course project for **Osnove weba i mobilnih aplikacija** (mobile part).
PitWall is a small F1 fantasy app: before qualifying, the player picks the podium (P1, P2, P3) for the next Grand Prix.

## Read this first

- **The design lives in `design/`.** Before you build or change any screen, read `design/HANDOFF.md` and the matching HTML file in `design/screens/`.
- The HTML files are a **visual reference only**. They are exported from a design tool, use a custom templating syntax (`{{...}}`, `<sc-for>`, `<sc-if>`) and a `support.js` that is not included. Do not try to run them or copy their structure. Read the inline styles for colours, sizes, spacing and copy, then rebuild the screen idiomatically in Flutter.
- If the design and this file disagree, **this file wins** (especially on scope).

## Current scope: v1 (keep it small)

This is the first version handed in. It is a **UI skeleton**: the screens look like the design, but they do nothing yet. Build **only**:

1. **3 static screens** behind a **bottom navigation bar**:
   - **Home**: next race card, countdown boxes, "Predict the podium" button (`design/screens/03-home.html`)
   - **Predict**: empty podium slots + a short driver list (`design/screens/04-predict.html`)
   - **Profile**: avatar, username, favourite team list, **theme switch** (`design/screens/07-profile.html`)
2. **Light / dark theme switch** on the Profile screen, saved so it survives an app restart.

**The only things that work in v1:**
- Switching tabs with the bottom navigation bar
- The light/dark switch (and remembering it)

**Everything else is display only.** Buttons, list tiles and inputs are drawn but do nothing (`onPressed: () {}` or disabled). In particular:
- The countdown shows **fixed numbers** from sample data. No timer, no live ticking.
- Tapping drivers does not pick them; podium slots show the empty "Pick a driver" state.
- Search field, username "Save", team selection and "Save prediction" have no logic.
- No providers for predictions or profile; the only provider is the theme.

**Out of scope for v1. Don't add any of this unless I ask:**
- Any feature logic: picking drivers, saving, searching, editing profile, live countdown
- Login / registration, Firebase (Auth, Firestore), any backend or networking
- Leaderboard and History screens (designs exist, they come in a later version)
- Scoring logic, real race data, API calls, push notifications
- Extra packages beyond the ones listed below

**Sample data stays tiny** (`lib/data/sample_data.dart`): 1 race, **3 teams**, **3 drivers** (see `design/HANDOFF.md`). Just enough to show what a list will look like. Do not add the full grid.

## Tech stack

- Flutter (stable), Dart with null safety
- **State management:** `flutter_riverpod` (use `Notifier` / `NotifierProvider`, no code generation)
- **Persistence:** `shared_preferences` (theme mode only)
- **Fonts:** `google_fonts` — Titillium Web (headings, numbers, buttons) and Inter (body)
- Navigation: a single shell with `NavigationBar` + `IndexedStack`. No `go_router` for v1.

## Project structure

```
lib/
  main.dart                  # ProviderScope, loads SharedPreferences, runs app
  app.dart                   # MaterialApp: theme, darkTheme, themeMode from provider
  theme/
    app_colors.dart          # colour tokens for dark AND light (see HANDOFF.md)
    app_theme.dart           # builds ThemeData.light / ThemeData.dark from tokens
  providers/
    theme_provider.dart      # ThemeMode notifier, reads/writes SharedPreferences (the only provider in v1)
  data/
    sample_data.dart         # 1 race, 3 teams, 3 drivers
  models/
    driver.dart, team.dart, race.dart
  screens/
    main_shell.dart          # Scaffold + NavigationBar + IndexedStack
    home_screen.dart
    predict_screen.dart
    profile_screen.dart
  widgets/                   # small reusable pieces (race card, podium slot, driver tile, ...)
```

## Theme rules

- Two themes: **dark** (the design as drawn) and **light** (derived palette in `HANDOFF.md`).
- Every colour comes from `app_colors.dart` / `Theme.of(context)`. **No hard-coded hex values inside widgets.** Team colours are the only exception (they are data, not theme).
- Use a `ThemeExtension` (e.g. `PitWallColors`) for tokens that `ColorScheme` does not cover (surface2, border, muted text, medal colours).
- The theme switch is a `SwitchListTile` (or similar) on the Profile screen: "Dark mode" on/off. Default is dark. Save as a string/bool in SharedPreferences under key `theme_mode`.
- The brand red `#D7102B` stays the primary colour in both themes.

## Conventions

- Code, identifiers and comments in **English**. UI text in English (as in the design).
- One widget per file when it is more than ~40 lines. Prefer `StatelessWidget` / `ConsumerWidget`. The shell may be a `StatefulWidget` (it holds the selected tab index).
- `const` constructors wherever possible. Run `dart format` and keep `flutter analyze` at zero warnings.
- Keep it readable for an oral exam: I must be able to explain every file. Prefer plain, explicit code over clever abstractions.
- Do not use the official Formula 1 logo or trademarks. The footer text "Not affiliated with Formula 1" from the design stays.

## Commands

```
flutter pub get
flutter run
flutter analyze
dart format lib
```

## How to work with me

- Before a bigger change, tell me in 2–3 lines what you will do and which files you will touch.
- Build step by step: theme + shell + nav first, then Home, then Predict, then Profile with the theme switch.
- After each step the app must compile and run.
- If something is unclear in the design, ask instead of guessing a new feature.

## Explain every change (required)

I'm still learning Flutter, so **after every change** end your reply with a short **"What I did"** section. Keep it brief and clear, not a full lesson:

1. **Files**: which files you created or changed, one line each on what they are for.
2. **How it works**: 3–6 short points in plain words. Name the Flutter/Riverpod concepts you used (e.g. `IndexedStack`, `ThemeExtension`, `NotifierProvider`, `ref.watch` vs `ref.read`) and say in one sentence why each one is used here.
3. **Connections**: how the new code connects to what already exists (e.g. "the switch calls the theme provider → `MaterialApp` rebuilds with the new `themeMode`").
4. **Try it**: one line on what I should see or tap to check it works.

Point to the important lines by file and widget/method name so I can find them. Skip things that are obvious (imports, `const`, formatting).
