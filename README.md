#                                  运动健身商城系统





## 📖 项目介绍

Gym Boot Store 是一个面向体育健身爱好者的在线购物平台，采用前后端分离架构，为用户提供健身器材、运动服饰等商品的在线购买服务。平台同时为商家和管理员提供了完善的后台管理功能，实现了从商品上架、订单处理到平台运营的全流程数字化管理。

本项目旨在推动体育健身行业的线上化转型，为消费者提供便捷、安全的购物体验，同时帮助商家降低运营成本，提升经营效率。

## ✨ 功能特性

系统支持三种角色权限，分别提供不同的功能模块：

### 👤 前台会员模块

- **商品浏览与搜索**：支持按分类、关键词筛选健身商品

- **购物车管理**：添加 / 删除商品、修改数量、批量结算

- **订单管理**：下单、支付、查看订单状态（待发货 / 已发货 / 已完成）

- **个人中心**：

    - 个人信息管理（修改资料、密码）

    - 账户充值

    - 收货地址管理

    - 商品收藏与评价

- **安全登录**：JWT 身份认证，验证码校验

### 🏪 后台商家模块

- **商品管理**：商品发布、编辑、下架、库存管理

- **订单处理**：查看订单、发货、订单状态更新

- **数据统计**：销售数据可视化报表，支持销量、销售额分析

- **评论管理**：评论审核、回复、删除

- **个人信息管理**：店铺信息维护、密码修改

### 🔧 后台管理员模块

- **用户管理**：会员信息查看、编辑、删除

- **商家管理**：商家入驻审核、账号分配、信息管理

- **商品审核**：商家发布商品的审核与管理

- **系统管理**：平台公告、系统配置、全局数据统计

## 🛠️ 技术栈

### 后端技术

- **核心语言**: Java 1.8+

- **开发框架**: Spring Boot 2.x

- **ORM 框架**: MyBatis

- **数据库**: MySQL 8.0

- **安全框架**: Spring Security + JWT

- **API 风格**: RESTful API

- **构建工具**: Maven

### 前端技术

- **核心框架**: Vue.js 3.x

- **UI 组件**: Element Plus

- **网络请求**: Axios

- **路由管理**: Vue Router

- **状态管理**: Vuex

- **构建工具**: Vite / Webpack

### 其他技术

- **权限控制**: 基于角色的访问控制 (RBAC)

- **数据可视化**: ECharts

- **文件存储**: 本地文件存储

- **跨域处理**: CORS

## 🚀 快速开始

### 环境准备

在开始部署前，请确保你的环境已安装以下依赖：

- JDK 1.8 或更高版本

- Node.js 14.0 或更高版本

- MySQL 8.0 或更高版本

- Maven 3.6+

- Git

### 1. 拉取项目代码

首先从 GitHub 仓库克隆项目到本地：

```bash

git clone https://github.com/jchjchjkbnbxmczjk/gym-boot-store.git
cd gym-boot-store
```

### 2. 数据库准备

1. 创建 MySQL 数据库

导入项目根目录下的数据库脚本文件 `sql/gym_boot_store.sql`

```bash

mysql -u root -p gym_boot_store < sql/gym_boot_store.sql
```

### 3. 后端部署

1. 进入后端项目目录

```bash

cd backend
```

1. 修改配置文件
编辑 `src/main/resources/application.yml`，配置你的数据库连接信息：

```yaml

spring:
  datasource:
    driver-class-name: com.mysql.cj.jdbc.Driver
    url: jdbc:mysql://localhost:3306/gym_boot_store?useUnicode=true&characterEncoding=utf8&serverTimezone=Asia/Shanghai
    username: 你的数据库用户名
    password: 你的数据库密码
```

1. 编译打包项目

```bash

mvn clean package -DskipTests
```

1. 启动后端服务

```bash

java -jar target/gym-boot-store-backend-0.0.1-SNAPSHOT.jar
```

> 后端服务默认会启动在 `http://localhost:8080`
> 

