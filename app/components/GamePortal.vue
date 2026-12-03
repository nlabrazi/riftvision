<script setup lang="ts">
import { nextTick, onBeforeUnmount, onMounted, ref } from 'vue'

const genres = ['Tous', 'MOBA', 'Stratégie', 'FPS', 'MMO'] as const
type Genre = (typeof genres)[number]
const selectedGenre = ref<Genre>('Tous')
const { data: installer } = await useFetch<{ available: boolean }>('/api/download/availability')
const heroVideo = ref<HTMLVideoElement | null>(null)
const videoEnabled = ref(false)
const videoFailed = ref(false)
const videoPlaying = ref(false)
let motionPreference: MediaQueryList | undefined

function syncMotionPreference() {
  videoEnabled.value = !motionPreference?.matches
  if (!videoEnabled.value) videoPlaying.value = false
}

onMounted(() => {
  motionPreference = window.matchMedia('(prefers-reduced-motion: reduce)')
  syncMotionPreference()
  motionPreference.addEventListener('change', syncMotionPreference)
})

onBeforeUnmount(() => motionPreference?.removeEventListener('change', syncMotionPreference))

async function toggleHeroVideo() {
  const wasEnabled = videoEnabled.value
  if (!videoEnabled.value) {
    videoEnabled.value = true
    await nextTick()
  }
  const video = heroVideo.value
  if (!video) return
  if (wasEnabled && !video.paused) {
    video.pause()
    return
  }
  try {
    await video.play()
  } catch {
    videoPlaying.value = false
  }
}

function showGenre(genre: Genre) {
  return selectedGenre.value === 'Tous' || selectedGenre.value === genre
}
</script>

