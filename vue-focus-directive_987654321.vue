<template>
  <div>
    <h1>Vue Focus Directive Example</h1>
    <input v-focus type="text" placeholder="This input will be focused automatically" />
    <br><br>
    <input type="text" placeholder="This input will not be focused automatically" />
    <br><br>
    <button @click="showSecondInput = !showSecondInput">Toggle Second Input</button>
    <input v-if="showSecondInput" v-focus-once type="text" placeholder="This input gets focus only once" />
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveExample',
  data() {
    return {
      showSecondInput: false
    }
  },
  directives: {
    // 基础聚焦指令 - 每次挂载时都聚焦
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // 聚焦一次指令 - 只在首次渲染时聚焦
    focusOnce: {
      mounted(el) {
        // 使用 nextTick 确保DOM完全渲染
        this.$nextTick(() => {
          el.focus();
        });
      }
    },
    // 高级聚焦指令 - 带有配置选项
    focusAdvanced: {
      mounted(el, binding) {
        // 如果绑定值为true，则聚焦
        if (binding.value !== false) {
          setTimeout(() => {
            el.focus();
          }, binding.value.delay || 0);
        }
      },
      updated(el, binding) {
        // 在更新时也可以处理聚焦
        if (binding.value.focus === true) {
          el.focus();
        }
      }
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
  max-width: 600px;
  margin: 0 auto;
}

input {
  padding: 10px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
  width: 300px;
}

button {
  padding: 10px 15px;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  margin: 10px 0;
}

h1 {
  color: #333;
  text-align: center;
}
</style>