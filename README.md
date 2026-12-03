<a id="readme-top"></a>

<!-- PROJECT SHIELDS -->
[![Contributors][contributors-shield]][contributors-url]
[![Forks][forks-shield]][forks-url]
[![Stargazers][stars-shield]][stars-url]
[![Issues][issues-shield]][issues-url]
[![MIT License][license-shield]][license-url]
[![LinkedIn][linkedin-shield]][linkedin-url]

<!-- TABLE OF CONTENTS -->
<details>
  <summary>Table of Contents</summary>
  <ol>
    <li>
      <a href="#about-the-project">About The Project</a>
      <ul>
        <li><a href="#description">Description</a></li>
        <li><a href="#live-companion-and-hud-overlay">Live Companion &amp; HUD Overlay</a></li>
        <li><a href="#game-encyclopedias-and-data-sources">Game Encyclopedias &amp; Data Sources</a></li>
        <li><a href="#daily-data-scan-and-sentinel">Daily Data Scan &amp; Sentinel</a></li>
        <li><a href="#planned-features">Planned Features</a></li>
        <li><a href="#built-with">Built With</a></li>
      </ul>
    </li>
    <li>
      <a href="#getting-started">Getting Started</a>
      <ul>
        <li><a href="#prerequisites">Prerequisites</a></li>
        <li><a href="#installation">Installation</a></li>
        <li><a href="#configuration">Configuration</a></li>
        <li><a href="#usage">Usage</a></li>
        <li><a href="#docker-and-vps-deployment">Docker &amp; VPS Deployment</a></li>
        <li><a href="#tests">Tests</a></li>
      </ul>
    </li>
    <li>
      <a href="#contributing">Contributing</a>
      <ul>
        <li><a href="#license">License</a></li>
        <li><a href="#contact">Contact</a></li>
      </ul>
    </li>
  </ol>
</details>

<!-- ABOUT THE PROJECT -->
<a id="about-the-project"></a>
# 🎮 About The Project — RiftVision

<p align="center">
  <a href="https://github.com/nlabrazi/riftvision">
    <img src="public/screenshot.png" alt="RiftVision Screenshot" width="100%" />
  </a>
</p>

<a id="description"></a>
### ℹ️ Description

**RiftVision** is a multi-game portal combining searchable encyclopedias, official patch notes, and a real-time **League of Legends** live match companion with an optional transparent Windows HUD overlay.

It currently provides catalogs and patch-note tracking for **League of Legends** (`/league/champions`), **Teamfight Tactics** (`/tft/units`), **Valorant** (`/valorant/agents`), **World of Warcraft Retail** (`/wow/classes`), and **Heroes of the Storm** (`/hots/heroes`), backed by unified cross-game search and automated daily data monitoring.

- 🧭 **Direct Riot Live Client Data API integration**: Connects locally to Riot Games' official Live Client Data API (`https://127.0.0.1:2999`) with zero memory reading, zero client injection, and zero unfair advantage.
- 🎮 **Three operating modes**:
  - **Standby**: Quiet startup with no background polling noise or timeout errors.
  - **Simulation (Demo)**: Real match snapshot frozen at `16:45` for testing alerts, dashboards, and UI without an active game.
  - **Live**: Explicit live polling, real-time diff engine, economy delta tracking, and match synchronization.
- 👓 **Transparent In-Game HUD Overlay**: Lightweight **Electron** companion (`click-through`, borderless topmost window) rendered over League of Legends in *Borderless Windowed* mode, synced over SSE in under 5 ms.
- 🔊 **Contextual audio alerts**: 17 built-in WAV assets with Web Audio synthesis fallback and one-click mute toggle.
- 🔍 **Daily Data Scan & Sentinel supervision**: Automated daily integrity check across all 5 games' data sources and patch notes with canonical SHA-256 hashing and native **Sentinel** `cron-status.json` integration.
- 🧱 **Shared platform layer & CI/CD**: Extends `@nlabrazi/nuxt-layer` (Umami analytics for `riftvision.nabster.dev` and `GET /api/health`), `@nlabrazi/config-biome`, `@nlabrazi/config-vitest` (80% line coverage threshold), `@nlabrazi/config-playwright`, Jenkins CI (`nabster-ci`) publishing `riftvision` Docker images to GHCR (including bundled daily scanner sources), and Renovate.

