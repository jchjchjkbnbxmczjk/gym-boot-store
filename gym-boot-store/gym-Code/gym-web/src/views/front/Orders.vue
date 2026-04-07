<template>
  <div class="main-content">
    <div class="container">
      <div class="header">
        <h2 class="title">我的订单（{{ ordersData.length }} 个）</h2>
      </div>
      <div class="order-list">
        <div class="order-item" v-for="order in ordersData" :key="order.id">
          <div class="order-header">
            <div class="order-info">
              <div class="order-id">订单编号：{{ order.orderId }}</div>
              <div class="order-status">{{ order.status }}</div>
            </div>
            <el-button type="danger" size="mini" plain @click="del(order.id)">删除订单</el-button>
          </div>
          <div class="order-content">
            <div class="order-image">
              <el-image :src="order.goodsImg" class="order-img" :preview-src-list="[order.goodsImg]"></el-image>
            </div>
            <div class="order-details">
              <div class="order-name"><a :href="'/front/detail?id=' + order.goodsId">{{ order.goodsName }}</a></div>
              <div class="order-shop"><a :href="'/front/business?id=' + order.businessId">{{ order.businessName }}</a>
              </div>
              <div class="order-price">价格：￥{{ order.goodsPrice }} / {{ order.goodsUnit }}</div>
              <div class="order-quantity">数量：{{ order.num }}</div>
              <div class="order-total">总价：￥{{ order.price }}</div>
              <div class="order-receiver">收货人：{{ order.username }}</div>
              <div class="order-address">收货地址：{{ order.useraddress }}</div>
              <div class="order-phone">联系电话：{{ order.phone }}</div>
            </div>
          </div>
          <div class="order-actions">
            <el-button v-if="order.status === '待收货'" type="primary" size="mini" plain
              @click="updateStatus(order, '已完成')">确认收货</el-button>
            <el-button v-if="order.status === '已完成'" type="info" size="mini" plain
              @click="returnOfGood(order)">退换货</el-button>
            <el-button v-if="order.status === '已完成' || order.status === '已评价'" type="primary" size="mini" plain
              @click="addComment(order)">评价</el-button>
            <el-button v-if="order.status === '待发货'" type="warning" size="mini" plain
              @click="delOrder(order, '已取消')">取消订单</el-button>
            <el-button v-if="order.status === '退货中'" type="warning" size="mini" plain
              @click="delOrders(order, '已完成')">取消退货</el-button>
            <el-button v-if="order.status === '换货中'" type="warning" size="mini" plain
              @click="delOrderss(order, '已完成')">取消换货</el-button>
          </div>
        </div>
      </div>
      <div class="pagination">
        <el-pagination background @current-change="handleCurrentChange" :current-page="pageNum"
          :page-sizes="[5, 10, 20]" :page-size="pageSize" layout="total, prev, pager, next"
          :total="total"></el-pagination>
      </div>
    </div>

    <!-- 评论弹窗 -->
    <el-dialog title="请输入评价内容" :visible.sync="fromVisible" width="40%" :close-on-click-modal="false" destroy-on-close>
      <el-form :model="form" label-width="100px" style="padding-right: 50px" :rules="rules" ref="formRef">
        <el-form-item label="评价内容" prop="content">
          <el-input type="textarea" v-model="form.content" placeholder="请输入评价内容"></el-input>
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button @click="fromVisible = false">取消</el-button>
        <el-button type="primary" @click="save">确定</el-button>
      </div>
    </el-dialog>
    <!-- 退换货弹窗 -->
    <el-dialog title="退货/换货" :visible.sync="returnOfGoods" width="40%" :close-on-click-modal="false" destroy-on-close>
      <el-form :model="goodsForm" label-width="100px" style="padding-right: 50px" :rules="rules" ref="formRef">
        <el-form-item label="请选择类型">
          <el-select v-model="goodsForm.status" placeholder="请选择要操作的类型">
            <el-option label="换货" value="换货中"></el-option>
            <el-option label="退货" value="退货中"></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="退换货内容">
          <el-input type="textarea" v-model="goodsForm.region"></el-input>
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button @click="updateGood">取消</el-button>
        <el-button type="primary" @click="updateGoods">确定</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
