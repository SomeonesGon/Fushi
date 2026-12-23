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

## 2026-12-23 — Enable Automatic Package Builds on `feature/strip-bloat-and-fork-release`

- **Pseudonym:** Bene Gesserit
- **Model:** Gemini Helium (Medium)
- **Status:** `COMPLETED`
- **Branch / Base Commit:** `feature/strip-bloat-and-fork-release` (`eeed9a99e4`)

### Goal
Enable automatic builds of all packages (Android APK + Windows/macOS/iOS/Linux desktop/Apple artifacts) on push to `feature/strip-bloat-and-fork-release`.

### Planned Steps
- [x] Add `'feature/strip-bloat-and-fork-release'` to `push.branches` in both `.github/workflows/release.yml` and `.github/workflows/release-desktop.yml` (keeping them identical for `release_workflow_push_branches_guard_test.dart`)
- [x] Verify `fushi/test/build/release_workflow_push_branches_guard_test.dart` passes
- [x] Commit locally and hand off `git push` command

### Changes Made
- `.github/workflows/release.yml` — Added `'feature/strip-bloat-and-fork-release'` to `on.push.branches`.
- `.github/workflows/release-desktop.yml` — Added `'feature/strip-bloat-and-fork-release'` to `on.push.branches`.

### Remaining / Handoff Notes
- `release-server.yml` is a `workflow_call` workflow intended only for the separate `hajisensai/fushi-server` repo and was left unchanged.
- `build-multiplatform.yml` is the PR/nightly CI check matrix (not release packages) and was left unchanged to avoid duplicate builds.
- Remember that `release-desktop.yml` also covers Apple/Windows/Linux, so some jobs may require their respective fork secrets if enabled.

### Verification
- `/home/someone/flutter/bin/flutter test test/build/release_workflow_push_branches_guard_test.dart --no-pub` — pass (3/3).

## 2026-12-23 — Phase 1 Performance: Zero-Blur & Minimal-Motion E-Reader Default + Startup Cleanup

- **Pseudonym:** Bene Gesserit
- **Model:** Gemini Helium (Medium)
- **Status:** `COMPLETED`
- **Branch / Base Commit:** `feature/strip-bloat-and-fork-release` (`9567a98f26`)

### Goal
Prioritize mobile performance with minimal UI animations and zero glass blur by default (keeping normal color/dark themes, all dictionaries, and full `scanLength`/`maximumTerms`), and disable unnecessary startup/background work (`scheduleStorageFootprintLog`, periodic feedback polling).

### Planned Steps
- [x] Set `FushiGlassMaterial.defaultTier = FushiGlassMaterial.off` (zero `BackdropFilter` blur by default)
- [x] Make `fushiMotionEnabled(context)` return `false` by default in this performance-focused e-reader fork (zeroing decorative animations, press-scale, staggered entrances, route transitions, and popup resize tweens while keeping colors intact)
- [x] Disable `scheduleStorageFootprintLog()` in `fushi/lib/main.dart` (note: `_feedbackReplyTimer` is already gated by `feedbackReplyDesktopPolling` so it does not run on mobile)
- [x] Run affected unit tests (`dart format` + `flutter test`), commit, and hand off `git push`

### Changes Made
- `fushi/lib/src/utils/adaptive/adaptive_platform.dart` — Changed `FushiGlassMaterial.defaultTier` from `minimal` to `off` so no live `BackdropFilter` blur runs by default.
- `fushi/lib/src/utils/components/fushi_motion_tokens.dart` — Made `fushiMotionEnabled(BuildContext context)` return `false` globally for instant e-reader-style transitions without forcing pure B&W e-ink colors.
- `fushi/lib/main.dart` — Commented out startup `scheduleStorageFootprintLog()` (avoids walking the entire app data directory on launch for upstream feedback diagnostics).
- `fushi/test/widgets/fushi_glass_material_test.dart` — Updated `fromPrefValue` fallback assertions to `FushiGlassMaterial.off`.

### Remaining / Handoff Notes
- Keeping all dictionaries available and leaving `scanLength` and `maximumTerms` untouched as requested.
- Next after pushing & checking baseline APK: Phase 2 (strip unused assets/shaders, `media_kit`, `flutter_onnxruntime`).

### Verification
- `/home/someone/flutter/bin/dart format` on all 4 modified Dart files — pass (0 changed).
- `/home/someone/flutter/bin/flutter test test/widgets/fushi_glass_material_test.dart --no-pub` — pass (23/23).
