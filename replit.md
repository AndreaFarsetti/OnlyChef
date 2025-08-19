# Overview

OnlyChef è "L'Assistente degli Chef" - una piattaforma completa per la gestione culinaria professionale. L'applicazione si concentra sull'essere il supporto tecnologico ideale per chef e professionisti della ristorazione, offrendo strumenti avanzati per l'analisi automatica delle offerte fornitori, gestione ricette, analisi costi alimentari e "Generazione IA" per ricette e ingredienti con intelligenza artificiale. Il design dell'interfaccia mantiene il focus sul concetto centrale di assistente digitale per la cucina professionale.

## Recent Changes (January 2025)
- Aggiornata navigazione da "Designer" a "Generazione IA" con icona Sparkles
- Routing aggiornato da /virtual-plate-designer a /ai-recipe-generator  
- Corretti tutti i tipi TypeScript per ingredienti persistenti
- Sistema di estrazione ingredienti con accumulo e creazione ordini automatica
- **Sostituita categoria "Ricette" con nuove categorie SmartChef per ristorazione:**
  - Menu Ristorante Gourmet, Menu Trattoria, Menu Pizzeria
  - Menu Hamburgheria, Menu Hotel 4-5 Stelle, Menu Catering
  - Menu Carne e Pesce, Menu Fascia Economica, Menu Business/Lavoratori
- **Sistema di normalizzazione unità implementato:** conversione automatica g→kg, ml→L per confronti prezzi accurati
- **Semplificazione Food Cost Analysis (Agosto 2025):**
  - Rimossi tab "Analisi Ricette" e "Trend Statistiche" 
  - Aggiunto pulsante "Scarica PDF" per esportazione risultati analisi
  - Interfaccia semplificata con focus sul calcolatore costi principale
- **Modifica Sistema Pagamenti (Agosto 2025):**
  - Cambiato da abbonamento mensile ricorrente a pagamento annuale di €49
  - Tutti i piani premium ora €49 "all'anno" con fatturazione annuale
  - Configurazione Stripe aggiornata per pagamenti annuali
  - Aggiornato prezzo da €29 a €49/anno con colori testo migliorati per contrasto
- **CRITICAL FIX - Isolamento Dati Utente (Agosto 2025):**
  - Aggiunto user_id a tabelle suppliers e products per isolamento dati
  - Aggiornate tutte le query per filtrare per utente
  - Risolto problema critico: ogni utente ora vede solo i propri fornitori e prezzi
  - Implementata sicurezza a livello database per separazione completa dei dati
- **BUG FIX - Creazione Prodotti (Agosto 2025):**
  - Risolto errore Zod "userId required" nella creazione prodotti
  - Corretto ordine operazioni: userId aggiunto al body prima del parsing Zod
  - Sistemati controlli array safety per evitare crash su oggetti non-array
  - Descrizione prodotto resa chiaramente facoltativa nell'interfaccia
- **Sistema Codici di Attivazione (Agosto 2025):**
  - Implementato sistema completo per pagamenti diretti (bonifici)
  - Tabella activation_codes con generazione automatica codici
  - Pannello admin /admin/codes per generare e gestire codici
  - Interfaccia utente nella pagina prezzi per inserire codici
  - API complete per generazione, validazione e invalidazione codici
- **SmartChef Generator - Modifica e Personalizzazione (Agosto 2025):**
  - Risolto problema categorico: vincolo OBBLIGATORIO per generare tutte le 5 categorie
  - Aggiornato prompt AI con parametri specifici per target clientela e prezzi
  - Implementato sistema completo di modifica piatti esistenti con dialog dedicato
  - Aggiunta possibilità di aggiungere piatti personalizzati per categoria
  - Funzione eliminazione piatti con conferma utente
  - Target "gourmet" corretto per fascia prezzo 15-45€
  - Target "workers" specifico per piatti semplici 5-12€ max 15min preparazione
- **Sistema Costi Reali da Catalogo (Agosto 2025):**
  - AI utilizza SOLO ingredienti presenti nel catalogo prodotti dell'utente
  - Calcolo automatico costi reali basato su prezzi catalogo e quantità stimate
  - Visualizzazione dettagliata: costo ingredienti, margine profitto, breakdown costi
  - Controllo minimo 10 ingredienti nel catalogo per generazione menu
  - Prompt AI aggiornato per includere lista ingredienti disponibili con prezzi
  - Prezzi piatti adeguati automaticamente per garantire minimo 65% margine
