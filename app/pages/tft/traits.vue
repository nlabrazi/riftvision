<script setup lang="ts">
import { computed, ref, watch } from 'vue'
import type { TftCurrentSetResponse, TftTraitsResponse } from '#shared/types/tft'
import TftCurrentSetNotice from '~/components/TftCurrentSetNotice.vue'
import { tftSetFromId } from '~/utils/tftCatalog'

useHead({ title: 'Traits TFT — RiftVision' })
const { data, status, error, refresh } =
  await useFetch<TftTraitsResponse>('/api/ddragon/tft/traits')
const { data: season } = await useFetch<TftCurrentSetResponse>('/api/tft/current-set')
const { current, currentIds, selectedSet, markSetChosen, showAllForDeepLink, resetSet } =
  useTftCurrentSet(
    season,
    computed(() => data.value?.version),
    computed(() => data.value?.data.map((trait) => trait.id) ?? []),
    'traits',
  )
const search = ref('')
const sortOrder = ref('asc')
const sets = computed(() =>
  Array.from(
    new Set(
      (data.value?.data ?? []).flatMap((entry) => {
        const set = tftSetFromId(entry.id)
        return set === null ? [] : [set]
      }),
    ),
  )
    .filter((set) => set !== current.value?.number)
    .sort((a, b) => b - a),
)
const route = useRoute()
watch(
  () => route.query.id,
  (value) => {
    search.value = typeof value === 'string' ? value : ''
    if (typeof value === 'string') showAllForDeepLink()
  },
  { immediate: true },
)
function normalize(value: string) {
  return value
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .toLocaleLowerCase('fr-FR')
    .trim()
}
const traits = computed(() => {
  const query = normalize(search.value)
  return (data.value?.data ?? [])
    .filter((trait) =>
      typeof route.query.id === 'string' && search.value === route.query.id
        ? trait.id === route.query.id
        : normalize(`${trait.name} ${trait.id}`).includes(query),
    )
    .filter(
      (trait) =>
        selectedSet.value === 'all' ||
        (selectedSet.value === 'current'
          ? currentIds.value.has(trait.id)
          : selectedSet.value === 'other'
            ? tftSetFromId(trait.id) === null
            : String(tftSetFromId(trait.id)) === selectedSet.value),
    )
    .sort(
      (a, b) =>
        (a.name.localeCompare(b.name, 'fr') || a.id.localeCompare(b.id)) *
        (sortOrder.value === 'asc' ? 1 : -1),
    )
})
const { page, pageCount, start, end } = usePagination(
  computed(() => traits.value.length),
  [search, selectedSet, sortOrder, () => route.query.id],
  48,
)
function resetFilters() {
  search.value = ''
  resetSet()
  sortOrder.value = 'asc'
}
</script>

<template>
  <TftLayout>
    <NuxtLink to="/tft/units" class="tft-back">← Retour aux unités TFT</NuxtLink>
    <GameCatalogBanner game="tft" eyebrow="Encyclopédie · Teamfight Tactics" title="Les traits TFT" description="Explorez les traits répertoriés dans les données officielles." :badge="data ? `Données Data Dragon · ${data.version}` : undefined" />
    <TftCurrentSetNotice :current="current" />
    <p class="traits-source-note">Ce catalogue peut contenir plusieurs sets et modes. Le set en cours suit les fichiers du mode principal. Pour les autres sets, le numéro est déduit de l’identifiant lorsqu’il y figure : les autres entrées peuvent être communes ou non identifiées. Les données disponibles ne précisent pas les effets des traits ni les unités associées.</p>
    <div v-if="status === 'pending'" class="tft-notice" role="status">Chargement des traits…</div>
    <div v-else-if="error || !data" class="tft-notice" role="alert"><p>Le catalogue des traits TFT est momentanément indisponible.</p><button type="button" class="rv-button" @click="refresh()">Réessayer</button></div>
    <template v-else>
      <div class="traits-filters">
        <label class="traits-field"><span>Rechercher un trait</span><input v-model="search" type="search" placeholder="Nom ou identifiant" /></label>
        <label class="traits-field traits-field--select"><span>Set identifié</span><select v-model="selectedSet" @change="markSetChosen"><option v-if="current" value="current">Set {{ current.number }} · Actuel</option><option value="all">Tous les sets</option><option v-for="set in sets" :key="set" :value="String(set)">Set {{ set }}</option><option value="other">Non identifié ou commun</option></select></label>
        <label class="traits-field traits-field--select"><span>Tri</span><select v-model="sortOrder"><option value="asc">Nom : A à Z</option><option value="desc">Nom : Z à A</option></select></label>
      </div>
      <p class="traits-count" role="status">{{ traits.length }} trait{{ traits.length > 1 ? 's' : '' }}</p>
      <div v-if="traits.length" id="catalog-results" tabindex="-1" class="traits-grid">
        <article v-for="trait in traits.slice(start, end)" :key="trait.id" class="traits-card">
          <img :src="`https://ddragon.leagueoflegends.com/cdn/${data.version}/img/tft-trait/${encodeURIComponent(trait.icon)}`" alt="" loading="lazy" decoding="async" />
          <div><strong>{{ trait.name }}</strong><small>{{ trait.id }}</small><span v-if="currentIds.has(trait.id)" class="tft-current-badge">Saison en cours</span></div>
        </article>
      </div>
      <div v-else class="tft-notice"><p>Aucun trait ne correspond à votre recherche.</p><button type="button" class="rv-button" @click="resetFilters">Effacer les filtres</button></div>
      <ResultsPagination v-model:page="page" :page-count="pageCount" />
    </template>
  </TftLayout>
</template>

<style scoped>
.traits-count { color: #9ab0ce; font: 600 13px 'Rajdhani', sans-serif; }
.traits-source-note { margin: 0 0 24px; padding: 12px 15px; border-left: 2px solid #c084fc; background: #0c1730; color: #c4d3e8; line-height: 1.5; }
.traits-filters { display: flex; flex-wrap: wrap; gap: 14px; padding: 18px; border: 1px solid rgba(192, 132, 252, 0.24); border-radius: 8px; background: #0a152b; }
.traits-field { display: flex; flex: 1 1 250px; flex-direction: column; gap: 8px; color: #c4d3e8; font: 600 13px 'Rajdhani', sans-serif; }
.traits-field--select { flex: 0 1 180px; }
.traits-field input, .traits-field select { width: 100%; min-height: 42px; padding: 9px 12px; border: 1px solid rgba(192, 132, 252, 0.34); border-radius: 6px; background: #060e20; color: #eaf0fb; font: 14px 'Segoe UI', sans-serif; }
.traits-field input::placeholder { color: #8da2c2; }
.traits-count { margin: 22px 0 12px; }
.traits-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(230px, 1fr)); gap: 10px; }
.traits-card { display: flex; align-items: center; gap: 12px; min-width: 0; padding: 14px; border: 1px solid rgba(192, 132, 252, 0.28); border-radius: 8px; background: linear-gradient(125deg, #131f42, #071024); color: #f5f8ff; }
.traits-card img { flex: 0 0 48px; width: 48px; height: 48px; object-fit: contain; border: 1px solid rgba(192, 132, 252, 0.42); border-radius: 5px; }
.traits-card div { display: flex; min-width: 0; flex-direction: column; gap: 4px; }
.traits-card strong { font: 700 17px 'Rajdhani', sans-serif; }
.traits-card small { color: #a8bbd6; line-height: 1.3; overflow-wrap: anywhere; }
@media (max-width: 600px) { .traits-field--select { flex: 1 1 140px; } .traits-grid { grid-template-columns: 1fr; } }
</style>
