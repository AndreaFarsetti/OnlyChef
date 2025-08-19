# Istruzioni per Creare APK di AnimeChef

## Prerequisiti
1. **Android Studio** installato con Android SDK
2. **Java Development Kit (JDK)** 17 o superiore
3. **Node.js** e **npm** installati

## Passaggi per Creare l'APK

### 1. Clona il progetto
```bash
git clone <repository-url>
cd workspace
```

### 2. Installa le dipendenze
```bash
npm install
```

### 3. Build dell'applicazione web
```bash
npm run build
```

### 4. Sincronizza con Capacitor
```bash
npx cap sync
```

### 5. Apri in Android Studio
```bash
npx cap open android
```

### 6. Configura le chiavi di firma (opzionale per debug)
Nel file `android/app/build.gradle`, assicurati che sia configurato per debug:
```gradle
android {
    buildTypes {
        debug {
            debuggable true
            minifyEnabled false
        }
    }
}
```

### 7. Compila l'APK
In Android Studio:
1. Vai su **Build** → **Build Bundle(s) / APK(s)** → **Build APK(s)**
2. Oppure da terminale: `cd android && ./gradlew assembleDebug`

### 8. Trova l'APK
L'APK sarà disponibile in: `android/app/build/outputs/apk/debug/app-debug.apk`

## Alternative Veloci

### Usando GitHub Actions (consigliato)
Crea un file `.github/workflows/build-android.yml` per build automatici.

### Usando Replit (se disponibile SDK)
```bash
# Installa Android Command Line Tools
wget https://dl.google.com/android/repository/commandlinetools-linux-9477386_latest.zip
unzip commandlinetools-linux-9477386_latest.zip
export ANDROID_HOME=$PWD/cmdline-tools
export PATH=$PATH:$ANDROID_HOME/bin
```

## Configurazione App

- **Nome App**: OnlyChef
- **Package ID**: com.onlychef.app
- **Versione**: 1.0.0
- **Icona**: Configurata automaticamente
- **Tema**: Indigo (#4f46e5)

## Funzionalità Mobile Ottimizzate

- ✅ Splash Screen personalizzato
- ✅ Status Bar configurata
- ✅ Haptic feedback
- ✅ Keyboard management
- ✅ Responsive design
- ✅ Touch-friendly interface

## Note Tecniche

- L'app è basata su **Capacitor** che wrappa l'applicazione web React
- Utilizza **HTTPS scheme** per sicurezza
- Supporta **Android 7.0+** (API level 24+)
- Dimensione stimata: ~15MB

## Troubleshooting

1. **Errore Gradle**: Assicurati che Android SDK sia installato
2. **Errore Java**: Imposta `JAVA_HOME` correttamente
3. **Errore Capacitor**: Esegui `npx cap doctor` per diagnostica