---

<a id="live-companion-and-hud-overlay"></a>
### 👓 Live Companion, HUD Overlay & Match Recap

#### Second-Screen Dashboard & Tactical Views
- **Dual tactical layout**: Switch between the **Global Dashboard** (permanent 2D minimap, searchable/filterable combat log, 6+1 item inventories, team gold delta) and **Focus Radar & Alerts** with keyboard-accessible champion and event inspection.
- **Neutral objective timers**: Accurate Season 14 (Patch 14.8+) timers for **Voidgrubs** (6:00 spawn, wave-2 respawn rules, 13:45 despawn for Herald at 14:00) and **Elder Dragon** (conditioned on Dragon Soul).
- **Riot Developer Policy compliance**: Uses only public endpoints exposed by Riot's local HTTP API; no fog-of-war data is revealed and champion positions on the minimap are role-based reference markers.

#### Electron Transparent In-Game HUD Overlay
- **100% click-through & borderless**: Uses `setIgnoreMouseEvents(true, { forward: true })` so gameplay mouse input is never intercepted.
- **Drag-and-drop calibration (`F8`)**: Alerts default to 8% from the top edge; press **`F8`** to reposition by mouse or arrow keys (persisted locally), **`F9`** to trigger a test alert, or **`Ctrl + Shift + O`** to hide/show the overlay.
- **Windows System Tray & SSE bridge**: Lives in the Windows tray, automatically opens the dashboard, and receives real-time events via `/api/alerts/stream` with live connection status in the dashboard toolbar.
- **Windows NSIS Installer**: Build `dist-overlay/RiftVision-Overlay-Setup-1.3.0.exe` via `npm run overlay:build` and download directly from the web app via `/api/download/overlay`. *(Unsigned open-source executables may trigger a Windows SmartScreen prompt — choose "More info" → "Run anyway".)*

#### Post-Game Recap & Persistent Match History
- Triggered automatically on `GameEnd` or manually, remaining visible even after the League client closes.
- Persists up to 50 completed matches in `server/data/match-history.json` (with `localStorage` fallback), accessible from the **History** modal for one-click reopening.
- Displays Victory/Defeat banner, duration, KDA & Kill Participation (`% KP`), CS/min, vision score, final 6+1 Data Dragon build, team objective & gold comparison, timestamped key events, and one-click clipboard summary export.

---

<a id="game-encyclopedias-and-data-sources"></a>
### 📚 Game Encyclopedias & Data Sources

| Game | Catalogs & Features | Data Sources & Caching |
| :--- | :--- | :--- |
| **League of Legends** | Champions, Summoner's Rift items, runes by path, patch notes archive (`/api/ddragon/*`) | Official Riot **Data Dragon** (`fr_FR`, 1 h version cache / 24 h data cache) & Riot patch notes archive |
| **Teamfight Tactics** | Units (with abilities), traits, named items, current set detection, patch notes (`/api/ddragon/tft/*`, `/api/tft/*`) | Riot **Data Dragon** + **CommunityDragon** (24 h cache) & official TFT patch notes |
| **Valorant** | Playable agents & abilities, weapons & stats, maps & callouts, patch notes (`/api/valorant/*`) | **Valorant-API** (community API, 1 h cache) & official Riot Valorant patch notes |
| **World of Warcraft Retail** | EU Retail classes, specializations, playable races & factions, official patch/hotfix notes (`/api/wow/*`) | Official **Blizzard Battle.net Game Data API** (OAuth client credentials via `NUXT_BLIZZARD_*`, 1 h cache) |
| **Heroes of the Storm** | Heroes (abilities & talents), battlegrounds & objectives, Blizzard news/patch feed | Versioned French snapshot from **HeroesToolChest** (`heroes-data2` + `heroes-images`), updatable via `scripts/import-hots-data.py`, plus official Blizzard feed |

