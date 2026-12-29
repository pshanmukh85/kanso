# Kanso — Minimal Focus & Productivity (Android APK via GitHub Actions)

## Repository File Structure

```text
kanso-app/
├── .github/
│   └── workflows/
│       └── build-apk.yml      # Automated GitHub Actions APK builder
├── www/
│   └── index.html             # Complete Kanso web app
├── package.json               # Capacitor v8 dependencies
├── capacitor.config.json      # Android app ID & webDir config
├── .gitignore                 # Keeps node_modules & android out of Git
└── README.md
```

## How to Build the APK on GitHub

1. Create a new GitHub repository (e.g., `kanso-focus`).
2. Extract `kanso-android-apk.zip` and upload/push **all files and folders** keeping the exact structure above (especially `.github/workflows/build-apk.yml` and `www/index.html`).
3. Open your repository's **Actions** tab.
4. Click **Build Kanso Android APK** → **Run workflow** (or it will start automatically on push to `main`).
5. Once the workflow finishes (~2–3 minutes), open the completed run, scroll to **Artifacts**, download **`Kanso-Android-APK`**, unzip it, and install `app-debug.apk` on your Android phone.
