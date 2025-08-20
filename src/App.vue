<template>
  <div>
    <header class="header">
      <h1 style="margin:0;color:#bcdcff">CRM Offers</h1>
      <div>
        <button class="btn" @click="$router.push('/')">Поиск</button>
        <button class="btn" @click="$router.push('/admin')">Вход</button>
      </div>
    </header>
    <main class="container"><router-view /></main>
  </div>
</template>

<script setup></script>
