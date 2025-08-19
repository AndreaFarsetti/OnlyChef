#!/bin/bash

# Script per preparare AnimeChef per il build APK
echo "🚀 Preparazione OnlyChef per build Android..."

# 1. Build dell'applicazione web
echo "📦 Building web application..."
npm run build

# 2. Copia assets necessari
echo "📁 Organizing build files..."
if [ ! -f "dist/index.html" ]; then
    cp dist/public/index.html dist/index.html
fi

if [ ! -d "dist/assets" ]; then
    cp -r dist/public/assets dist/
fi

# 3. Sync Capacitor
echo "🔄 Syncing Capacitor..."
npx cap sync

# 4. Crea archivio per download
echo "📦 Creating downloadable package..."
tar -czf onlychef-android-source.tar.gz \
    android/ \
    capacitor.config.ts \
    package.json \
    package-lock.json \
    dist/ \
    BUILD_APK_INSTRUCTIONS.md \
    --exclude="android/.gradle" \
    --exclude="android/build" \
    --exclude="android/app/build"

echo "✅ Package created: onlychef-android-source.tar.gz"
echo ""
echo "📱 Per creare l'APK:"
echo "1. Scarica il file onlychef-android-source.tar.gz"
echo "2. Estrai su un computer con Android Studio"
echo "3. Segui le istruzioni in BUILD_APK_INSTRUCTIONS.md"
echo ""
echo "🎯 L'APK sarà disponibile in: android/app/build/outputs/apk/debug/"