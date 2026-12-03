<script setup lang="ts">
import { computed, ref } from 'vue'
import type { TftChampionsResponse, TftCurrentSetResponse } from '#shared/types/tft'
import GameCatalogBanner from '~/components/GameCatalogBanner.vue'
import TftCurrentSetNotice from '~/components/TftCurrentSetNotice.vue'

useHead({ title: 'Unités TFT — RiftVision' })
const { data, status, error, refresh } = await useFetch<TftChampionsResponse>(
  '/api/ddragon/tft/champions',
)
const { data: season } = await useFetch<TftCurrentSetResponse>('/api/tft/current-set')
const { current, currentIds, selectedSet, markSetChosen, resetSet } = useTftCurrentSet(
  season,
  computed(() => data.value?.version),
  computed(() => data.value?.data.map((unit) => unit.id) ?? []),
  'units',
)
const search = ref('')
const selectedCost = ref('all')
const sets = computed(() =>
  Array.from(
    new Set(
      (data.value?.data ?? []).flatMap((unit) => (unit.setNumber === null ? [] : [unit.setNumber])),
    ),
  )
    .filter((set) => set !== current.value?.number)
    .sort((a, b) => b - a),
)
const costs = computed(() =>
  Array.from(new Set((data.value?.data ?? []).map((unit) => unit.cost))).sort((a, b) => a - b),
)
function normalize(value: string) {
  return value
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .toLocaleLowerCase('fr-FR')
    .trim()
}
const units = computed(() => {
  const query = normalize(search.value)
  return (data.value?.data ?? [])
    .filter(
      (unit) =>
        selectedSet.value === 'all' ||
        (selectedSet.value === 'current'
          ? currentIds.value.has(unit.id)
          : selectedSet.value === 'other'
            ? unit.setNumber === null
            : String(unit.setNumber) === selectedSet.value),
    )
    .filter((unit) => selectedCost.value === 'all' || String(unit.cost) === selectedCost.value)
    .filter((unit) => normalize(`${unit.name} ${unit.id}`).includes(query))
    .sort((a, b) => a.name.localeCompare(b.name, 'fr') || (b.setNumber ?? 0) - (a.setNumber ?? 0))
})
function resetFilters() {
  search.value = ''
  resetSet()
  selectedCost.value = 'all'
}
const { page, pageCount, start, end } = usePagination(
  computed(() => units.value.length),
  [search, selectedSet, selectedCost],
  48,
)
</script>

<template>
  <TftLayout>
    <NuxtLink to="/tft" class="tft-back">← Retour à Teamfight Tactics</NuxtLink>
    <GameCatalogBanner game="tft" eyebrow="Encyclopédie · Teamfight Tactics" title="Les unités TFT" description="Explorez les unités répertoriées dans les données officielles." :badge="data ? `Données Data Dragon · ${data.version}` : undefined" />
    <TftCurrentSetNotice :current="current" />
    <p class="tft-source-note">Ce catalogue peut contenir plusieurs sets et modes. Le set en cours suit les fichiers du mode principal. Pour les autres unités, le set affiché est déduit de l’identifiant fourni par Riot ; il ne désigne pas nécessairement le set actuel.</p>
    <div v-if="status === 'pending'" class="tft-notice" role="status">Chargement des unités…</div>
    <div v-else-if="error || !data" class="tft-notice" role="alert"><p>Le catalogue TFT est momentanément indisponible.</p><button type="button" class="rv-button" @click="refresh()">Réessayer</button></div>
    <template v-else>
      <div class="tft-filters">
        <label class="tft-field"><span>Rechercher une unité</span><input v-model="search" type="search" placeholder="Nom ou identifiant" /></label>
        <label class="tft-field tft-field--select"><span>Set</span><select v-model="selectedSet" @change="markSetChosen"><option v-if="current" value="current">Set {{ current.number }} · Actuel</option><option value="all">Tous les sets</option><option v-for="set in sets" :key="set" :value="String(set)">Set {{ set }}</option><option value="other">Autres ou non identifié</option></select></label>
        <label class="tft-field tft-field--select"><span>Coût</span><select v-model="selectedCost"><option value="all">Tous les coûts</option><option v-for="cost in costs" :key="cost" :value="String(cost)">{{ cost }} PO</option></select></label>
      </div>
      <p class="tft-count" role="status">{{ units.length }} unité{{ units.length > 1 ? 's' : '' }}</p>
      <div v-if="units.length" id="catalog-results" tabindex="-1" class="tft-grid">
        <NuxtLink v-for="unit in units.slice(start, end)" :key="unit.id" :to="`/tft/units/${unit.id}`" class="tft-card" :data-cost="unit.cost">
          <span class="tft-card__art"><img :src="`https://ddragon.leagueoflegends.com/cdn/${data.version}/img/tft-champion/${encodeURIComponent(unit.icon)}`" alt="" loading="lazy" decoding="async" /></span>
          <span><strong>{{ unit.name }}</strong><small>{{ currentIds.has(unit.id) ? `Set ${current?.number}` : unit.setNumber === null ? 'Set non identifié' : `Set ${unit.setNumber}` }} · {{ unit.cost }} PO{{ unit.cost === 0 ? ' (donnée Riot)' : '' }}</small><span v-if="currentIds.has(unit.id)" class="tft-current-badge">Saison en cours</span></span>
          <span class="tft-arrow" aria-hidden="true">↗</span>
        </NuxtLink>
      </div>
      <div v-else class="tft-notice"><p>Aucune unité ne correspond à votre recherche.</p><button type="button" class="rv-button" @click="resetFilters">Effacer les filtres</button></div>
      <ResultsPagination v-model:page="page" :page-count="pageCount" />
    </template>
  </TftLayout>
