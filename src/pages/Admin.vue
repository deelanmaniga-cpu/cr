<template>
  <div>
    <div v-if="!isAdmin" class="card" style="max-width:480px;margin:40px auto">
      <h2>Вход</h2>
      <input class="input" v-model="password" type="password" placeholder="Пароль" />
      <div style="margin-top:12px"><button class="btn" @click="login">Войти</button></div>
      <p v-if="err" style="color:#ff9d9d">{{err}}</p>
    </div>
    <div v-else>
      <div class="card"><h3>Добавить оффер</h3>
        <div style="display:grid;grid-template-columns:repeat(3,1fr);gap:12px">
          <input class="input" v-model="form.date" type="date" />
          <select class="select" v-model="form.vertical"><option v-for="v in verticals" :key="v">{{v}}</option></select>
          <select class="select" v-model="form.provider_type"><option v-for="p in providerTypes" :key="p">{{p}}</option></select>
          <input class="input" v-model.number="form.stake" type="number" placeholder="ставка%" />
          <input class="input" v-model.number="form.cheki" type="number" placeholder="чеки" />
          <select class="select" v-model="form.insurance"><option :value="true">Да</option><option :value="false">Нет</option></select>
          <select class="select" v-model="form.rolling_reserve"><option :value="true">Да</option><option :value="false">Нет</option></select>
          <input class="input" v-model="form.settlement" placeholder="settlement" />
          <input class="input" v-model.number="form.internal_id" type="number" placeholder="internal id (optional)" />
        </div>
        <div style="margin-top:12px"><button class="btn btn-primary" @click="save">Сохранить</button> <button class="btn" @click="load">Обновить список</button></div>
      </div>
      <div class="card"><h3>Список</h3>
        <table class="table"><thead><tr><th>ID</th><th>Внутр.</th><th>Дата</th><th>Вертикаль</th><th>Провайдер</th><th></th></tr></thead>
        <tbody><tr v-for="o in items" :key="o.id"><td>{{o.id}}</td><td>{{o.internal_id}}</td><td>{{o.date}}</td><td>{{o.vertical}}</td><td>{{o.provider_type}}</td><td><button class="btn btn-danger" @click="del(o)">Удалить</button></td></tr>
        <tr v-if="items.length===0"><td colspan="6">Нет записей</td></tr></tbody></table></div>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { supabase } from '../supabase'
const verticals=['gambling','exchange','exchange bestchange','forex','betting','adult','mix']
const providerTypes=['провайдер','прямой мерчант','агрегатор провайдер','агрегатор мерчант']
const password=ref(''), err=ref(''), isAdmin=ref(false)
const form=ref({date:'',vertical:'gambling',provider_type:'провайдер',stake:null,cheki:null,insurance:false,rolling_reserve:false,settlement:'',internal_id:null})
const items=ref([])
function login(){ if(password.value==='admin23'){ isAdmin.value=true; err.value=''; load() } else err.value='Доступ ограничен' }
async function load(){ const {data,error}=await supabase.from('offers').select('*').order('date',{ascending:false}); if(error){console.error(error); items.value=[];return} items.value=data||[] }
async function save(){ if(!isAdmin.value) return; const payload={date:form.value.date||null,vertical:form.value.vertical,provider_type:form.value.provider_type,stake:form.value.stake!=null?Number(form.value.stake):null,cheki:form.value.cheki!=null?Number(form.value.cheki):null,insurance:!!form.value.insurance,rolling_reserve:!!form.value.rolling_reserve,settlement:form.value.settlement||null}; if(form.value.internal_id) payload.internal_id=Number(form.value.internal_id); const {error}=await supabase.from('offers').insert(payload); if(error){ alert(error.message||error); return } load(); alert('Добавлено') }
async function del(o){ if(!isAdmin.value) return; const {error}=await supabase.from('offers').delete().eq('id',o.id); if(error){alert(error.message||error);return} load() }
</script>