Unified search covers LoL, TFT, Valorant, and WoW Retail (up to 8 results per category) directly from the portal home and encyclopedia pages. See [docs/etude-statistiques-lol.md](docs/etude-statistiques-lol.md) for the feasibility study on LoL build and win-rate statistics.

---

<a id="daily-data-scan-and-sentinel"></a>
### 🔍 Daily Data Scan & Sentinel Supervision

RiftVision monitors external game sources daily for patch updates or upstream drift:

- **Four normalized statuses**: `OK` (unchanged), `UPDATED` (new patch/content detected), `DEGRADED` (partial failure preserving last good snapshot), and `ERROR` (total failure).
- **Zero false positives**: Deterministic SHA-256 hashing over normalized, sorted canonical views.
- **Native Sentinel contract**: Writes `/srv/apps/riftvision/sentinel/cron-status.json` for VPS cron observability.
- **Dual triggers**: Standalone CLI (`npm run scan:data`, `npm run scan:data:sentinel`) and protected Nitro API (`POST /api/admin/scan` using `NUXT_SCAN_SECRET`).

See [docs/daily-data-scan.md](docs/daily-data-scan.md) for architecture and cron setup details.

---

<a id="planned-features"></a>
## 🚀 Planned Features

- [x] **v0–v1.3**: Nuxt 4 multi-game portal, Riot Live Client Data API companion, 2D minimap, Flash Alerts & audio, Electron transparent HUD overlay + NSIS installer, post-game recap & match history
- [x] **Encyclopedias & Monitoring**: LoL, TFT, Valorant, WoW Retail, and HotS encyclopedias, unified search, Daily Data Scan with Sentinel integration, `@nlabrazi/nuxt-layer` (Umami + `/api/health`), and GHCR Docker publishing
- [ ] **Remote live sessions on VPS**: Local Windows companion relaying authenticated live data over HTTPS to isolated VPS player sessions via temporary pairing codes
- [ ] **Tactical Copilot (v1.5)**: Power-spike detection, predictive objective respawn countdowns (60 s / 30 s), real-time gold delta chart, and JSON match session recorder/replayer
- [ ] **Additional games & stats**: Counter-Strike 2 catalog, TFT match recaps, WoW 3v3 arena study, and validated LoL build/matchup statistics

---

<a id="built-with"></a>
### 🏗️ Built With

* [![Nuxt][Nuxt.js]][Nuxt-url]
* [![Vue.js][Vue.js]][Vue-url]
* [![TypeScript][TypeScript.io]][TypeScript-url]
* [![Nuxt UI][NuxtUI.io]][NuxtUI-url]
* [![Tailwind CSS][TailwindCSS.io]][TailwindCSS-url]
* [![Electron][Electron.io]][Electron-url]
* [![Vitest][Vitest.io]][Vitest-url]
* [![Playwright][Playwright.io]][Playwright-url]
* [![Biome][Biome.io]][Biome-url]
* [![Docker][Docker.io]][Docker-url]

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- GETTING STARTED -->
<a id="getting-started"></a>
# ✅ Getting Started

<a id="prerequisites"></a>
### 📋 Prerequisites

- **Node.js 24+** (or Node.js 22.12+ LTS; Dockerfile uses `node:24-bookworm-slim`) and **npm**
- **League of Legends** running on the same machine for Live mode (or use the built-in 16:45 Simulation mode)
- Optional: **Docker Engine** (with `networkingMode=mirrored` in WSL2 `.wslconfig` to reach `https://127.0.0.1:2999`)

<a id="installation"></a>
### 💻 Installation

```bash
# Clone the repository
git clone https://github.com/nlabrazi/riftvision.git
cd riftvision

# Install dependencies
npm ci
```

<a id="configuration"></a>
### 🧩 Configuration

