## 2026-12-23 — Takeover from Harkonnen: Strip Non-Book Features & Verify Fork Release

- **Pseudonym:** Emperor
- **Model:** Gemini Hydrogen (Medium)
- **Status:** `COMPLETED`
- **Branch / Base Commit:** `feature/strip-bloat-and-fork-release` (`febeef43b4`)
- **Handoff Reference:** [Harkonnen.md](agents/Harkonnen.md)

### Goal
Continue and complete Harkonnen's task: keep only the book reader, Google Drive / Kavita / backend sync (progress, settings, mining, etc.), dictionaries & lookups, and Anki integration; disable/strip non-book modules and heavy dependencies, verify tests, and push to `origin/feature/strip-bloat-and-fork-release`.

### Planned Steps
- [x] Review unstaged changes (`module_id.dart`, `app_model.dart`) and fix duplicate `ModuleId.ai` arm
- [x] Strip `ffmpeg_kit_next_flutter` (+ 44.8 MB `ffmpeg-kit-next.aar` from `tool/vendored_binaries.json` and `FloatingDictPluginRegistrant.java`)
- [x] Strip `flutter_gpu` / `flutter_gpu_shaders` / `hooks` (`fushi/hook/build.dart`, `diorama_gpu.dart`, `diorama_text_raster.dart`)
- [x] Strip `flutter_webrtc` (`game_stream_host.dart`, `game_stream_receiver.dart`, `game_stream_page.dart`)
- [x] Refresh workspace dependencies (`flutter pub get`) and update `module_registry_test.dart` & `vendored_binaries_manifest_guard_test.dart`
- [x] Verify tests, format Dart files, commit, and push to remote

### Changes Made
- `fushi/lib/src/models/module_id.dart` — Kept Harkonnen's `ModuleId.ai` disablement and removed the duplicate `ModuleId.ai => true` switch arm.
- `fushi/lib/src/models/app_model.dart` — Kept Harkonnen's disablement of music/game scan hooks, `MusicServerDownloadIndex`, `MusicServerOfflineQueue`, `MusicViewStyleStore`, and AI order/organize/curate/relay hosts.
- `fushi/lib/src/media/video/ffmpeg_kit_backend.dart` — Stubbed `KitFfmpegBackend` without `ffmpeg_kit_next_flutter`.
- `fushi/android/app/src/main/java/app/fushi/reader/FloatingDictPluginRegistrant.java` — Removed manual `FFmpegKitFlutterPlugin` registration.
- `tool/vendored_binaries.json` — Removed `ffmpeg-kit-next.aar` (44.8 MB Android binary).
- `fushi/lib/src/media/music/lyrics/visualizer/modes/diorama/diorama_gpu.dart`, `diorama_text_raster.dart`, `fushi/hook/build.dart` (deleted) — Stubbed `DioramaGpu` and removed `flutter_gpu` / `flutter_gpu_shaders` / `hooks` and `diorama.shaderbundle` asset.
- `fushi/lib/src/sync/game_stream_host.dart`, `fushi/lib/src/sync/game_stream_receiver.dart`, `fushi/lib/src/pages/implementations/game_stream_page.dart` — Stubbed WebRTC game streaming host/receiver/page without `flutter_webrtc`.
- `fushi/pubspec.yaml`, `pubspec.yaml`, `pubspec.lock`, and generated Flutter plugin registrants — Removed `ffmpeg_kit_next_flutter`, `flutter_webrtc`, `flutter_gpu`, `flutter_gpu_shaders`, `hooks`.
- `fushi/test/models/module_registry_test.dart`, `fushi/test/build/vendored_binaries_manifest_guard_test.dart` — Updated assertions for the stripped fork's disabled modules and removed `ffmpeg-kit-next.aar`.

### Remaining / Handoff Notes
- `just_audio` is intentionally kept for dictionary and Anki card audio playback; `fushi_music` is kept as it is used by `tracking_plugin_engine.dart`, `corpus_documents.dart`, and `tts_channel.dart`.
- `native/galgame_hook/` and remaining `galgame_*` / `media/{video,music,manga,audiobook}` files are gated off via `ModuleId` and stubbed at heavy plugin boundaries (`flutter_webrtc`, `ffmpeg_kit_next_flutter`, `flutter_gpu`); full file-level deletion of all 200+ cross-referenced Dart files was avoided to keep `reader_fushi`, `app_model`, `sync`, and `fushi_engine` intact.
- **Next steps for handoff:**
  1. Trigger **Build Release APK** (`.github/workflows/release.yml`) via `workflow_dispatch` on `feature/strip-bloat-and-fork-release` (e.g. `channel: debug`, `build_only: true`) or merge into `develop` to verify the Android APK build in CI.
  2. Signing secrets (`KEYSTORE_BASE64`, `KEYSTORE_PASSWORD`, `KEY_ALIAS`, `KEY_PASSWORD`) have been configured by the owner for upgradeable APK builds.
  3. Optional further size reduction if needed after inspecting the built APK: strip `media_kit` / `media_kit_libs_video` (`libmpv` + `bluray-menu` jars) and `flutter_onnxruntime` / `fushi_asr_*`.

### Verification
- `flutter pub get` — pass (dropped 9 unused packages: `dart_webrtc`, `data_assets`, `ffmpeg_kit_next_flutter`, `ffmpeg_kit_next_flutter_platform_interface`, `flutter_gpu`, `flutter_gpu_shaders`, `flutter_webrtc`, `logger`, `webrtc_interface`).
- `dart format` on all modified Dart files — pass.
- `flutter test test/models/module_registry_test.dart test/models/module_nav_order_test.dart --no-pub` — pass (41/41).
- `flutter test test/models/module_registry_test.dart test/models/module_nav_order_test.dart test/models/app_model_database_session_test.dart test/models/app_model_external_lookup_test.dart test/models/anki_integration_dialog_test.dart test/anki/anki_models_test.dart --no-pub` — pass (75/75 in those suites).
- `flutter test test/build/vendored_binaries_manifest_guard_test.dart test/dictionary/dictionary_entry_test.dart --no-pub` — pass (note: `test/epub/epub_book_test.dart` failed 9 tests due to missing local `libfushi_compute.so` host test library).
