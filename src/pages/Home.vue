<template>
  <div>
    <div class="card">
      <h2>Поиск офферов</h2>
      <div style="display:grid;grid-template-columns:repeat(3,1fr);gap:12px">
        <div>
          <label>Вертикаль</label>
          <select class="select" v-model="filters.vertical">
            <option value=''>Любая</option>
            <option v-for="v in verticals" :key="v">{{v}}</option>
          </select>
        </div>
        <div>
          <label>Тип провайдера</label>
          <select class="select" v-model="filters.provider_type">
            <option value=''>Любой</option>
            <option v-for="p in providerTypes" :key="p">{{p}}</option>
          </select>
        </div>
        <div>
          <label>Ставка % (≥)</label>
          <input class="input" type="number" v-model.number="filters.stakeMin" />
        </div>
        <div>
          <label>Чеки от</label>
          <input class="input" type="number" v-model.number="filters.chekiMin" />
        </div>
        <div>
          <label>Страховой</label>
          <select class="select" v-model="filters.insurance"><option value=''>Любой</option><option value='true'>Да</option><option value='false'>Нет</option></select>
        </div>
        <div>
          <label>Роллинг</label>
          <select class="select" v-model="filters.rolling_reserve"><option value=''>Любой</option><option value='true'>Да</option><option value='false'>Нет</option></select>
        </div>
        <div style="grid-column:1/-1">
          <label>Сеттлмент</label>
          <input class="input" v-model="filters.settlementQuery" />
        </div>
      </div>
      <div style="margin-top:12px"><button class="btn" @click="search">Искать</button> <button class="btn" @click="reset">Сброс</button></div>
    </div>
    <div v-if="searched" class="card">
      <h3>Результаты</h3>
      <table class="table"><thead><tr><th>ID</th><th>Внутр.ID</th><th>Дата</th><th>Вертикаль</th><th>Провайдер</th><th>Ставка</th><th>Чеки</th><th>Страх</th><th>Ролл</th><th>Сеттл</th></tr></thead>
      <tbody>
        <tr v-for="o in items" :key="o.id"><td>{{o.id}}</td><td>{{o.internal_id}}</td><td>{{o.date}}</td><td>{{o.vertical}}</td><td>{{o.provider_type}}</td><td>{{o.stake}}</td><td>{{o.cheki}}</td><td>{{o.insurance?'Да':'Нет'}}</td><td>{{o.rolling_reserve?'Да':'Нет'}}</td><td>{{o.settlement}}</td></tr>
        <tr v-if="items.length===0"><td colspan="10">Ничего не найдено</td></tr>
      </tbody></table>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { supabase } from '../supabase'
const verticals=['gambling','exchange','exchange bestchange','forex','betting','adult','mix']
const providerTypes=['провайдер','прямой мерчант','агрегатор провайдер','агрегатор мерчант']
const filters=ref({vertical:'',provider_type:'',stakeMin:null,chekiMin:null,insurance:'',rolling_reserve:'',settlementQuery:''})
const items=ref([])
const searched=ref(false)
async function search(){ searched.value=true; let q=supabase.from('offers').select('*').order('date',{ascending:false}); if(filters.value.vertical) q=q.eq('vertical',filters.value.vertical); if(filters.value.provider_type) q=q.eq('provider_type',filters.value.provider_type); if(filters.value.stakeMin!=null) q=q.gte('stake',Number(filters.value.stakeMin)); if(filters.value.chekiMin!=null) q=q.gte('cheki',Number(filters.value.chekiMin)); if(filters.value.insurance!=='') q=q.eq('insurance',filters.value.insurance==='true'); if(filters.value.rolling_reserve!=='') q=q.eq('rolling_reserve',filters.value.rolling_reserve==='true'); if(filters.value.settlementQuery) q=q.ilike('settlement',`%${filters.value.settlementQuery}%`); const {data,error}=await q; if(error){console.error(error); items.value=[];return} items.value=data||[] }
function reset(){ filters.value={vertical:'',provider_type:'',stakeMin:null,chekiMin:null,insurance:'',rolling_reserve:'',settlementQuery:''}; items.value=[]; searched.value=false }
</script>
