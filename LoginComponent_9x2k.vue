<template>
  <div class="login-container">
    <div class="login-form">
      <h2>Вход в аккаунт</h2>
      
      <form @submit.prevent="onSubmit">
        <div class="input-group">
          <label for="username">Имя пользователя или Email</label>
          <input 
            id="username"
            v-model="username" 
            type="text" 
            placeholder="Введите имя пользователя или email"
            :class="{ 'error': v$.username.$error }"
            @blur="v$.username.$touch"
          />
          <div v-if="v$.username.$error" class="error-message">
            {{ v$.username.$errors[0].$message }}
          </div>
        </div>
        
        <div class="input-group">
          <label for="password">Пароль</label>
          <input 
            id="password"
            v-model="password" 
            type="password" 
            placeholder="Введите пароль"
            :class="{ 'error': v$.password.$error }"
            @blur="v$.password.$touch"
          />
          <div v-if="v$.password.$error" class="error-message">
            {{ v$.password.$errors[0].$message }}
          </div>
        </div>
        
        <div class="form-options">
          <label class="checkbox-container">
            <input type="checkbox" v-model="rememberMe" />
            <span class="checkmark"></span>
            Запомнить меня
          </label>
          <a href="#" @click.prevent="onForgotPassword">Забыли пароль?</a>
        </div>
        
        <button type="submit" :disabled="v$.$invalid || loading">
          <span v-if="!loading">Войти</span>
          <span v-else>Вход...</span>
        </button>
        
        <div v-if="error" class="server-error">
          {{ error }}
        </div>
      </form>
      
      <div class="divider">или</div>
      
      <div class="social-login">
        <button class="social-btn google" @click="onSocialLogin('google')">
          Войти через Google
        </button>
        <button class="social-btn facebook" @click="onSocialLogin('facebook')">
          Войти через Facebook
        </button>
      </div>
      
      <p class="signup-link">
        Нет аккаунта? <a href="#" @click.prevent="onSignup">Зарегистрироваться</a>
      </p>
    </div>
  </div>
</template>

<script>
import { useVuelidate } from '@vuelidate/core'
import { required, minLength, email } from '@vuelidate/validators'

export default {
  name: 'LoginComponent',
  setup() {
    return { v$: useVuelidate() }
  },
  data() {
    return {
      username: '',
      password: '',
      rememberMe: false,
      loading: false,
      error: ''
    }
  },
  validations() {
    return {
      username: {
        required,
        email
      },
      password: {
        required,
        minLength: minLength(6)
      }
    }
  },
  methods: {
    async onSubmit() {
      this.v$.$touch()
      if (this.v$.$invalid) return

      this.loading = true
      this.error = ''
      
      try {
        // Simulate API call
        await new Promise(resolve => setTimeout(resolve, 1500))
        
        // Here you would typically call your authentication API
        console.log('Login attempt with:', {
          username: this.username,
          password: this.password,
          rememberMe: this.rememberMe
        })
        
        // For demo purposes, we'll just emit a success event
        this.$emit('login-success', {
          username: this.username,
          rememberMe: this.rememberMe
        })
      } catch (err) {
        this.error = 'Ошибка входа. Пожалуйста, проверьте свои данные и попробуйте снова.'
      } finally {
        this.loading = false
      }
    },
    onForgotPassword() {
      this.$emit('forgot-password')
    },
    onSignup() {
      this.$emit('signup')
    },
    onSocialLogin(provider) {
      this.$emit('social-login', provider)
    }
  }
}
</script>

<style scoped>
.login-container {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  padding: 20px;
}

.login-form {
  background: white;
  border-radius: 10px;
  box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
  padding: 40px;
  width: 100%;
  max-width: 450px;
}

.login-form h2 {
  text-align: center;
  margin-bottom: 30px;
  color: #333;
  font-size: 28px;
}

.input-group {
  margin-bottom: 20px;
}

.input-group label {
  display: block;
  margin-bottom: 8px;
  font-weight: 600;
  color: #555;
}

.input-group input {
  width: 100%;
  padding: 14px;
  border: 2px solid #e1e1e1;
  border-radius: 6px;
  font-size: 16px;
  transition: border-color 0.3s;
  box-sizing: border-box;
}

.input-group input:focus {
  outline: none;
  border-color: #667eea;
}

.input-group input.error {
  border-color: #e74c3c;
}

.error-message {
  color: #e74c3c;
  font-size: 14px;
  margin-top: 5px;
}

.form-options {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 25px;
  font-size: 14px;
}

.checkbox-container {
  display: flex;
  align-items: center;
  cursor: pointer;
}

.checkbox-container input {
  margin-right: 8px;
}

.form-options a {
  color: #667eea;
  text-decoration: none;
}

.form-options a:hover {
  text-decoration: underline;
}

button {
  width: 100%;
  padding: 14px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border: none;
  border-radius: 6px;
  font-size: 16px;
  font-weight: 600;
  cursor: pointer;
  transition: opacity 0.3s;
}

button:hover:not(:disabled) {
  opacity: 0.9;
}

button:disabled {
  opacity: 0.7;
  cursor: not-allowed;
}

.server-error {
  background: #ffeaea;
  color: #e74c3c;
  padding: 12px;
  border-radius: 6px;
  margin-top: 20px;
  text-align: center;
  font-size: 14px;
}

.divider {
  text-align: center;
  position: relative;
  margin: 30px 0;
  color: #999;
}

.divider::before {
  content: "";
  position: absolute;
  top: 50%;
  left: 0;
  right: 0;
  height: 1px;
  background: #e1e1e1;
  z-index: 1;
}

.divider span {
  position: relative;
  z-index: 2;
  background: white;
  padding: 0 15px;
}

.social-login {
  margin-bottom: 25px;
}

.social-btn {
  width: 100%;
  padding: 12px;
  margin-bottom: 10px;
  border: 1px solid #e1e1e1;
  border-radius: 6px;
  background: white;
  color: #333;
  font-size: 14px;
  cursor: pointer;
  transition: background 0.3s;
}

.social-btn:hover {
  background: #f8f8f8;
}

.social-btn.google {
  color: #dd4b39;
}

.social-btn.facebook {
  color: #3b5998;
}

.signup-link {
  text-align: center;
  font-size: 14px;
  color: #666;
}

.signup-link a {
  color: #667eea;
  text-decoration: none;
  font-weight: 600;
}

.signup-link a:hover {
  text-decoration: underline;
}

@media (max-width: 480px) {
  .login-form {
    padding: 30px 20px;
  }
  
  .form-options {
    flex-direction: column;
    align-items: flex-start;
  }
  
  .form-options a {
    margin-top: 10px;
  }
}
</style>