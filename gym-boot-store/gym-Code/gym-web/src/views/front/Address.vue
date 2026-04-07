<template>
  <div class="main-content">
    <div class="container">
      <div class="header">
        <h2 class="title">我的地址</h2>
        <el-button type="primary" icon="el-icon-plus" @click="addAddress" class="add-button">添加收货地址</el-button>
      </div>
      <div class="address-list">
        <el-table :data="addressData" stripe>
          <el-table-column prop="username" label="收货人" width="150"></el-table-column>
          <el-table-column prop="useraddress" label="收货地址"></el-table-column>
          <el-table-column prop="phone" label="联系电话" width="150"></el-table-column>
          <el-table-column label="操作" align="center" width="180">
            <template v-slot="scope">
              <el-button size="mini" type="primary" @click="editAddress(scope.row)">编辑</el-button>
              <el-button size="mini" type="danger" @click="del(scope.row.id)">删除</el-button>
            </template>
          </el-table-column>
        </el-table>
      </div>
      <div class="pagination">
        <el-pagination background @current-change="handleCurrentChange" :current-page="pageNum"
          :page-sizes="[5, 10, 20]" :page-size="pageSize" layout="total, prev, pager, next"
          :total="total"></el-pagination>
      </div>
    </div>

    <el-dialog title="地址信息" :visible.sync="formVisible" width="40%" :close-on-click-modal="false" destroy-on-close>
      <el-form :model="form" :rules="rules" ref="formRef" label-width="100px" class="address-form">
        <el-form-item prop="username" label="收货人">
          <el-input v-model="form.username" autocomplete="off"></el-input>
        </el-form-item>
        <el-form-item prop="useraddress" label="收货地址">
          <el-input v-model="form.useraddress" autocomplete="off"></el-input>
        </el-form-item>
        <el-form-item prop="phone" label="联系电话">
          <el-input v-model="form.phone" autocomplete="off"></el-input>
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button @click="formVisible = false">取消</el-button>
        <el-button type="primary" @click="save">确定</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
export default {
  data() {
    return {
      user: JSON.parse(localStorage.getItem("xm-user") || "{}"),
      addressData: [],
      pageNum: 1, // 当前的页码
      pageSize: 10, // 每页显示的个数
      total: 0,
      formVisible: false,
      form: {},
      rules: {
        username: [{ required: true, message: "请输入收货人", trigger: "blur" }],
        useraddress: [{ required: true, message: "请输入收货地址", trigger: "blur" }],
        phone: [{ required: true, message: "请输入联系电话", trigger: "blur" }],
      },
    };
  },
  mounted() {
    this.loadAddress(1);
  },
  methods: {
    addAddress() {
      this.form = {};
      this.formVisible = true;
    },
    editAddress(row) {
      this.form = JSON.parse(JSON.stringify(row));
      this.formVisible = true;
    },
    save() {
      this.$refs.formRef.validate((valid) => {
        if (valid) {
          this.form.userId = this.user.id;
          this.$request({
            url: this.form.id ? "/address/update" : "/address/add",
            method: this.form.id ? "PUT" : "POST",
            data: this.form,
          }).then((res) => {
            if (res.code === "200") {
              this.$message.success("保存成功");
              this.loadAddress(1);
              this.formVisible = false;
            } else {
              this.$message.error(res.msg);
            }
          });
        }
      });
    },
    loadAddress(pageNum) {
      if (pageNum) this.pageNum = pageNum;
      this.$request
        .get("/address/selectPage", {
          params: {
            pageNum: this.pageNum,
            pageSize: this.pageSize,
          },
        })
        .then((res) => {
          if (res.code === "200") {
            this.addressData = res.data?.list;
            this.total = res.data?.total;
          } else {
            this.$message.error(res.msg);
          }
        });
    },
    del(id) {
      this.$request.delete("/address/delete/" + id).then((res) => {
        if (res.code === "200") {
          this.$message.success("删除成功");
          this.loadAddress(1);
        } else {
          this.$message.error(res.msg);
        }
      });
    },
    handleCurrentChange(pageNum) {
      this.loadAddress(pageNum);
    },
  },
};
</script>

<style scoped>
.main-content {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  background-color: #f0f2f5;
}

.container {
  width: 90%;
  max-width: 1200px;
  background-color: white;
  border-radius: 20px;
  padding: 20px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
}

.header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
}

.title {
  font-size: 24px;
  font-weight: bold;
  color: #333;
}

.add-button {
  background-color: #409eff;
  color: white;
  border: none;
}

.address-list {
  margin-bottom: 20px;
}

.pagination {
  display: flex;
  justify-content: center;
  margin-top: 40px;
}

.el-dialog .address-form {
  padding-right: 50px;
}

.dialog-footer {
  text-align: right;
}
</style>