Copy `.env.example` to `.env` and configure the optional integrations:

```bash
cp .env.example .env
```

| Variable | Description |
| :--- | :--- |
| `LIVE_CLIENT_BASE_URL` | Riot Live Client Data API base URL (default `https://127.0.0.1:2999`) |
| `NUXT_BLIZZARD_CLIENT_ID` / `NUXT_BLIZZARD_CLIENT_SECRET` | Battle.net OAuth credentials for World of Warcraft Retail API data (server-only) |
| `NUXT_SCAN_SECRET` / `NUXT_ADMIN_SECRET` | Shared secrets protecting `/api/admin/scan` and administrative endpoints |

Health status is exposed at `GET /api/health` via `@nlabrazi/nuxt-layer`.

<a id="usage"></a>
### ▶️ Usage

```bash
# Start the Nuxt 4 development server (http://localhost:3000)
npm run dev

# Build and preview for production
npm run build
npm run preview

# Launch the Electron transparent in-game HUD overlay (requires Nuxt server on :3000)
# On Windows, you can also run scripts/start-overlay.bat or scripts/start-overlay.ps1
npm run overlay

# Build the Windows NSIS overlay installer in dist-overlay/
npm run overlay:build

# Run the Daily Data Scan (console report or Sentinel cron-status.json update)
npm run scan:data
npm run scan:data:sentinel

# Refresh local HotS catalog snapshot from a HeroesToolChest heroes-data-no-maps.zip release
python3 scripts/import-hots-data.py path/to/heroes-data-no-maps.zip
```

<a id="docker-and-vps-deployment"></a>
### 🐳 Docker & VPS Deployment

```bash
# Development uses host networking to reach the Windows LoL Live API via WSL2 mirrored mode.
# Build with GitHub Packages credentials from ~/.npmrc.
# To use a different npmrc, export NPMRC_FILE with its absolute path.
docker compose up --build -d

# After a lockfile change, refresh the existing node_modules volume.
docker compose stop app
docker compose run --rm --no-deps -v "${NPMRC_FILE:-$HOME/.npmrc}:/root/.npmrc:ro" app npm ci
docker compose up --build -d app
```

- The `Dockerfile` `prod` target builds the Nuxt SSR server and bundles `scripts/daily-scan.ts`, `server/`, and `shared/` so scheduled scans can execute inside the production container without host `npm ci`.
- **Live mode note**: `LIVE_CLIENT_BASE_URL` is queried server-side by Nitro; deploying on a remote VPS supports the multi-game portal, encyclopedias, and LoL Demo mode today, while multi-player remote live relay is planned on the roadmap.

<a id="tests"></a>
### 🧪 Tests

```bash
# Biome lint & format check and Nuxt TypeScript typecheck
npm run check
npm run typecheck

# Unit tests & coverage (Vitest — 80% line coverage threshold)
npm test
npm run test:coverage

# End-to-end tests (Playwright)
npm run test:e2e
```

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- CONTRIBUTING -->
<a id="contributing"></a>
# 🙌 Contributing

Contributions are welcome! Whether it is fixing a bug, adding encyclopedia data support, improving tests, or refining documentation, every contribution helps.

To contribute:
1. 🍴 Fork the repository
2. 🔧 Create a feature branch (`git checkout -b feat/my-feature`)
3. 💬 Commit your changes (`git commit -m "feat: add my feature"`)
4. 🚀 Push your branch (`git push origin feat/my-feature`)
5. 📨 Open a Pull Request

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- LICENSE -->
<a id="license"></a>
### 📄 License

Original source code in this repository is distributed under the **MIT License**. See [LICENSE](LICENSE) for full details.

#### Third-Party Assets & Trademarks

