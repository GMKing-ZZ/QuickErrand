/*
 Navicat Premium Data Transfer

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 80025 (8.0.25)
 Source Host           : localhost:3306
 Source Schema         : quick_errand

 Target Server Type    : MySQL
 Target Server Version : 80025 (8.0.25)
 File Encoding         : 65001

 Date: 13/02/2026 20:38:41
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for t_address
-- ----------------------------
DROP TABLE IF EXISTS `t_address`;
CREATE TABLE `t_address`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '地址ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `contact_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '联系人姓名',
  `contact_phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '联系人电话',
  `province` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '省份',
  `city` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '城市',
  `district` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '区县',
  `detail_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '详细地址',
  `longitude` decimal(10, 6) NOT NULL COMMENT '经度',
  `latitude` decimal(10, 6) NOT NULL COMMENT '纬度',
  `is_default` tinyint NOT NULL DEFAULT 0 COMMENT '是否默认（0否1是）',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '地址表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_address
-- ----------------------------
INSERT INTO `t_address` VALUES (1, 1, '张三', '13584631251', '北京市', '北京市', '东城区', '111', 0.000000, 0.000000, 1, '2026-02-01 13:04:51', '2026-02-01 13:04:51');
INSERT INTO `t_address` VALUES (2, 3, '李四', '16845764941', '北京市', '北京市', '东城区', '111', 0.000000, 0.000000, 1, '2026-02-01 16:55:00', '2026-02-01 16:55:00');
INSERT INTO `t_address` VALUES (3, 3, '李四', '16845764941', '北京市', '北京市', '西城区', '新街口街道北京市西城区人民法院', 116.367410, 39.946422, 0, '2026-02-01 17:07:59', '2026-02-01 17:07:59');
INSERT INTO `t_address` VALUES (4, 8, '小明', '17845984514', '湖北省', '武汉市', '江岸区', '一元街道武汉市人民政府(东南门)', 114.305250, 30.592760, 1, '2026-02-13 19:48:26', '2026-02-13 19:48:26');
INSERT INTO `t_address` VALUES (5, 8, '小明', '17845984514', '湖北省', '武汉市', '武昌区', '珞珈山街道武汉大学', 114.364440, 30.536286, 0, '2026-02-13 19:49:03', '2026-02-13 19:49:03');

-- ----------------------------
-- Table structure for t_announcement
-- ----------------------------
DROP TABLE IF EXISTS `t_announcement`;
CREATE TABLE `t_announcement`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '公告标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '公告内容',
  `position` tinyint NOT NULL DEFAULT 1 COMMENT '展示位置（1首页2个人中心）',
  `is_top` tinyint NOT NULL DEFAULT 0 COMMENT '是否置顶（0否1是）',
  `status` tinyint NOT NULL DEFAULT 0 COMMENT '状态（0草稿1已发布）',
  `publish_time` datetime NULL DEFAULT NULL COMMENT '发布时间',
  `read_count` int NOT NULL DEFAULT 0 COMMENT '阅读量',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_publish_time`(`publish_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '公告表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_announcement
-- ----------------------------
INSERT INTO `t_announcement` VALUES (1, '跑腿小程序正式开张', '<p>跑腿小程序正式开张、新用户优惠</p>', 1, 0, 1, NULL, 0, '2026-01-31 17:17:15', '2026-02-13 18:30:49');

-- ----------------------------
-- Table structure for t_banner
-- ----------------------------
DROP TABLE IF EXISTS `t_banner`;
CREATE TABLE `t_banner`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '轮播图ID',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '轮播图标题',
  `image_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图片URL',
  `link_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '跳转链接（可选）',
  `sort_order` int NOT NULL DEFAULT 0 COMMENT '排序（数字越小越靠前）',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '状态（0禁用1启用）',
  `position` tinyint NOT NULL DEFAULT 1 COMMENT '展示位置（1首页2个人中心）',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_position`(`position` ASC) USING BTREE,
  INDEX `idx_sort_order`(`sort_order` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '轮播图表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_banner
-- ----------------------------
INSERT INTO `t_banner` VALUES (1, '快速送达', 'http://localhost:8088/api/uploads/20260213/d29549b68b824ee0ad504aa0c7359f67.png', '', 1, 1, 1, '2026-02-01 15:41:20', '2026-02-13 18:22:49');
INSERT INTO `t_banner` VALUES (2, '安全可靠', 'http://localhost:8088/api/uploads/20260213/f44354378dcf403e81b6b0b3be778546.png', '', 2, 1, 1, '2026-02-01 15:41:20', '2026-02-13 18:29:24');
INSERT INTO `t_banner` VALUES (3, '价格透明', 'http://localhost:8088/api/uploads/20260213/b3362df062b644e6b99220afedc50e60.png', '', 3, 1, 1, '2026-02-01 15:41:20', '2026-02-13 18:29:31');

-- ----------------------------
-- Table structure for t_chat_message
-- ----------------------------
DROP TABLE IF EXISTS `t_chat_message`;
CREATE TABLE `t_chat_message`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '消息唯一ID',
  `order_id` bigint NOT NULL COMMENT '关联跑腿订单ID',
  `from_user_id` bigint NOT NULL COMMENT '发送方用户ID',
  `to_user_id` bigint NOT NULL COMMENT '接收方用户ID',
  `content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '消息内容（已过滤敏感词）',
  `msg_type` tinyint NOT NULL DEFAULT 1 COMMENT '消息类型，1-文字',
  `read_status` tinyint NOT NULL DEFAULT 0 COMMENT '已读状态，0-未读，1-已读',
  `send_time` bigint NOT NULL COMMENT '消息发送时间戳（毫秒）',
  `read_time` bigint NULL DEFAULT NULL COMMENT '消息已读时间戳（毫秒）',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint NOT NULL DEFAULT 0 COMMENT '是否删除（0-未删除，1-已删除）',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_order_id`(`order_id` ASC) USING BTREE,
  INDEX `idx_to_user_read`(`to_user_id` ASC, `read_status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '聊天消息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_chat_message
-- ----------------------------
INSERT INTO `t_chat_message` VALUES (1, 3, 3, 6, '111', 1, 1, 1770819866257, 1770819898355, '2026-02-11 22:24:26', '2026-02-11 22:24:58', 0);
INSERT INTO `t_chat_message` VALUES (2, 3, 3, 6, '111', 1, 0, 1770902894955, NULL, '2026-02-12 21:28:15', '2026-02-12 21:28:15', 0);
INSERT INTO `t_chat_message` VALUES (3, 5, 8, 7, '在吗', 1, 1, 1770984773454, 1770984778973, '2026-02-13 20:12:53', '2026-02-13 20:12:58', 0);
INSERT INTO `t_chat_message` VALUES (4, 5, 7, 8, '111', 1, 1, 1770986083156, 1770986117720, '2026-02-13 20:34:43', '2026-02-13 20:35:17', 0);
INSERT INTO `t_chat_message` VALUES (5, 5, 7, 8, '在的', 1, 1, 1770986091867, 1770986117720, '2026-02-13 20:34:52', '2026-02-13 20:35:17', 0);

-- ----------------------------
-- Table structure for t_chat_order_rel
-- ----------------------------
DROP TABLE IF EXISTS `t_chat_order_rel`;
CREATE TABLE `t_chat_order_rel`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `order_id` bigint NOT NULL COMMENT '跑腿订单ID',
  `user_id` bigint NOT NULL COMMENT '下单用户ID',
  `runner_id` bigint NOT NULL COMMENT '跑腿员ID',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint NOT NULL DEFAULT 0 COMMENT '是否删除（0-未删除，1-已删除）',
  `delete_time` datetime NULL DEFAULT NULL COMMENT '软删除时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_order_id`(`order_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_runner_id`(`runner_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '订单-聊天绑定表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_chat_order_rel
-- ----------------------------
INSERT INTO `t_chat_order_rel` VALUES (1, 3, 3, 6, '2026-02-11 21:03:51', '2026-02-11 21:03:51', 0, NULL);
INSERT INTO `t_chat_order_rel` VALUES (2, 5, 8, 7, '2026-02-13 20:12:47', '2026-02-13 20:12:47', 0, NULL);

-- ----------------------------
-- Table structure for t_earnings_record
-- ----------------------------
DROP TABLE IF EXISTS `t_earnings_record`;
CREATE TABLE `t_earnings_record`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `order_id` bigint NULL DEFAULT NULL COMMENT '订单ID',
  `amount` decimal(10, 2) NOT NULL COMMENT '金额',
  `type` tinyint NOT NULL COMMENT '类型（1订单收益2奖励3提现）',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '状态（1待结算2已结算）',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '备注',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_order_id`(`order_id` ASC) USING BTREE,
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '收益记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_earnings_record
-- ----------------------------
INSERT INTO `t_earnings_record` VALUES (1, 6, NULL, 18.00, 3, 2, '提现申请，提现金额：18元', '2026-02-13 18:47:38', '2026-02-13 18:52:09');
INSERT INTO `t_earnings_record` VALUES (2, 7, 4, 31.95, 1, 2, '订单完成，订单号：ORD20260213195026978603', '2026-02-13 19:53:19', '2026-02-13 20:09:03');
INSERT INTO `t_earnings_record` VALUES (3, 7, NULL, 31.50, 3, 2, '提现申请，提现金额：31.5元', '2026-02-13 20:09:31', '2026-02-13 20:09:31');

-- ----------------------------
-- Table structure for t_evaluation
-- ----------------------------
DROP TABLE IF EXISTS `t_evaluation`;
CREATE TABLE `t_evaluation`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '评价ID',
  `order_id` bigint NOT NULL COMMENT '订单ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `runner_id` bigint NOT NULL COMMENT '跑腿员ID',
  `service_score` tinyint NOT NULL COMMENT '服务质量评分（1-5）',
  `attitude_score` tinyint NOT NULL COMMENT '服务态度评分（1-5）',
  `content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '评价内容',
  `images` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '评价图片（JSON数组）',
  `status` tinyint NOT NULL DEFAULT 0 COMMENT '状态（0正常1已删除）',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_order_id`(`order_id` ASC) USING BTREE,
  INDEX `idx_runner_id`(`runner_id` ASC) USING BTREE,
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '评价表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_evaluation
-- ----------------------------
INSERT INTO `t_evaluation` VALUES (1, 3, 3, 6, 5, 5, '不错不错', '[\"http://localhost:8088/api/uploads/20260212/8c49d3dbc578495e9cd934bf933029d1.jpg\",\"http://localhost:8088/api/uploads/20260212/cade27963c4544d5bdb14b3498e1af07.jpg\"]', 0, '2026-02-12 20:15:37', '2026-02-12 20:15:37');
INSERT INTO `t_evaluation` VALUES (2, 4, 8, 7, 5, 5, '非常不错', '[\"http://localhost:8088/api/uploads/20260213/5148a03ccfbf4628aef21fc55e8e407c.jpg\"]', 0, '2026-02-13 19:53:53', '2026-02-13 19:53:53');

-- ----------------------------
-- Table structure for t_message
-- ----------------------------
DROP TABLE IF EXISTS `t_message`;
CREATE TABLE `t_message`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '消息ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '消息标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '消息内容',
  `type` tinyint NOT NULL COMMENT '消息类型（1订单消息2系统消息3聊天消息）',
  `related_id` bigint NULL DEFAULT NULL COMMENT '关联ID（订单ID等）',
  `is_read` tinyint NOT NULL DEFAULT 0 COMMENT '是否已读（0未读1已读）',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_is_read`(`is_read` ASC) USING BTREE,
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '消息通知表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_message
-- ----------------------------

-- ----------------------------
-- Table structure for t_order
-- ----------------------------
DROP TABLE IF EXISTS `t_order`;
CREATE TABLE `t_order`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '订单ID',
  `order_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '订单编号',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `runner_id` bigint NULL DEFAULT NULL COMMENT '跑腿员ID',
  `order_type_id` bigint NOT NULL COMMENT '订单类型ID',
  `pickup_contact` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '取货联系人',
  `pickup_phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '取货联系电话',
  `pickup_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '取货地址',
  `pickup_longitude` decimal(10, 6) NOT NULL COMMENT '取货经度',
  `pickup_latitude` decimal(10, 6) NOT NULL COMMENT '取货纬度',
  `delivery_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '收货地址',
  `delivery_contact` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '收货联系人',
  `delivery_phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '收货联系电话',
  `delivery_longitude` decimal(10, 6) NOT NULL COMMENT '收货经度',
  `delivery_latitude` decimal(10, 6) NOT NULL COMMENT '收货纬度',
  `distance` int NOT NULL COMMENT '距离（米）',
  `item_description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '物品描述',
  `item_images` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '物品图片（JSON数组）',
  `expected_time` datetime NULL DEFAULT NULL COMMENT '预期完成时间',
  `service_fee` decimal(10, 2) NOT NULL COMMENT '服务费用',
  `platform_fee` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '平台费用',
  `runner_fee` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '跑腿员费用',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '备注',
  `pickup_code` varchar(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '收货码',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '订单状态（1待支付2待接单3服务中4已完成5已取消）',
  `payment_method` tinyint NULL DEFAULT NULL COMMENT '支付方式（1微信支付2余额支付）',
  `pay_time` datetime NULL DEFAULT NULL COMMENT '支付时间',
  `accept_time` datetime NULL DEFAULT NULL COMMENT '接单时间',
  `pickup_time` datetime NULL DEFAULT NULL COMMENT '取货时间',
  `complete_time` datetime NULL DEFAULT NULL COMMENT '完成时间',
  `cancel_time` datetime NULL DEFAULT NULL COMMENT '取消时间',
  `cancel_reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '取消原因',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_order_no`(`order_no` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_runner_id`(`runner_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '订单表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_order
-- ----------------------------
INSERT INTO `t_order` VALUES (2, 'ORD20260202160635304082', 3, NULL, 1, NULL, NULL, '北京市北京市东城区永定门外街道北京市东城区第一人民医院', 116.412071, 39.861498, '北京市北京市西城区新街口街道北京市西城区人民法院', NULL, NULL, 116.367410, 39.946422, 10182, '测试', '[\"http://tmp/6jOlN5dERJOF3fe7d1023f1720fe6db6c91eb3578131.jpg\",\"http://tmp/5KTTeKd1kDER35d4c956d317a52611538a4d0b3c7bb4.jpg\"]', NULL, 50.00, 5.00, 45.00, '测试', '271289', 5, NULL, '2026-02-02 16:06:35', NULL, NULL, NULL, '2026-02-02 19:43:31', '用户取消', '2026-02-02 16:06:35', '2026-02-02 16:06:35');
INSERT INTO `t_order` VALUES (3, 'ORD20260202181104054954', 3, 6, 2, '王五', '18765481354', '北京市北京市东城区安定门街道交道口北头条小区', 116.415224, 39.941779, '北京市北京市西城区新街口街道北京市西城区人民法院', '李四', '16845764941', 116.367410, 39.946422, 4108, '123456', '[\"http://tmp/wZASNPocfQVr3fe7d1023f1720fe6db6c91eb3578131.jpg\",\"http://tmp/CtsbjyXQJR7C35d4c956d317a52611538a4d0b3c7bb4.jpg\"]', NULL, 20.00, 2.00, 18.00, '1231456', '642796', 4, 1, '2026-02-02 18:56:24', '2026-02-03 18:56:50', NULL, '2026-02-11 23:14:09', NULL, NULL, '2026-02-02 18:11:05', '2026-02-03 14:54:08');
INSERT INTO `t_order` VALUES (4, 'ORD20260213195026978603', 8, 7, 1, '王五', '19574631524', '湖北省武汉市江岸区一元街道武汉市人民政府(东南门)', 114.305250, 30.592760, '湖北省武汉市武昌区珞珈山街道武汉大学', '小明', '17845984514', 114.364440, 30.536286, 8458, '', '[\"http://tmp/47mQj5Qt5ITR35d4c956d317a52611538a4d0b3c7bb4.jpg\"]', NULL, 35.50, 3.55, 31.95, '', '283178', 4, 1, '2026-02-13 19:50:35', '2026-02-13 19:52:42', NULL, '2026-02-13 19:53:19', NULL, NULL, '2026-02-13 19:50:27', '2026-02-13 19:50:27');
INSERT INTO `t_order` VALUES (5, 'ORD20260213201201858417', 8, 7, 2, '王五', '19574631524', '湖北省武汉市江岸区一元街道江城明珠豪生大酒店', 114.304080, 30.590827, '湖北省武汉市武昌区珞珈山街道武汉大学', '小明', '17845984514', 114.364440, 30.536286, 8377, '', NULL, NULL, 21.75, 2.18, 19.57, '', '521604', 3, 1, '2026-02-13 20:12:05', '2026-02-13 20:12:30', NULL, NULL, NULL, NULL, '2026-02-13 20:12:02', '2026-02-13 20:12:02');

-- ----------------------------
-- Table structure for t_order_type
-- ----------------------------
DROP TABLE IF EXISTS `t_order_type`;
CREATE TABLE `t_order_type`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '类型ID',
  `type_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '类型名称',
  `type_icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '类型图标',
  `type_desc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '类型描述',
  `sort_order` int NOT NULL DEFAULT 0 COMMENT '排序',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '状态（0禁用1启用）',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_sort_order`(`sort_order` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '订单类型表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_order_type
-- ----------------------------
INSERT INTO `t_order_type` VALUES (1, '代买', '/static/icons/daimai.png', '帮您购买商品', 1, 1, '2026-01-25 17:27:14', '2026-02-01 11:39:49');
INSERT INTO `t_order_type` VALUES (2, '代送', '/static/icons/daisong.png', '帮您配送物品', 2, 1, '2026-01-25 17:27:14', '2026-02-01 11:39:51');
INSERT INTO `t_order_type` VALUES (3, '代取', '/static/icons/daiqu.png', '帮您取件取货', 3, 1, '2026-01-25 17:27:14', '2026-02-01 11:39:53');
INSERT INTO `t_order_type` VALUES (4, '代办', '/static/icons/daiban.png', '帮您办理事务', 4, 1, '2026-01-25 17:27:14', '2026-01-25 17:27:14');
INSERT INTO `t_order_type` VALUES (5, '代寄', '/static/icons/daiji.png', '帮您寄送快递', 5, 1, '2026-01-25 17:27:14', '2026-01-25 17:27:14');

-- ----------------------------
-- Table structure for t_runner_info
-- ----------------------------
DROP TABLE IF EXISTS `t_runner_info`;
CREATE TABLE `t_runner_info`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `real_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '真实姓名',
  `id_card` varchar(18) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '身份证号',
  `id_card_front` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '身份证正面照',
  `id_card_back` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '身份证反面照',
  `cert_status` tinyint NOT NULL DEFAULT 0 COMMENT '认证状态（0未认证1审核中2已认证3已驳回）',
  `cert_time` datetime NULL DEFAULT NULL COMMENT '认证时间',
  `reject_reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '驳回原因',
  `credit_level` tinyint NOT NULL DEFAULT 5 COMMENT '信用等级（1-5星）',
  `total_orders` int NOT NULL DEFAULT 0 COMMENT '完成订单数',
  `good_rate` decimal(5, 2) NOT NULL DEFAULT 0.00 COMMENT '好评率',
  `service_time` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '服务时间',
  `service_range` int NULL DEFAULT 5000 COMMENT '服务范围（米）',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_cert_status`(`cert_status` ASC) USING BTREE,
  INDEX `idx_credit_level`(`credit_level` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '跑腿员信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_runner_info
-- ----------------------------
INSERT INTO `t_runner_info` VALUES (2, 6, '赵四', '512412198907152451', 'http://localhost:8088/api/uploads/20260203/0d0c7a78c159469d9a7624c9918515cb.jpg', 'http://localhost:8088/api/uploads/20260203/f1556c9aa1964770ad0bb4b06ce41e4d.jpg', 2, '2026-02-03 18:52:40', '', 1, 1, 100.00, NULL, 5000, '2026-02-03 16:56:31', '2026-02-03 16:57:41');
INSERT INTO `t_runner_info` VALUES (3, 7, '李华', '423212199907152351', 'http://localhost:8088/api/uploads/20260213/bec4e08f8d0d4ba9a6ac5aa534d7789f.jpg', 'http://localhost:8088/api/uploads/20260213/83786acdb991410eadc310bbbd6e03ae.jpg', 2, '2026-02-13 19:52:09', '', 1, 1, 100.00, NULL, 5000, '2026-02-13 19:51:47', '2026-02-13 19:51:47');

-- ----------------------------
-- Table structure for t_user
-- ----------------------------
DROP TABLE IF EXISTS `t_user`;
CREATE TABLE `t_user`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `openid` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '微信openid',
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '手机号',
  `username` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '账号',
  `password` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '密码（加密）',
  `nickname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '昵称',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '头像URL',
  `gender` tinyint NULL DEFAULT 0 COMMENT '性别（0未知1男2女）',
  `birthday` date NULL DEFAULT NULL COMMENT '生日',
  `user_type` tinyint NOT NULL DEFAULT 1 COMMENT '用户类型（1普通用户2跑腿员）',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '状态（0禁用1正常）',
  `balance` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '账户余额',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `is_deleted` tinyint NOT NULL DEFAULT 0 COMMENT '是否删除（0否1是）',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_openid`(`openid` ASC) USING BTREE,
  UNIQUE INDEX `uk_phone`(`phone` ASC) USING BTREE,
  INDEX `idx_user_type`(`user_type` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_user
-- ----------------------------
INSERT INTO `t_user` VALUES (1, NULL, '13800000000', 'admin', '$2a$10$qNuRrSQ/LdAMomgq7Jidieske6aOwO4hYQDYxA3g6kqkXtXblgFua', '系统管理员', 'http://localhost:8088/api/uploads/20260201/fbc3823364924709ace6789ee4c31e24.jpg', 0, NULL, 3, 1, 0.00, '2026-01-29 22:52:48', '2026-01-29 23:04:29', 0);
INSERT INTO `t_user` VALUES (2, 'mock_openid_1769858746230', NULL, 'wx_58746230', NULL, '微信用户1769858746297', NULL, 0, NULL, 1, 1, 0.00, '2026-01-31 19:25:46', '2026-01-31 19:25:46', 0);
INSERT INTO `t_user` VALUES (3, NULL, '15476547412', 'user5103016835', '$2a$10$/k5OOlmifGmpHwNUfgFvF.AQfihCqQBZSmIweZsWtZAZrjaJjluyK', '李四', NULL, 0, NULL, 1, 1, 55.00, '2026-02-01 15:17:48', '2026-02-13 20:38:19', 0);
INSERT INTO `t_user` VALUES (4, NULL, '18645124151', 'user1241517280', '$2a$10$WKrbGVORU6zHE29U1xgq8uZvUsgXhu.h9QTdsfBfmYWLHeedFVMhW', '用户4151', NULL, 0, NULL, 1, 1, 0.00, '2026-02-01 15:31:33', '2026-02-01 15:31:33', 0);
INSERT INTO `t_user` VALUES (5, NULL, '19574631524', 'user6315247298', '$2a$10$vnEFaQD9MzN3aDcBs4XhveHSn8jSPqXjYkRiUDF8GvS53AFbE40gy', '王五', NULL, 0, NULL, 1, 1, 0.00, '2026-02-01 15:33:09', '2026-02-01 15:33:09', 0);
INSERT INTO `t_user` VALUES (6, NULL, '18354785654', 'user6348923753', '$2a$10$5wbo9WA9JnQSLlaytBvh5e37KdFk1XfVUcoPJvC2/qURqckpS6AZW', '赵四', NULL, 0, NULL, 2, 1, 0.00, '2026-02-02 20:08:41', '2026-02-13 20:38:11', 0);
INSERT INTO `t_user` VALUES (7, NULL, '18744454121', 'lihua', '$2a$10$QdMTLovD4BubZSohhnc2deNurOlrWNCVSvEhBigF3.H1sfkuBZR2O', '李华', 'http://localhost:8088/api/uploads/20260213/08d3fd4d303047568199155f0f842c6a.jpg', 1, NULL, 2, 1, 0.00, '2026-02-13 19:44:05', '2026-02-13 19:44:05', 0);
INSERT INTO `t_user` VALUES (8, NULL, '17845984514', 'xiaoming', '$2a$10$G4p.jPhIIuNsXjYfItwCzOa123oJ1N4I4SSXtuPPb8jNO6WXnBKcW', '小明', 'http://localhost:8088/api/uploads/20260213/2562ac89fe30419d9368a6245675232a.jpg', 1, NULL, 1, 1, 0.00, '2026-02-13 19:46:41', '2026-02-13 19:46:41', 0);

-- ----------------------------
-- Table structure for t_withdrawal_record
-- ----------------------------
DROP TABLE IF EXISTS `t_withdrawal_record`;
CREATE TABLE `t_withdrawal_record`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `amount` decimal(10, 2) NOT NULL COMMENT '提现金额',
  `fee` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '手续费',
  `actual_amount` decimal(10, 2) NOT NULL COMMENT '实际到账金额',
  `account_type` tinyint NOT NULL COMMENT '账户类型（1支付宝2微信3银行卡）',
  `account_info` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '账户信息',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '状态（1待审核2已通过3已驳回4已到账）',
  `audit_time` datetime NULL DEFAULT NULL COMMENT '审核时间',
  `transfer_time` datetime NULL DEFAULT NULL COMMENT '转账时间',
  `reject_reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '驳回原因',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '提现记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_withdrawal_record
-- ----------------------------
INSERT INTO `t_withdrawal_record` VALUES (1, 6, 18.00, 0.18, 17.82, 2, 'x3286352667', 4, '2026-02-13 19:21:16', '2026-02-13 19:21:21', NULL, '2026-02-13 18:47:38', '2026-02-13 18:47:38');
INSERT INTO `t_withdrawal_record` VALUES (2, 7, 31.50, 0.32, 31.18, 2, '18744454121', 4, '2026-02-13 20:09:45', '2026-02-13 20:09:48', NULL, '2026-02-13 20:09:31', '2026-02-13 20:09:31');

SET FOREIGN_KEY_CHECKS = 1;
