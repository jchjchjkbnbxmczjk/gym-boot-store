<template>
  <div>
    <div class="search">
      <el-input placeholder="请输入评论内容" style="width: 200px" v-model="content"></el-input>
      <el-button type="info" plain style="margin-left: 10px" @click="load(1)">查询</el-button>
      <el-button type="warning" plain style="margin-left: 10px" @click="reset">重置</el-button>
    </div>

    <div class="operation">
      <el-button type="danger" plain @click="delBatch">批量删除</el-button>
    </div>

    <div class="table">
      <el-table :data="tableData" stripe @selection-change="handleSelectionChange">
        <el-table-column type="selection" width="55" align="center"></el-table-column>
        <el-table-column prop="id" label="序号" width="80" align="center" sortable></el-table-column>
        <el-table-column prop="goodsName" label="商品名称" show-overflow-tooltip></el-table-column>
        <el-table-column prop="content" label="评论内容" show-overflow-tooltip></el-table-column>
        <el-table-column prop="userName" label="评论用户" show-overflow-tooltip></el-table-column>
        <el-table-column prop="time" label="评论时间" show-overflow-tooltip></el-table-column>
        <el-table-column prop="businessName" label="商户" show-overflow-tooltip></el-table-column>
        <el-table-column prop="goodsName" label="商品" show-overflow-tooltip></el-table-column>
        <el-table-column label="操作" width="180" align="center">
          <template v-slot="scope">
            <el-button plain type="primary" size="mini" v-if="scope.row.status === '待发货'"
              @click="updateStatus(scope.row, '待收货')">发货</el-button>
            <el-button plain type="danger" size="mini" @click=del(scope.row.id)>删除</el-button>
          </template>
        </el-table-column>
      </el-table>

      <div class="pagination">
        <el-pagination background @current-change="handleCurrentChange" :current-page="pageNum"
          :page-sizes="[5, 10, 20]" :page-size="pageSize" layout="total, prev, pager, next" :total="total">
        </el-pagination>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: "Notice",
  data() {
    return {
      tableData: [
        {
          id: 1,
          goodsName: "篮球",
          content: "这个商品非常好，质量不错。",
          userName: "123",
          time: "2024-12-16 08:30:00",
          businessName: "篮球"
        },
        {
          id: 2,
          goodsName: "足球",
          content: "物超所值，值得购买。",
          userName: "qqq",
          time: "2024-12-16 09:00:00",
          businessName: "足球"
        },
        {
          id: 3,
          goodsName: "商品C",
          content: "还不错，就是有点小瑕疵。",
          userName: "用户3",
          time: "2024-12-16 09:30:00",
          businessName: "商户3"
        },
      ],  // 所有的数据
      pageNum: 1,   // 当前的页码
      pageSize: 10,  // 每页显示的个数
      total: 0,
      content: null,
      form: {},
      user: JSON.parse(localStorage.getItem('xm-user') || '{}'),
      ids: []
    }
  },
  // created() {
  //   this.load(10)
  // },
  methods: {
    // save() {   // 保存按钮触发的逻辑  它会触发新增或者更新
    //   this.$request({
    //     url: this.form.id ? '/comment/update' : '/comment/add',
    //     method: this.form.id ? 'PUT' : 'POST',
    //     data: this.form
    //   }).then(res => {
    //     if (res.code === '200') {  // 表示成功保存
    //       this.$message.success('保存成功')
    //       this.load(1)
    //       this.fromVisible = false
    //     } else {
    //       this.$message.error(res.msg)  // 弹出错误的信息
    //     }
    //   })
    // },
    // del(id) {   // 单个删除
    //   this.$confirm('您确定删除吗？', '确认删除', { type: "warning" }).then(response => {
    //     this.$request.delete('/comment/delete/' + id).then(res => {
    //       if (res.code === '200') {   // 表示操作成功
    //         this.$message.success('操作成功')
    //         this.load(1)
    //       } else {
    //         this.$message.error(res.msg)  // 弹出错误的信息
    //       }
    //     })
    //   }).catch(() => {
    //   })
    // },
    // 删除单个评论
    del(id) {
      this.$confirm('您确定删除吗？', '确认删除', { type: "warning" }).then(() => {
        // 从tableData中删除对应id的数据
        this.tableData = this.tableData.filter(item => item.id !== id);
        this.$message.success('删除成功');
        // 更新本地存储中的数据
        localStorage.setItem('tableData', JSON.stringify(this.tableData));
        this.load(1);
      }).catch(() => { });
    },
    handleSelectionChange(rows) {   // 当前选中的所有的行数据
      this.ids = rows.map(v => v.id)   //  [1,2]
    },
    // delBatch() {   // 批量删除
    //   if (!this.ids.length) {
    //     this.$message.warning('请选择数据')
    //     return
    //   }
    //   this.$confirm('您确定批量删除这些数据吗？', '确认删除', { type: "warning" }).then(response => {
    //     this.$request.delete('/comment/delete/batch', { data: this.ids }).then(res => {
    //       if (res.code === '200') {   // 表示操作成功
    //         this.$message.success('操作成功')
    //         this.load(1)
    //       } else {
    //         this.$message.error(res.msg)  // 弹出错误的信息
    //       }
    //     })
    //   }).catch(() => {
    //   })
    // },
    delBatch() {
      if (!this.ids.length) {
        this.$message.warning('请选择数据');
        return;
      }

      this.$confirm('您确定批量删除这些数据吗？', '确认删除', { type: "warning" }).then(() => {
        // 从tableData中删除选中的评论
        this.tableData = this.tableData.filter(item => !this.ids.includes(item.id));
        this.$message.success('操作成功');
        // 更新本地存储中的数据
        localStorage.setItem('tableData', JSON.stringify(this.tableData));
        this.load(1);
      }).catch(() => { });
    },
    // load(pageNum) {  // 分页查询
    //   if (pageNum) this.pageNum = pageNum
    //   this.$request.get('/comment/selectPage', {
    //     params: {
    //       pageNum: this.pageNum,
    //       pageSize: this.pageSize,
    //       content: this.content,
    //     }
    //   }).then(res => {
    //     if (res.code === '200') {
    //       this.tableData = res.data?.list
    //       this.total = res.data?.total
    //     } else {
    //       this.$message.error(res.msg)
    //     }
    //   })
    // },
    // 分页查询
    load(pageNum) {
      if (pageNum) this.pageNum = pageNum;
      // 过滤评论内容
      let filteredData = this.tableData.filter(item => {
        if (!this.content) return true;
        return item.content.includes(this.content);
      });

      // 更新当前页面的数据和总数
      this.total = filteredData.length;
      this.tableData = filteredData.slice((this.pageNum - 1) * this.pageSize, this.pageNum * this.pageSize);
    },

    reset() {
      this.content = null
      this.load(1)
    },
    handleCurrentChange(pageNum) {
      this.load(pageNum)
    },
    handleAvatarSuccess(response, file, fileList) {
      this.form.img = response.data
    },
    updateStatus(row, status) {
      this.form = row;
      this.form.status = status
      this.save()
    }
  }
}
</script>

<style scoped></style>
