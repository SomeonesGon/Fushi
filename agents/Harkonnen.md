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
- [ ] Map dependencies and coupling of modules to remove (manga, audiobook, video, music, galgame) vs. modules to keep (reader, sync, Kavita, Google Drive, dictionary/lookups, Anki)
- [ ] Incrementally remove unwanted features, packages, native crates, UI routes, and CI/guard references without breaking reader/sync/dictionary/Anki
- [ ] Verify builds/tests and push to remote

### Changes Made
- `fushi/pubspec.yaml` — Set fork version to `1.0.0+1` (from `3.4.2+1371`).
- `.github/workflows/_build-android.yml` — Added fallback temporary keystore generation in `Decode keystore` and `Create key.properties` when `secrets.KEYSTORE_BASE64` is empty so fork APK builds succeed even before custom signing secrets are configured.

### Remaining / Handoff Notes
- Kept `applicationId "app.fushi.reader"` because Android `google_sign_in` resolves OAuth clients from `google-services.json` by package name + signing SHA-1 (and `drive.appdata` is isolated per Google Cloud project).
- Next: Start Phase 2 (removing Galgame hook & game streaming) or push Phase 1 if the user wants to test CI right away.

### Verification
- Not run yet.
