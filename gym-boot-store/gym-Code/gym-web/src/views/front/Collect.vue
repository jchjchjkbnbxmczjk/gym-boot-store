<template>
  <div class="main-content">
    <div class="container">
      <div class="title">我的收藏</div>
      <div class="collect-list">
        <div class="collect-item" v-for="item in collectData" :key="item.id">
          <div class="collect-image">
            <img :src="item.goodsImg" alt="商品图片" class="collect-img" />
          </div>
          <div class="collect-details">
            <div class="collect-name">{{ item.goodsName }}</div>
            <div class="collect-shop">店铺：{{ item.businessName }}</div>
            <div class="collect-price">价格：￥{{ item.goodsPrice }}</div>
            <el-button type="text" @click="del(item.id)" class="collect-remove">移除收藏</el-button>
          </div>
        </div>
        <div v-if="collectData.length === 0" class="empty-collect">暂无收藏商品</div>
      </div>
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
  data() {
    return {
      user: JSON.parse(localStorage.getItem("xm-user") || "{}"),
      collectData: [],
      pageNum: 1, // 当前的页码
      pageSize: 10, // 每页显示的个数
      total: 0,
    };
  },
  mounted() {
    this.loadCollect(1);
  },
  methods: {
    loadCollect(pageNum) {
      if (pageNum) this.pageNum = pageNum;
      this.$request
        .get("/collect/selectPage", {
          params: {
            pageNum: this.pageNum,
            pageSize: this.pageSize,
          },
        })
        .then((res) => {
          if (res.code === "200") {
            this.collectData = res.data?.list;
            this.total = res.data?.total;
          } else {
            this.$message.error(res.msg);
          }
        });
    },
    navTo(url) {
      location.href = url;
    },
    del(id) {
      this.$request.delete("/collect/delete/" + id).then((res) => {
        if (res.code === "200") {
          this.$message.success("移除成功");
          this.loadCollect(1);
        } else {
          this.$message.error(res.msg);
        }
      });
    },
    handleCurrentChange(pageNum) {
      this.loadCollect(pageNum);
    },
  },
};
</script>

<style scoped>
.main-content {
  display: flex;
  justify-content: center;
}

.container {
  width: 80%;
  background-color: #f0f2f5;
  margin: 30px auto;
  border-radius: 10px;
  padding: 20px;
}

.title {
  font-size: 24px;
  color: #333;
  text-align: center;
  margin-bottom: 20px;
}

.collect-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 20px;
}

.collect-item {
  background-color: #ffffff;
  border-radius: 8px;
  padding: 15px;
  display: flex;
  justify-content: space-between;
  align-items: center;
  box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
}

.collect-image {
  width: 80px;
  height: 60px;
  overflow: hidden;
  border-radius: 5px;
}

.collect-img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.collect-details {
  flex: 1;
  padding-left: 15px;
}

.collect-name {
  font-size: 18px;
  color: #333;
  margin-bottom: 8px;
}

.collect-shop {
  font-size: 14px;
  color: #666;
  margin-bottom: 5px;
}

.collect-price {
  font-size: 16px;
  color: #ff4500;
}

.collect-remove {
  font-size: 14px;
  color: #ff0000;
  margin-top: 10px;
}

.empty-collect {
  text-align: center;
  font-size: 18px;
  color: #666;
  margin-top: 20px;
}

.pagination {
  margin-top: 40px;
  /* 调整上边距为40px */
  text-align: center;
}
</style>
