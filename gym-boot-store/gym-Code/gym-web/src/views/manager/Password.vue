<template>
  <div class="password-update-container">
    <div class="password-update-content">
      <h2 class="password-update-title">修改密码</h2>
      <el-form ref="formRef" :model="user" :rules="rules" class="password-update-form">
        <el-form-item label="原密码" prop="password">
          <el-input type="password" v-model="user.password" placeholder="请输入原密码"></el-input>
        </el-form-item>
        <el-form-item label="新密码" prop="newPassword">
          <el-input type="password" v-model="user.newPassword" placeholder="请输入新密码"></el-input>
        </el-form-item>
        <el-form-item label="确认新密码" prop="confirmPassword">
          <el-input type="password" v-model="user.confirmPassword" placeholder="请确认新密码"></el-input>
        </el-form-item>
        <div class="form-footer">
          <el-button type="primary" @click="update" class="submit-button">确认修改</el-button>
        </div>
      </el-form>
    </div>
  </div>
</template>

<script>
export default {
  name: "PasswordUpdate",
  data() {
    const validatePassword = (rule, value, callback) => {
      if (value === '') {
        callback(new Error('请确认密码'));
      } else if (value !== this.user.newPassword) {
        callback(new Error('确认密码错误'));
      } else {
        callback();
      }
    };

    return {
      user: {
        password: '',
        newPassword: '',
        confirmPassword: ''
      },
      rules: {
        password: [
          { required: true, message: '请输入原密码', trigger: 'blur' },
        ],
        newPassword: [
          { required: true, message: '请输入新密码', trigger: 'blur' },
        ],
        confirmPassword: [
          { validator: validatePassword, required: true, trigger: 'blur' },
        ],
      },
    };
  },
  methods: {
    update() {
      this.$refs.formRef.validate((valid) => {
        if (valid) {
          this.$request.put('/updatePassword', this.user).then((res) => {
            if (res.code === '200') {
              localStorage.removeItem('xm-user'); // 清除缓存的用户信息
              this.$message.success('修改密码成功');
              this.$router.push('/login');
            } else {
              this.$message.error(res.msg);
            }
          });
        }
      });
    },
  },
};
</script>

<style scoped>
.password-update-container {
  display: flex;
  justify-content: center;
  align-items: center;
  height: 100vh;
  background-color: #f0f2f5;
}

.password-update-content {
  width: 400px;
  padding: 30px;
  background: white;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  border-radius: 10px;
}

.password-update-title {
  text-align: center;
  font-size: 24px;
  color: #333;
  margin-bottom: 30px;
}

.password-update-form {
  display: flex;
  flex-direction: column;
}

.el-form-item {
  margin-bottom: 20px;
}

.form-footer {
  display: flex;
  justify-content: center;
}

.submit-button {
  width: 100%;
}
</style>
