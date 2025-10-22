<template>
  <div>
    <h2>Vue 自定义聚焦指令示例</h2>
    <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
    <br><br>
    <input type="text" placeholder="这个输入框不会自动获得焦点" />
    <br><br>
    <input v-focus-with-delay type="text" placeholder="这个输入框会在延迟后获得焦点" />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDemo',
  directives: {
    // 自定义聚焦指令
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // 带延迟的聚焦指令
    focusWithDelay: {
      mounted(el) {
        setTimeout(() => {
          el.focus();
        }, 500);
      }
    }
  }
}
</script>

<style scoped>
input {
  padding: 8px;
  margin: 5px;
  border: 2px solid #ccc;
  border-radius: 4px;
}
input:focus {
  border-color: #409eff;
  outline: none;
}
</style>