<script setup lang="ts">
import { computed, ref } from 'vue'
import type { PatchNotesResponse } from '#shared/types/patchNotes'

useHead({ title: 'Notes de patch LoL — RiftVision' })
const sourceUrl = 'https://www.leagueoflegends.com/fr-fr/news/tags/patch-notes/'
const { data, status, error, refresh } = await useFetch<PatchNotesResponse>('/api/patch-notes')
const search = ref('')
const articles = computed(() => {
  const query = search.value.toLocaleLowerCase('fr-FR').trim()
  return (data.value?.articles ?? []).filter((article) =>
    `${article.title} ${article.description ?? ''}`.toLocaleLowerCase('fr-FR').includes(query),
  )
})
const { page, pageCount, start, end } = usePagination(
  computed(() => articles.value.length),
  [search],
  24,
)
</script>

<template>
  <EncyclopediaLayout>
    <NuxtLink to="/league/champions" class="encyclopedia-back">← Retour aux champions</NuxtLink>
    <GameCatalogBanner game="league" eyebrow="League of Legends · Mises à jour" title="Notes de patch" description="Retrouvez les mises à jour publiées par Riot Games et consultez leurs notes complètes.">
      <a class="patch-source" :href="sourceUrl" target="_blank" rel="noopener noreferrer">Archive officielle Riot ↗ <span class="sr-only">(nouvel onglet)</span></a>
    </GameCatalogBanner>
    <div v-if="status === 'pending'" class="encyclopedia-notice" role="status">Chargement des notes de patch…</div>
    <div v-else-if="error || !data" class="encyclopedia-notice" role="alert">
      <p>Les notes de patch sont momentanément indisponibles. Vous pouvez consulter l’archive officielle de Riot.</p>
      <button type="button" class="rv-button" @click="refresh()">Réessayer</button>
      <a class="patch-fallback" :href="sourceUrl" target="_blank" rel="noopener noreferrer">Ouvrir l’archive officielle ↗ <span class="sr-only">(nouvel onglet)</span></a>
    </div>
    <template v-else>
      <div class="patch-toolbar"><label for="patch-search">Rechercher un patch</label><input id="patch-search" v-model="search" type="search" placeholder="Ex. 26.21" /></div>
      <p class="patch-count" role="status">{{ articles.length }} note{{ articles.length > 1 ? 's' : '' }} de patch</p>
      <div v-if="articles.length" id="catalog-results" tabindex="-1" class="patch-list">
        <PatchNoteCard v-for="article in articles.slice(start, end)" :key="article.url" :article="article" variant="league" :featured="article.url === data.articles[0]?.url" />
      </div>
      <div v-else class="encyclopedia-notice"><p>Aucune note ne correspond à votre recherche.</p><button type="button" class="rv-button" @click="search = ''">Effacer la recherche</button></div>
      <ResultsPagination v-model:page="page" :page-count="pageCount" />
    </template>
  </EncyclopediaLayout>
</template>

<style scoped>
.patch-source, .patch-fallback { color: #55d3ff; font: 700 14px 'Rajdhani', sans-serif; text-decoration: none; }
.patch-source:hover, .patch-fallback:hover { text-decoration: underline; }
.patch-fallback { display: inline-block; margin-left: 16px; }
.patch-toolbar { display: flex; flex-direction: column; gap: 8px; padding: 18px; border: 1px solid rgba(112, 134, 248, 0.24); border-radius: 8px; background: #0a152b; }
.patch-toolbar label { color: #c4d3e8; font: 600 13px 'Rajdhani', sans-serif; }
.patch-toolbar input { width: min(100%, 440px); min-height: 42px; padding: 9px 12px; border: 1px solid rgba(112, 134, 248, 0.34); border-radius: 6px; background: #060e20; color: #eaf0fb; font: 14px 'Segoe UI', sans-serif; }
.patch-toolbar input::placeholder { color: #8da2c2; }
.patch-count { margin: 22px 0 12px; color: #9ab0ce; font: 600 13px 'Rajdhani', sans-serif; }
.patch-list { display: grid; grid-template-columns: repeat(auto-fill, minmax(min(100%, 360px), 1fr)); gap: 18px; align-items: stretch; }
@media (max-width: 600px) { .patch-fallback { display: block; margin: 16px 0 0; } }
</style>
