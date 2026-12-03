<template>
  <div class="encyclopedia-shell">
    <a class="skip-link" href="#encyclopedia-content">Aller au contenu</a>
    <header class="encyclopedia-header">
      <NuxtLink to="/" class="encyclopedia-brand">Rift<span class="rv-brand-accent">Vision</span></NuxtLink>
      <nav aria-label="Navigation League of Legends" class="encyclopedia-nav">
        <NuxtLink to="/">Tous les jeux</NuxtLink>
        <NuxtLink to="/league/champions">Champions</NuxtLink>
        <NuxtLink to="/league/items">Objets</NuxtLink>
        <NuxtLink to="/league/runes">Runes</NuxtLink>
        <NuxtLink to="/league/patch-notes">Notes de patch</NuxtLink>
        <NuxtLink to="/league/compagnon">Suivre ma partie</NuxtLink>
      </nav>
      <EncyclopediaSearch />
    </header>
    <main id="encyclopedia-content" class="encyclopedia-main">
      <slot />
    </main>
    <AppFooter />
  </div>
</template>

<style>
.encyclopedia-shell { min-height: 100vh; display: flex; flex-direction: column; }
.encyclopedia-header { display: flex; align-items: center; flex-wrap: wrap; gap: 16px 36px; min-height: 76px; padding: 14px 32px; background: rgba(5, 11, 25, 0.94); border-bottom: 1px solid var(--rv-border); }
.encyclopedia-brand { color: #f5f8ff; font: 700 23px 'Rajdhani', 'Segoe UI', sans-serif; letter-spacing: .02em; text-decoration: none; }
.encyclopedia-nav { display: flex; flex-wrap: wrap; align-items: center; gap: 12px 24px; }
.encyclopedia-nav a { color: #bfd0e8; font: 600 15px 'Rajdhani', sans-serif; text-decoration: none; }
.encyclopedia-nav a:hover, .encyclopedia-nav a.router-link-exact-active { color: #55d3ff; }
.encyclopedia-main { flex: 1; width: 100%; max-width: 1440px; margin: 0 auto; padding: 34px 32px 70px; }
.encyclopedia-back { color: #7dd3fc; font: 600 14px 'Rajdhani', sans-serif; text-decoration: none; }
.encyclopedia-back:hover { text-decoration: underline; }
.encyclopedia-kicker { color: #55d3ff; font: 700 11px 'Rajdhani', sans-serif; letter-spacing: .16em; text-transform: uppercase; }
.encyclopedia-notice { margin-top: 24px; padding: 24px; border: 1px solid var(--rv-border); border-radius: 8px; background: #0a152b; color: #c4d3e8; }
.encyclopedia-notice p { margin: 0 0 14px; line-height: 1.5; }
@media (max-width: 600px) {
  .encyclopedia-header { padding: 14px 18px; }
  .encyclopedia-main { padding: 26px 18px 50px; }
  .encyclopedia-nav { gap: 8px 16px; }
}
</style>
