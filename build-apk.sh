#!/usr/bin/env bash
set -e
echo "=== 1. Installing Capacitor & Native BiometricAuth Plugin ==="
npm install

echo "=== 2. Adding Android Native Project ==="
if [ ! -d "android" ]; then
  npx cap add android
fi

echo "=== 3. Adding Camera & Biometric Permissions to AndroidManifest.xml ==="
MANIFEST="android/app/src/main/AndroidManifest.xml"
if ! grep -q "android.permission.USE_BIOMETRIC" "$MANIFEST"; then
  sed -i 's|<application|<uses-permission android:name="android.permission.CAMERA" />\n    <uses-permission android:name="android.permission.USE_BIOMETRIC" />\n    <uses-permission android:name="android.permission.USE_FINGERPRINT" />\n    <uses-feature android:name="android.hardware.camera" android:required="false" />\n    <application|' "$MANIFEST"
fi

echo "=== 4. Syncing Web Assets to Native Android ==="
npx cap sync android

echo "=== 5. Compiling Debug APK with Gradle ==="
cd android
chmod +x gradlew
./gradlew assembleDebug

echo ""
echo "✅ APK READY AT: android/app/build/outputs/apk/debug/app-debug.apk"
