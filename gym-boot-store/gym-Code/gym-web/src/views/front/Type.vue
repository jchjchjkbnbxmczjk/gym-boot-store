<template>
  <div class="main-content">
    <div class="container">
      <div class="header">
        <h1>{{ typeData.name }}</h1>
      </div>
      <div class="content">
        <div class="goods-list">
          <el-row :gutter="20">
            <el-col :span="6" v-for="item in paginatedGoods" :key="item.id" class="goods-item">
              <img @click="navTo('/front/detail?id=' + item.id)" :src="item.img" alt="" class="product-img">
              <div class="product-name">{{ item.name }}</div>
              <div class="product-price">￥ {{ item.price }} / {{ item.unit }}</div>
            </el-col>
          </el-row>
          <el-pagination layout="prev, pager, next" :total="goodsData.length" :page-size="pageSize"
            @current-change="handlePageChange" class="pagination"></el-pagination>
        </div>
        <div class="recommend-section">
          <h2>猜你喜欢</h2>
          <div v-for="item in recommendData" :key="item.id" class="recommend-item">
            <img @click="navTo('/front/detail?id=' + item.id)" :src="item.img" alt="" class="recommend-img">
            <div class="recommend-name">{{ item.name }}</div>
            <div class="recommend-price">￥ {{ item.price }} / {{ item.unit }}</div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  data() {
    let typeId = this.$route.query.id;
    return {
      user: JSON.parse(localStorage.getItem('xm-user') || '{}'),
      typeId: typeId,
      goodsData: [],
      recommendData: [],
      typeData: {},
      searchQuery: '',
      currentPage: 1,
      pageSize: 8
    };
  },
  computed: {
    paginatedGoods() {
      const start = (this.currentPage - 1) * this.pageSize;
      return this.goodsData.slice(start, start + this.pageSize);
    }
  },
  mounted() {
    this.loadGoods();
    this.loadType();
    this.loadRecommend();
  },
  methods: {
    loadRecommend() {
      this.$request.get('/goods/recommend').then(res => {
        if (res.code === '200') {
          this.recommendData = res.data;
        } else {
          this.$message.error(res.msg);
        }
      });
    },
    loadType() {
      this.$request.get('/type/selectById/' + this.typeId).then(res => {
        if (res.code === '200') {
          this.typeData = res.data;
        } else {
          this.$message.error(res.msg);
        }
      });
    },
    loadGoods() {
      this.$request.get('/goods/selectByTypeId?id=' + this.typeId + '&query=' + this.searchQuery).then(res => {
        if (res.code === '200') {
          this.goodsData = res.data;
        } else {
          this.$message.error(res.msg);
        }
      });
    },
    handlePageChange(page) {
      this.currentPage = page;
    },
    navTo(url) {
      location.href = url;
    }
  }
};
</script>

<style scoped>
.main-content {
  background-color: #f5f5f5;
  min-height: 100vh;
  padding: 20px;
}

.container {
  max-width: 1200px;
  margin: 0 auto;
  background-color: white;
  border-radius: 20px;
  padding: 20px;
}

.header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  border-bottom: 1px solid #cccccc;
  padding-bottom: 20px;
  margin-bottom: 20px;
}

.header h1 {
  font-size: 24px;
  color: #000000;
}

.search-input {
  width: 300px;
}

.content {
  display: flex;
}

.goods-list {
  flex: 3;
}

.goods-item {
  margin-bottom: 20px;
}

.product-img {
  width: 100%;
  height: 175px;
  border-radius: 10px;
  border: 1px solid #cccccc;
}

.product-name {
  margin-top: 10px;
  font-weight: 500;
  font-size: 16px;
  color: #000000;
  text-overflow: ellipsis;
  overflow: hidden;
  white-space: nowrap;
}

.product-price {
  margin-top: 5px;
  font-size: 20px;
  color: #ff5000;
}

.pagination {
  text-align: center;
  margin-top: 20px;
}

.recommend-section {
  flex: 1;
  padding-left: 20px;
  border-left: 1px solid #cccccc;
}

.recommend-section h2 {
  font-size: 18px;
  color: #000000;
  margin-bottom: 20px;
}

.recommend-item {
  margin-bottom: 20px;
}

.recommend-img {
  width: 100%;
  height: 100px;
  border-radius: 10px;
  border: 1px solid #cccccc;
}

.recommend-name {
  margin-top: 10px;
  font-weight: 500;
  font-size: 16px;
  color: #000000;
  text-overflow: ellipsis;
  overflow: hidden;
  white-space: nowrap;
}

.recommend-price {
  margin-top: 5px;
  font-size: 18px;
  color: #ff5000;
}
</style>