### 4. 前端部署

1. 进入前端项目目录

```bash

cd ../frontend
```

1. 安装依赖

```bash

npm install
```

1. 配置后端接口地址
编辑 `.env.development` 文件，修改后端接口基础地址：

```env

VITE_API_BASE_URL=http://localhost:8080/api
```

1. 启动前端开发服务器

```bash

npm run dev
```

> 前端服务默认会启动在 `http://localhost:8081`
> 

1. (可选) 生产环境打包
如果你需要部署到生产环境，可以执行打包命令：

```bash

npm run build
```

打包后的文件会生成在 `dist` 目录下，可以直接部署到 Nginx 等静态服务器。

### 5. 访问系统

部署完成后，打开浏览器访问：

- 前台商城：`http://localhost:8081`

- 商家后台：`http://localhost:8081/#/business`

- 管理员后台：`http://localhost:8081/#/admin`

#### 默认测试账号

|角色|账号|密码|
|---|---|---|
|普通用户|user|123456|
|商家|business|123456|
|管理员|admin|123456|
## 📁 项目结构

```Plain Text

gym-boot-store/
├── backend/                 # 后端 Spring Boot 项目
│   ├── src/main/
│   │   ├── java/com/gym/store/
│   │   │   ├── controller/  # 控制器层
│   │   │   ├── service/     # 业务逻辑层
│   │   │   ├── mapper/      # 数据访问层
│   │   │   ├── entity/      # 实体类
│   │   │   ├── config/      # 配置类
│   │   │   └── common/      # 通用工具类
│   │   └── resources/       # 配置文件
│   └── pom.xml              # Maven 配置
├── frontend/                # 前端 Vue 项目
│   ├── src/
│   │   ├── views/           # 页面组件
│   │   ├── components/      # 通用组件
│   │   ├── api/             # API 接口
│   │   ├── router/          # 路由配置
│   │   ├── store/           # 状态管理
│   │   └── utils/           # 工具类
│   └── package.json         # NPM 配置
├── sql/                     # 数据库脚本
│   └── gym_boot_store.sql
└── README.md                # 项目说明文档
```

## 📝 使用说明

### 用户端使用流程

1. 注册 / 登录账号

2. 浏览商品，可按分类筛选或搜索

3. 将心仪商品加入购物车

4. 进入购物车，选择商品结算

5. 选择收货地址，提交订单并支付

6. 在个人中心查看订单状态，收货后可评价商品

### 商家端使用流程

1. 使用管理员分配的商家账号登录

2. 在商品管理模块发布新的健身商品

3. 查看用户订单，处理发货

4. 在数据统计页面查看销售情况

5. 管理用户对商品的评论

### 管理员端使用流程

1. 使用管理员账号登录后台

2. 审核商家入驻申请，分配账号

3. 审核商家发布的商品

4. 管理平台用户和商家信息

5. 查看平台整体运营数据

## 🧪 系统测试

项目已完成全面的功能测试，覆盖所有核心模块：

- ✅ 用户注册登录功能

- ✅ 商品浏览与购物车功能

- ✅ 订单与支付流程

- ✅ 后台管理功能

- ✅ 权限控制与安全校验

- ✅ 多浏览器兼容性

## 🤝 贡献指南

欢迎提交 Issue 和 Pull Request 来帮助我们改进项目！

1. Fork 本仓库

2. 创建你的特性分支 (`git checkout -b feature/AmazingFeature`)

3. 提交你的修改 (`git commit -m 'Add some AmazingFeature'`)

4. 推送到分支 (`git push origin feature/AmazingFeature`)

5. 打开一个 Pull Request

## 📄 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解更多详情。

## 📞 联系我们

如果你有任何问题或建议，欢迎通过以下方式联系我们：

- 提交 Issue

- 发送邮件至开发者邮箱：zhaozhao_666@hotmail.com

---

⭐ 如果这个项目对你有帮助，欢迎点个 Star 支持一下！