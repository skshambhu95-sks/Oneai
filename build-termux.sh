#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
cd "$(dirname "$0")"

if [ -z "${ANDROID_HOME:-}" ]; then
  if [ -d "$HOME/android-sdk" ]; then export ANDROID_HOME="$HOME/android-sdk"
  elif [ -d "$HOME/Android/Sdk" ]; then export ANDROID_HOME="$HOME/Android/Sdk"
  else echo "Android SDK not found. Set ANDROID_HOME to your SDK folder."; exit 1
  fi
fi
export ANDROID_SDK_ROOT="$ANDROID_HOME"
if ! command -v gradle >/dev/null 2>&1; then
  echo "Gradle not found. Install it in Termux first: pkg install gradle"
  exit 1
fi
gradle --no-daemon assembleDebug
mkdir -p "$HOME/storage/downloads"
VERSION=$(sed -n 's/.*versionName = "\([^"]*\)".*/\1/p' app/build.gradle.kts | head -n1)
APK_NAME="oneAI-v${VERSION}-debug.apk"
cp app/build/outputs/apk/debug/app-debug.apk "$HOME/storage/downloads/${APK_NAME}"
echo "APK copied to Downloads/${APK_NAME}"
