## 2026-12-23 — Strip Non-Book Features & Configure Fork Versioning/APK Releases

- **Pseudonym:** Harkonnen
- **Model:** Gemini Hydrogen (Medium)
- **Status:** `IN PROGRESS`
- **Branch / Base Commit:** `feature/strip-bloat-and-fork-release` (`d0668e7b6d`)

### Goal
Strip down Fushi to keep only the book reader, Google Drive / Kavita / backend sync (progress, settings, mining, etc.), dictionaries & lookups, and Anki integration—while removing manga reader, audiobook, video, music, and game (galgame) capabilities. Also configure fork-specific versioning and GitHub Actions so APK releases build and publish cleanly on `SomeonesGon/Fushi`.

### Planned Steps
- [x] Audit fork versioning, signing, and APK build/release workflows (`release.yml`, `_build-android.yml`, `fushi/pubspec.yaml`, `fushi/android/app/build.gradle`)
- [x] Set fork version in `fushi/pubspec.yaml` (`1.0.0+1`) and add fallback keystore generation in `_build-android.yml` when `KEYSTORE_BASE64` secret is unset
- [x] Disable unwanted modules (`manga`, `video`, `music`, `games`, `browse`, `listening`) in `ModuleId`
- [x] Strip Android Mihon/Aniyomi extension host, Gradle source-api tasks, and extension-only dependencies
- [ ] Strip Dart/native code for Galgame, Music, Video, Audiobook/ASR, and Manga
- [ ] Verify builds/tests and push to remote

### Changes Made
- `fushi/pubspec.yaml` — Set fork version to `1.0.0+1` (from `3.4.2+1371`).
- `.github/workflows/_build-android.yml` — Added fallback temporary keystore generation in `Decode keystore` and `Create key.properties` when `secrets.KEYSTORE_BASE64` is empty so fork APK builds succeed even before custom signing secrets are configured.
- `fushi/lib/src/models/module_id.dart` — Disabled `manga`, `video`, `music`, `games`, `browse`, and `listening` in `ModuleId.availableOn` and `ModuleId.defaultEnabled` (keeping `home`, `books`, `lookup`, `srs`, `web`, `cardCreation`, `services`, `tracking`, `ai`, and `sync`).
- `fushi/android/` — Removed `MihonChannelHandler`, `CloudflareChallengeActivity`, `eu/kanade/**`, `mihon/**`, `tachiyomi/**`, `extension_abi_guard.gradle`, `prepareMihonSourceApi`/`prepareAniyomiSourceApi` Gradle tasks, Mihon-only Gradle dependencies, and Mihon R8 keep rules (`MainActivity.mihonHandler` now returns `UNAVAILABLE`).

### Remaining / Handoff Notes
- Kept `applicationId "app.fushi.reader"` because Android `google_sign_in` resolves OAuth clients from `google-services.json` by package name + signing SHA-1 (and `drive.appdata` is isolated per Google Cloud project).
- `flutter analyze` hits Linux `fs.inotify.max_user_instances=128` (`Too many open files`) in this environment; `flutter test` works.
- Next: Strip Galgame & Game Streaming (`native/galgame_hook`, `galgame_*`, `game_stream_*`), then Music, Video, Audiobook/ASR, and Manga Dart code.

### Verification
- Not run yet.
