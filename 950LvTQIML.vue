<template>
  <div class="data-component">
    <h2>Datos Cargados:</h2>
    <div v-if="loading">Cargando...</div>
    <div v-else-if="error">Error: {{ error }}</div>
    <div v-else>
      <ul>
        <li v-for="item in data" :key="item.id">
          {{ item.name }} - {{ item.description }}
        </li>
      </ul>
    </div>
  </div>
</template>

<script>
export default {
  name: 'MyDataComponent',
  data() {
    return {
      data: [],
      loading: true,
      error: null
    }
  },
  async created() {
    try {
      // Simulando una llamada a una API
      const response = await fetch('https://jsonplaceholder.typicode.com/posts?_limit=5');
      if (!response.ok) {
        throw new Error('Error al cargar los datos');
      }
      this.data = await response.json();
    } catch (err) {
      this.error = err.message;
    } finally {
      this.loading = false;
    }
  }
}
</script>

<style scoped>
.data-component {
  padding: 20px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>