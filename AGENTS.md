# EchoTiles Glow — agent notes

Fork of `sidhant947/EchoTiles` (GPL-3.0-only, v1.0.2). Visual-polish
fork only: glossy, combo-reactive, 60fps on low-end phones
(Mali-G57, 4 GB RAM, 720x1600).

## Codebase map (verified against the real tree)

- `pubspec.yaml` — deps: `audioplayers`, `shared_preferences`,
  `file_picker`, `url_launcher`, `material_ui`, `intl`. Do not edit.
- `lib/main.dart` — app entry, theme/locale state, `MaterialApp`.
- `lib/models/app_theme.dart` — 6 `AppThemeData` themes (clean, dark,
  amoled, forest, ocean, sunset) converted via `toMaterialTheme()`.
- `lib/models/game_models.dart` — `GameTile`, `HitFeedback`, `SongItem`.
- `lib/services/audio_service.dart` — `audioplayers` singleton. Audio
  decoding/playback. **Never modify in a visual pass.**
- `lib/services/haptics.dart` — guarded `HapticFeedback` wrappers
  (respect the stored on/off setting, swallow platform errors).
- `lib/services/storage_service.dart` / `song_catalog.dart` — prefs
  and built-in song list.
- `lib/screens/game_screen.dart` — game loop (`Ticker`), tile
  spawning/beat patterns, input, and `_GameTilesPainter`
  (`CustomPainter`). Tile generation logic is gameplay: do not
  change spawn/hit/scoring rules in a visual pass.
- `lib/screens/home_screen.dart` — song select list and dialogs.
- `lib/l10n/` — generated localizations. **Never hand-edit.**

## Rendering rules (hard constraints)

- No `BackdropFilter` blur stacks, no per-tile runtime shadows.
- No per-frame allocations in `paint()`: paints and the background
  gradient shader are cached (shader rebuilt only on size/combo-tier
  change); hit particles come from a fixed-size pre-allocated pool
  in State (96 slots, bursts of 8–18).
- Game canvas and HUD/overlays live in separate `RepaintBoundary`s.
- Cards/dialogs: translucent alpha fills + thin borders, no blur.
- Guard every division/animation value (zero size, `maxLife <= 0`,
  non-finite scale) so low-end devices never hit NaN/divide-by-zero.

## Build

GitHub Actions (`.github/workflows/build-glow-apk.yml`): Java 17,
`subosito/flutter-action@v2`, `flutter analyze`, then
`flutter build apk --release --split-per-abi`. The release build
falls back to the debug signing key when `android/key.properties`
is absent (forks without signing secrets). Application id is
`com.henryjayz.echotiles.glow` so it installs side-by-side with
the official/F-Droid build.
