<template>
  <div class="profile-wrapper">
    <div class="profile-header">
      <h2>用户信息</h2>
    </div>
    <el-row :gutter="20">
      <el-col :span="8">
        <div class="profile-avatar">
          <el-upload class="avatar-uploader" :action="$baseUrl + '/files/upload'" :show-file-list="false"
            :on-success="handleAvatarSuccess">
            <img v-if="user.avatar" :src="user.avatar" class="avatar" />
            <i v-else class="el-icon-plus avatar-uploader-icon"></i>
          </el-upload>
        </div>
      </el-col>
      <el-col :span="16">
        <el-form ref="formRef" :model="user" :rules="rules" label-width="100px" class="profile-form">
          <el-form-item label="用户名" prop="username">
            <el-input v-model="user.username" placeholder="用户名" disabled></el-input>
          </el-form-item>
          <el-form-item label="店铺名" prop="name">
            <el-input v-model="user.name" placeholder="店铺名"></el-input>
          </el-form-item>
          <el-form-item label="电话" prop="phone">
            <el-input v-model="user.phone" placeholder="电话"></el-input>
          </el-form-item>
          <el-form-item label="邮箱" prop="email">
            <el-input v-model="user.email" placeholder="邮箱"></el-input>
          </el-form-item>
          <el-form-item label="介绍" prop="description">
            <el-input type="textarea" v-model="user.description" placeholder="店铺介绍"></el-input>
          </el-form-item>
          <el-form-item label="审核状态" prop="status">
            <el-input v-model="user.status" placeholder="审核状态" disabled></el-input>
          </el-form-item>
          <div class="form-footer">
            <el-button type="primary" @click="update">保 存</el-button>
          </div>
        </el-form>
      </el-col>
    </el-row>
  </div>
</template>

<script>
export default {
  name: "AdminPerson",
  data() {
    return {
      user: JSON.parse(localStorage.getItem('xm-user') || '{}')
    }
  },
  created() { },
  methods: {
    update() {
      this.$refs.formRef.validate((valid) => {
        if (valid) {
          this.$request.put('/business/update', this.user).then(res => {
            if (res.code === '200') {
              this.$message.success('保存成功');
              localStorage.setItem('xm-user', JSON.stringify(this.user));
              this.$emit('update:user');
            } else {
              this.$message.error(res.msg);
            }
          });
        }
      });
    },
    handleAvatarSuccess(response, file, fileList) {
      this.$set(this.user, 'avatar', response.data);
    },
  }
}
</script>

<style scoped>
.profile-wrapper {
  padding: 20px;
  background-color: #f5f5f5;
  border-radius: 10px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
  max-width: 900px;
  margin: 0 auto;
}

.profile-header {
  text-align: center;
  margin-bottom: 20px;
}

.profile-header h2 {
  color: #333;
}

.profile-avatar {
  display: flex;
  justify-content: center;
  align-items: center;
  margin-bottom: 20px;
}

.avatar-uploader .el-upload {
  border: 1px dashed #d9d9d9;
  cursor: pointer;
  position: relative;
  overflow: hidden;
  border-radius: 50%;
}

.avatar-uploader .el-upload:hover {
  border-color: #409eff;
}

.avatar-uploader-icon {
  font-size: 28px;
  color: #8c939d;
  width: 120px;
  height: 120px;
  line-height: 120px;
  text-align: center;
  border-radius: 50%;
}

.avatar {
  width: 120px;
  height: 120px;
  display: block;
  border-radius: 50%;
}

.profile-form {
  background: #fff;
  padding: 20px;
  border-radius: 10px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
}

.el-form-item {
  margin-bottom: 20px;
}

.form-footer {
  text-align: right;
}
</style>
