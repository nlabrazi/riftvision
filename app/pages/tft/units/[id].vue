<script setup lang="ts">
import { computed } from 'vue'
import type { TftAbilityResponse, TftChampionsResponse } from '#shared/types/tft'

const route = useRoute()
const id = computed(() => String(route.params.id ?? ''))
const { data, status, error, refresh } = await useFetch<TftChampionsResponse>(
  '/api/ddragon/tft/champions',
)
const unit = computed(() => data.value?.data.find((entry) => entry.id === id.value))
const abilityUrl = computed(() => `/api/tft/champions/${encodeURIComponent(id.value)}/ability`)
const {
  data: abilityData,
  status: abilityStatus,
  error: abilityError,
  refresh: refreshAbility,
} = await useLazyFetch<TftAbilityResponse>(abilityUrl, { server: false })
useHead({ title: computed(() => `${unit.value?.name ?? 'Unité TFT'} — RiftVision`) })
</script>

<template>
  <TftLayout>
    <NuxtLink to="/tft/units" class="tft-back">← Retour aux unités TFT</NuxtLink>
    <div v-if="status === 'pending'" class="tft-notice" role="status">Chargement de l’unité…</div>
    <div v-else-if="error || !data" class="tft-notice" role="alert"><p>La fiche est momentanément indisponible.</p><button type="button" class="rv-button" @click="refresh()">Réessayer</button></div>
    <template v-else-if="unit">
      <section class="tft-unit">
        <img :src="`https://ddragon.leagueoflegends.com/cdn/${data.version}/img/tft-champion/${encodeURIComponent(unit.icon)}`" alt="" />
        <div><p class="tft-kicker">UNITÉ · TEAMFIGHT TACTICS</p><h1>{{ unit.name }}</h1><p>{{ unit.setNumber === null ? 'Set non identifié' : `Set ${unit.setNumber}` }}</p><span>Données Data Dragon · {{ data.version }}</span></div>
      </section>
      <div class="tft-detail-grid"><section class="tft-details" aria-labelledby="tft-details-title">
        <h2 id="tft-details-title">Informations</h2>
        <dl><div><dt>Coût</dt><dd>{{ unit.cost }} PO{{ unit.cost === 0 ? ' (donnée Riot)' : '' }}</dd></div><div><dt>Palier</dt><dd>{{ unit.tier }}</dd></div></dl>
        <p>Les traits associés ne sont pas encore disponibles dans cette fiche. Le set indiqué est déduit de l’identifiant fourni par Riot.</p>
      </section>
      <section class="tft-details tft-ability" aria-labelledby="tft-ability-title">
        <h2 id="tft-ability-title">Compétence</h2>
        <p v-if="abilityStatus === 'pending' || abilityStatus === 'idle'" role="status">Chargement de la compétence…</p>
        <div v-else-if="abilityError" role="alert"><p>La compétence est momentanément indisponible.</p><button type="button" class="rv-button" @click="refreshAbility()">Réessayer</button></div>
        <template v-else-if="abilityData?.ability">
          <div class="tft-ability-heading"><img v-if="abilityData.ability.icon" :src="abilityData.ability.icon" alt="" loading="lazy" @error="($event.target as HTMLImageElement).hidden = true" /><h3>{{ abilityData.ability.name }}</h3></div>
          <p class="tft-ability-description">{{ abilityData.ability.description }}</p>
          <p class="tft-ability-source">Données CommunityDragon · patch {{ abilityData.sourceVersion }}. Certaines valeurs dépendent du contexte de jeu et sont indiquées comme variables.</p>
        </template>
        <p v-else>La compétence de cette unité n’est pas disponible pour cette version.</p>
      </section></div>
    </template>
    <div v-else class="tft-notice" role="alert">Cette unité est introuvable.</div>
  </TftLayout>
</template>

<style scoped>
.tft-unit { display: flex; align-items: center; gap: 28px; min-height: 240px; margin-top: 30px; padding: 28px; border: 1px solid rgba(192, 132, 252, 0.38); border-radius: 8px; background: radial-gradient(circle at 15% 50%, rgba(192, 132, 252, 0.22), transparent 36%), linear-gradient(120deg, #17183c, #071024 75%); }
.tft-unit img { width: 230px; height: 130px; flex: 0 0 230px; object-fit: contain; border: 1px solid rgba(192, 132, 252, 0.52); border-radius: 6px; background: #060e20; }
.tft-unit h1 { margin: 9px 0; color: #f5f8ff; font: 700 clamp(38px, 4vw, 58px)/1.05 'Rajdhani', sans-serif; }
.tft-unit p:not(.tft-kicker) { margin: 0; color: #c4d3e8; }
.tft-unit span { display: block; margin-top: 14px; color: #9ab0ce; font: 600 13px 'Rajdhani', sans-serif; }
.tft-detail-grid { display: grid; grid-template-columns: minmax(250px, 0.8fr) minmax(0, 1.2fr); gap: 16px; margin-top: 18px; }
.tft-details { min-width: 0; padding: 24px; border: 1px solid rgba(192, 132, 252, 0.22); border-radius: 8px; background: #0a152b; }
.tft-details h2 { margin: 0 0 16px; color: #f5f8ff; font: 700 25px 'Rajdhani', sans-serif; }
.tft-details dl { display: flex; flex-wrap: wrap; gap: 14px 36px; margin: 0; }
.tft-details dt { color: #9ab0ce; font-size: 12px; }
.tft-details dd { margin: 5px 0 0; color: #f0c05a; font-weight: 700; }
.tft-details p { margin: 24px 0 0; color: #c4d3e8; line-height: 1.6; }
.tft-ability h3 { margin: 0; color: #d8b4fe; font: 700 20px 'Rajdhani', sans-serif; }
.tft-ability-heading { display: flex; align-items: center; gap: 14px; }
.tft-ability-heading img { flex: 0 0 54px; width: 54px; height: 54px; border: 1px solid rgba(192, 132, 252, 0.52); border-radius: 6px; object-fit: cover; }
.tft-ability p { margin-top: 12px; }
.tft-ability-description { white-space: pre-line; }
.tft-ability .tft-ability-source { color: #9ab0ce; font-size: 13px; }
.tft-ability button { margin-top: 14px; }
@media (max-width: 700px) { .tft-detail-grid { grid-template-columns: 1fr; } .tft-unit { padding: 20px; gap: 16px; } .tft-unit img { width: 130px; height: 80px; flex-basis: 130px; } }
</style>
