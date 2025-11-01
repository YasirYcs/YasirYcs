# Deployment (Firebase & Vercel)

## Firebase Hosting
1. Install Firebase CLI: `npm i -g firebase-tools`
2. `firebase login`
3. `firebase init hosting` -> choose project, set `build/web` as public, single-page app: yes
4. `flutter build web --release`
5. `firebase deploy --only hosting`

## Vercel
1. Push repo to GitHub
2. Import repo on Vercel
3. Build Command: `flutter build web --release`
   Output Directory: `build/web`
4. Deploy

## GitHub Pages (simple)
1. `flutter build web --release`
2. Copy `build/web` contents to `gh-pages` branch or use GitHub Action for automatic deploy.
