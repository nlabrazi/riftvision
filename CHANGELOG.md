# Changelog

All notable changes to this project will be documented in this file.
The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed

- Align portal, companion dashboard, overlay HUD, and League/TFT encyclopedias with the obsidian cyan-indigo-violet artwork and drop the unused Cinzel Google Font

### Fixed

- Supply the npmrc build secret when Docker Compose installs dependencies from GitHub Packages.

## [v1.8.0] - 2026-11-26

### Added

- Adopt @nlabrazi/nuxt-layer for Umami analytics and /api/health

## [v1.7.13] - 2026-11-24

### Changed

- Update dependencies and renovate config

## [v1.7.12] - 2026-11-23

### Changed

- Include daily scanner sources in prod image to drop host npm ci

## [v1.7.11] - 2026-11-23

### Changed

- Publish riftvision image to GHCR via dockerBuildAndPush

## [v1.7.10] - 2026-11-22

### Changed

- Update vitest config with coverage settings
- Update config-vitest and dependencies
- Add comprehensive tests for riot client utility

## [v1.7.9] - 2026-11-18

### Changed

- Add code coverage configuration and update gitignore

## [v1.7.8] - 2026-11-16

### Changed

- Use imported icons instead of inline arrays

## [v1.7.7] - 2026-11-15

### Changed

- Update fontawesome and vue-router dependencies
- Update renovate configuration with npm registry
- Remove renovate PR notification stage
- Update dependencies and configuration files
- Configure Renovate dependency updates

## [v1.7.6] - 2026-11-09

### Changed

- Configure Renovate dependency updates

## [v1.7.5] - 2026-11-09

### Daily Data Scan & Supervision Sentinel

- **Moteur de scan quotidien** : Surveillance automatique des sources externes pour 5 jeux (League of Legends, TFT, Valorant, World of Warcraft et Heroes of the Storm).
- **Gestion des 4 états normalisés** : `OK` (aucun changement), `UPDATED` (nouveau patch ou contenu détecté), `DEGRADED` (panne partielle sans écrasement de snapshot) et `ERROR` (panne totale).
- **Hachage canonique déterministe** : Algorithme SHA-256 évitant les faux positifs dus à l'ordre des propriétés JSON ou aux timestamps de build.
- **Support des sources statiques** : Alerte ciblée `[ACTION REQUISE]` pour les données manuelles (catalogue Heroes of the Storm).
- **Contrat Sentinel & VPS Debian 12** : Génération automatique du payload supervisé `/srv/apps/riftvision/sentinel/cron-status.json`.
- **Commandes CLI autonomes** : `npm run scan:data` et `npm run scan:data:sentinel` (avec options `--dry-run`, `--json`, `--report`).
- **Endpoints d'administration sécurisés** : `POST /api/admin/scan` et `GET /api/admin/scan` protégés par `NUXT_SCAN_SECRET`.

## [v1.7.4] - 2026-11-05

### Changed

- Add agent any to docker production build stage

## [v1.7.3] - 2026-11-05

### Changed

- Update dependencies and refactor import statements

## [v1.7.2] - 2026-11-05

### Changed

- Clean up import statements and function signature formatting

## [v1.7.1] - 2026-11-05

### Fixed

- Protect mutation endpoints and exclude env files in docker build

## [v1.7.0] - 2026-11-04

### Added

- Add sentinel status payload with jobs and cron_jobs fields
- Add environment variable support for scan data paths and update dependencies
- Handle initial scan without false positives and improve diff computation

## [v1.6.1] - 2026-11-03

### Changed

- Add game availability control for network resilience tests
- Reorder build and e2e test stages in Jenkinsfile and update playwright config

## [v1.6.0] - 2026-11-02

### Added

- Add daily data scan and supervision sentinel functionality
- Add scan endpoint with authentication and sentinel integration
- Add daily scan script with sentinel support
- Implement scan engine with timeout and retry logic
- Add heroes of the storm source adapter with patch notes and hero catalog
- Add canonical hashing and snapshot storage utilities
- Add game landing pages and e2e tests for all games
- Add current set detection and API endpoint
- Add ability media display with motion reduction support
- Add champion abilities component with media support
- Add wow specialization talents component and api integration
- Ajout de la gestion des icônes de compétences avec validation et tri des objets TFT
- Implement video playback with motion preference support and download availability check

