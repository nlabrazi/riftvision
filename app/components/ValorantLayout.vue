<template>
  <div class="val-shell">
    <a class="skip-link" href="#val-content">Aller au contenu</a>
    <header class="val-header">
      <NuxtLink to="/" class="val-brand">Rift<span class="rv-brand-accent">Vision</span></NuxtLink>
      <nav aria-label="Navigation Valorant" class="val-nav"><NuxtLink to="/">Tous les jeux</NuxtLink><NuxtLink to="/valorant/agents">Agents Valorant</NuxtLink><NuxtLink to="/valorant/weapons">Armes Valorant</NuxtLink><NuxtLink to="/valorant/maps">Cartes Valorant</NuxtLink><NuxtLink to="/valorant/patch-notes">Notes de patch</NuxtLink></nav>
      <EncyclopediaSearch />
    </header>
    <main id="val-content" class="val-main"><slot /></main>
    <AppFooter />
  </div>
</template>

<style>
.val-shell { display: flex; flex-direction: column; min-height: 100vh; }
.val-header { display: flex; align-items: center; flex-wrap: wrap; gap: 16px 36px; min-height: 76px; padding: 14px 32px; background: rgba(5, 11, 25, 0.94); border-bottom: 1px solid var(--rv-border); }
.val-brand { color: #f5f8ff; font: 700 23px 'Rajdhani', 'Segoe UI', sans-serif; letter-spacing: .02em; text-decoration: none; }
.val-nav { display: flex; flex-wrap: wrap; gap: 12px 24px; }
.val-nav a { color: #bfd0e8; font: 600 15px 'Rajdhani', sans-serif; text-decoration: none; }
.val-nav a:hover, .val-nav a.router-link-exact-active { color: #ff8b91; }
.val-main { flex: 1; width: 100%; max-width: 1440px; margin: 0 auto; padding: 34px 32px 70px; }
.val-back { color: #f2a0a4; font: 600 14px 'Rajdhani', sans-serif; text-decoration: none; }
.val-back:hover { text-decoration: underline; }
.val-kicker { color: #fa8c94; font: 700 11px 'Rajdhani', sans-serif; letter-spacing: .16em; text-transform: uppercase; }
.val-notice { margin-top: 24px; padding: 24px; border: 1px solid var(--rv-border); border-radius: 8px; background: #0a152b; color: #c4d3e8; }
.val-notice p { margin: 0 0 14px; line-height: 1.5; }
@media (max-width: 600px) { .val-header { padding: 14px 18px; } .val-main { padding: 26px 18px 50px; } }
</style>
