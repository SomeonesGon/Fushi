## 2026-12-23 — Takeover from Emperor: Audit Fork Release CI & Fix `gen_shader_bundles.dart`

- **Pseudonym:** Bene Gesserit
- **Model:** Gemini Helium (Medium)
- **Status:** `COMPLETED`
- **Branch / Base Commit:** `feature/strip-bloat-and-fork-release` (`de54fdfb72`)
- **Handoff Reference:** [Emperor.md](agents/Emperor.md)

### Goal
Continue from Emperor's handoff on `feature/strip-bloat-and-fork-release`: audit the Android release CI workflows against the stripped dependencies/assets (`flutter_gpu`, `diorama.shaderbundle`, `ffmpeg_kit_next_flutter`, `flutter_webrtc`, Mihon host), fix any CI blockers found, and prepare to trigger/verify the fork's Android APK build.

### Planned Steps
- [x] Audit `.github/workflows/release.yml`, `.github/workflows/_build-android.yml`, and `.github/actions/gen-shader-bundles` against stripped changes
- [x] Fix `fushi/tool/gen_shader_bundles.dart` so CI/local callers do not fail after `hook/build.dart` and `hooks` were removed
- [x] Check for leftover imports of removed packages (`hooks`, `flutter_gpu`, `ffmpeg_kit`, `flutter_webrtc`) in `fushi/lib/` and `fushi/tool/`
- [x] Commit and push to `origin/feature/strip-bloat-and-fork-release`

### Changes Made
- `fushi/tool/gen_shader_bundles.dart` — Converted into a clean no-op printing a skip message, since `flutter_gpu`, `flutter_gpu_shaders`, `hooks`, `hook/build.dart`, and `build/shaderbundles/diorama.shaderbundle` were removed in `0f23e17c9b`. Previously it imported `package:hooks/hooks.dart` and `../hook/build.dart`, which would break `.github/actions/gen-shader-bundles` (called by `release.yml` when `skip_tests: false`, `_build-android.yml` on PRs, and local `heavy.dart`/`dist_test.dart`).
- `agents/Bene Gesserit.md` — Created session log per `agents/README.md`.

### Remaining / Handoff Notes
- `gh auth status` reports not logged into any GitHub hosts here, so `release.yml` cannot be dispatched from this environment.
- **Next step for owner:** Trigger **Build Release APK** (`.github/workflows/release.yml`) via GitHub Actions `workflow_dispatch` on `feature/strip-bloat-and-fork-release` (`channel: debug`, `build_only: true`, `skip_tests: true` for a fast APK build test), or merge into `develop` to verify the signed release APK build.
- Optional follow-up after inspecting the built APK: consider stripping `media_kit` / `media_kit_libs_video` (`libmpv` + `bluray-menu` jars) and `flutter_onnxruntime` / `fushi_asr_*` for further size reduction.

### Verification
- `git grep -n "package:hooks/\|package:flutter_gpu\|package:ffmpeg_kit\|package:flutter_webrtc" fushi/lib/ fushi/tool/` — 0 matches.
- `/home/someone/flutter/bin/dart fushi/tool/gen_shader_bundles.dart` — pass (`gen_shader_bundles: skipped (Flutter GPU shader bundles removed in this fork)`).
- `/home/someone/flutter/bin/dart format --output=none --set-exit-if-changed fushi/tool/gen_shader_bundles.dart` — pass (0 changed).