### Changed

- Update documentation and add game routes
- Replace collection heading with banner component

## [v1.5.0] - 2026-10-31

### Added

- Add battlefield catalog and search functionality
- Add patch notes fetching and caching with unit tests
- Add Heroes of the Storm encyclopedia with search and hero details
- Add patch note cards with image fallback and localized dates
- Enhance item display with stats and summary
- Add pagination to encyclopedia collections with unit tests
- Add patch notes section with caching and search functionality
- Add patch notes section with api and caching
- Add patch notes section with api endpoint
- Extend common search to WoW classes races and specializations
- Extend common search to Valorant agents, weapons and maps
- Add TFT champions, items and traits to encyclopedia search
- Add specialization details and API endpoints for World of Warcraft classes
- Add race catalog with faction filtering and class references
- Add World of Warcraft Retail classes catalog with blizzard api integration
- Add maps catalog with search and details
- Add weapons catalog with search and details
- Add agents catalog with search and details
- Add champion ability API endpoint and client with caching
- Add TFT items catalog with data dragon integration
- Add TFT traits catalog with data dragon integration
- Add TFT champions catalog with Data Dragon integration
- Add patch notes section with caching and error handling
- Add unified search across champions, items and runes
- Add items and runes catalog with search and filters
- Add champion search and filtering functionality
- Add Data Dragon API endpoints and caching logic
- Add League of Legends home page and update navigation links
- Add genre filtering to game portal and update supported games
- Add game portal component with league standby panel and e2e tests

### Changed

- Update roadmap and add league standby panel component

## [v1.4.0] - 2026-10-14

### Added

- Persist match reports locally and build match history viewer
- Position HUD alerts higher and add interactive drag-and-drop mode
- Hide from taskbar and enrich notification tray menu with options and about dialog
- Integrate post-game recap report and match conclusion flow
- Integrate companion detection, direct installer download CTA, and product feature pillars
- Integrate system tray, auto-open dashboard, and download endpoint
- Configure nsis installer wizard with custom graphics and directory picker
- Integrate electron companion status, packaging config, and dashboard controls
- Implement configurable flash alert positions and interactive controls
- Adjust post-respawn laner walking thresholds based on destroyed turrets
- Implement post-death return-to-lane MIA detection and dynamic jungler alerts

### Changed

- Decouple overlay unit tests from gitignored dist-overlay directory
- Clean up MatchHistoryModal component formatting
- Remove external brand mentions and configure electron build flags
- Update documentation for system tray, setup download, and post-game summary
- Document in-game hud companion and packaging
- Remove unused variables and normalize Vue lifecycle imports

### Fixed

- Keep live-toggle-button unconditionally rendered on standby screen
- Extract inline event handlers in index.vue to resolve vue compiler expression parsing error
- Update voidgrub spawn to 6:00 and refine objective respawn rules
- Guarantee taskbar presence, bundle favicon resource, and add robust base64 tray fallback
- Reset MIA timer on all item/ward/event activity and revoke queued MIA alerts on reappearance

## [1.3.0] - 2026-10-14

### Objectifs & Timers Neutres (Patch 14.8 Saison 14)

- **Larves du Néant (Voidgrubs)** : Alignement de l'apparition initiale à **6:00 (360s)** au lieu de 5:00 pour respecter les règles officielles du Patch 14.8 (supprimant le chevauchement avec le premier dragon).
- **Vagues multiples de Larves** : Comptage granulaire des éliminations de larves (`HordeKill`, 3 larves par vague). Déclenchement automatique du compte à rebours de 4:00 (240s) pour la vague 2 dès que la première vague est entièrement neutralisée avant 9:45 (585s).
- **Despawn automatique du Néant** : Retrait automatique des larves à 13:45 (825s) pour préparer l'apparition du Héraut de la Faille à 14:00.
- **Conditions du Dragon Ancestral & Âme de Dragon** : Calcul basé sur l'obtention de l'Âme par une seule et même équipe (4 dragons par une équipe) ou sur le tag `DragonType === 'Elder'`, évitant d'annoncer à tort un Dragon Ancestral prématuré lors d'un score partagé de 2-2.