export default {
  data() {
    return {
      user: JSON.parse(localStorage.getItem('xm-user') || '{}'),
      ordersData: [],
      pageNum: 1,   // 当前的页码
      pageSize: 10,  // 每页显示的个数
      total: 0,
      form: {},
      fromVisible: false,
      returnOfGoods: false,
      goodsForm: {},
    }
  },
  // mounted() {
  //   this.loadOrders(1);
  // },
  methods: {
    loadOrders(pageNum) {
      if (pageNum) this.pageNum = pageNum;
      this.$request.get('/orders/selectPage', {
        params: {
          pageNum: this.pageNum,
          pageSize: this.pageSize,
        }
      }).then(res => {
        if (res.code === '200') {
          this.ordersData = res.data?.list;
          this.total = res.data?.total;
        } else {
          this.$message.error(res.msg);
        }
      })
    },
    navTo(url) {
      location.href = url;
    },
    del(id) {
      this.$request.delete('/orders/delete/' + id).then(res => {
        if (res.code === '200') {
          this.$message.success('删除成功');
          this.loadOrders(1);
        } else {
          this.$message.error(res.msg);
        }
      })
    },
    delOrder(row, status) {
      this.form = row;
      this.form.status = status;
      this.$request.put('/orders/update', this.form).then(res => {
        if (res.code === '200') {
          this.$message.success('取消订单成功');
        } else {
          this.$message.error(res.msg);
        }
      })
    },
    delOrders(row, status) {
      this.form = row;
      this.form.status = status;
      this.$request.put('/orders/update', this.form).then(res => {
        if (res.code === '200') {
          this.$message.success('取消退货成功');
        } else {
          this.$message.error(res.msg);
        }
      })
    },
    delOrderss(row, status) {
      this.form = row;
      this.form.status = status;
      this.$request.put('/orders/update', this.form).then(res => {
        if (res.code === '200') {
          this.$message.success('取消换货成功');
        } else {
          this.$message.error(res.msg);
        }
      })
    },
    handleCurrentChange(pageNum) {
      this.loadOrders(pageNum);
    },
    updateStatus(row, status) {
      this.form = row;
      this.form.status = status;
      this.$request.put('/orders/update', this.form).then(res => {
        if (res.code === '200') {
          this.$message.success('操作成功');
        } else {
          this.$message.error(res.msg);
        }
      })
    },
    addComment(row) {
      this.fromVisible = true;
      this.form = row;
    },
    save() {
      let data = {
        userId: this.user.id,
        businessId: this.form.businessId,
        goodsId: this.form.goodsId,
        content: this.form.content,
      }
      this.$request.post('/comment/add', data).then(res => {
        if (res.code === '200') {
          this.$message.success('评价成功');
          this.fromVisible = false;
          this.updateStatus(this.form, '已评价');
          this.form = {};
        } else {
          this.$message.error(res.msg);
        }
      })
    },
    returnOfGood(row) {
      this.returnOfGoods = true;
      this.goodsForm = row;
      this.goodsForm.status = '';
    },
    updateGood() {
      this.returnOfGoods = false;
      this.goodsForm.status = '已完成';
    },
    updateGoods() {
      let data = {
        userId: this.user.id,
        businessId: this.goodsForm.businessId,
        goodsId: this.goodsForm.goodsId,
        region: this.goodsForm.region,
        status: this.goodsForm.status,
        id: this.goodsForm.id,
        num: this.goodsForm.num
      }
      this.$request.put('/orders/update', data).then(res => {
        if (res.code === '200') {
          this.$message.success(this.goodsForm.status);
          this.returnOfGoods = false;
          this.updateStatus(this.goodsForm, this.goodsForm.status, +'中');
          this.goodsForm = {};
        } else {
          this.$message.error(res.msg);
        }
      })
    }
  }
}
</script>

<style scoped>
.main-content {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  background-color: #f5f5f5;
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

.order-list {
  margin-bottom: 20px;
}

.order-item {
  border-bottom: 1px solid #eaeaea;
  padding: 20px 0;
}

.order-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 10px;
}

.order-info {
  display: flex;
  align-items: center;
}

.order-id {
  font-size: 16px;
  color: #666;
  margin-right: 20px;
}

.order-status {
  font-size: 16px;
  color: #409eff;
}

.order-content {
  display: flex;
  align-items: flex-start;
}

.order-image {
  width: 80px;
  height: 80px;
  margin-right: 20px;
}

.order-img {
  width: 100%;
  height: 100%;
  border-radius: 8px;
  object-fit: cover;
}

.order-details {
  flex: 1;
}

.order-name,
.order-shop,
.order-price,
.order-quantity,
.order-total,
.order-receiver,
.order-address,
.order-phone {
  font-size: 14px;
  color: #333;
  margin-bottom: 8px;
}

.order-actions {
  display: flex;
  align-items: center;
  margin-top: 10px;
}

.order-actions .el-button {
  margin-right: 10px;
}

.pagination {
  display: flex;
  justify-content: center;
  margin-top: 20px;
}
</style>
