<template>
  <div class="product-detail-container">
    <div class="product-detail-card">
      <div class="product-detail-header">
        <img :src="goodsData.img" alt="商品图片" class="product-detail-img">
        <div class="product-detail-info">
          <div class="product-detail-title">{{ goodsData.name }}</div>
          <div class="product-detail-sales">销量：{{ goodsData.count }}</div>
          <div class="product-detail-price">疯抢价：<span class="price">{{ goodsData.price }} / {{ goodsData.unit }}</span>
          </div>
          <div class="button-container">
            <el-button type="primary" @click="addCart" class="action-button">购物车</el-button>
            <el-button type="primary" @click="collect" class="action-button">收藏</el-button>
          </div>
          <div class="product-detail-business">
            商家：<a href="#" @click="navTo('/front/business?id=' + goodsData.businessId)">{{ goodsData.businessName }}</a>
          </div>
          <div class="product-detail-category">
            分类：<a href="#" @click="navTo('/front/type?id=' + goodsData.typeId)">{{ goodsData.typeName }}</a>
          </div>
        </div>
      </div>
      <div class="product-detail-tabs">
        <el-tabs v-model="activeName" @tab-click="handleClick">
          <el-tab-pane label="宝贝详情" name="first">
            <div class="product-detail-description" v-html="goodsData.description"></div>
          </el-tab-pane>
          <el-tab-pane label="宝贝评价" name="second">
            <div class="product-detail-comments">
              <div class="comment-item" v-for="item in commentData" :key="item.id">
                <div class="comment-user">
                  <img :src="item.userAvatar" alt="用户头像" class="comment-avatar">
                  <div class="comment-info">
                    <div class="comment-username">{{ item.userName }}</div>
                    <div class="comment-time">{{ item.time }}</div>
                  </div>
                </div>
                <div class="comment-content">{{ item.content }}</div>
              </div>
            </div>
          </el-tab-pane>
        </el-tabs>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: "ProductDetail",
  data() {
    return {
      user: JSON.parse(localStorage.getItem('xm-user') || '{}'),
      goodsId: this.$route.query.id,
      goodsData: {},
      activeName: 'first',
      commentData: []
    };
  },
  mounted() {
    this.loadGoods();
    this.loadComments();
  },
  methods: {
    loadGoods() {
      this.$request.get('/goods/selectById?id=' + this.goodsId).then(res => {
        if (res.code === '200') {
          this.goodsData = res.data;
        } else {
          this.$message.error(res.msg);
        }
      });
    },
    loadComments() {
      this.$request.get('/comment/selectByGoodsId?id=' + this.goodsId).then(res => {
        if (res.code === '200') {
          this.commentData = res.data;
        } else {
          this.$message.error(res.msg);
        }
      });
    },
    handleClick(tab, event) {
      this.activeName = tab.name;
    },
    collect() {
      let data = {
        userId: this.user.id,
        businessId: this.goodsData.businessId,
        goodsId: this.goodsId
      };
      this.$request.post('/collect/add', data).then(res => {
        if (res.code === '200') {
          this.$message.success('收藏成功');
        } else {
          this.$message.error(res.msg);
        }
      });
    },
    addCart() {
      let data = {
        num: 1,
        userId: this.user.id,
        goodsId: this.goodsId,
        businessId: this.goodsData.businessId
      };
      if (this.goodsData.goodNumber < 1) {
        this.$message.error("商品库存不足");
      } else {
        this.$request.post('/cart/add', data).then(res => {
          if (res.code === '200') {
            this.$message.success('成功添加到购物车');
          } else {
            this.$message.error(res.msg);
          }
        });
      }
    },
    navTo(url) {
      location.href = url;
    }
  }
};
</script>

<style scoped>
.product-detail-container {
  display: flex;
  justify-content: center;
  align-items: center;
  height: 100vh;
  background-color: #f5f5f5;
}

.product-detail-card {
  width: 80%;
  background-color: white;
  border-radius: 20px;
  box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
}

.product-detail-header {
  display: flex;
  padding: 20px;
}

.product-detail-img {
  width: 100%;
  height: auto;
  max-height: 400px;
  object-fit: cover;
  border-radius: 20px;
}

.product-detail-info {
  flex: 1;
  padding-left: 20px;
}

.product-detail-title {
  font-size: 24px;
  font-weight: 900;
  overflow: hidden;
  text-overflow: ellipsis;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  margin-bottom: 10px;
}

.product-detail-sales {
  color: #666666;
  margin-top: 5px;
}

.product-detail-price {
  color: red;
  margin-top: 15px;
}

.price {
  font-size: 20px;
}

.button-container {
  display: flex;
  justify-content: space-between;
  margin-top: 20px;
  /* 间距调整 */
}

.action-button {
  width: calc(50% - 10px);
  /* 使按钮占据父容器的一半宽度，并留出间距 */
}

.product-detail-business,
.product-detail-category {
  color: #666666;
  margin-top: 20px;
}

.product-detail-tabs {
  padding: 20px;
}

.product-detail-description {
  padding: 10px 20px;
}

.product-detail-comments {
  margin-top: 20px;
}

.comment-item {
  border-bottom: 1px solid #eeeeee;
  padding: 15px 0;
}

.comment-user {
  display: flex;
  align-items: center;
  margin-bottom: 10px;
}

.comment-avatar {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  margin-right: 10px;
}

.comment-info {
  flex: 1;
}

.comment-username {
  font-weight: 700;
  font-size: 17px;
  color: #000000;
}

.comment-time {
  color: #7a7a7a;
}

.comment-content {
  font-size: 16px;
  margin-top: 10px;
}
</style>
