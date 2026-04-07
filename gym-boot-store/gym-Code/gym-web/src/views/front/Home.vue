<template>
  <div class="main-content">
    <div class="container">
      <div class="sidebar">
        <div class="user-info" v-if="user && user.name">
          <img @click="navTo('/front/person')" src="@/assets/imgs/touxiang.jpg" alt="" class="avatar">
          <div class="user-name">Hi!{{ user.name || '朋友' }}</div>
        </div>
        <div class="menu">
          <a href="#" @click="navTo('/front/collect')">
            <img src="@/assets/imgs/收藏.png" alt="" class="menu-icon">
            <div>我的收藏</div>
          </a>
          <a href="#" @click="navTo('/front/address')">
            <img src="@/assets/imgs/店铺.png" alt="" class="menu-icon">
            <div>我的地址</div>
          </a>
          <a href="#" @click="navTo('/front/cart')">
            <img src="@/assets/imgs/购物车.png" alt="" class="menu-icon">
            <div>我的购物车</div>
          </a>
          <a href="#" @click="navTo('/front/orders')">
            <img src="@/assets/imgs/订单.png" alt="" class="menu-icon">
            <div>我的订单</div>
          </a>
        </div>
        <div class="notice" v-if="top">
          <i class="el-icon-bell"></i>
          <span class="notice-title">公告：</span>
          <span class="notice-content">{{ top }}</span>
        </div>
      </div>
      <div class="main">
        <div class="section">
          <div class="section-title">主题市场</div>
          <div class="market">
            <div class="market-left">
              <div class="type-item" v-for="item in typeData" :key="item.id">
                <img :src="getZhuti(item.id)" alt="" class="type-icon">
                <div class="type-name"><a href="#" @click="navTo('/front/type?id=' + item.id)">{{ item.name }}</a></div>
              </div>
            </div>
            <div class="market-right">
              <el-carousel height="300px" class="carousel">
                <el-carousel-item v-for="item in carousel_top" :key="item">
                  <img :src="item" alt="" class="carousel-img">
                </el-carousel-item>
              </el-carousel>
              <div class="carousel-row">
                <el-carousel height="150px" class="carousel">
                  <el-carousel-item v-for="item in carousel_left" :key="item">
                    <img :src="item" alt="" class="carousel-img">
                  </el-carousel-item>
                </el-carousel>
                <el-carousel height="150px" class="carousel">
                  <el-carousel-item v-for="item in carousel_right" :key="item">
                    <img :src="item" alt="" class="carousel-img">
                  </el-carousel-item>
                </el-carousel>
              </div>
            </div>
          </div>
        </div>
        <div class="section">
          <div class="section-title">热卖商品</div>
          <div class="products">
            <el-row :gutter="20">
              <el-col :span="6" v-for="item in goodsData" :key="item.id">
                <img @click="'/front/detail?id=' + item.id" :src="getImageSrc(item.id)" alt="" class="product-img">
                <div class="product-name">{{ item.name }}</div>
                <div class="product-price">￥ {{ item.price }} / {{ item.unit }}</div>
              </el-col>
            </el-row>
          </div>
        </div>
        <div class="section">
          <div class="section-title">猜你喜欢</div>
          <div class="products">
            <el-row :gutter="20">
              <el-col :span="6" v-for="item in recommendData" :key="item.id">
                <img @click="navTo('/front/detail?id=' + item.id)" :src="item.img" alt="" class="product-img">
                <div class="product-name">{{ item.name }}</div>
                <div class="product-price">￥ {{ item.price }} / {{ item.unit }}</div>
              </el-col>
            </el-row>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  data() {
    let user = null;
    try {
      user = JSON.parse(localStorage.getItem('xm-user'));
      if (!user || typeof user !== 'object') {
        user = { avatar: '', name: '朋友' };
      }
    } catch (e) {
      user = { avatar: '', name: '朋友' };
    }

    return {
      user,
      typeData: [],
      top: null,
      notice: [],
      goodsData: [
      ],
      recommendData: [],
      carousel_top: [
        require('@/assets/imgs/lun-5.jpg'),
        require('@/assets/imgs/lun-2.jpg'),
      ],
      carousel_left: [
        require('@/assets/imgs/lun-3.jpg'),
        require('@/assets/imgs/lun-1.jpg'),
      ],
      carousel_right: [
        require('@/assets/imgs/lun-4.jpg'),
        require('@/assets/imgs/lun-3.jpg'),
      ],

    };
  },
  mounted() {
    this.loadType();
    this.loadNotice();
    this.loadGoods();
    this.loadRecommend();

    if (!this.user || !this.user.name) {
      this.user = { avatar: '', name: '朋友' };
    }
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
      this.$request.get('/type/selectAll').then(res => {
        if (res.code === '200') {
          this.typeData = res.data;
        } else {
          this.$message.error(res.msg);
        }
      });
    },
    loadNotice() {
      this.$request.get('/notice/selectAll').then(res => {
        this.notice = res.data;
        let i = 0;
        if (this.notice && this.notice.length) {
          this.top = this.notice[0].content;
          setInterval(() => {
            this.top = this.notice[i].content;
            i++;
            if (i === this.notice.length) {
              i = 0;
            }
          }, 2500);
        }
      });
    },
    loadGoods() {
      this.$request.get('/goods/selectTop15').then(res => {
        if (res.code === '200') {
          this.goodsData = res.data;
          const products = res.data;
          products.forEach(product => {
            const imgUrl = product.img;
            console.log('商品图片URL:', imgUrl);
          });
        } else {
          this.$message.error(res.msg);
        }
      });
    },
    navTo(url) {
      location.href = url;
    },
    getImageSrc(id) {
      // 动态引用 public 文件夹
      return `/assets/files/${id}热卖图片.jpg`;
    },
    getZhuti(id) {
      return `/assets/files/${id}主题图片.png`;
    },

  }
};
</script>

