# Woozex Enduro — project status

Current source package: **v0.7.0 — Mountain Missions & Audio**

## Implemented in source
- Three.js 3D forest riding prototype with procedural terrain, trees, creek, tire marks, bike suspension and follow camera.
- Keyboard and touchscreen riding controls; landscape orientation prompt for phones.
- Third-person on-foot character mode and interactions: clear three logs and collect three fuel cans.
- Money, XP, garage, four-bike catalogue, upgrades, fuel, damage, service and local save data.
- Second map: rocky Mountain Pass terrain, alpine rocks/pines, route markers, obstacles and jump ramp.
- Mountain route mission: pass four checkpoints in order; one-time reward of 900 ₽ and 120 XP.
- Mountain jump mission: perform a sufficiently high jump; one-time reward of 450 ₽ and 55 XP.
- Completed mountain missions are persisted in localStorage.
- Procedural Web Audio engine loop plus jump and collision sounds; HUD sound toggle. Audio unlocks after first user interaction, as required by mobile browsers.
- Bike catalogue models now have class-specific overall size scaling in addition to colour and performance differences.
- Capacitor Android and Electron Windows configuration.
- GitHub Actions workflows for Android debug APK and Windows installer builds.

## Known limitations
- Bike catalogue variants still share a base chassis geometry; their colours, performance and overall size now differ, but fully unique chassis/engine silhouettes are still planned.
- Mountain map on-foot missions, collectible objects, advanced animation, pause menu and extensive device QA are not yet implemented.
- A compiled APK and EXE are **not included in this source ZIP**. They require a successful build on Android/Windows runners.

## Build APK locally
Requirements: Node.js 20+, JDK 17+, Android Studio with Android SDK.

```bash
npm install
npm run build
npx cap add android   # only once
npx cap sync android
cd android
./gradlew assembleDebug   # Windows: gradlew.bat assembleDebug
```
APK output: `android/app/build/outputs/apk/debug/app-debug.apk`.

## Build Windows EXE locally
On Windows with Node.js installed:
```bash
npm install
npm run build
npm run electron:build
```
Installer output: `release/Woozex Enduro Setup *.exe`.

## Remote builds (recommended if developing from a phone)
Upload this folder to a GitHub repository. In GitHub open **Actions** and run **Build Woozex Enduro APK** or **Build Woozex Enduro Windows EXE**. Download the matching artifact from the completed workflow run. The workflows are included under `.github/workflows/`.

## Version 0.7.0 changes
- Added sequential mountain checkpoint race and a one-time big-jump challenge.
- Added persistent completion flags and reward handling.
- Added synthesized engine/jump/crash audio and a sound toggle.
- Added GitHub Actions workflows for APK and EXE builds.

Validation performed in this environment: `node scripts/validate.mjs` passed (JSON parsing, JavaScript syntax, mountain mission completion and reward simulation). `npm install --ignore-scripts --no-audit --no-fund` timed out, so Vite production build and browser/device testing could not be completed. A compiled APK/EXE is not claimed until the corresponding workflow or local build succeeds.
