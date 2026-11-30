/*
Navicat MySQL Data Transfer

Source Server         : one
Source Server Version : 80011
Source Host           : localhost:3306
Source Database       : campus_food

Target Server Type    : MYSQL
Target Server Version : 80011
File Encoding         : 65001

Date: 2025-12-13 23:33:20
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for canteen
-- ----------------------------
DROP TABLE IF EXISTS `canteen`;
CREATE TABLE `canteen` (
  `canteen_id` int(11) NOT NULL AUTO_INCREMENT,
  `canteen_name` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `location` varchar(200) COLLATE utf8_unicode_ci DEFAULT NULL,
  `open_time` time DEFAULT NULL,
  PRIMARY KEY (`canteen_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- ----------------------------
-- Records of canteen
-- ----------------------------
INSERT INTO `canteen` VALUES ('1', '第一食堂', '教学楼A座1楼', '06:30:00');
INSERT INTO `canteen` VALUES ('2', '第二食堂', '教学楼B座1楼', '06:30:00');

-- ----------------------------
-- Table structure for complaint
-- ----------------------------
DROP TABLE IF EXISTS `complaint`;
CREATE TABLE `complaint` (
  `complaint_id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `reason` text COLLATE utf8_unicode_ci NOT NULL,
  `admin_feedback` text COLLATE utf8_unicode_ci,
  `handle_time` datetime DEFAULT NULL,
  `order_id` int(11) NOT NULL,
  `complainter_id` int(11) NOT NULL,
  `admin_id` int(11) NOT NULL,
  `status` varchar(50) COLLATE utf8_unicode_ci DEFAULT 'pending',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`complaint_id`),
  KEY `FK_用户投诉` (`complainter_id`),
  KEY `FK_管理员处理` (`admin_id`),
  KEY `FK_被投诉` (`order_id`),
  CONSTRAINT `FK_用户投诉` FOREIGN KEY (`complainter_id`) REFERENCES `user` (`user_id`),
  CONSTRAINT `FK_管理员处理` FOREIGN KEY (`admin_id`) REFERENCES `user` (`user_id`),
  CONSTRAINT `FK_被投诉` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- ----------------------------
-- Records of complaint
-- ----------------------------
INSERT INTO `complaint` VALUES ('1', '送餐延迟', '订单超时30分钟未送达', '已联系跑腿员，给予警告处理', '2024-06-15 14:00:00', '1', '3', '4', 'pending', '2025-12-01 22:16:36');
INSERT INTO `complaint` VALUES ('3', 'service', '测试服务', null, null, '16', '6', '4', 'pending', '2025-12-01 22:35:28');
INSERT INTO `complaint` VALUES ('4', 'quality', '馊了', null, null, '18', '6', '4', 'pending', '2025-12-13 20:43:12');
INSERT INTO `complaint` VALUES ('5', 'other', '不好吃', null, null, '20', '8', '4', 'pending', '2025-12-13 21:27:23');
INSERT INTO `complaint` VALUES ('6', 'quality', '不好吃，坏了', null, null, '21', '9', '4', 'pending', '2025-12-13 21:39:13');
INSERT INTO `complaint` VALUES ('7', 'other', '菜放久了不好吃', null, null, '22', '10', '4', 'pending', '2025-12-13 21:45:24');

-- ----------------------------
-- Table structure for dish
-- ----------------------------
DROP TABLE IF EXISTS `dish`;
CREATE TABLE `dish` (
  `dish_id` int(11) NOT NULL AUTO_INCREMENT,
  `dish_name` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `price` decimal(8,2) NOT NULL,
  `spicy_level` int(11) DEFAULT NULL,
  `merchant_id` int(11) NOT NULL,
  `category` varchar(20) COLLATE utf8_unicode_ci DEFAULT 'other',
  `description` text COLLATE utf8_unicode_ci,
  `image_url` varchar(500) COLLATE utf8_unicode_ci DEFAULT NULL,
  `is_available` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`dish_id`),
  KEY `FK_提供` (`merchant_id`),
  CONSTRAINT `FK_提供` FOREIGN KEY (`merchant_id`) REFERENCES `merchant` (`merchant_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- ----------------------------
-- Records of dish
-- ----------------------------
INSERT INTO `dish` VALUES ('1', '宫保鸡丁', '25.00', '3', '1', 'lunch', '好吃', null, '1', '2025-12-02 16:02:37');
INSERT INTO `dish` VALUES ('2', '麻婆豆腐', '18.00', '4', '1', 'lunch', '麻辣下饭', null, '1', '2025-12-02 16:02:37');
INSERT INTO `dish` VALUES ('3', '牛肉面', '15.00', '2', '2', 'lunch', '牛肉包够', null, '1', '2025-12-02 16:02:37');
INSERT INTO `dish` VALUES ('4', '炸酱面', '12.00', '1', '2', 'lunch', '分量足', null, '1', '2025-12-02 16:02:37');
INSERT INTO `dish` VALUES ('5', '鸡腿饭', '12.00', '0', '3', 'lunch', '快餐首选', null, '1', '2025-12-02 16:02:37');
INSERT INTO `dish` VALUES ('6', '红烧肉饭', '15.00', '1', '3', 'lunch', '超满足', null, '1', '2025-12-02 16:02:37');

-- ----------------------------
-- Table structure for merchant
-- ----------------------------
DROP TABLE IF EXISTS `merchant`;
CREATE TABLE `merchant` (
  `merchant_id` int(11) NOT NULL AUTO_INCREMENT,
  `merchant_name` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `window_no` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL,
  `mer_phone` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL,
  `canteen_id` int(11) NOT NULL,
  `description` text COLLATE utf8_unicode_ci,
  `business_hours` varchar(100) COLLATE utf8_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`merchant_id`),
  KEY `FK_属于` (`canteen_id`),
  CONSTRAINT `FK_属于` FOREIGN KEY (`canteen_id`) REFERENCES `canteen` (`canteen_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- ----------------------------
-- Records of merchant
-- ----------------------------
INSERT INTO `merchant` VALUES ('1', '川味小炒', 'A-12', '13800138111', '1', '正宗川菜', '10:30-14:00, 16:30-20:00');
INSERT INTO `merchant` VALUES ('2', '面食坊', 'A-15', '13800138112', '1', '各地面食应有尽有', '10:00-20:00');
INSERT INTO `merchant` VALUES ('3', '快餐窗口', 'B-08', '13800138113', '2', '味道一流', '11:00-19:00');

-- ----------------------------
-- Table structure for orderdetail
-- ----------------------------
DROP TABLE IF EXISTS `orderdetail`;
CREATE TABLE `orderdetail` (
  `detail_id` int(11) NOT NULL AUTO_INCREMENT,
  `qty` int(11) NOT NULL,
  `unit_price` decimal(8,2) NOT NULL,
  `order_id` int(11) NOT NULL,
  `dish_id` int(11) NOT NULL,
  PRIMARY KEY (`detail_id`),
  KEY `FK_包含` (`order_id`),
  KEY `FK_对应菜品` (`dish_id`),
  CONSTRAINT `FK_包含` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  CONSTRAINT `FK_对应菜品` FOREIGN KEY (`dish_id`) REFERENCES `dish` (`dish_id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- ----------------------------
-- Records of orderdetail
-- ----------------------------
INSERT INTO `orderdetail` VALUES ('1', '2', '25.00', '1', '1');
INSERT INTO `orderdetail` VALUES ('2', '1', '18.00', '1', '2');
INSERT INTO `orderdetail` VALUES ('3', '1', '15.00', '2', '3');
INSERT INTO `orderdetail` VALUES ('4', '2', '12.00', '3', '5');
INSERT INTO `orderdetail` VALUES ('6', '2', '25.00', '4', '1');
INSERT INTO `orderdetail` VALUES ('7', '1', '25.00', '5', '1');
INSERT INTO `orderdetail` VALUES ('8', '2', '25.00', '6', '1');
INSERT INTO `orderdetail` VALUES ('9', '1', '18.00', '6', '2');
INSERT INTO `orderdetail` VALUES ('10', '1', '12.00', '16', '4');
INSERT INTO `orderdetail` VALUES ('11', '1', '12.00', '17', '5');
INSERT INTO `orderdetail` VALUES ('12', '1', '25.00', '18', '1');
INSERT INTO `orderdetail` VALUES ('13', '1', '18.00', '18', '2');
INSERT INTO `orderdetail` VALUES ('14', '1', '15.00', '19', '3');
INSERT INTO `orderdetail` VALUES ('15', '1', '12.00', '19', '4');
INSERT INTO `orderdetail` VALUES ('16', '1', '12.00', '20', '5');
INSERT INTO `orderdetail` VALUES ('17', '1', '15.00', '20', '6');
INSERT INTO `orderdetail` VALUES ('18', '1', '12.00', '21', '5');
INSERT INTO `orderdetail` VALUES ('19', '1', '15.00', '21', '6');
INSERT INTO `orderdetail` VALUES ('20', '1', '25.00', '22', '1');
INSERT INTO `orderdetail` VALUES ('21', '1', '18.00', '22', '2');

-- ----------------------------
-- Table structure for orders
-- ----------------------------
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL AUTO_INCREMENT,
  `status` varchar(10) COLLATE utf8_unicode_ci NOT NULL,
  `order_time` datetime NOT NULL,
  `fetch_time` datetime DEFAULT NULL,
  `finish_time` datetime DEFAULT NULL,
  `tip` decimal(8,2) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `demander_id` int(11) NOT NULL,
  `runner_id` int(11) DEFAULT NULL,
  `canteen_id` int(11) NOT NULL,
  `merchant_id` int(11) NOT NULL,
  `delivery_address` varchar(255) COLLATE utf8_unicode_ci DEFAULT '',
  `contact_phone` varchar(20) COLLATE utf8_unicode_ci DEFAULT '',
  PRIMARY KEY (`order_id`),
  KEY `idx_order_status` (`status`),
  KEY `FK_发布需求` (`demander_id`),
  KEY `FK_商家id` (`merchant_id`),
  KEY `FK_接单` (`runner_id`),
  KEY `FK_食堂id` (`canteen_id`),
  CONSTRAINT `FK_发布需求` FOREIGN KEY (`demander_id`) REFERENCES `user` (`user_id`),
  CONSTRAINT `FK_商家id` FOREIGN KEY (`merchant_id`) REFERENCES `merchant` (`merchant_id`),
  CONSTRAINT `FK_接单` FOREIGN KEY (`runner_id`) REFERENCES `user` (`user_id`),
  CONSTRAINT `FK_食堂id` FOREIGN KEY (`canteen_id`) REFERENCES `canteen` (`canteen_id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- ----------------------------
-- Records of orders
-- ----------------------------
INSERT INTO `orders` VALUES ('1', 'completed', '2024-06-15 12:00:00', null, null, '5.00', '50.00', '1', '5', '1', '1', '', '');
INSERT INTO `orders` VALUES ('2', 'pending', '2024-06-15 12:30:00', null, null, '3.00', null, '1', null, '1', '2', '', '');
INSERT INTO `orders` VALUES ('3', 'completed', '2024-06-15 13:00:00', null, '2025-12-03 21:22:47', '4.00', null, '3', '5', '2', '3', '', '');
INSERT INTO `orders` VALUES ('4', 'pending', '2025-11-08 20:47:27', null, null, null, '50.00', '2', null, '1', '1', '', '');
INSERT INTO `orders` VALUES ('5', 'pending', '2025-11-08 20:48:31', null, null, null, '0.00', '1', null, '1', '1', '', '');
INSERT INTO `orders` VALUES ('6', 'completed', '2025-11-08 20:50:12', null, '2025-12-13 20:31:23', null, '50.00', '2', '7', '1', '1', '', '');
INSERT INTO `orders` VALUES ('16', 'completed', '2025-11-09 16:41:16', '2025-11-09 16:27:00', '2025-12-02 21:26:04', '10.00', '0.00', '6', '7', '1', '2', '艺术楼北门楼下', '');
INSERT INTO `orders` VALUES ('17', 'accepted', '2025-12-03 18:58:57', '2025-12-20 18:58:00', null, '10.00', '0.00', '7', '5', '2', '3', '理工楼L1楼下', '13800138005');
INSERT INTO `orders` VALUES ('18', 'completed', '2025-12-03 21:37:41', '2025-12-28 21:37:00', '2025-12-13 20:31:30', '10.00', '25.00', '6', '7', '1', '1', '生物楼', '13800138004');
INSERT INTO `orders` VALUES ('19', 'pending', '2025-12-13 20:38:39', '2025-12-14 23:40:00', null, '10.00', '15.00', '6', null, '1', '2', '理工楼L1', '13800138004');
INSERT INTO `orders` VALUES ('20', 'completed', '2025-12-13 21:25:04', '2025-12-14 23:26:00', '2025-12-13 21:26:55', '5.00', '12.00', '8', '7', '2', '3', '文学楼一楼', '13800138006');
INSERT INTO `orders` VALUES ('21', 'completed', '2025-12-13 21:37:09', '2025-12-14 02:41:00', '2025-12-13 21:38:20', '5.00', '12.00', '9', '7', '2', '3', '文学楼一楼', '13800138007');
INSERT INTO `orders` VALUES ('22', 'completed', '2025-12-13 21:43:22', '2025-12-14 09:35:00', '2025-12-13 21:44:30', '10.00', '25.00', '10', '7', '1', '1', '艺术楼一楼', '13800138008');

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `college` varchar(100) COLLATE utf8_unicode_ci DEFAULT NULL,
  `grade` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL,
  `phone` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL,
  `pwd` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `role` varchar(10) COLLATE utf8_unicode_ci NOT NULL,
  `status` varchar(10) COLLATE utf8_unicode_ci NOT NULL,
  `card_no` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL COMMENT '校园卡号',
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES ('1', '张三', '计算机学院', '2022级', '13800138001', '$2a$10$bgmz13K0ID9pi1uWAmJaFux9NMPx2aElwk1Zh7D6jIYdfVervwcme', 'student', 'active', '2022001001');
INSERT INTO `user` VALUES ('2', '李四', '软件学院', '2019级', '13800138002', '$2a$10$bgmz13K0ID9pi1uWAmJaFux9NMPx2aElwk1Zh7D6jIYdfVervwcme', 'student', 'active', '2019001002');
INSERT INTO `user` VALUES ('3', '王五', '电子学院', '2023级', '13800138003', '$2a$10$bgmz13K0ID9pi1uWAmJaFux9NMPx2aElwk1Zh7D6jIYdfVervwcme', 'student', 'active', '2023001003');
INSERT INTO `user` VALUES ('4', '系统管理员', '', '', 'admin', '$2a$10$sI4TRDugpjECtgyBB8ETuOvBjVIihiC.JwHUedeZwpvXDe/Tvxsnm', 'admin', 'active', '');
INSERT INTO `user` VALUES ('5', '测试用户', '计算机学院', '2022级', '13800138000', '$2a$10$bgmz13K0ID9pi1uWAmJaFux9NMPx2aElwk1Zh7D6jIYdfVervwcme', 'runner', 'active', '2022001000');
INSERT INTO `user` VALUES ('6', '谢某', '人工智能学院', '2024级', '13800138004', '$2a$10$bgmz13K0ID9pi1uWAmJaFux9NMPx2aElwk1Zh7D6jIYdfVervwcme', 'student', 'active', '2023001004');
INSERT INTO `user` VALUES ('7', '跑腿员', '人文学院', '2024', '13800138005', '$2a$10$6rj8s8ePJu5Ju6eo6297j.md7SPz7xJBHp2mtLu4NKyU9wc.48ZY.', 'runner', 'active', '2024001005');
INSERT INTO `user` VALUES ('8', '谢问', '教育学院', '2023', '13800138006', '$2a$10$8BdCFfcvTKrlBrcOS/eJKOzfpS7yQuQxRFTFDPDY/CsKNjZkljbt2', 'student', 'active', '2023001005');
INSERT INTO `user` VALUES ('9', '谢以', '教育学院', '2022', '13800138007', '$2a$10$z5IWvBERUbQjjQ0tLqpJqOGVI4tT4HdKfCSa.xsOxjT7my3h2NLZi', 'student', 'active', '2022001007');
INSERT INTO `user` VALUES ('10', '谢一', '网络与新媒体', '2023', '13800138008', '$2a$10$2PtWfwAh2ZnJOjakdLN8qO7YhsjELVIaCisJ9x/z3DdwHJtbFdrp.', 'student', 'active', '2023003001');

-- ----------------------------
-- Table structure for violation
-- ----------------------------
DROP TABLE IF EXISTS `violation`;
CREATE TABLE `violation` (
  `viol_id` int(11) NOT NULL AUTO_INCREMENT,
  `viol_type` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `viol_time` datetime NOT NULL,
  `penalty_type` varchar(1024) COLLATE utf8_unicode_ci DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`viol_id`),
  KEY `FK_违规` (`user_id`),
  CONSTRAINT `FK_违规` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- ----------------------------
-- Records of violation
-- ----------------------------
INSERT INTO `violation` VALUES ('1', '送餐严重超时', '2024-06-15 13:30:00', '警告处理', '2');

-- ----------------------------
-- View structure for v_order_comprehensive_summary
-- ----------------------------
DROP VIEW IF EXISTS `v_order_comprehensive_summary`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_order_comprehensive_summary` AS select `o`.`order_id` AS `order_id`,`o`.`order_time` AS `order_time`,`o`.`status` AS `order_status`,`o`.`total_amount` AS `total_amount`,`o`.`tip` AS `tip`,`o`.`fetch_time` AS `fetch_time`,`o`.`finish_time` AS `finish_time`,`demander`.`user_id` AS `demander_id`,`demander`.`name` AS `demander_name`,`demander`.`phone` AS `demander_phone`,`demander`.`college` AS `demander_college`,`runner`.`user_id` AS `runner_id`,`runner`.`name` AS `runner_name`,`runner`.`phone` AS `runner_phone`,`c`.`canteen_name` AS `canteen_name`,`c`.`location` AS `canteen_location`,`m`.`merchant_name` AS `merchant_name`,`m`.`window_no` AS `window_no`,count(`od`.`detail_id`) AS `total_items`,sum(`od`.`qty`) AS `total_quantity`,(case when (`comp`.`complaint_id` is not null) then 'has_complaint' else 'no_complaint' end) AS `complaint_status` from ((((((`orders` `o` join `user` `demander` on((`o`.`demander_id` = `demander`.`user_id`))) left join `user` `runner` on((`o`.`runner_id` = `runner`.`user_id`))) join `canteen` `c` on((`o`.`canteen_id` = `c`.`canteen_id`))) join `merchant` `m` on((`o`.`merchant_id` = `m`.`merchant_id`))) left join `orderdetail` `od` on((`o`.`order_id` = `od`.`order_id`))) left join `complaint` `comp` on((`o`.`order_id` = `comp`.`order_id`))) group by `o`.`order_id`,`o`.`order_time`,`o`.`status`,`o`.`total_amount`,`o`.`tip`,`o`.`fetch_time`,`o`.`finish_time`,`demander`.`user_id`,`demander`.`name`,`demander`.`phone`,`demander`.`college`,`runner`.`user_id`,`runner`.`name`,`runner`.`phone`,`c`.`canteen_name`,`c`.`location`,`m`.`merchant_name`,`m`.`window_no`,`comp`.`complaint_id` order by `o`.`order_time` desc ;

-- ----------------------------
-- Procedure structure for sp_get_user_order_stats
-- ----------------------------
DROP PROCEDURE IF EXISTS `sp_get_user_order_stats`;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_user_order_stats`(IN user_id_param INT)
BEGIN
    SELECT 
        COUNT(*) as total_orders,
        SUM(total_amount) as total_spent,
        AVG(total_amount) as avg_order_value,
        MAX(order_time) as last_order_date
    FROM orders 
    WHERE demander_id = user_id_param 
    AND status = 'completed';
END
;;
DELIMITER ;
DROP TRIGGER IF EXISTS `calculate_order_total`;
DELIMITER ;;
CREATE TRIGGER `calculate_order_total` BEFORE INSERT ON `orderdetail` FOR EACH ROW BEGIN
    -- 自动设置单价（从dish表获取）
    SET NEW.unit_price = (SELECT price FROM dish WHERE dish_id = NEW.dish_id);
    
    -- 更新订单总金额
    UPDATE orders 
    SET total_amount = (
        SELECT COALESCE(SUM(unit_price * qty), 0)
        FROM orderdetail 
        WHERE order_id = NEW.order_id
    )
    WHERE order_id = NEW.order_id;
END
;;
DELIMITER ;