- **RISOLTO: Matching Prezzi Ingredienti Estratti (Agosto 2025):**
  - Implementato sistema matching intelligente ingredienti → catalogo prodotti
  - Algoritmo similarità nomi per trovare corrispondenze automatiche
  - Calcolo prezzi reali basato su catalog matching con soglia 50% similarità
  - Totale ordine calcolato automaticamente sommando subtotali ingredienti
  - Unità di misura standardizzate (kg/cartoni) per consistency prezzi
- **Aggiornamento Navigazione (Agosto 2025):**
  - Aggiunta categoria "Crea Menù" con interfaccia completa per menu manuali
  - Aggiunta categoria "Crea Ricetta" con editor avanzato per ricette personalizzate
  - Rinominata "Ricette IA" in "Ricette AI" per consistency
  - Nuove pagine funzionali per creazione manual contenuti gastronomici
  - Sistema categorizzazione piatti (antipasti/primi/secondi/contorni/dessert)
  - **RIMOSSA pagina "Menù AI":** Eliminata AiMenuGenerator per semplificare navigazione
    - Mantenuto solo Menu SmartChef: Generatore avanzato con categorie specifiche ristorazione
    - Focus su strumenti specializzati per la ristorazione professionale
- **Complete Rebranding (Agosto 2025):**
  - Nome app cambiato da "AnimeChef" a "OnlyChef" in tutti i file
  - Schema colori aggiornato da blu/bianco a rosso per coerenza brand
  - Aggiornati tutti i riferimenti nel testo e interfaccia utente
  - **PACKAGE ID:** Cambiato da com.animechef.app a com.onlychef.app
  - **FILE RINOMINATI:** Tutti i file tar.gz e directory aggiornati con nuovo nome
  - **ANDROID CONFIG:** Namespace, applicationId e package Java aggiornati
- **Stabilizzazione Completa per Vendita (Agosto 2025):**
  - Sistemati problemi di contrasto nelle tabelle colorate (AnalysisTable, Products, Orders)
  - FoodCostAnalysis: box risultati con bordi e colori definiti per dark/light mode
  - SmartChefMenuGenerator: convertito da tema scuro a theme-aware con testo visibile
  - Tutti i badge e elementi colorati ora supportano dark mode correttamente
  - Contrasto ottimizzato text-*-700/300 per massima leggibilità
  - **ERRORI RISOLTI:** Zero errori TypeScript, warnings React eliminati
  - **PRODUZIONE:** Rimossi console.log, TODO completati, build ottimizzato
  - **STABILITÀ:** App perfettamente funzionante e pronta per commercializzazione
- **Layout Consistency Finale (Agosto 2025):**
  - Aggiornato layout pagina "Crea Ricetta" per coerenza design
  - Ricostruito completamente layout pagina "Crea Menù" 
  - Header unificato con icone tematiche e pulsante Dashboard su tutte le pagine
  - **FUNZIONALITÀ PDF:** Implementato download PDF per menu creati con jsPDF
  - Layout responsive e grid standardizzato per desktop/mobile
  - Rimossi sidebar integrati obsoleti dalle pagine di creazione contenuti
  - Sistema di card components con header, descrizioni e azioni uniforme
- **Dashboard Ripristinata (Agosto 2025):**
  - Ripristinata dashboard originale su richiesta utente
  - Mantenute funzionalità core senza animazioni eccessive
  - Layout pulito e professionale per uso quotidiano
  - Animazioni solo per demo pubblicitaria separata
- **Demo Pubblicitaria Immersiva (Agosto 2025):**
  - **DemoOnboarding Completamente Ricostruita:** Demo pubblicitaria separata con effetti AR-like
  - Hero section con logo hologram, particelle 3D fluttuanti e scan lines animate
  - Progressione automatica demo con 4 step principali (Scanner AI, Menu AI, Analisi Costi, Automazione)
  - Effetti hologram sui cards attivi con bordi dashed rotanti
  - Calcolo risparmio totale progressivo (€8,480/anno potenziale)
  - Background gradients dinamici e glow effects per elementi attivi
  - Controlli play/pause per demo interattiva con progress bar animata
  - CTA finale con statistiche complete e pulsanti azione
  - Landing page collegata alla demo immersiva (/demo-onboarding)
  - Esperienza pubblicitaria professionale per mostrare OnlyChef
