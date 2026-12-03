<template>
  <div class="tft-shell">
    <a class="skip-link" href="#tft-content">Aller au contenu</a>
    <header class="tft-header">
      <NuxtLink to="/" class="tft-brand">Rift<span class="rv-brand-accent">Vision</span></NuxtLink>
      <nav aria-label="Navigation Teamfight Tactics" class="tft-nav">
        <NuxtLink to="/">Tous les jeux</NuxtLink>
        <NuxtLink to="/tft/units">Unités</NuxtLink>
        <NuxtLink to="/tft/traits">Traits</NuxtLink>
        <NuxtLink to="/tft/items">Objets</NuxtLink>
        <NuxtLink to="/tft/patch-notes">Notes de patch</NuxtLink>
      </nav>
      <EncyclopediaSearch />
    </header>
    <main id="tft-content" class="tft-main"><slot /></main>
    <AppFooter />
  </div>
</template>

<style>
.tft-shell { display: flex; flex-direction: column; min-height: 100vh; }
.tft-header { display: flex; align-items: center; flex-wrap: wrap; gap: 16px 36px; min-height: 76px; padding: 14px 32px; background: rgba(5, 11, 25, 0.94); border-bottom: 1px solid var(--rv-border); }
.tft-brand { color: #f5f8ff; font: 700 23px 'Rajdhani', 'Segoe UI', sans-serif; letter-spacing: .02em; text-decoration: none; }
.tft-nav { display: flex; flex-wrap: wrap; gap: 12px 24px; }
.tft-nav a { color: #bfd0e8; font: 600 15px 'Rajdhani', sans-serif; text-decoration: none; }
.tft-nav a:hover, .tft-nav a.router-link-exact-active { color: #d8b4fe; }
.tft-main { flex: 1; width: 100%; max-width: 1440px; margin: 0 auto; padding: 34px 32px 70px; }
.tft-back { color: #d8b4fe; font: 600 14px 'Rajdhani', sans-serif; text-decoration: none; }
.tft-back:hover { text-decoration: underline; }
.tft-kicker { color: #c084fc; font: 700 11px 'Rajdhani', sans-serif; letter-spacing: .16em; text-transform: uppercase; }
.tft-notice { margin-top: 24px; padding: 24px; border: 1px solid var(--rv-border); border-radius: 8px; background: #0a152b; color: #c4d3e8; }
.tft-notice p { margin: 0 0 14px; line-height: 1.5; }
.tft-current-badge { align-self: start; padding: 3px 6px; border: 1px solid #ba91e266; border-radius: 3px; background: #76539a33; color: #e3caff; font: 700 11px 'Rajdhani', sans-serif; }
@media (max-width: 600px) { .tft-header { padding: 14px 18px; } .tft-main { padding: 26px 18px 50px; } .tft-nav { gap: 8px 16px; } }
</style>