<template>
  <div class="game-portal">
    <section class="portal-hero" aria-labelledby="portal-title">
      <div class="portal-hero__content">
        <p class="portal-eyebrow">RIFTVISION · VOTRE COMPAGNON DE JEU</p>
        <h2 id="portal-title">Chaque partie<br /><span>mérite un autre regard.</span></h2>
        <p class="portal-hero__description">Explorez vos jeux, retrouvez leurs encyclopédies et découvrez les dernières mises à jour.</p>
        <div class="portal-hero__actions">
          <a class="portal-primary" href="#jeux">Découvrir les jeux <span aria-hidden="true">↘</span></a>
          <a v-if="installer?.available" class="portal-secondary" href="/api/download/overlay" download>Télécharger le compagnon <span aria-hidden="true">↓</span></a>
          <a v-else class="portal-secondary" href="#compagnon">Découvrir le compagnon <span aria-hidden="true">↘</span></a>
        </div>
        <p class="portal-hero__note"><span aria-hidden="true" :class="{ 'portal-hero__dot--unavailable': !installer?.available }"></span><span>Overlay Windows · actuellement pour League of Legends · nécessite RiftVision en local<template v-if="!installer?.available"> · téléchargement indisponible</template></span></p>
      </div>
      <div class="portal-hero__art" aria-hidden="true"><video v-if="videoEnabled && !videoFailed" ref="heroVideo" autoplay muted loop playsinline preload="metadata" @play="videoPlaying = true" @pause="videoPlaying = false" @error="videoFailed = true"><source src="/assets/videos/portal-hero.webm" type="video/webm; codecs=vp9" /><source src="/assets/videos/portal-hero.mp4" type="video/mp4" @error="videoFailed = true" /></video></div>
      <button v-if="!videoFailed" type="button" class="portal-hero__video-control" :aria-label="videoPlaying ? 'Mettre la vidéo en pause' : 'Lire la vidéo'" @click="toggleHeroVideo">{{ videoPlaying ? '❚❚' : '▶' }}</button>
      <span v-else class="portal-hero__video-error" role="status">Vidéo indisponible</span>
    </section>

    <section id="jeux" class="portal-section" aria-labelledby="games-title">
      <div class="portal-section__heading">
        <div>
          <p class="portal-eyebrow">EXPLOREZ VOS UNIVERS</p>
          <h2 id="games-title">Tous les jeux<span>.</span></h2>
          <p>Choisissez votre jeu et découvrez les outils qui lui sont dédiés.</p>
        </div>
      </div>

      <div class="game-filters" role="group" aria-label="Filtrer les jeux par genre">
        <button v-for="genre in genres" :key="genre" type="button" class="game-filter"
          :aria-pressed="selectedGenre === genre" @click="selectedGenre = genre">{{ genre }}</button>
      </div>
      <div class="game-grid">
        <NuxtLink v-if="showGenre('MOBA')" class="game-card game-card--league" to="/league">
          <div class="game-card__art" aria-hidden="true"><HoverPreview src="/assets/videos/league.mp4" /></div>
          <div class="game-card__body">
            <div class="game-card__meta"><span>MOBA</span><span class="game-card__status game-card__status--available">Disponible</span></div>
            <h3>League of Legends</h3>
            <p>Explorez les champions, objets et runes de la Faille.</p>
            <span class="game-card__link">Découvrir League of Legends <span aria-hidden="true">↗</span></span>
          </div>
        </NuxtLink>
        <NuxtLink v-if="showGenre('Stratégie')" class="game-card game-card--tft" to="/tft">
          <div class="game-card__art" aria-hidden="true"><HoverPreview src="/assets/videos/tft.mp4" /></div>
          <div class="game-card__body">
            <div class="game-card__meta"><span>STRATÉGIE</span><span class="game-card__status game-card__status--available">Disponible</span></div>
            <h3>Teamfight Tactics</h3>
            <p>Explorez les unités disponibles dans le catalogue TFT.</p>
            <span class="game-card__link">Découvrir Teamfight Tactics <span aria-hidden="true">↗</span></span>
          </div>
        </NuxtLink>
        <NuxtLink v-if="showGenre('FPS')" class="game-card game-card--valorant" to="/valorant">
          <div class="game-card__art" aria-hidden="true"><HoverPreview src="/assets/videos/valorant.mp4" /></div>
          <div class="game-card__body">
            <div class="game-card__meta"><span>FPS TACTIQUE</span><span class="game-card__status game-card__status--available">Disponible</span></div>
            <h3>Valorant</h3>
            <p>Découvrez les agents, leurs rôles et leurs compétences.</p>
            <span class="game-card__link">Découvrir Valorant <span aria-hidden="true">↗</span></span>
          </div>
        </NuxtLink>
        <article v-if="showGenre('FPS')" class="game-card game-card--cs2">
          <div class="game-card__art" aria-hidden="true"><HoverPreview src="/assets/videos/cs2.mp4" /></div>
          <div class="game-card__body">
            <div class="game-card__meta"><span>FPS TACTIQUE</span><span class="game-card__status">À venir</span></div>
            <h3>Counter-Strike 2</h3>
            <p>Un futur espace dédié aux cartes, armes et parties.</p>
            <span class="game-card__link">En préparation</span>
          </div>
        </article>
        <NuxtLink v-if="showGenre('MOBA')" class="game-card game-card--hots" to="/hots">
          <div class="game-card__art" aria-hidden="true"><HoverPreview src="/assets/videos/hots.mp4" /></div>
          <div class="game-card__body">
            <div class="game-card__meta"><span>MOBA</span><span class="game-card__status game-card__status--available">Disponible</span></div>
            <h3>Heroes of the Storm</h3>
            <p>Découvrez les héros, leurs compétences et leurs talents.</p>
            <span class="game-card__link">Découvrir le Nexus <span aria-hidden="true">↗</span></span>
          </div>
        </NuxtLink>
        <NuxtLink v-if="showGenre('MMO')" class="game-card game-card--wow" to="/wow">
          <div class="game-card__art" aria-hidden="true"><HoverPreview src="/assets/videos/wow.mp4" /></div>
          <div class="game-card__body">
            <div class="game-card__meta"><span>MMORPG</span><span class="game-card__status game-card__status--available">Retail</span></div>
            <h3>World of Warcraft</h3>
            <p>Découvrez les classes et spécialisations de World of Warcraft Retail.</p>
            <span class="game-card__link">Découvrir World of Warcraft <span aria-hidden="true">↗</span></span>
          </div>
        </NuxtLink>
        <article v-if="selectedGenre === 'Tous'" class="game-card game-card--future">
          <div class="game-card__art" aria-hidden="true"></div>
          <div class="game-card__body">
            <div class="game-card__meta"><span>À DÉCOUVRIR</span><span class="game-card__status">À venir</span></div>
            <h3>Et la suite ?</h3>
            <p>D’autres jeux pourront rejoindre RiftVision à l’avenir.</p>
            <span class="game-card__link">Prochains univers</span>
          </div>
        </article>
      </div>
    </section>
    <section id="compagnon" class="companion-section" aria-labelledby="companion-title">
      <div class="companion-intro">
        <div><p class="portal-eyebrow">VOTRE COMPAGNON DE PARTIE</p><h2 id="companion-title">Vos parties, <span>au même endroit.</span></h2><p>Suivez vos parties et retrouvez leurs moments clés. Le compagnon commence avec League of Legends et pourra évoluer vers d’autres jeux.</p><NuxtLink to="/league/compagnon" class="portal-primary">Découvrir le suivi LoL <span aria-hidden="true">↗</span></NuxtLink></div>
        <div class="companion-visual" aria-hidden="true"><span>R</span><i></i></div>
      </div>
      <div class="companion-games" aria-label="Jeux et fonctionnalités du compagnon">
        <article class="companion-game companion-game--available"><span class="companion-game__status">Disponible</span><h3>League of Legends</h3><p>Suivi en direct, alertes et bilans de partie.</p></article>
        <article class="companion-game"><span class="companion-game__status">À l’étude</span><h3>Teamfight Tactics</h3><p>Bilans de partie envisagés.</p></article>
        <article class="companion-game"><span class="companion-game__status">À l’étude</span><h3>World of Warcraft</h3><p>Suivi des arènes 3c3 envisagé.</p></article>
      </div>
      <p class="companion-note">Les fonctionnalités à l’étude restent à confirmer selon les données disponibles.</p>
    </section>
  </div>
