#!/bin/bash

# Script per creare AnimeChef Web App standalone
echo "🌐 Creazione AnimeChef Web App standalone..."

# 1. Build dell'applicazione
echo "📦 Building web application..."
npm run build

# 2. Crea directory per webapp
mkdir -p webapp-dist
rm -rf webapp-dist/*

# 3. Copia i file build
echo "📁 Copying build files..."
cp -r dist/public/* webapp-dist/
cp dist/index.js webapp-dist/server.js

# 4. Crea package.json per webapp
echo "📄 Creating webapp package.json..."
cat > webapp-dist/package.json << 'EOF'
{
  "name": "animechef-webapp",
  "version": "1.0.0",
  "description": "AnimeChef - L'Assistente degli Chef (Web App)",
  "main": "server.js",
  "type": "module",
  "scripts": {
    "start": "node server.js",
    "dev": "node server.js"
  },
  "dependencies": {
    "express": "^4.18.2",
    "@neondatabase/serverless": "^0.10.4",
    "drizzle-orm": "^0.35.2"
  },
  "engines": {
    "node": ">=18.0.0"
  }
}
EOF

# 5. Crea README per deployment
echo "📖 Creating deployment instructions..."
cat > webapp-dist/README.md << 'EOF'
# AnimeChef Web App

L'Assistente degli Chef - Versione Web App standalone

## Funzionalità

- 📥 Analisi automatica offerte (PDF, Excel, Word, immagini)
- 🤖 Confronto prezzi e ottimizzazione acquisti
- 🛒 Generazione ordini al miglior prezzo
- 📄 Export PDF separati per fornitore
- 🗃️ Database 362 prodotti alimentari
- 🎨 Design moderno, responsive e mobile-friendly
- 🍽️ Virtual Plate Designer con AI
- 📊 Analisi costi alimentari dettagliata
- 📚 Gestione ricette complete

## Requisiti

- Node.js 18+
- Database PostgreSQL (Neon/Supabase)

## Installazione Rapida

1. Estrai il package
2. Installa dipendenze: `npm install`
3. Configura variabili ambiente nel file `.env`:
   ```
   DATABASE_URL=your_postgresql_url
   SESSION_SECRET=your_session_secret
   ANTHROPIC_API_KEY=your_anthropic_key
   ```
4. Avvia l'app: `npm start`
5. Apri http://localhost:5000

## Deploy su Hosting

### Vercel
```bash
npm install -g vercel
vercel --prod
```

### Heroku
```bash
git init
heroku create animechef-app
git add .
git commit -m "Deploy AnimeChef"
git push heroku main
```

### Railway
```bash
npm install -g @railway/cli
railway login
railway deploy
```

## Configurazione Database

L'app supporta qualsiasi database PostgreSQL compatibile:
- Neon Database (consigliato)
- Supabase
- Railway PostgreSQL
- Heroku Postgres

## Supporto

Per assistenza tecnica, consulta la documentazione nel progetto principale.

## Tecnologie

- Frontend: React + TypeScript + Tailwind CSS
- Backend: Node.js + Express
- Database: PostgreSQL + Drizzle ORM
- AI: Anthropic Claude per analisi intelligente
- Autenticazione: Replit Auth integrata
EOF

# 6. Crea file di configurazione per Vercel
cat > webapp-dist/vercel.json << 'EOF'
{
  "version": 2,
  "name": "animechef",
  "builds": [
    {
      "src": "server.js",
      "use": "@vercel/node"
    },
    {
      "src": "assets/**",
      "use": "@vercel/static"
    }
  ],
  "routes": [
    {
      "src": "/assets/(.*)",
      "dest": "/assets/$1"
    },
    {
      "src": "/(.*)",
      "dest": "/server.js"
    }
  ],
  "env": {
    "NODE_ENV": "production"
  }
}
EOF

# 7. Crea Dockerfile per deploy containerizzato
cat > webapp-dist/Dockerfile << 'EOF'
FROM node:18-alpine

WORKDIR /app

COPY package*.json ./
RUN npm ci --only=production

COPY . .

EXPOSE 5000

CMD ["npm", "start"]
EOF

# 8. Crea docker-compose per development locale
cat > webapp-dist/docker-compose.yml << 'EOF'
version: '3.8'
services:
  animechef:
    build: .
    ports:
      - "5000:5000"
    environment:
      - NODE_ENV=production
      - DATABASE_URL=${DATABASE_URL}
      - SESSION_SECRET=${SESSION_SECRET}
      - ANTHROPIC_API_KEY=${ANTHROPIC_API_KEY}
    depends_on:
      - postgres
  
  postgres:
    image: postgres:15-alpine
    environment:
      - POSTGRES_DB=animechef
      - POSTGRES_USER=admin
      - POSTGRES_PASSWORD=password
    ports:
      - "5432:5432"
    volumes:
      - postgres_data:/var/lib/postgresql/data

volumes:
  postgres_data:
EOF

# 9. Crea file .env template
cat > webapp-dist/.env.example << 'EOF'
# Database Configuration
DATABASE_URL=postgresql://username:password@host:5432/database

# Session Security
SESSION_SECRET=your-super-secret-session-key

# AI Integration
ANTHROPIC_API_KEY=your-anthropic-api-key

# Optional: Object Storage
PRIVATE_OBJECT_DIR=/your-bucket/private
PUBLIC_OBJECT_SEARCH_PATHS=/your-bucket/public

# Production Settings
NODE_ENV=production
PORT=5000
EOF

echo "✅ Web App package created in: webapp-dist/"
echo ""
echo "📦 Creating downloadable archive..."
tar -czf animechef-webapp.tar.gz webapp-dist/

echo "🎉 AnimeChef Web App pronta!"
echo ""
echo "📁 File creati:"
echo "  - webapp-dist/ (directory completa)"
echo "  - animechef-webapp.tar.gz (archivio scaricabile)"
echo ""
echo "🚀 Per deployare:"
echo "1. Scarica animechef-webapp.tar.gz"
echo "2. Estrai su server/hosting"
echo "3. Configura database in .env"
echo "4. npm install && npm start"
echo ""
echo "☁️ Deploy supportati:"
echo "  - Vercel (vercel --prod)"
echo "  - Heroku (git push heroku main)"
echo "  - Railway (railway deploy)"
echo "  - Docker (docker-compose up)"