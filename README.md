# Woozex Enduro — 3D enduro prototype

Three.js game prototype configured for Android (Capacitor) and Windows (Electron). The current package includes forest riding, touchscreen controls, on-foot mode and first collect/clear interactions.

## Run in browser

```bash
npm install
npm run dev
```

## Controls
- Bike: W/S or arrows throttle/brake, A/D steer, Shift boost.
- E: mount/dismount.
- On foot: WASD walk, Shift run, F interact with nearby logs or fuel cans.
- Touchscreen: on-screen riding controls plus mount/interact buttons.
- Mountain Pass: ride through the four checkpoint rings in order and clear the jump challenge for one-time rewards.
- Audio: procedural engine/jump/crash effects; tap once to unlock browser audio, use ♫ to mute/unmute.

## Android APK

Requirements: Node.js 20+, JDK 17+, Android Studio and Android SDK.

Use `./scripts/build-android.sh` on Linux/macOS or `scripts\\build-android.bat` on Windows. The APK is generated at `android/app/build/outputs/apk/debug/app-debug.apk`.

You can also use the included GitHub Actions workflow `.github/workflows/android-apk.yml`: upload the project to a GitHub repository, open Actions, run **Build Woozex Enduro APK**, then download the `Woozex-Enduro-APK` artifact after the workflow succeeds.

## Windows EXE

Build on Windows:

```bash
npm install
npm run build
npm run electron:build
```

Installer output is placed in `release/`.

## v0.7.0 — Mountain missions and sound
- Mountain route mission with four sequential checkpoints and a one-time reward.
- Big-jump challenge with a one-time reward; completed missions are saved locally.
- Procedural engine, jump and crash sounds using Web Audio (sound starts after the first user gesture).
- Sound toggle in the HUD.
- GitHub Actions workflows for building a debug APK (Ubuntu) and Windows installer (Windows runner).

## Build from GitHub Actions
Push the project to a GitHub repository, open **Actions**, choose **Build Woozex Enduro APK** or **Build Woozex Enduro Windows EXE**, then use the workflow run's **Artifacts** section to download the output.

## Project status

See [PROJECT_STATUS.md](PROJECT_STATUS.md) for implemented features, missing work, and the next development steps. This ZIP contains source code and build scripts, **not a compiled APK or EXE**.


## v0.4.0 — Garage and progression
Open the garage with the **GARAGE** button or press **G**. Complete on-foot tasks to earn money and XP, buy the 150/250/300cc bikes, and purchase upgrades. Progress is saved in browser localStorage.


## Игровые механики v0.5.0
- Бензин расходуется при езде; улучшение бака уменьшает расход.
- Столкновения увеличивают повреждения, которые уменьшают характеристики.
- В гараже доступны платные заправка и ремонт.
- Уровень топлива и повреждений автоматически сохраняется на устройстве.
