`business`SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for address
-- ----------------------------
DROP TABLE IF EXISTS `address`;
CREATE TABLE `address`  (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` INT NULL DEFAULT NULL COMMENT '用户ID',
  `username` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '收货人',
  `useraddress` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '收货地址',
  `phone` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '联系电话',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = INNODB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '地址信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of address
-- ----------------------------
INSERT INTO `address` VALUES (1, 5, '张三丰', '上海市浦东新区888号', '18899997777');
INSERT INTO `address` VALUES (4, 5, '张无忌', '安徽省合肥市888号', '18877776666');
INSERT INTO `address` VALUES (5, 5, '张大嘴', '北京市海淀区888号', '18866665555');
INSERT INTO `address` VALUES (6, 9, '李大嘴', '上海市浦东新区222号', '18866661111');

-- ----------------------------
-- Table structure for admin
-- ----------------------------
DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin`  (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `username` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '用户名',
  `password` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '密码',
  `name` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '姓名',
  `avatar` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '头像',
  `role` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '角色标识',
  `phone` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '电话',
  `email` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '邮箱',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = INNODB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '管理员' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of admin
-- ----------------------------
INSERT INTO `admin` VALUES (1, '1', '1', '管理员', 'http://localhost:9090/files/1697438073596-avatar.png', 'ADMIN', '13677889922', 'admin@xm.com');

-- ----------------------------
-- Table structure for business
-- ----------------------------
DROP TABLE IF EXISTS `business`;
CREATE TABLE `business`  (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `username` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '用户名',
  `password` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '密码',
  `name` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '店铺名',
  `avatar` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '头像',
  `role` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '角色标识',
  `phone` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '电话',
  `email` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '邮箱',
  `description` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '商家介绍',
  `status` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '审核状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = INNODB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '商家信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of business
-- ----------------------------
INSERT INTO `business` VALUES (2, '1', '1', '大明星', '/assets/files/商家头像1.png', 'BUSINESS', '18899990000', 'meshe@xm.com', 'MsShe(慕姗.诗怡)--始创于2010年，定义“欧美简约、奢华风格 致力传播丰盈女性自信优雅之美 诠释现代丰盈女性独立自主，淡然优雅的淑女气 享受生活，拒绝平庸，于时尚与生活中挥洒自如，淡淡演绎完美生活', '审核通过');
INSERT INTO `business` VALUES (3, 'perfume', '123456', '兰蔻', '/assets/files/商家头像2.png', 'BUSINESS', '18877776666', 'perfume@xm.com', '成立于2010年，陌陌集团旗下大型香水批发户。倡导「便捷 廉价」的生活方式，提升消费者的生活品质。截至2023年7月，已遍布全国31个省级行政区，220+个城市，近 2000家门店。', '审核中');
INSERT INTO `business` VALUES (4, 'computer', '123456', '迪奥', '/assets/files/商家头像3.png', 'BUSINESS', '18800007777', 'computer@xm.com', '成立于2010年，鹿鹿集团旗下大型批发户。倡导「便捷 廉价」的生活方式，提升消费者的生活品质。截至2023年7月，已遍布全国31个省级行政区，220+个城市，近 2000家门店。', '审核中');

-- ----------------------------
-- Table structure for cart
-- ----------------------------
DROP TABLE IF EXISTS `cart`;
CREATE TABLE `cart`  (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` INT NULL DEFAULT NULL COMMENT '用户ID',
  `goods_id` INT NULL DEFAULT NULL COMMENT '商品ID',
  `business_id` INT NULL DEFAULT NULL COMMENT '店铺ID',
  `num` INT NULL DEFAULT NULL COMMENT '数量',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = INNODB AUTO_INCREMENT = 45 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '购物车表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cart
-- ----------------------------
INSERT INTO `cart` VALUES (28, 2, 6, 2, 4);
INSERT INTO `cart` VALUES (44, 9, 7, 2, 11);

-- ----------------------------
-- Table structure for collect
-- ----------------------------
DROP TABLE IF EXISTS `collect`;
CREATE TABLE `collect`  (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` INT NULL DEFAULT NULL COMMENT '用户ID',
  `goods_id` INT NULL DEFAULT NULL COMMENT '商品ID',
  `business_id` INT NULL DEFAULT NULL COMMENT '店铺ID',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = INNODB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '收藏信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of collect
-- ----------------------------
INSERT INTO `collect` VALUES (4, 5, 5, 2);
INSERT INTO `collect` VALUES (5, 5, 6, 2);
INSERT INTO `collect` VALUES (8, 5, 10, 2);

-- ----------------------------
-- Table structure for comment
-- ----------------------------
DROP TABLE IF EXISTS `comment`;
CREATE TABLE `comment`  (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` INT NULL DEFAULT NULL COMMENT '用户ID',
  `goods_id` INT NULL DEFAULT NULL COMMENT '商品ID',
  `business_id` INT NULL DEFAULT NULL COMMENT '店铺ID',
  `content` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '评论内容',
  `time` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '评论时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = INNODB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '评论信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of comment
-- ----------------------------
INSERT INTO `comment` VALUES (1, 5, 5, 2, '哈哈哈哈哈', '2024-11-10 17:10:30');
INSERT INTO `comment` VALUES (2, 5, 5, 2, '6666666666', '2025-11-10 17:12:55');
INSERT INTO `comment` VALUES (3, 9, 5, 2, '很好很好很好很好好好很好好好很好很好很好好好很好！', '2026-11-10 17:35:11');
INSERT INTO `comment` VALUES (5, 9, 5, 2, '哔哔叭叭八百标兵奔北坡', '2027-12-06 16:23:47');
INSERT INTO `comment` VALUES (6, 9, 7, 2, 'a棒！ ', '2028-12-06 16:44:34');

-- ----------------------------
-- Table structure for goods
-- ----------------------------
DROP TABLE IF EXISTS `goods`;
CREATE TABLE `goods`  (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `name` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '商品名称',
  `img` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '商品主图',
  `description` LONGTEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '商品介绍',
  `price` DOUBLE(10, 2) NULL DEFAULT NULL COMMENT '商品价格',
  `unit` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '计件单位',
  `count` INT NULL DEFAULT 0 COMMENT '商品销量',
  `type_id` INT NULL DEFAULT NULL COMMENT '分类ID',
  `business_id` INT NULL DEFAULT NULL COMMENT '商家ID',
  `good_number` INT NULL DEFAULT NULL COMMENT '商品数量',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = INNODB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '商品信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of goods
-- ----------------------------
INSERT INTO `goods` VALUES (5, '运动跑步鞋', '/assets/files/5热卖图片.jpg', '<p><img src=\"http://localhost:9090/files/1701145013227-跑步鞋ARXT010-2.jpg\" style=\"max-width:100%;\" contenteditable=\"false\"/></p>', 159.00, '双', 20, 16, 2, 24);
INSERT INTO `goods` VALUES (6, '运动女鞋', '/assets/files/6热卖图片.jpg', '<p><img src=\"http://localhost:9090/files/1701144952554-越影Element女子.jpg\" style=\"max-width:100%;\" contenteditable=\"false\"/></p>', 159.00, '双', 18, 15, 2, 991);
INSERT INTO `goods` VALUES (7, '羽毛球拍', '/assets/files/7热卖图片.jpg', '<p><img src=\"http://localhost:9090/files/1701144917634-1679999767052.jpg\" style=\"max-width:100%;\" contenteditable=\"false\"/></p>', 129.00, '件', 59, 10, 2, 48);
INSERT INTO `goods` VALUES (8, '宽松运动服', '/assets/files/8热卖图片.jpg', '<p><img src=\"http://localhost:9090/files/1701144842228-宽松短袖POLO衫APLT143-3.jpg\" style=\"max-width:100%;\" contenteditable=\"false\"/></p>', 59.00, '件', 6, 8, 2, 991);
INSERT INTO `goods` VALUES (9, '竞速跑鞋', '/assets/files/9热卖图片.jpg', '<p><img src=\"http://localhost:9090/files/1701144302027-竞速跑鞋ARMT013-10.jpg\" style=\"max-width:100%;\" contenteditable=\"false\"/></p>', 299.00, '双', 2, 16, 2, 998);
INSERT INTO `goods` VALUES (10, '篮球鞋', '/assets/files/10热卖图片.jpg', '<p><br/><img src=\"http://localhost:9090/files/1701144252087-飞电3 CHALLENGER.jpg\" style=\"max-width:100%;\" contenteditable=\"false\"/></p>', 190.00, '双', 2, 16, 2, 1000);
INSERT INTO `goods` VALUES (11, '1', 'http://localhost:9090/files/`comment``collect``cart``business``admin``address``type``goods``collect``cart``business``goods``user``goods``collect``business``business``notice``orders``type``goods``goods``address``type``notice``orders``notice``goods``comment``collect``orders``user``notice``comment``comment`', '<p>不错的小玩意</p>', 1.00, '个', 0, 7, 2, 100);

-- ----------------------------
-- Table structure for notice
-- ----------------------------
DROP TABLE IF EXISTS `notice`;
CREATE TABLE `notice`  (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `title` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '标题',
  `content` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '内容',
  `time` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '创建时间',
  `user` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '创建人',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = INNODB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '公告信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of notice
-- ----------------------------
INSERT INTO `notice` VALUES (1, '运动商城系统搞定', '系统完成喽，开始测试', '2023-09-05', 'admin');
INSERT INTO `notice` VALUES (2, 'web架构设计搞定', 'web架构大作业项代码已写好', '2023-09-05', 'admin');
INSERT INTO `notice` VALUES (3, '心想事成，成功上岸', '学有所成', '2023-09-05', 'admin');

-- ----------------------------
-- Table structure for orders
-- ----------------------------
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders`  (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `order_id` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '订单ID',
  `goods_id` INT NULL DEFAULT NULL COMMENT '商品ID',
  `business_id` INT NULL DEFAULT NULL COMMENT '商家ID',
  `num` INT NULL DEFAULT NULL COMMENT '商品数量',
  `user_id` INT NULL DEFAULT NULL COMMENT '用户ID',
  `price` DOUBLE(10, 2) NULL DEFAULT NULL COMMENT '订单价格',
  `address_id` INT NULL DEFAULT NULL COMMENT '地址ID',
  `status` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '订单状态',
  `create_time` DATETIME NULL DEFAULT CURRENT_TIMESTAMP COMMENT '商品创建时间',
  `update_time` DATETIME NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '商品修改时间',
  `region` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '商品退货理由',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = INNODB AUTO_INCREMENT = 33 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '订单信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of orders
-- ----------------------------
INSERT INTO `orders` VALUES (3, '20231109175131', 5, 2, 2, 5, 118.00, 1, '已评价', '2023-12-05 10:05:33', '2023-12-05 10:05:33', NULL);
INSERT INTO `orders` VALUES (4, '20231109175131', 6, 2, 2, 5, 318.00, 1, '已完成', '2023-12-05 10:05:33', '2023-12-05 10:05:33', NULL);
INSERT INTO `orders` VALUES (6, '20231109175321', 5, 2, 2, 5, 118.00, 1, '已完成', '2023-12-05 10:05:33', '2023-12-05 10:05:33', NULL);
INSERT INTO `orders` VALUES (7, '20231109175321', 6, 2, 1, 5, 159.00, 1, '已完成', '2023-12-05 10:05:33', '2023-12-05 10:05:33', NULL);
INSERT INTO `orders` VALUES (11, '20231129102633', 10, 2, 1, 5, 190.00, 1, '已完成', '2023-12-05 10:05:33', '2023-12-06 11:49:34', NULL);
INSERT INTO `orders` VALUES (12, '20231129102751', 9, 2, 1, 5, 299.00, 1, '已完成', '2023-12-05 10:05:33', '2023-12-06 11:49:33', NULL);
INSERT INTO `orders` VALUES (24, '20231206164602', 7, 2, 4, 9, 516.00, 6, '已完成', '2023-12-06 16:46:02', '2023-12-09 10:11:35', '不想要了');
INSERT INTO `orders` VALUES (25, '20231206165656', 8, 2, 4, 9, 236.00, 6, '已完成', '2023-12-06 16:56:56', '2023-12-09 10:11:37', '有bug');
INSERT INTO `orders` VALUES (26, '20231206172254', 6, 2, 6, 9, 954.00, 6, '已完成', '2023-12-06 17:22:54', '2023-12-09 10:11:40', '商品质量问题');
INSERT INTO `orders` VALUES (27, '20231206175329', 5, 2, 4, 9, 636.00, 6, '已完成', '2023-12-06 17:53:29', '2023-12-09 10:11:42', NULL);
INSERT INTO `orders` VALUES (28, '20231206175351', 6, 2, 1, 9, 159.00, 6, '已完成', '2023-12-06 17:53:51', '2023-12-09 10:11:45', '11111');
INSERT INTO `orders` VALUES (29, '20231206175645', 5, 2, 4, 9, 636.00, 6, '已完成', '2023-12-06 17:56:45', '2023-12-09 10:11:47', NULL);
INSERT INTO `orders` VALUES (30, '20231206175756', 5, 2, 3, 9, 477.00, 6, '已完成', '2023-12-06 17:57:56', '2023-12-09 10:11:50', '1');
INSERT INTO `orders` VALUES (31, '20231208121636', 5, 2, 4, 9, 636.00, 6, '已完成', '2023-12-08 12:16:36', '2023-12-09 10:11:53', NULL);

-- ----------------------------
-- Table structure for type
-- ----------------------------
DROP TABLE IF EXISTS `type`;
CREATE TABLE `type`  (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `name` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '分类名称',
  `description` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '分类描述',
  `img` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '分类图标',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = INNODB AUTO_INCREMENT = 17 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '商品分类表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of type
-- ----------------------------
INSERT INTO `type` VALUES (5, '登山包 / 睡袋帐篷', '这是登山包 / 睡袋帐篷', '/assets/files/5主题图片.png');
INSERT INTO `type` VALUES (6, '排球 / 排球用品', '这是排球 / 排球用品', '/assets/files/5主题图片.png');
INSERT INTO `type` VALUES (7, '运动饮料 / 食品', '这是运动饮料 / 食品', '/assets/files/5主题图片.png');
INSERT INTO `type` VALUES (8, '运动T恤', '这是运动T恤', '/assets/files/5主题图片.png');
INSERT INTO `type` VALUES (9, '保龄球 / 保龄球用品', '这是保龄球 / 保龄球用品', '/assets/files/5主题图片.png');
INSERT INTO `type` VALUES (10, '羽毛球 / 羽毛球拍', '这是羽毛球 / 羽毛球拍', '/assets/files/5主题图片.png');
INSERT INTO `type` VALUES (11, '网球 / 网球拍', '这是网球 / 网球拍', '/assets/files/5主题图片.png');
INSERT INTO `type` VALUES (12, '乒乓球 / 乒乓球拍', '这是乒乓球 / 乒乓球拍', '/assets/files/5主题图片.png');
INSERT INTO `type` VALUES (13, '足球 / 足球用品', '足球 / 足球用品', '/assets/files/5主题图片.png');
INSERT INTO `type` VALUES (14, '篮球 / 篮球用品', '这是篮球 / 篮球用品', '/assets/files/5主题图片.png');
INSERT INTO `type` VALUES (15, '运动女鞋 / 女鞋', '这是运动女鞋 / 女鞋', '/assets/files/5主题图片.png');
INSERT INTO `type` VALUES (16, '运动男鞋 / 男鞋', '这是运动男鞋 / 男鞋', '/assets/files/5主题图片.png');

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `username` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '用户名',
  `password` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '密码',
  `name` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '用户昵称',
  `avatar` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '头像',
  `role` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '角色标识',
  `phone` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '电话',
  `email` VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '邮箱',
  `account` DOUBLE(10, 2) NULL DEFAULT 0.00 COMMENT '余额',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = INNODB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户信息表' ROW_FORMAT = DYNAMIC;
`business`
-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (5, 'zhangsan', '123456', '张三', '/assets/files/用户头像1.png', 'USER', '18811112222', 'zhangsan@xm.com', 1.00);
INSERT INTO `user` VALUES (9, '1', '1', '李四', '/assets/files/用户头像2.png', 'USER', '18866660000', 'lisi@xm.com', 9991189.00);

SET FOREIGN_KEY_CHECKS = 1;
`address``orders``type``user``notice``user``type``goods``orders``type`