<style scoped>
.main-content {
  min-height: 100vh;
  background-color: #f5f5f5;
  display: flex;
  justify-content: center;
  padding: 20px;
}

.container {
  display: flex;
  width: 100%;
  max-width: 1200px;
}

.sidebar {
  width: 25%;
  background-color: white;
  padding: 20px;
  border-radius: 10px;
  box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
}

.user-info {
  text-align: center;
  margin-bottom: 30px;
}

.avatar {
  width: 80px;
  height: 80px;
  border-radius: 50%;
}

.user-name {
  margin-top: 10px;
}

.menu {
  margin-top: 30px;
}

.menu a {
  display: flex;
  align-items: center;
  padding: 10px 0;
  color: #666;
  text-decoration: none;
}

.menu-icon {
  width: 25px;
  height: 25px;
  margin-right: 10px;
}

.notice {
  margin-top: 30px;
  padding: 10px;
  background-color: #f9f9f9;
  border-radius: 5px;
}

.notice-title {
  font-weight: bold;
}

.notice-content {
  color: #666;
}

.main {
  width: 75%;
  margin-left: 20px;
}

.section {
  background-color: white;
  padding: 20px;
  border-radius: 10px;
  box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
  margin-bottom: 20px;
}

.section-title {
  background-color: #54daef;
  color: white;
  font-size: 20px;
  font-weight: bold;
  padding: 10px 20px;
  border-radius: 20px;
  text-align: center;
  margin-bottom: 20px;
}

.market {
  display: flex;
}

.market-left {
  flex: 2;
  padding-right: 20px;
}

.type-item {
  display: flex;
  align-items: center;
  color: #666;
  margin-bottom: 14px;
}

.type-icon {
  width: 20px;
  height: 20px;
}

.type-name {
  margin-left: 10px;
  font-size: 14px;
}

.market-right {
  flex: 5;
}

.carousel {
  border-radius: 10px;
}

.carousel-img {
  width: 100%;
  height: 100%;
  border-radius: 10px;
}

.carousel-row {
  display: flex;
  margin-top: 30px;
  gap: 10px;
}

.products {
  margin-top: 10px;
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
  color: #FF5000;
}
</style>