</template>

<style scoped>
.game-portal { margin-bottom: 24px; }
.portal-hero { position: relative; display: flex; align-items: center; min-height: 450px; overflow: hidden; isolation: isolate; border: 1px solid rgba(112, 134, 248, 0.34); border-radius: 10px; background: radial-gradient(ellipse at 82% 24%, rgba(112, 101, 247, 0.32), transparent 52%), #050c1d; box-shadow: 0 24px 60px rgba(2, 6, 18, 0.55); }
.portal-hero__content { position: relative; z-index: 1; max-width: 690px; padding: clamp(28px, 5vw, 74px); }
.portal-hero__art { position: absolute; inset: 0; overflow: hidden; background: url('/assets/images/league-ahri-splash.jpg') center / cover; }
.portal-hero__art video { width: 100%; height: 100%; object-fit: cover; object-position: center; }
.portal-hero__art::after { content: ''; position: absolute; inset: 0; background: linear-gradient(90deg, rgba(4, 10, 24, 0.97) 0%, rgba(6, 13, 30, 0.86) 34%, rgba(10, 18, 42, 0.42) 68%, rgba(20, 14, 52, 0.36)), linear-gradient(0deg, rgba(4, 10, 24, 0.72), transparent 55%); }
.portal-hero__video-control { position: absolute; z-index: 2; right: 18px; bottom: 18px; display: grid; place-items: center; width: 38px; height: 38px; border: 1px solid rgba(184, 198, 255, 0.52); border-radius: 50%; background: rgba(5, 12, 29, 0.78); color: #f5f8ff; font-size: 12px; cursor: pointer; }
.portal-hero__video-control:hover, .portal-hero__video-control:focus-visible { border-color: #55d3ff; background: #101f40; }
.portal-hero__video-error { position: absolute; z-index: 2; right: 18px; bottom: 18px; padding: 6px 10px; border-radius: 4px; background: rgba(5, 12, 29, 0.82); color: #eaf0fb; font-size: 12px; }
.portal-eyebrow { margin: 0 0 15px; color: #55d3ff; font: 700 11px/1.4 'Rajdhani', sans-serif; letter-spacing: .18em; }
.portal-hero h2, .portal-section h2, .companion-section h2 { margin: 0; color: #f5f8ff; font: 700 clamp(36px, 4vw, 62px)/1.04 'Rajdhani', sans-serif; letter-spacing: -.025em; }
.portal-hero h2 span, .portal-section h2 span, .companion-section h2 span { color: #818cf8; background: linear-gradient(100deg, #55d3ff 0%, #818cf8 54%, #c084fc 100%); background-clip: text; -webkit-text-fill-color: transparent; }
.portal-hero__description { max-width: 430px; margin: 20px 0 26px; color: #bfd0e8; font-size: 15px; line-height: 1.7; }
.portal-hero__actions { display: flex; flex-wrap: wrap; gap: 10px; }
.portal-primary, .portal-secondary { display: inline-flex; align-items: center; justify-content: center; gap: 20px; min-height: 44px; padding: 11px 18px; border: 1px solid rgba(129, 140, 248, 0.56); border-radius: 6px; font-weight: 700; text-decoration: none; transition: background 180ms ease, border-color 180ms ease, box-shadow 180ms ease; }
.portal-primary { background: linear-gradient(135deg, #0284c7 0%, #4f46e5 56%, #7c3aed 100%); color: #ffffff; box-shadow: inset 0 1px 0 rgba(255, 255, 255, 0.24), 0 8px 24px rgba(79, 70, 229, 0.36); }
.portal-secondary { background: rgba(7, 16, 36, 0.86); color: #e2ecfb; border-color: rgba(148, 175, 232, 0.38); }
.portal-primary:hover { background: linear-gradient(135deg, #0ea5e9 0%, #6366f1 56%, #8b5cf6 100%); border-color: rgba(85, 211, 255, 0.72); box-shadow: inset 0 1px 0 rgba(255, 255, 255, 0.28), 0 10px 28px rgba(99, 102, 241, 0.45); }
.portal-secondary:hover { border-color: #55d3ff; background: rgba(16, 31, 64, 0.92); }
.portal-hero__note { display: flex; align-items: center; gap: 8px; margin: 20px 0 0; color: #9eb3d0; font-size: 12px; }
.portal-hero__note > span:first-child { flex: 0 0 6px; width: 6px; height: 6px; background: #34d399; border-radius: 50%; }
.portal-hero__note > .portal-hero__dot--unavailable { background: #818cf8; }
.portal-section { padding-top: 65px; scroll-margin-top: 20px; }
.portal-section__heading { display: flex; justify-content: space-between; align-items: end; gap: 20px; margin-bottom: 24px; }
.portal-section h2, .companion-section h2 { font-size: clamp(28px, 3vw, 38px); }
.portal-section__heading p:not(.portal-eyebrow) { margin: 10px 0 0; color: #a8bbd6; line-height: 1.5; }
.game-filters { display: flex; flex-wrap: wrap; gap: 8px; margin-bottom: 22px; }
.game-filter { padding: 8px 16px; border: 1px solid rgba(148, 175, 232, 0.24); border-radius: 999px; background: rgba(14, 27, 54, 0.65); color: #bfd0e8; font: 700 14px 'Rajdhani', sans-serif; transition: border-color 160ms, background 160ms, color 160ms; }
.game-filter:hover { color: #f5f8ff; border-color: rgba(85, 211, 255, 0.6); }
.game-filter[aria-pressed="true"] { background: linear-gradient(135deg, rgba(56, 189, 248, 0.2), rgba(139, 92, 246, 0.24)); border-color: #55d3ff; color: #f0f9ff; }
.game-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(180px, 250px)); gap: 16px; }
.game-card { --card-accent: #38bdf8; position: relative; display: flex; flex-direction: column; min-width: 0; overflow: hidden; border: 1px solid rgba(112, 134, 248, 0.2); border-radius: 9px; background: #0a152b; color: inherit; text-decoration: none; }
.game-card__art { position: relative; aspect-ratio: 3 / 4; overflow: hidden; isolation: isolate; background: #060e20; }
.game-card__art::before { content: ''; position: absolute; z-index: -2; inset: 0; background: var(--card-image) var(--image-position, center) / cover; }
.game-card__art::after { content: ''; position: absolute; z-index: -1; inset: 0; background: linear-gradient(0deg, rgba(6, 14, 32, 0.9), rgba(6, 14, 32, 0.04) 52%), linear-gradient(120deg, transparent 20%, color-mix(in srgb, var(--card-accent) 22%, transparent) 50%, transparent 80%); opacity: .55; }
.game-card--league { --card-accent: #38bdf8; --card-image: url('/assets/images/league-ahri-splash.jpg'); --image-position: 53% center; }
.game-card--tft { --card-accent: #c084fc; --card-image: url('/assets/images/game-tft.webp'); }
.game-card--valorant { --card-accent: #fb7185; --card-image: url('/assets/images/game-valorant.webp'); }
.game-card--cs2 { --card-accent: #f59e0b; --card-image: url('/assets/images/game-cs2.webp'); }
.game-card--hots { --card-accent: #818cf8; --card-image: url('/assets/images/game-hots.webp'); --image-position: 73% center; }
.game-card--wow { --card-accent: #e5b85c; --card-image: url('/assets/images/game-wow.webp'); --image-position: 66% center; }
.game-card--future { --card-accent: #64748b; --card-image: radial-gradient(ellipse at center, #1b2d52, #0b1630 55%, #060e20); border-style: dashed; }
.game-card--future .game-card__art::after { inset: 22%; border: 1px solid rgba(148, 175, 232, 0.36); transform: rotate(45deg); background: transparent; }
.game-card__body { display: flex; flex: 1; flex-direction: column; padding: 18px 20px 20px; border-top: 2px solid color-mix(in srgb, var(--card-accent) 55%, transparent); }
.game-card__meta { display: flex; align-items: center; justify-content: space-between; gap: 10px; color: #9cb0ce; font: 700 10px 'Rajdhani', sans-serif; letter-spacing: .1em; }
.game-card__status { padding: 4px 8px; border: 1px solid rgba(148, 175, 232, 0.22); border-radius: 4px; color: #b5c6e0; letter-spacing: .03em; }
.game-card__status--available { border-color: rgba(52, 211, 153, 0.4); color: #6ee7b7; }
.game-card h3 { margin: 16px 0 8px; color: #f5f8ff; font: 700 23px/1.15 'Rajdhani', sans-serif; }
.game-card__body p { margin: 0 0 22px; color: #a8bbd6; line-height: 1.55; }
.game-card__link { margin-top: auto; color: #b7c8e0; font: 700 12px 'Rajdhani', sans-serif; }
.game-card--league .game-card__link { display: flex; justify-content: space-between; color: #7dd3fc; }
a.game-card:hover, a.game-card:focus-visible { border-color: var(--card-accent); }
@media (prefers-reduced-motion: no-preference) {
  .game-card, .game-card__art::before, .game-card__art::after, .game-card__body, .game-card__link span { transition: transform 400ms ease, opacity 350ms ease, border-color 250ms ease, box-shadow 350ms ease, background-color 350ms ease; }
  .game-card:hover .game-card__art::before, .game-card:focus-visible .game-card__art::before { transform: scale(1.08); }
  .game-card:hover, .game-card:focus-visible { transform: translateY(-4px); border-color: color-mix(in srgb, var(--card-accent) 75%, transparent); box-shadow: 0 16px 34px rgba(0, 4, 16, 0.65), 0 0 24px color-mix(in srgb, var(--card-accent) 20%, transparent); }
  .game-card:hover .game-card__art::after, .game-card:focus-visible .game-card__art::after { opacity: 1; }
  .game-card:hover .game-card__body, .game-card:focus-visible .game-card__body { border-color: var(--card-accent); background-color: color-mix(in srgb, var(--card-accent) 9%, #0a152b); }
  .game-card--league:hover .game-card__link span, .game-card--league:focus-visible .game-card__link span { transform: translate(3px, -3px); }
}
.companion-section { padding-top: 65px; scroll-margin-top: 20px; }
.companion-intro { display: flex; justify-content: space-between; align-items: center; gap: 30px; overflow: hidden; padding: clamp(24px, 4vw, 42px); border: 1px solid rgba(112, 134, 248, 0.34); border-radius: 10px; background: radial-gradient(ellipse at 84% 40%, rgba(139, 92, 246, 0.28), transparent 48%), radial-gradient(ellipse at 18% 12%, rgba(56, 189, 248, 0.14), transparent 45%), linear-gradient(120deg, #0d1b38, #071024); }
.companion-intro > div:first-child { max-width: 680px; }
.companion-intro p:not(.portal-eyebrow) { margin: 14px 0 22px; color: #bfd0e8; line-height: 1.6; }
.companion-visual { position: relative; display: grid; place-items: center; flex: 0 0 170px; height: 170px; border: 1px solid rgba(85, 211, 255, 0.42); border-radius: 50%; background: radial-gradient(circle, rgba(112, 101, 247, 0.24), transparent 68%); box-shadow: 0 0 48px rgba(112, 101, 247, 0.22); }
.companion-visual::before, .companion-visual i { content: ''; position: absolute; inset: 18px; border: 1px solid rgba(168, 85, 247, 0.46); transform: rotate(45deg); border-radius: 10px; }
.companion-visual i { inset: 28px; border-color: rgba(85, 211, 255, 0.3); transform: rotate(0); border-radius: 50%; }
.companion-visual span { font: 700 62px/1 'Rajdhani', sans-serif; color: #55d3ff; background: linear-gradient(135deg, #55d3ff 0%, #7065f7 52%, #c084fc 100%); background-clip: text; -webkit-text-fill-color: transparent; }
.companion-games { display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); gap: 12px; margin-top: 14px; }
.companion-game { padding: 20px; border: 1px solid rgba(112, 134, 248, 0.2); border-radius: 8px; background: #0a152b; }
.companion-game__status { color: #a5b4fc; font: 700 11px 'Rajdhani', sans-serif; letter-spacing: .08em; text-transform: uppercase; }
.companion-game--available .companion-game__status { color: #6ee7b7; }
.companion-game h3 { margin: 9px 0 6px; color: #f5f8ff; font: 700 22px 'Rajdhani', sans-serif; }
.companion-game p, .companion-note { margin: 0; color: #a8bbd6; line-height: 1.5; }
.companion-note { margin-top: 12px; font-size: 12px; }
@media (max-width: 800px) { .companion-games { grid-template-columns: 1fr; } .companion-visual { flex-basis: 130px; height: 130px; } }
@media (max-width: 600px) {
  .portal-hero { min-height: 490px; }
  .portal-hero__content { padding: 30px 24px 68px; }
  .portal-hero__art::after { background: linear-gradient(90deg, rgba(4, 10, 24, 0.9), rgba(6, 13, 30, 0.65)), linear-gradient(0deg, rgba(4, 10, 24, 0.7), transparent); }
  .portal-section, .companion-section { padding-top: 46px; }
  .companion-visual { display: none; }
  .game-grid { grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 10px; }
  .game-card__body { padding: 14px 12px 16px; }
  .game-card__meta { flex-wrap: wrap; }
  .game-card h3 { font-size: 20px; }
}
</style>