The MIT License applies **only to RiftVision's original source code**. All game artwork, splash screens, icons, videos, audio clips, fonts, game data, and trademarks — including **League of Legends**, **Teamfight Tactics**, **Valorant**, **World of Warcraft**, **Heroes of the Storm**, and **Counter-Strike 2** — remain the intellectual property of their respective owners (**Riot Games, Inc.**, **Blizzard Entertainment, Inc.**, and **Valve Corporation**), as well as community datasets such as **CommunityDragon**, **Valorant-API**, and **HeroesToolChest**. See [public/assets/images/SOURCES.md](public/assets/images/SOURCES.md) for visual asset provenance and redistribution notes.

> *RiftVision isn't endorsed by Riot Games and doesn't reflect the views or opinions of Riot Games or anyone officially involved in producing or managing Riot Games properties. Riot Games, and all associated properties are trademarks or registered trademarks of Riot Games, Inc. RiftVision is similarly not affiliated with or endorsed by Blizzard Entertainment or Valve Corporation.*

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- CONTACT -->
<a id="contact"></a>
### 📬 Contact

- 💼 [LinkedIn][linkedin-url]
- 🌐 [Portfolio](https://www.nabster.dev/)

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- MARKDOWN LINKS & IMAGES -->
[contributors-shield]: https://img.shields.io/github/contributors/nlabrazi/riftvision.svg?style=for-the-badge
[contributors-url]: https://github.com/nlabrazi/riftvision/graphs/contributors
[forks-shield]: https://img.shields.io/github/forks/nlabrazi/riftvision.svg?style=for-the-badge
[forks-url]: https://github.com/nlabrazi/riftvision/network/members
[stars-shield]: https://img.shields.io/github/stars/nlabrazi/riftvision.svg?style=for-the-badge
[stars-url]: https://github.com/nlabrazi/riftvision/stargazers
[issues-shield]: https://img.shields.io/github/issues/nlabrazi/riftvision.svg?style=for-the-badge
[issues-url]: https://github.com/nlabrazi/riftvision/issues
[license-shield]: https://img.shields.io/badge/license-MIT-green?style=for-the-badge
[license-url]: LICENSE
[linkedin-shield]: https://img.shields.io/badge/-LinkedIn-black.svg?style=for-the-badge&logo=linkedin&colorB=555
[linkedin-url]: https://www.linkedin.com/in/nabil-labrazi/
[Nuxt.js]: https://img.shields.io/badge/Nuxt_4-00DC82?style=for-the-badge&logo=nuxtdotjs&logoColor=white
[Nuxt-url]: https://nuxt.com/
[Vue.js]: https://img.shields.io/badge/Vue_3-4FC08D?style=for-the-badge&logo=vuedotjs&logoColor=white
[Vue-url]: https://vuejs.org/
[TypeScript.io]: https://img.shields.io/badge/TypeScript-3178C6?style=for-the-badge&logo=typescript&logoColor=white
[TypeScript-url]: https://www.typescriptlang.org/
[NuxtUI.io]: https://img.shields.io/badge/Nuxt_UI_v4-00DC82?style=for-the-badge&logo=nuxtdotjs&logoColor=white
[NuxtUI-url]: https://ui.nuxt.com/
[TailwindCSS.io]: https://img.shields.io/badge/Tailwind_CSS-06B6D4?style=for-the-badge&logo=tailwindcss&logoColor=white
[TailwindCSS-url]: https://tailwindcss.com/
[Electron.io]: https://img.shields.io/badge/Electron-47848F?style=for-the-badge&logo=electron&logoColor=white
[Electron-url]: https://www.electronjs.org/
[Vitest.io]: https://img.shields.io/badge/Vitest-6E9F18?style=for-the-badge&logo=vitest&logoColor=white
[Vitest-url]: https://vitest.dev/
[Playwright.io]: https://img.shields.io/badge/Playwright-2EAD33?style=for-the-badge&logo=playwright&logoColor=white
[Playwright-url]: https://playwright.dev/
[Biome.io]: https://img.shields.io/badge/Biome-60A5FA?style=for-the-badge&logo=biome&logoColor=white
[Biome-url]: https://biomejs.dev/
[Docker.io]: https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white
[Docker-url]: https://www.docker.com/