</template>

<style scoped>
.tft-count { color: #9ab0ce; font: 600 13px 'Rajdhani', sans-serif; }
.tft-source-note { margin: 0 0 24px; padding: 12px 15px; border-left: 2px solid #c084fc; background: #0c1730; color: #c4d3e8; line-height: 1.5; }
.tft-filters { display: flex; flex-wrap: wrap; gap: 14px; padding: 18px; border: 1px solid rgba(192, 132, 252, 0.24); border-radius: 8px; background: #0a152b; }
.tft-field { display: flex; flex: 1 1 250px; flex-direction: column; gap: 8px; color: #c4d3e8; font: 600 13px 'Rajdhani', sans-serif; }
.tft-field--select { flex: 0 1 180px; }
.tft-field input, .tft-field select { width: 100%; min-height: 42px; padding: 9px 12px; border: 1px solid rgba(192, 132, 252, 0.34); border-radius: 6px; background: #060e20; color: #eaf0fb; font: 14px 'Segoe UI', sans-serif; }
.tft-field input::placeholder { color: #8da2c2; }
.tft-count { margin: 22px 0 12px; }
.tft-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(245px, 1fr)); gap: 12px; }
.tft-card { --cost-color: #a5b4fc; display: flex; align-items: center; gap: 14px; min-width: 0; min-height: 118px; padding: 10px; border: 1px solid rgba(192, 132, 252, 0.22); border-radius: 8px; background: linear-gradient(125deg, #121e3f, #071024); color: #f5f8ff; text-decoration: none; transition: border-color .2s, transform .2s; }
.tft-card[data-cost="2"] { --cost-color: #34d399; } .tft-card[data-cost="3"] { --cost-color: #55d3ff; } .tft-card[data-cost="4"] { --cost-color: #c084fc; } .tft-card[data-cost="5"] { --cost-color: #f0c05a; }
.tft-card:hover, .tft-card:focus-visible { border-color: var(--cost-color); transform: translateY(-2px); }
.tft-card__art { display: grid; place-items: center; overflow: hidden; width: 108px; height: 62px; flex: 0 0 108px; border: 1px solid var(--cost-color); border-radius: 5px; background: #060e20; }
.tft-card__art img { width: 100%; height: 100%; object-fit: contain; }
.tft-card > span:not(.tft-card__art):not(.tft-arrow) { display: flex; flex: 1; min-width: 0; flex-direction: column; gap: 7px; }
.tft-card strong { color: #f5f8ff; font: 700 20px/1.1 'Rajdhani', sans-serif; }
.tft-card small { color: #b8c9e2; line-height: 1.4; }
.tft-arrow { color: var(--cost-color); }
@media (prefers-reduced-motion: reduce) { .tft-card { transition: none; } .tft-card:hover, .tft-card:focus-visible { transform: none; } }
@media (max-width: 600px) { .tft-field--select { flex: 1 1 140px; } .tft-grid { grid-template-columns: 1fr; } }
</style>
