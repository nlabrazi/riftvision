<script setup lang="ts">
defineProps<{
  game: 'league' | 'tft' | 'valorant' | 'wow' | 'hots'
  eyebrow: string
  title: string
  description: string
  badge?: string
}>()
</script>

<template>
  <header class="catalog-banner" :class="`catalog-banner--${game}`">
    <div class="catalog-banner__content">
      <p class="catalog-banner__eyebrow">{{ eyebrow }}</p>
      <h1>{{ title }}<span>.</span></h1>
      <p class="catalog-banner__description">{{ description }}</p>
    </div>
    <span v-if="badge" class="catalog-banner__badge">{{ badge }}</span>
    <slot />
  </header>
</template>

<style scoped>
.catalog-banner { --banner-accent: #55d3ff; display: flex; align-items: end; justify-content: space-between; flex-wrap: wrap; gap: 20px; min-height: 170px; margin: 30px 0 24px; padding: 32px; overflow: hidden; border: 1px solid var(--banner-border); border-radius: 10px; background: var(--banner-overlay), var(--banner-image) var(--banner-position, center) / cover; }
.catalog-banner--league { --banner-accent: #55d3ff; --banner-border: rgba(85, 211, 255, 0.36); --banner-overlay: linear-gradient(90deg, rgba(5, 12, 29, 0.97), rgba(10, 20, 46, 0.88) 42%, rgba(20, 16, 54, 0.45)); --banner-image: url('/assets/images/league-ahri-splash.jpg'); --banner-position: center 25%; }
.catalog-banner--tft { --banner-accent: #d1b1ff; --banner-border: rgba(192, 132, 252, 0.38); --banner-overlay: linear-gradient(90deg, rgba(12, 12, 34, 0.96), rgba(18, 16, 44, 0.88) 42%, rgba(22, 18, 48, 0.45)); --banner-image: url('/assets/images/game-tft-banner.webp'); --banner-position: center 12%; }
.catalog-banner--valorant { --banner-accent: #fa8c94; --banner-border: rgba(251, 113, 133, 0.38); --banner-overlay: linear-gradient(90deg, rgba(10, 14, 28, 0.97), rgba(16, 18, 36, 0.88) 42%, rgba(21, 22, 42, 0.45)); --banner-image: url('/assets/images/game-valorant.webp'); --banner-position: center 10%; }
.catalog-banner--wow { --banner-accent: #e5b85c; --banner-border: rgba(229, 184, 92, 0.38); --banner-overlay: linear-gradient(90deg, rgba(10, 16, 32, 0.96), rgba(12, 18, 36, 0.88) 42%, rgba(18, 20, 38, 0.45)); --banner-image: url('/assets/images/game-wow.webp'); --banner-position: center 10%; }
.catalog-banner--hots { --banner-accent: #b6a0ff; --banner-border: rgba(129, 140, 248, 0.38); --banner-overlay: linear-gradient(90deg, rgba(10, 16, 38, 0.95), rgba(14, 20, 44, 0.72)); --banner-image: url('/assets/images/game-hots.webp'); --banner-position: center 43%; }
.catalog-banner__content { min-width: 0; max-width: 720px; }
.catalog-banner__eyebrow { margin: 0; color: var(--banner-accent); font: 700 11px 'Rajdhani', sans-serif; letter-spacing: .16em; text-transform: uppercase; }
.catalog-banner h1 { margin: 9px 0; color: #f5f8ff; font: 700 clamp(38px, 4vw, 58px)/1.05 'Rajdhani', sans-serif; }
.catalog-banner h1 span { color: var(--banner-accent); }
.catalog-banner__description { margin: 0; color: #cbd7eb; line-height: 1.5; }
.catalog-banner__badge { padding: 7px 10px; border: 1px solid var(--banner-border); border-radius: 6px; background: rgba(6, 14, 32, 0.86); color: #e2ecfb; font: 600 13px 'Rajdhani', sans-serif; }
@media (max-width: 600px) { .catalog-banner { min-height: 0; padding: 22px; } }
</style>