### HUD Overlay In-Game & Calibration Drag & Drop

- **Positionnement rehaussé (8% haut)** : Déplacement de la position par défaut des bannières d'alerte à **8% du haut** de l'écran (au lieu de 20%), dégageant la zone de combat, les sbires et le champion.
- **Mode Calibration interactif (Touche F8 & Menu Tray)** : Possibilité de déverrouiller la souris pour glisser-déposer librement la zone d'alerte où vous le souhaitez.
- **Persistance locale des coordonnées** : Sauvegarde immédiate des coordonnées `(X, Y)` dans le `localStorage` de votre machine.
- **Contrôles clavier avancés** : Micro-ajustement par pas de 5px (ou 20px avec Shift) via les touches fléchées, touche Entrée pour sauvegarder et Échap pour annuler.
- **Bouton de réinitialisation** : Retour en un clic vers la position centrée en haut par défaut.
- **Pont sécurisé contextBridge Electron** : Bascule dynamique du mode `setIgnoreMouseEvents` entre le mode calibration interactif et le mode de jeu 100% traversant.

### Historique des parties & Persistance du Récapitulatif

- **Résolution de la disparition instantanée** : Découplage complet de la modale de récapitulatif post-game du polling live. Le bilan reste affiché à l'écran même lorsque le client de jeu League of Legends se ferme.
- **Archivage automatique local** : Sauvegarde des 50 dernières parties jouées dans `server/data/match-history.json` avec miroir de secours `localStorage`.
- **Visionneuse Hextech « Historique des parties »** : Modale dédiée accessible depuis la barre d'en-tête (avec compteur) et la page d'accueil, affichant pour chaque partie le résultat (Victoire/Défaite), le champion, la durée, le score KDA, les CS/min et l'écart économique (&Delta; Gold).
- **Réouverture complète en 1 clic** : Réouverture intégrale du `PostGameReport` pour n'importe quelle partie passée avec tous ses onglets d'analyse (synthèse, kills, vision, faits marquants).
- **Endpoints REST `/api/history`** : Routes `GET`, `POST` et `DELETE` pour la gestion des archives de parties.

### Compagnon Desktop & Distribution

- **Overlay In-Game Transparent (HUD)** : Compagnon desktop ultra-léger propulsé par Electron, superposé à League of Legends (mode fenêtré borderless) avec fenêtre transparente, sans bordure et 100% traversante à la souris (`setIgnoreMouseEvents(true)`).
- **Intégration Barre des tâches (System Tray)** : Icône Windows dans la zone de notification avec notification native de démarrage et menu contextuel complet (Statut, Ouvrir le tableau de bord, Calibrer la position F8, Tester F9, Masquer/Afficher Ctrl+Shift+O, Options, À propos, et Quitter).
- **Lancement automatique du Dashboard** : Ouverture automatique du tableau de bord dans le navigateur par défaut dès le démarrage du compagnon.
- **Installateur Windows NSIS interactif** : Assistant d'installation graphique pas-à-pas (`RiftVision-Overlay-Setup-1.3.0.exe`) avec choix du répertoire (bouton Parcourir), raccourcis Bureau et Menu Démarrer, et consignes de jeu.
- **Landing Page & Téléchargement direct** :
  - Détection temps réel de la présence du compagnon desktop avec badge d'état.
  - Route de téléchargement direct `/api/download/overlay` streamant l'exécutable d'installation officiel.
  - Verrouillage du bouton de partie live si le compagnon n'est pas encore lancé avec invitation au téléchargement, tout en conservant l'accès direct en 1 clic au mode démo.
  - Grille de présentation des 3 piliers du produit (Compagnon sécurisé, Dashboard second écran, Overlay HUD).