- **Preparazione Commerciale Finale (Agosto 2025):**
  - **DASHBOARD SELETTIVA:** Sezione "Amministrazione" visibile solo per user ID specifico (32989459)
  - **CONTROLLO ADMIN:** AdminCodesWidget e sezione generatore codici mostrati solo all'amministratore
  - **SICUREZZA UTENTI:** Altri utenti vedono dashboard pulita senza funzionalità amministrative
  - **ACCESSO CONDIZIONALE:** Generatore codici in dashboard e /admin/codes solo per admin
  - **SMARTCHEF TEMA SCURO:** Implementato sfondo grigio scuro (bg-gray-800) per miglior contrasto
  - **ERRORI TYPESCRIPT:** Risolti errori LSP nella dashboard (PriceComparison props)
  - **PRODUZIONE READY:** App completamente ottimizzata per vendita commerciale
  - **AMMINISTRAZIONE SICURA:** Funzionalità admin completamente isolate per ID utente specifico

# User Preferences

Preferred communication style: Simple, everyday language.

# System Architecture

## Frontend Architecture
- **Framework**: React with TypeScript for type safety and component-based architecture
- **Routing**: Wouter for lightweight client-side routing
- **State Management**: TanStack React Query for server state management and caching
- **UI Components**: Radix UI primitives with Tailwind CSS for consistent, accessible design
- **Styling**: Tailwind CSS with CSS variables for theming and dark mode support
- **Build Tool**: Vite for fast development and optimized builds

## Backend Architecture
- **Runtime**: Node.js with Express.js framework for REST API endpoints
- **Language**: TypeScript for type safety across the entire stack
- **Database ORM**: Drizzle ORM for type-safe database operations
- **File Processing**: Uppy for file uploads with direct-to-cloud storage
- **Authentication**: Replit Auth integration with session management
- **API Design**: RESTful endpoints with comprehensive error handling

## Data Storage Solutions
- **Primary Database**: PostgreSQL via Neon Database for relational data
- **Schema Management**: Drizzle Kit for database migrations and schema evolution
- **File Storage**: Google Cloud Storage for document and image files
- **Session Storage**: PostgreSQL-based session store for user authentication

## Core Data Models
- **Users**: Authentication and profile management
- **Suppliers**: Vendor information and contact details
- **Products**: Food item catalog with standardized naming
- **Offers**: Uploaded documents with extracted pricing data
- **Orders**: Generated purchase orders optimized by price
- **Price Comparisons**: Cross-supplier pricing analysis

## Document Processing Pipeline
- **File Upload**: Multi-format support (PDF, Excel, Word, images)
- **OCR Integration**: Tesseract.js for text extraction from images and scanned documents
- **Data Extraction**: Automated parsing of product names, quantities, and prices
- **Price Normalization**: Standardization of units and pricing for comparison
- **Smart Matching**: Algorithm to match products across different supplier formats

## Authentication & Authorization
- **Provider**: Replit Auth for seamless integration with development environment
- **Session Management**: Secure session handling with PostgreSQL storage
- **Access Control**: Route-level authentication with user context
- **Security**: HTTPS enforcement and secure cookie configuration

# External Dependencies

## Cloud Services
- **Neon Database**: Serverless PostgreSQL database hosting
- **Google Cloud Storage**: Object storage for file uploads and document management
- **Replit Infrastructure**: Authentication services and development environment

## Mobile Development
- **Capacitor**: Native mobile app wrapper for cross-platform deployment
- **Android Studio**: Required for APK compilation and Android-specific configurations
- **Java Development Kit**: Required for Android build process

## File Processing Libraries
- **Uppy**: Modern file uploader with cloud storage integration
- **Tesseract.js**: Client-side OCR for text extraction from images
- **pdf-parse**: PDF document parsing and text extraction
- **xlsx**: Excel file processing and data extraction
- **mammoth**: Word document processing

## UI & Design System
- **Radix UI**: Headless UI components for accessibility and customization
- **Tailwind CSS**: Utility-first CSS framework
- **Lucide React**: Icon library for consistent iconography
- **React Hook Form**: Form validation and state management

## Development Tools
- **TypeScript**: Static typing for enhanced development experience
- **Vite**: Build tool and development server
- **Drizzle Kit**: Database migration and schema management
- **TanStack React Query**: Data fetching and caching solution