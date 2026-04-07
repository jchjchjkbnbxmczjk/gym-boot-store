<template>
  <div class="main-container">
    <div class="search-bar">
      <el-input placeholder="请输入订单编号" v-model="orderId" clearable class="search-input"></el-input>
      <el-button type="primary" @click="load(1)" class="search-button">查询</el-button>
      <el-button @click="reset" class="reset-button">重置</el-button>
    </div>

    <div class="operations-bar">
      <el-button type="danger" @click="delBatch" class="operation-button">批量删除</el-button>
    </div>

    <div class="table-container">
      <el-table :data="tableData" stripe @selection-change="handleSelectionChange">
        <el-table-column type="selection" width="55" align="center"></el-table-column>
        <el-table-column prop="id" label="序号" width="80" align="center" sortable></el-table-column>
        <el-table-column label="商品图片">
          <template v-slot="scope">
            <el-image style="width: 60px; height: 60px; border-radius: 5px" v-if="scope.row.goodsImg"
              :src="scope.row.goodsImg" :preview-src-list="[scope.row.goodsImg]"></el-image>
          </template>
        </el-table-column>
        <el-table-column prop="orderId" label="订单编号"></el-table-column>
        <el-table-column prop="goodsName" label="商品名称" show-overflow-tooltip></el-table-column>
        <el-table-column prop="goodsPrice" label="商品单价" show-overflow-tooltip>
          <template v-slot="scope">
            {{ scope.row.goodsPrice }} / {{ scope.row.goodsUnit }}
          </template>
        </el-table-column>
        <el-table-column prop="num" label="商品数量" show-overflow-tooltip></el-table-column>
        <el-table-column prop="price" label="订单总价" show-overflow-tooltip></el-table-column>
        <el-table-column prop="businessName" label="所属店铺" show-overflow-tooltip></el-table-column>
        <el-table-column prop="username" label="收货人" show-overflow-tooltip></el-table-column>
        <el-table-column prop="useraddress" label="收货地址" show-overflow-tooltip></el-table-column>
        <el-table-column prop="phone" label="联系电话" show-overflow-tooltip></el-table-column>
        <el-table-column prop="status" label="订单状态" show-overflow-tooltip></el-table-column>
        <el-table-column label="操作" width="180" align="center">
          <template v-slot="scope">
            <el-button plain type="primary" size="mini" v-if="scope.row.status === '待发货'"
              @click="updateStatusAndDelete(scope.row, '待收货')">发货</el-button>
            <el-button plain type="primary" size="mini" v-if="scope.row.status === '退货中'"
              @click="updateStatusAndDelete(scope.row, '已退货')">同意退货</el-button>
            <el-button plain type="primary" size="mini" v-if="scope.row.status === '换货中'"
              @click="updateStatusAndDelete(scope.row, '待收货')">同意换货</el-button>
            <el-button plain type="danger" size="mini" @click="del(scope.row.id)">删除</el-button>
          </template>
        </el-table-column>
      </el-table>

      <div class="pagination">
        <el-pagination background @current-change="handleCurrentChange" :current-page="pageNum"
          :page-sizes="[5, 10, 20]" :page-size="pageSize" layout="total, prev, pager, next"
          :total="total"></el-pagination>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: "OrderManagement",
  data() {
    return {
      tableData: [
        {
          id: 1,
          orderId: 'ORD123456',
          goodsImg: '/assets/files/8主题图片.png',
          goodsName: '商品A',
          goodsPrice: 100,
          goodsUnit: '个',
          num: 2,
          price: 200,
          businessName: '店铺A',
          username: '张三',
          useraddress: '北京市朝阳区XXX路',
          phone: '13800000000',
          status: '待发货'
        },
        {
          id: 2,
          orderId: 'ORD123457',
          goodsImg: '/assets/files/8主题图片.png',
          goodsName: '商品B',
          goodsPrice: 50,
          goodsUnit: '个',
          num: 1,
          price: 50,
          businessName: '店铺B',
          username: '李四',
          useraddress: '上海市浦东新区XXX路',
          phone: '13900000001',
          status: '退货中'
        },
        {
          id: 3,
          orderId: 'ORD123458',
          goodsImg: '/assets/files/10主题图片.png',
          goodsName: '商品C',
          goodsPrice: 200,
          goodsUnit: '个',
          num: 3,
          price: 600,
          businessName: '店铺C',
          username: '王五',
          useraddress: '广州市天河区XXX路',
          phone: '13700000002',
          status: '换货中'
        }
      ], // 所有的数据
      pageNum: 1, // 当前的页码
      pageSize: 10, // 每页显示的个数
      total: 0,
      orderId: null,
      form: {},
      user: JSON.parse(localStorage.getItem('xm-user') || '{}'),
      ids: []
    }
  },
  // created() {
  //   this.load(1)
  // },

  methods: {
    // 从localStorage加载数据
    loadLocalData() {
      const data = JSON.parse(localStorage.getItem('orders') || '[]');
      this.total = data.length; // 总条数
      return data;
    },

    // 保存数据到localStorage
    saveDataToLocalStorage() {
      localStorage.setItem('orders', JSON.stringify(this.tableData));
    },

    // 删除单个订单
    del(id) {
      this.$confirm('您确定删除该订单吗？', '确认删除', { type: 'warning' }).then(() => {
        this.tableData = this.tableData.filter(order => order.id !== id); // 删除选中的数据
        this.saveDataToLocalStorage(); // 更新localStorage中的数据
        this.$message.success('删除成功');
      }).catch(() => { });
    },

    // 处理批量删除
    delBatch() {
      if (!this.ids.length) {
        this.$message.warning('请选择数据');
        return;
      }
      this.$confirm('您确定批量删除这些数据吗？', '确认删除', { type: 'warning' }).then(() => {
        this.tableData = this.tableData.filter(order => !this.ids.includes(order.id)); // 删除选中的数据
        this.saveDataToLocalStorage(); // 更新localStorage中的数据
        this.$message.success('批量删除成功');
      }).catch(() => { });
    },

    // 处理选中行的变化
    handleSelectionChange(rows) {
      this.ids = rows.map(row => row.id); // 获取选中的id
    },

    // 查询功能，按照订单编号过滤
    load(pageNum) {
      if (pageNum) this.pageNum = pageNum;
      let filteredData = this.tableData;
      if (this.orderId) {
        filteredData = this.tableData.filter(order => order.orderId.includes(this.orderId)); // 根据订单编号过滤
      }
      this.total = filteredData.length; // 更新总数
      this.tableData = filteredData.slice((this.pageNum - 1) * this.pageSize, this.pageNum * this.pageSize); // 分页展示
    },

    // 重置查询条件
    reset() {
      this.orderId = null;
      this.load(1);
    },

    // 分页切换
    handleCurrentChange(pageNum) {
      this.load(pageNum);
    },

    // 更新订单状态并删除
    updateStatusAndDelete(row, status) {
      row.status = status; // 更新状态
      this.saveDataToLocalStorage(); // 保存到localStorage
      this.$message.success('状态更新成功');


    }
  }
  //   save() { // 保存按钮触发的逻辑 它会触发新增或者更新
  //     this.$request({
  //       url: this.form.id ? '/orders/update' : '/orders/add',
  //       method: this.form.id ? 'PUT' : 'POST',
  //       data: this.form
  //     }).then(res => {
  //       if (res.code === '200') { // 表示成功保存
  //         this.$message.success('保存成功')
  //         this.load(1)
  //         this.fromVisible = false
  //       } else {
  //         this.$message.error(res.msg) // 弹出错误的信息
  //       }
  //     })
  //   },
  //   del(id) { // 单个删除
  //     this.$confirm('您确定删除吗？', '确认删除', { type: "warning" }).then(response => {
  //       this.$request.delete('/orders/delete/' + id).then(res => {
  //         if (res.code === '200') { // 表示操作成功
  //           this.$message.success('操作成功')
  //           this.load(1)
  //         } else {
  //           this.$message.error(res.msg) // 弹出错误的信息
  //         }
  //       })
  //     }).catch(() => { })
  //   },
  //   handleSelectionChange(rows) { // 当前选中的所有的行数据
  //     this.ids = rows.map(v => v.id) // [1,2]
  //   },
  //   delBatch() { // 批量删除
  //     if (!this.ids.length) {
  //       this.$message.warning('请选择数据')
  //       return
  //     }
  //     this.$confirm('您确定批量删除这些数据吗？', '确认删除', { type: "warning" }).then(response => {
  //       this.$request.delete('/orders/delete/batch', { data: this.ids }).then(res => {
  //         if (res.code === '200') { // 表示操作成功
  //           this.$message.success('操作成功')
  //           this.load(1)
  //         } else {
  //           this.$message.error(res.msg) // 弹出错误的信息
  //         }
  //       })
  //     }).catch(() => { })
  //   },
  //   load(pageNum) { // 分页查询
  //     if (pageNum) this.pageNum = pageNum
  //     this.$request.get('/orders/selectPage', {
  //       params: {
  //         pageNum: this.pageNum,
  //         pageSize: this.pageSize,
  //         orderId: this.orderId,
  //       }
  //     }).then(res => {
  //       if (res.code === '200') {
  //         this.tableData = res.data?.list
  //         this.total = res.data?.total
  //       } else {
  //         this.$message.error(res.msg)
  //       }
  //     })
  //   },
  //   reset() {
  //     this.orderId = null
  //     this.load(1)
  //   },
  //   handleCurrentChange(pageNum) {
  //     this.load(pageNum)
  //   },
  //   handleAvatarSuccess(response, file, fileList) {
  //     this.form.img = response.data
  //   },
  //   updateStatus(row, status) {
  //     this.form = row;
  //     this.form.status = status
  //     this.save()
  //   }
}

</script>

<style scoped>
.main-container {
  padding: 20px;
  background-color: #f5f5f5;
  display: flex;
  flex-direction: column;
  align-items: center;
}

.search-bar {
  display: flex;
  align-items: center;
  margin-bottom: 20px;
}

.search-input {
  width: 300px;
}

.search-button {
  margin-left: 10px;
}

.reset-button {
  margin-left: 10px;
}

.operations-bar {
  display: flex;
  justify-content: flex-start;
  width: 100%;
  margin-bottom: 20px;
}

.operation-button {
  margin-right: 10px;
}

.table-container {
  width: 100%;
  background-color: #ffffff;
  padding: 20px;
  border-radius: 10px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
}

.pagination {
  margin-top: 20px;
  display: flex;
  justify-content: center;
}
</style>
