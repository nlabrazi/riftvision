<script setup lang="ts">
import { icons } from '../utils/icons'
</script>

<template>
  <footer class="app-footer" role="contentinfo">
    <div class="footer-container">
      <div class="footer-row">
        <!-- Brand & Creator -->
        <div class="footer-identity">
          <div class="footer-brand">
            <span class="brand-title">RIFTVISION</span>
            <span class="brand-sub">VOS JEUX · VOS PARTIES</span>
          </div>
          <span class="footer-dot" aria-hidden="true">·</span>
          <div class="footer-creator">
            <span>Créé par</span>
            <a href="https://nabster.dev" target="_blank" rel="noopener noreferrer" class="creator-link"
              title="Portfolio : nabster.dev">
              Nabster
            </a>
          </div>
          <span class="footer-dot" aria-hidden="true">·</span>
          <a href="https://github.com/nlabrazi/riftvision/blob/master/CHANGELOG.md" target="_blank" rel="noopener noreferrer" class="creator-link"
            title="Consulter les notes de version et nouveautés">
            Changelog v1.3.0
          </a>
        </div>

        <!-- Social Icons (Font Awesome) -->
        <div class="social-links" role="navigation" aria-label="Liens et contact">
          <!-- Portfolio -->
          <a href="https://nabster.dev" target="_blank" rel="noopener noreferrer" class="social-link"
            title="Portfolio : nabster.dev" aria-label="Portfolio nabster.dev">
            <FontAwesomeIcon :icon="icons.globe" class="fa-icon" aria-hidden="true" />
          </a>

          <!-- GitHub Repo -->
          <a href="https://github.com/nlabrazi/riftvision" target="_blank" rel="noopener noreferrer" class="social-link"
            title="Dépôt GitHub (riftvision)" aria-label="Dépôt GitHub">
            <FontAwesomeIcon :icon="icons.github" class="fa-icon" aria-hidden="true" />
          </a>

          <!-- Twitter / X -->
          <a href="https://x.com/Nabil71405502" target="_blank" rel="noopener noreferrer" class="social-link"
            title="X (Twitter) : @Nabil71405502" aria-label="X @Nabil71405502">
            <FontAwesomeIcon :icon="icons['x-twitter']" class="fa-icon" aria-hidden="true" />
          </a>

          <!-- Email / Contact -->
          <a href="mailto:na.labrazi@gmail.com" class="social-link" title="Contact : na.labrazi@gmail.com"
            aria-label="Contact Email">
            <FontAwesomeIcon :icon="icons.mail" class="fa-icon" aria-hidden="true" />
          </a>
        </div>
      </div>

      <div class="footer-legal">
        <p class="disclaimer-text">RiftVision est un projet communautaire indépendant, non affilié aux éditeurs des jeux présentés. Les noms et visuels appartiennent à leurs propriétaires respectifs, notamment Riot Games, Blizzard Entertainment et Valve.</p>
        <p class="disclaimer-text">
          RiftVision isn't endorsed by Riot Games and doesn't reflect the views or opinions of Riot Games or anyone
          officially involved in producing or managing Riot Games properties. Riot Games, and all associated properties
          are trademarks or registered trademarks of Riot Games, Inc.
        </p>
      </div>
    </div>
  </footer>
</template>

<style scoped>
.app-footer {
  width: 100%;
  background: #030712;
  border-top: 1px solid rgba(112, 134, 248, 0.16);
  padding: 14px 28px 16px;
  color: #7c90b0;
}

.footer-container {
  max-width: 1536px;
  margin: 0 auto;
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.footer-row {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 20px;
  flex-wrap: wrap;
}

/* Identity / Brand */
.footer-identity {
  display: flex;
  align-items: center;
  gap: 12px;
  flex-wrap: wrap;
}

.footer-brand {
  display: flex;
  align-items: baseline;
  gap: 6px;
}

.brand-title {
  font-family: 'Rajdhani', sans-serif;
  font-weight: 700;
  font-size: 13px;
  letter-spacing: 0.14em;
  color: #7dd3fc;
  background: linear-gradient(100deg, #55d3ff 0%, #818cf8 55%, #c084fc 100%);
  background-clip: text;
  -webkit-text-fill-color: transparent;
}

.brand-sub {
  font-family: 'Rajdhani', sans-serif;
  font-size: 9px;
  font-weight: 600;
  letter-spacing: 0.08em;
  color: #667b9c;
}

.footer-dot {
  color: #2c3b59;
  font-size: 13px;
}

.footer-creator {
  display: flex;
  align-items: center;
  gap: 5px;
  font-size: 11px;
  color: #6c80a1;
}

.creator-link {
  color: #7dd3fc;
  text-decoration: none;
  font-weight: 600;
  transition: color 0.15s ease;
}

.creator-link:hover {
  color: #c084fc;
  text-decoration: underline;
}

.creator-domain {
  color: #7e93b3;
  font-weight: 400;
}

/* Social links (discreet icon-only buttons matching portfolio style) */
.social-links {
  display: flex;
  align-items: center;
  gap: 8px;
}

.social-link {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  width: 32px;
  height: 32px;
  border-radius: 999px;
  background: rgba(112, 134, 248, 0.08);
  border: 1px solid rgba(112, 134, 248, 0.22);
  color: #93a7c8;
  text-decoration: none;
  transition: all 0.2s cubic-bezier(0.16, 1, 0.3, 1);
}

.social-link:hover {
  background: rgba(85, 211, 255, 0.14);
  border-color: rgba(85, 211, 255, 0.52);
  color: #f0f9ff;
  transform: translateY(-1px);
  box-shadow: 0 0 14px rgba(112, 101, 247, 0.28);
}

.fa-icon {
  width: 14px;
  height: 14px;
}

/* Legal Disclaimer */
.footer-legal {
  border-top: 1px solid rgba(112, 134, 248, 0.1);
  padding-top: 8px;
}

.disclaimer-text {
  font: 10px/1.5 'Segoe UI', sans-serif;
  color: #5a6e8d;
  margin: 0;
  max-width: 960px;
}

@media (max-width: 700px) {
  .app-footer {
    padding: 14px 18px 16px;
  }

  .footer-row {
    flex-direction: column;
    align-items: flex-start;
    gap: 12px;
  }
}
</style>