- **Bilan de fin de match (Post-Game Recap)** :
  - Détection automatique de l'événement `GameEnd` ou ouverture manuelle via le bouton dédié.
  - Fiche de performance individuelle : KDA, ratio KDA, % participation aux éliminations (% KP), sbires (CS et CS/min), score de vision, et valeur totale d'inventaire.
  - Équipement final complet (6 slots d'objets + relique).
  - Comparatif face-à-face des équipes (Kills, Dragons, Barons Nashor, Tourelles détruites, or d'équipement).
  - Moments clés du match (Premier Sang, Dragons, Barons, Hérauts, Séries d'éliminations, Ace).
  - Export instantané du récapitulatif dans le presse-papier pour partage facile.
- **Synchronisation Server-Sent Events (SSE)** : Hub temps réel (`/api/alerts/stream`, `/api/alerts/broadcast`, `/api/alerts/status`) synchronisant instantanément les alertes entre le dashboard second écran et l'overlay in-game.
- **Contrôles & Raccourcis globaux** :
  - Touche `F9` pour déclencher une alerte de test immédiatement sur l'écran de jeu.
  - Raccourci `Ctrl + Shift + O` pour masquer ou réafficher l'overlay in-game.
  - Bouton `Overlay HUD` dans la barre d'outils du dashboard avec statut de connexion en direct (point lumineux) et envoi d'alerte de test via SSE.

## [1.2.3] - 2026-10-12

### Maintenance & CI

- Mise à niveau du pipeline Jenkins avec l'image Playwright Noble (`mcr.microsoft.com/playwright:v1.63.0-noble`) et exécution automatisée de la suite de tests E2E.
- Mise à niveau de l'image de base Docker vers Node.js 22 LTS (`node:22-bookworm-slim`).
- Alignement des versions (`1.2.3`), badge de version d'en-tête et harmonisation des liens portfolio vers `nabster.dev`.

## [1.2.2] - 2026-09-22

### Tests & Résilience

- Ajout de suites de tests End-to-End Playwright pour la résilience réseau (erreurs HTTP 500 sur le statut initial, gestion des déconnexions/reconnexions en cours de partie et conservation des données affichées).
- Suite de tests E2E dédiée au testeur d'alertes (`AlertTester`) dans le volet de diagnostic technique pour la validation des bannières et bruitages en mode démo.

## [1.2.1] - 2026-09-19

### Intégration continue

- Ajout du fichier de pipeline CI `Jenkinsfile` avec la bibliothèque partagée `nabster-ci`.
- Notifications Telegram automatisées pour le suivi des builds (démarrage, succès, échec).
- Étapes de pipeline pour l'installation, le linting Biome, la vérification du formatage, les tests unitaires et le build de production.

## [1.2.0] - 2026-09-18

### Interface & Ressources

- Intégration officielle de Font Awesome pour l'ensemble des icônes de l'interface et du footer via le composant `RvIcon`.
- Intégration de 17 bruitages WAV officiels de League of Legends avec système de secours synthétisé Web Audio API et bascule muet globale.
- Liens portfolio, dépôt GitHub, profil X et contact dans le footer de l'application avec tests E2E associés.
- Documentation mise à jour pour le rechargement à chaud sous Docker / WSL2 et clarification de l'architecture cible pour le multi-joueur.

## [1.1.0] - 2026-09-15

### Interface & ergonomie

- Nouvelle navigation à deux vues : **Dashboard** et **Carte immersive**. Le diagnostic API reste accessible depuis le bouton dédié.
- Dashboard avec carte permanente, journal de combat filtrable et recherchable, scores et inventaires des deux équipes.
- Carte immersive adaptée à la hauteur de l'écran, journal latéral escamotable et plein écran natif avec retour au dashboard.
- Alertes compactes, repérage temporaire sur la carte des nouveaux événements localisables et sélection d'un événement depuis le journal.
- Détails des champions accessibles au clic et au clavier, marqueurs de tourelles détruites et objectifs.
- Commandes simplifiées, état de synchronisation visible, écrans d'attente et mise en page responsive. Palette Hextech, typographies et ressources existantes conservées.
- Simulateur d'alertes réservé au mode démo. Suppression des alertes et de leur file d'attente lors d'un changement de session.

### Précision des données

- Les champions sont affichés sur des **repères par rôle**, explicitement indicatifs : les données utilisées ne fournissent pas leurs coordonnées réelles.
- Les alertes d'objectifs utilisent leurs fosses et les alertes de tourelles utilisent les structures identifiées ; aucun déplacement de champion n'est simulé.
- L'historique chargé à la connexion reste consultable sans déclencher d'alertes en direct.
- L'économie affichée correspond à la valeur des inventaires, pas à l'or total gagné en partie.

### Validation

- Tests unitaires du repérage des événements et du nettoyage des alertes.
- Parcours Playwright : dashboard, filtres, carte, alertes, diagnostic, responsive et plein écran.
- Port du serveur E2E configurable via `PLAYWRIGHT_BASE_URL`.

## [1.0.0] - 2026-03-01

### ✨ Features

- **Dual-View Ergonomics (Dashboard vs Focus Radar)**:
  - Add dedicated **Focus Radar & Alertes** view (`FocusRadarView.vue`) designed specifically for active in-game second-screen usage with zero cognitive overload.
  - Large-scale centered Summoner's Rift tactical map (460x460) with real-time champion positioning, alive/dead statuses, neutral objectives, and turret states.
  - Minimalist top HUD displaying only critical match vitals: game clock, team kill scoreboards, and dynamic gold difference lead badge.
  - Interactive Flash Alert demo test bar (`⚔️ Kill`, `🐉 Dragon`, `👑 Baron`, `🛍️ Power Spike`, `💀 Ace`) for real-time testing and tuning.
- **High-Impact Flash Alert Engine (`useFlashAlerts.ts` & `FlashAlertOverlay.vue`)**:
  - High-visibility visual notifications with distinct color themes (Purple for Baron/Ace, Gold/Red for Dragons, Crimson for Kills, Emerald for Legendary Power Spikes).
  - Queue-based management with auto-dismiss progress bar (3.5s to 5.0s depending on alert priority).
  - Actor vs Victim avatars with champion portraits, item icons, and gold values.
  - Non-blocking layout positioned at `top-24` with `pointer-events-none` wrapper to ensure zero UI interception.
  - Delta-filtered live ingestion (`latestLiveEvents`): historical events on match connection are filtered out, only triggering real-time alerts.
- **Native Web Audio API Sound Synthesizer**:
  - Contextual procedural audio cues for Baron, Dragon, Kills, Power Spikes, and Aces.
  - Zero external MP3/audio assets required, guaranteed zero network latency.
  - Global audio mute toggle (`🔊 Audio ON` / `🔇 Muet`) persisted in state with visual indicator in header.

### 🧪 Tests

- Add comprehensive Vitest unit tests for flash alert queueing, auto-dismiss, diff ingestion, item filtering, and mute states (`tests/unit/flashAlerts.test.ts`).
- Add Playwright E2E tests validating the Focus Radar view, large map rendering, alert trigger & dismiss flow, and audio toggle (`tests/e2e/flashAlerts.spec.ts`).

## [0.3.0] - 2026-03-01

### ✨ Features

- **Interactive Tactical Minimap (Summoner's Rift 2D)**:
  - Add interactive minimap component (`TacticalMinimap.vue`) on official Summoner's Rift 512x512 canvas (`sr-map.png`).
  - Real-time 10-champion pin projection with DDragon circular portraits, team borders, level badges, and death/respawn timers.
  - Interactive neutral objective markers for Dragon pit and Baron/Herald pit with live kill event statuses.
  - Interactive outer and inner turret landmarks with destroyed/alive state detection based on Riot game events.
  - Quick action toggle button on tactical dashboard (`data-testid="map-toggle-btn"`) and dedicated header view button (`data-testid="view-map-btn"`) accessible whenever connected in Demo or Live mode.
  - Standardized 2D map landmark and role coordinate system (`shared/utils/mapCoordinates.ts`).

### 🧪 Tests

- Add unit tests for 2D role coordinates, objective landmarks, and turret state extraction (`tests/unit/tacticalMap.test.ts`).
- Add Playwright E2E tests verifying minimap button appearance upon connection, interactive toggle, 10-champion pin rendering, and view switching (`tests/e2e/dashboard.spec.ts`).

## [0.2.1] - 2026-03-01

### ✨ Features

- **Explicit Live Mode & Clean Standby UX**:
  - Introduce dedicated Live listening toggle (`isLiveActive`) in header and empty state, preventing aggressive background polling loops when idle.
  - Replace aggressive red disconnected banner with an elegant Hextech amber/gold standby indicator (_« En attente du client League of Legends »_).
  - Relocate raw technical connection errors (`Riot API timeout after 1500ms`, socket errors) exclusively to the Diagnostic API view, keeping the tactical dashboard clean.

### 🧪 Tests

- Add unit tests for live mode lifecycle, clean standby state, and seamless mock/live transitions (`tests/unit/useRiotLive.test.ts`).
- Add Playwright E2E test verifying clean standby rendering without raw technical error banners, followed by explicit live mode activation (`tests/e2e/diagnostic.spec.ts`).

### 🛠️ Improvements & Bug Fixes

- Fix Biome lint warnings on non-null assertions in tests.

## [0.2.0] - 2026-03-01

### ✨ Features

- **Diff Engine & Economy Calculator**: Pure diff algorithm detecting inventory purchases/consumptions, kills, respawns, dragon/baron/turret takedowns, and Blue vs Red gold difference (`shared/utils/gameDiff.ts`)
- **Data Dragon CDN Helpers**: Static asset URLs for champion squares, item icons, and MM:SS time formatting (`shared/utils/ddragon.ts`)
- **Tactical Side-by-Side Dashboard**: Blue vs Red comparative scoreboard with KDA, level, respawn timers, gold difference $\Delta$, and full 6+1 item slots with DDragon icons (`app/components/TacticalDashboard.vue`)
- **Live Diff Event Feed**: Real-time chronological detection journal with category filters (Tous, Achats, Kills, Objectifs)
- **View Switcher**: Seamless toggling between Tactical Dashboard view and Diagnostic Console view (`app/pages/index.vue`)

### 🧪 Tests

- Add comprehensive Vitest unit tests for inventory diffing, turret/dragon/baron attribution, and economy calculation (`tests/unit/gameDiff.test.ts`)
- Add Playwright E2E tests for tactical dashboard rendering, champion display, and view switching (`tests/e2e/dashboard.spec.ts`)

### 🛠️ Improvements & Bug Fixes

- Fix async race condition in `useRiotLive` by adding sequence counters to discard stale out-of-order responses
- Fix Playwright hydration timing by awaiting status API response before interactions
- Use Nuxt 4 `#shared` alias for clean shared type and utility imports across client, server, and Nitro
- Configure deterministic single-worker sequential E2E test runs to prevent mock state collision

## [0.1.0] - 2026-03-01

### ✨ Features

- Add Riot Live Client Data API models and TypeScript types (`shared/types/riot.ts`)
- Add mock game dataset representing a real LoL match snapshot at 16:45 (`server/data/mockGame.ts`)
- Implement server-side Riot API client with HTTPS self-signed SSL bypass and timeout handling (`server/utils/riotClient.ts`)
- Add `/api/riot/status`, `/api/riot/live`, `/api/riot/events`, and `/api/riot/mock` endpoints
- Add second-screen diagnostic console page with mock mode toggle and Riot Games legal disclaimer (`app/pages/index.vue`)
- Add reactive `useRiotLive` composable with auto-polling and mock state management

### 🧪 Tests

- Add Vitest unit test suite verifying mock data integrity and Riot client behavior (`tests/unit/`)
- Add Playwright E2E test suite verifying diagnostic page, headers, disclaimers, and mock toggle (`tests/e2e/`)

### 🛠️ Tooling & Infra

- Configure Biome for ultra-fast linting, formatting, and CI checks (`biome.json`)
- Add standard scripts: `npm run lint`, `npm run format`, `npm run format:check`, `npm run test`, `npm run e2e`
- Maintain multi-stage Dockerfile and docker-compose configuration for local host-gateway bridging (`port 2999`)
- Add official Riot Games Developer Policy legal compliance disclaimer in app and docs
