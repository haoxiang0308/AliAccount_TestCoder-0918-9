<template>
  <div class="container">
    <h1>Vue 自定义聚焦指令</h1>
    <p>下面的输入框会自动获取焦点：</p>
    <input v-focus type="text" placeholder="自动聚焦的输入框" class="focus-input" />
    <br><br>
    <input type="text" placeholder="普通输入框" />
    <br><br>
    <button @click="toggleFocus">聚焦第一个输入框</button>
  </div>
</template>

<script>
export default {
  name: 'VueFocusDirective',
  directives: {
    // 自定义聚焦指令
    focus: {
      mounted(el) {
        // 在元素挂载后自动聚焦
        el.focus();
      }
    }
  },
  methods: {
    toggleFocus() {
      // 手动聚焦第一个输入框
      const input = document.querySelector('input[v-focus]');
      if (input) {
        input.focus();
      }
    }
  }
}
</script>

<style scoped>
.container {
  padding: 20px;
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  max-width: 500px;
  margin: 0 auto;
}

h1 {
  color: #2c3e50;
  text-align: center;
}

.focus-input {
  padding: 10px;
  font-size: 16px;
  border: 2px solid #3498db;
  border-radius: 4px;
  width: 100%;
  box-sizing: border-box;
}

.focus-input:focus {
  outline: none;
  border-color: #e74c3c;
  box-shadow: 0 0 5px rgba(231, 76, 60, 0.5);
}

button {
  padding: 10px 15px;
  background-color: #3498db;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  font-size: 16px;
  margin-top: 10px;
}

button:hover {
  background-color: #2980b9;
}
</style>