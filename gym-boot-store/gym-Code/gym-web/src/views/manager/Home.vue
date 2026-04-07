<template>
  <div class="home-container">
    <div class="welcome-card">
      您好，{{ user?.name }}！欢迎使用本系统
    </div>

    <div class="content">
      <div class="announcement-card">
        <div class="announcement-header">公告列表</div>
        <el-timeline reverse>
          <el-timeline-item v-for="item in notices" :key="item.id" :timestamp="item.time">
            <el-popover placement="right" width="200" trigger="hover" :content="item.content">
              <span slot="reference">{{ item.title }}</span>
            </el-popover>
          </el-timeline-item>
        </el-timeline>
      </div>

      <el-card v-if="user.role === 'BUSINESS'" class="inventory-card">
        <div slot="header" class="inventory-header">库存不足商城展示</div>
        <div v-for="good in goods" :key="good.id" class="inventory-item">
          当前库存不足商品为：{{ good.name }}。库存剩余为：{{ good.goodNumber }}个。
        </div>
      </el-card>
    </div>
  </div>
</template>

<script>
export default {
  name: 'Home',
  data() {
    return {
      user: JSON.parse(localStorage.getItem('xm-user') || '{}'),
      notices: [],
      goods: []
    }
  },
  created() {
    this.$request.get('/notice/selectAll').then(res => {
      this.notices = res.data || []
    });
    this.$request.get('/goods/selectNumber').then(res => {
      this.goods = res.data || []
    });
  }
}
</script>

<style scoped>
.home-container {
  display: flex;
  flex-direction: column;
  align-items: center;
  padding: 20px;
  background-color: #f9f9f9;
}

.welcome-card {
  background-color: #fff;
  padding: 20px;
  border-radius: 10px;
  margin-bottom: 20px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
  width: 100%;
  max-width: 800px;
  text-align: center;
  font-size: 18px;
  font-weight: bold;
}

.content {
  display: flex;
  flex-direction: column;
  align-items: center;
  width: 100%;
}

.announcement-card {
  background-color: #fff;
  padding: 20px;
  border-radius: 10px;
  margin-bottom: 20px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
  width: 100%;
  max-width: 800px;
}

.announcement-header {
  font-size: 20px;
  font-weight: bold;
  margin-bottom: 20px;
}

.inventory-card {
  background-color: #fff;
  padding: 20px;
  border-radius: 10px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
  width: 100%;
  max-width: 800px;
  margin-top: 20px;
}

.inventory-header {
  font-size: 20px;
  font-weight: bold;
  margin-bottom: 10px;
}

.inventory-item {
  font-size: 16px;
  margin-bottom: 10px;
  color: #333;
}
</style>
