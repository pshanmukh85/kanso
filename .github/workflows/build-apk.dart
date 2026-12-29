name: Build Kanso Android APK

on:
  push:
    branches: [ main, master ]
  workflow_dispatch:

jobs:
  build-apk:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout repository
        uses: actions/checkout@v4

      - name: Setup Node.js 22
        uses: actions/setup-node@v4
        with:
          node-version: '22'

      - name: Setup Java 21
        uses: actions/setup-java@v4
        with:
          distribution: 'temurin'
          java-version: '21'

      - name: Setup Gradle cache
        uses: gradle/actions/setup-gradle@v4

      - name: Ensure www/index.html exists
        run: |
          if [ ! -f "www/index.html" ] && [ -f "index.html" ]; then
            mkdir -p www
            cp index.html www/index.html
          fi

      - name: Install Capacitor dependencies
        run: npm install

      - name: Generate and sync Android project
        run: |
          if [ ! -d "android" ]; then
            npx cap add android
          fi
          npx cap sync android

      - name: Build Debug APK
        working-directory: android
        run: |
          chmod +x ./gradlew
          ./gradlew assembleDebug

      - name: Upload Kanso APK artifact
        uses: actions/upload-artifact@v4
        with:
          name: Kanso-Android-APK
          path: android/app/build/outputs/apk/debug/app-debug.apk
          retention-days: 14
