#!/usr/bin/env bash
set -euo pipefail

if ! command -v node >/dev/null 2>&1; then
  echo 'Node.js 20+ is required.' >&2; exit 1
fi
if ! command -v java >/dev/null 2>&1; then
  echo 'JDK 17+ is required.' >&2; exit 1
fi
if [ -z "${ANDROID_HOME:-}" ] && [ -z "${ANDROID_SDK_ROOT:-}" ]; then
  echo 'Android SDK not found. Install Android Studio / Android SDK and set ANDROID_HOME.' >&2
  exit 2
fi

npm install
npm run build
if [ ! -d android ]; then npx cap add android; fi
npx cap sync android
cd android
./gradlew assembleDebug
printf '\nAPK created at: %s/android/app/build/outputs/apk/debug/app-debug.apk\n' "$PWD/.."
