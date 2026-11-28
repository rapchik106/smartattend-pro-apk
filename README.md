# SmartAttend Pro — Native Android APK Build Guide

This package contains the complete source code configured with **Capacitor** and **`@aparajita/capacitor-biometric-auth`** so that your phone's native **Android BiometricPrompt (Fingerprint / Face Unlock)** and **Front/Back Camera AI Face Recognition** work inside a real installable `.apk`.

## Option A: Zero-Setup Cloud Build via GitHub Actions (Recommended — ~3 Minutes)
1. Create a new repository on GitHub and upload all files from this folder.
2. Go to the **Actions** tab → click **Build Android APK** → **Run workflow**.
3. Wait ~3 minutes and download **`SmartAttend-Pro-APK`** directly to your phone!

## Option B: Build on Linux Laptop
1. Ensure **Node.js (v18+)**, **Java JDK 17**, and **Android SDK** are installed.
2. Open a terminal in this folder and run:
   ```bash
   chmod +x build-apk.sh
   ./build-apk.sh
   ```
3. Your installable APK will be generated at:
   `android/app/build/outputs/apk/debug/app-debug.apk`
