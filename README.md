# Kanso v1.1 — Fast Offline Android APK Build

## What Was Fixed in v1.1
- Removed Tailwind Play CDN (100% pure offline inline CSS — instant startup, zero runtime DOM-parsing lag)
- Removed all GPU-heavy `backdrop-filter: blur()` and `filter: blur()` effects that caused Android WebView frame drops
- Fixed Zen Mode buttons (the halo overlay previously intercepted taps) and added a top-right Exit Zen button + Android back-button support
- Replaced `window.prompt()` subtasks with inline subtask inputs and switched focus links to safe ID lookups

## Repository Structure
- `.github/workflows/build-apk.yml`
- `www/index.html`
- `package.json`
- `capacitor.config.json`
- `.gitignore`
- `README.md`
