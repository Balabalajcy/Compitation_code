-- MySQL dump 10.13  Distrib 5.7.44, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: travel_db
-- ------------------------------------------------------
-- Server version	5.7.44-log

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `attractions`
--

DROP TABLE IF EXISTS `attractions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `attractions` (
  `attraction_id` char(36) NOT NULL COMMENT '景点ID',
  `title` varchar(255) NOT NULL COMMENT '景点标题',
  `cover` varchar(255) NOT NULL COMMENT '封面图路径',
  `introduction` text COMMENT '景点介绍',
  `day_id` char(36) NOT NULL COMMENT '关联行程ID',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`attraction_id`),
  KEY `day_id` (`day_id`),
  CONSTRAINT `attractions_ibfk_1` FOREIGN KEY (`day_id`) REFERENCES `days` (`day_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attractions`
--

/*!40000 ALTER TABLE `attractions` DISABLE KEYS */;
INSERT INTO `attractions` VALUES ('174a65cf-6d76-4e6b-8d02-36b3c83955ba','白鹅岭','/images/1.jpg','黄山风景区北部','2ab4976a-aaec-45a8-a932-9a159719d2ad','2025-06-19 00:00:00','2025-06-19 00:00:00'),('dd300ba9-78d7-41ef-9f2c-87d3e1433314','云谷寺','/images/1.jpg','黄山后山登山起点','2ab4976a-aaec-45a8-a932-9a159719d2ad','2025-06-19 00:00:00','2025-06-19 00:00:00');
/*!40000 ALTER TABLE `attractions` ENABLE KEYS */;

--
-- Table structure for table `comments`
--

DROP TABLE IF EXISTS `comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `comments` (
  `commentId` char(36) NOT NULL COMMENT '评论ID',
  `rating` float NOT NULL COMMENT '评论评分',
  `content` text NOT NULL COMMENT '评论内容',
  `date` datetime NOT NULL COMMENT '评论时间',
  `spot_detail_id` varchar(255) NOT NULL COMMENT '景点ID',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`commentId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comments`
--

/*!40000 ALTER TABLE `comments` DISABLE KEYS */;
INSERT INTO `comments` VALUES ('1a4fb883-74c5-488b-bd5a-e21f5e685b89',5,'想知道10.1可以早上去排队买竹筏能买到嘛','2025-07-01 19:24:40','df36ed23-9ba7-45df-8d68-2e5cc504acf7','2025-07-01 19:24:43','2025-07-01 19:24:45'),('3106a320-990f-49dc-b3e4-b84279dd7a7c',4,'过两天准备去黄山有没有需要特别注意的呀','2024-08-20 00:00:00','5afa3c1f-e957-46a2-b7d2-db47fd2ea43b','2025-06-12 00:00:00','2025-06-12 00:00:00'),('3d511323-af20-4eeb-aa32-579ca1957d22',5,'都好美啊。怪不得乾隆老喜欢下江南','2025-05-01 19:13:52','320126e0-1ddd-421f-8a06-7d80d9032399','2025-07-01 19:11:24','2025-07-01 19:11:26'),('69dfc4f6-8c84-4d0b-b27e-8e94f0452b1f',5,'当我站在午门前，仰头看着那巍峨的城楼和朱红的高墙，一下子就被拉回了几百年前。那种扑面而来的历史厚重感，让我忍不住感叹，这就是课本里才有的场景啊！走进故宫，就像穿越进了古代的画卷，脚下的每一块石板、头顶的每一片琉璃瓦，都像是在诉说着过去的故事。','2025-07-01 19:30:20','a6df30ec-2342-43eb-8bf5-360f3dc7b1a3','2025-07-01 19:30:23','2025-07-01 19:30:24'),('6fec2bf6-60d8-4cf8-94ae-416b2afde9c7',2,'现在天气热，推荐室内比较好。如果带了小孩，可以去正佳广场，有很多展览和机动游戏。可以去南越王博物馆和十三行博物馆，一个粤王故事一个奢侈品展览。可以去广东省博物馆，如果预约得到票的话。。。可以去白天鹅大湾区艺术中心，够大，可以乱跑。可以去大学城的广东科技中心，也是很大。可以预约活动，但看是否时间合适。例如通过天文望远镜观看夏季星空的，需要晚上才行，可能弄得比较晚。如果没看过马戏，可以看看长隆大马戏，不过现在旺季好像涨价了。如果都是成年人，可以广州塔坐有轨电车，在琶醍下，酒吧街有驻唱，夜景还行。不过广州最美的夜景是花城广场。','2025-07-01 19:49:26','8d2a4c4f-27b1-4287-b128-05736d59e23e','2025-07-01 19:49:28','2025-07-01 19:49:31'),('8d44063e-3c11-4876-8797-6907e7542ebc',5,'本地人悄悄告诉你，南大门排队检票，往最左边停车场走到头走小门直接进大厅排队上大巴车，能省一小时','2024-08-20 00:00:00','5afa3c1f-e957-46a2-b7d2-db47fd2ea43b','2025-06-12 00:00:00','2025-06-12 00:00:00'),('97ca40d9-f8a6-431b-81b4-9a1398787b8b',5,'碧海蓝天，海岛风情：鼓浪屿四周环海，碧绿的海水与蓝天相接，形成一幅动人的画卷。漫步在柔软的沙滩上，听海浪轻拍岸边，感受海风的轻拂，仿佛置身于人间仙境。','2025-07-01 19:35:01','4f69ee71-9596-4f6b-90c8-75d8eb0c87ac','2025-07-01 19:35:04','2025-07-01 19:35:06'),('9a59c51d-1abd-49b8-ba13-bfb22a4ab066',1,'来之前说是比三亚的水还清，比大连的海还要蓝，结果踩了大雷。岛上不仅脏乱差，还有大面积人工养殖基地，海风都有一股腥味还好意思取名叫彩虹海，远看真是丑得要命','2025-07-01 19:26:49','4e84e13d-6087-4d9b-a374-1edc9b4b92f3','2025-07-01 19:26:52','2025-07-01 19:26:54'),('dcf24b50-f145-49db-a8ef-fd8c52a0d426',2,'门票90元，不是说门票多贵，而是景区内对不起这门票。入口处设了一个大棚。也未细细检查，有些车就放进去了，说是他知道哪些车是本地居民（估计看车牌），门票村民也能拿钱。','2025-07-01 19:48:15','d4d9f834-306d-4877-8a42-e41d4f335c71','2025-07-01 19:48:17','2025-07-01 19:48:19');
/*!40000 ALTER TABLE `comments` ENABLE KEYS */;

--
-- Table structure for table `cultures`
--

DROP TABLE IF EXISTS `cultures`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cultures` (
  `culture_id` varchar(255) NOT NULL COMMENT '文化ID',
  `title` varchar(255) NOT NULL COMMENT '文化名称',
  `region` varchar(255) NOT NULL COMMENT '所属区域',
  `cover` varchar(255) NOT NULL COMMENT '封面图片',
  `description` varchar(255) NOT NULL COMMENT '文化描述',
  PRIMARY KEY (`culture_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cultures`
--

/*!40000 ALTER TABLE `cultures` DISABLE KEYS */;
INSERT INTO `cultures` VALUES ('0ecc8952-a5e7-419f-8c7c-99cbc7e5aca4','赛龙舟','south','/images/sailonghzhou.png','赛龙舟（九江传统龙舟、三人燕尾龙舟竞技、小榄赛龙艇）、南派花毽、太虚拳、咏春拳、抛锣等。'),('2a3910c6-c047-4656-9fd9-b575992c2d44','京剧','north','/images/jingju.png','发源于北京，融合唱、念、做、打，代表剧目如《霸王别姬》《贵妃醉酒》'),('6098f0c2-6686-4fdb-8ce5-2efbcb1dab15','妈祖','east','/images/mazu.png','妈祖信仰，靠山面海的福建透着对海洋的深情。'),('aa3a19e8-eccd-4b1e-82f2-9acf4b2d3ffe','河北梆子','north','/images/hebei.png','以高亢激越的唱腔为特点，2006年被列入国家级非物质文化遗产名录'),('b953d72b-7e0c-43ca-a521-1abe223267e6','山西晋剧‌','north','/images/shangxi.png','注重细腻表演与音乐伴奏，代表经典《打金枝》。‌‌注重细腻表演与音乐伴奏，代表经典《打金枝》。‌‌\r\n'),('bf30824c-3ec6-475b-a7ba-78f10d69456b','陶瓷','east','/images/taoci.png','景德镇陶瓷世界闻名，从制作到禁忌歌谣都有深厚历史底蕴。'),('ec95511a-8256-43a0-a999-670f07643e76','潮汕文化','south','/images/chaoshang.png','也称潮州文化，隶属岭南文化，广东三大文化之一。潮汕文化是古代潮州土著文化、中原文化和海外文化相融合而产生和发展的文化，以潮汕英歌舞、工夫茶、潮汕菜等为代表。'),('a3f7d8e2-91bc-4b7d-b4f0-ccf83e5b6219', '蔚县剪纸', 'north', '/images/weixian_paper_cut.png', '蔚县剪纸以其独特的镂空艺术、浓郁的乡土气息和精美的构图闻名，是河北省蔚县的传统民间艺术，具有极高的文化和观赏价值。');
/*!40000 ALTER TABLE `cultures` ENABLE KEYS */;

--
-- Table structure for table `customs`
--

DROP TABLE IF EXISTS `customs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `customs` (
  `custom_id` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `desc` varchar(255) NOT NULL,
  `festival_id` char(36) NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`custom_id`),
  KEY `fk_custom_festival` (`festival_id`),
  CONSTRAINT `fk_custom_festival` FOREIGN KEY (`festival_id`) REFERENCES `festivals` (`festival_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customs`
--

/*!40000 ALTER TABLE `customs` DISABLE KEYS */;
INSERT INTO `customs` VALUES ('300569c9-f794-4f16-aeeb-ab541e479ba4','中国','春节习俗可以分为年前习俗和节期习俗。年前习俗一般是从腊月二十三开始,一直到除夕,如祭灶官、扫房子、拐豆腐、割块肉、杀年鸡、蒸枣花、蒸馒头、贴门齐等;','ccb6f5e8-4a73-4b56-8eb7-5e8fd9d92a29','2025-06-30 20:45:21','2025-06-30 20:45:23'),('46ed2f76-3b07-4e81-8a77-fd2f3eb49736','中国','中国国庆节的习俗主要包括张灯结彩、国庆长假、阅兵仪式、升旗典礼等全民性活动，既传承传统文化又彰显现代国家特色‌。‌‌','6f8d055e-2982-4862-9608-e14fd9b0493e','2025-06-30 20:46:09','2025-06-30 20:46:12'),('48b1c4e9-1a5b-4abc-9f0c-8111eb33cb36','广东','佛山、广州白云区等地用稻草扎龙身插香烛，青壮年赤膊舞动火龙穿行街巷，寓意趋吉避凶、祈求丰收。‌‌‌‌佛山、广州白云区等地用稻草扎龙身插香烛，青壮年赤膊舞动火龙穿行街巷，寓意趋吉避凶、祈求丰收。‌‌‌‌\r\n','0e275a5e-11cd-42a6-b582-449ab55c37cc','2025-06-30 20:41:21','2025-06-30 20:41:23'),('bfa1704d-48ee-4a03-975b-66ca77aa64d2','中国','五一劳动节,就是唤醒人们的劳动意识,树立正确的劳动观,形成全社会崇尚劳动、尊重劳动成果的良好氛围','1b9a0140-2978-40db-932b-f674ab98d51a','2025-06-30 20:44:44','2025-06-30 20:44:46'),('ee37f6ef-ecab-4993-8604-9ae058c5a9cb','广东','主要有扒龙船、食粽、插艾草、龙点睛、拜神祭祖、祈福消灾、打午时水、插艾草、睇龙船、龙船饭、聚午宴、放纸鸢、洗草药水、浸龙舟水等等','0c6d2b28-5639-4771-bf50-569e36bf5c9b','2025-06-30 20:42:37','2025-06-30 20:42:39'),('f18cf6b4-f6d1-4caa-a870-d98144baa27c','中国','上坟扫墓，祭拜祖先，这是清明节的主要习俗。一般会到坟前铲除杂草，放上供品，上香燃纸钱，或简单地献上一束鲜花，以寄托对先人的怀念。','14972dfd-46e1-4224-8b8e-900e729f2928','2025-06-30 20:43:52','2025-06-30 20:43:54');
/*!40000 ALTER TABLE `customs` ENABLE KEYS */;

--
-- Table structure for table `days`
--

DROP TABLE IF EXISTS `days`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `days` (
  `day_id` char(36) NOT NULL COMMENT '行程ID',
  `dispose_detail_id` varchar(36) NOT NULL COMMENT '关联行程ID',
  `date` date NOT NULL,
  `activity` text COMMENT '活动安排',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`day_id`),
  KEY `dispose_detail_id` (`dispose_detail_id`),
  CONSTRAINT `days_ibfk_1` FOREIGN KEY (`dispose_detail_id`) REFERENCES `dispose_details` (`dispose_detail_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `days`
--

/*!40000 ALTER TABLE `days` DISABLE KEYS */;
INSERT INTO `days` VALUES ('12e6d660-ec8f-41a8-9b19-1e0da6b24cc6','7d63b5e6-62ef-46a2-b329-58e62975d8b8','2025-06-30','汕头站—汕头小公园—宫戏台—邮政总局—开埠文化陈列馆—汕头旅社—西提公园—龙眼路','2025-07-01 20:34:47','2025-07-01 20:34:50'),('247c6c9c-81d0-45a8-93b2-fde920c29306','39184a21-e309-435b-bee2-f17e9bd1b22f','2025-07-01','南京博物院-明孝陵-美龄宫-音乐台-中山陵','2025-07-01 20:08:20','2025-07-01 20:08:22'),('2ab4976a-aaec-45a8-a932-9a159719d2ad','39184a21-e309-435b-bee2-f17e9bd1b22f','2025-07-01','遇难同胞纪念馆-总统府-老门东-夫子庙-秦淮河\r\n','2025-06-29 00:00:00','2025-06-29 00:00:00'),('613f11bd-f290-47c6-a4b4-47add8a18b41','7d63b5e6-62ef-46a2-b329-58e62975d8b8','2025-07-01','进岛—长山尾灯塔—田仔质地公园—钱澳湾灯塔—海丝广场—前江湾沙滩公园—葫芦山','2025-07-01 20:35:09','2025-07-01 20:35:12'),('a6e8ddb5-bb87-4593-a8a2-fdd1fc5435ad','7d63b5e6-62ef-46a2-b329-58e62975d8b8','2025-07-02','三囱崖灯塔—青澳湾沙滩—自然之门—2号公路—孤独的树—北回归线—汕头站','2025-07-01 20:35:38','2025-07-01 20:35:41'),('efa1eadc-dd40-4fbd-8c3d-7eeae83829d7','39184a21-e309-435b-bee2-f17e9bd1b22f','2025-07-01','红山动物园-鸡鸣寺-玄武湖-新街口-大报恩寺','2025-07-01 20:07:39','2025-07-01 20:07:41');
/*!40000 ALTER TABLE `days` ENABLE KEYS */;

--
-- Table structure for table `dialects`
--

DROP TABLE IF EXISTS `dialects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dialects` (
  `dialect_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '方言id',
  `standard` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '标准',
  `dialect` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '方言',
  `pinyin` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '拼音',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`dialect_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dialects`
--

/*!40000 ALTER TABLE `dialects` DISABLE KEYS */;
INSERT INTO `dialects` VALUES ('4e9e2764-43e6-4b01-99f0-4a350212d0fd','你好','雷猴','léi hóu','2025-06-30 00:00:00','2025-06-30 00:00:00'),('c9cbd849-88c5-4cd5-875e-080f5e19a9d6','自己人','胶己人','jiāo jǐ rén','2025-06-30 00:00:00','2025-06-30 00:00:00'),('f0feca07-bfca-45e4-ba4c-276f8b166d85','喝茶','食茶','shí chá','2025-06-30 00:00:00','2025-06-30 00:00:00');
/*!40000 ALTER TABLE `dialects` ENABLE KEYS */;

--
-- Table structure for table `dispose_details`
--

DROP TABLE IF EXISTS `dispose_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dispose_details` (
  `dispose_detail_id` char(36) NOT NULL COMMENT '行程ID',
  `title` varchar(255) NOT NULL COMMENT '行程标题',
  `cover` varchar(255) NOT NULL COMMENT '封面图路径',
  `startDate` date NOT NULL COMMENT '开始日期',
  `endDate` date NOT NULL COMMENT '结束日期',
  `weather` int(11) DEFAULT NULL COMMENT '天气信息',
  `notes` text COMMENT '注意事项',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`dispose_detail_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dispose_details`
--

/*!40000 ALTER TABLE `dispose_details` DISABLE KEYS */;
INSERT INTO `dispose_details` VALUES ('39184a21-e309-435b-bee2-f17e9bd1b22f','南京Citywalk路线 | 3天2晚保姆级攻略❗️','/images/nj.png','2024-08-15','2024-08-17',28,'DAY1⃣️: 遇难同胞纪念馆-总统府-老门东-夫子庙-秦淮河\r\nDAY2⃣️：红山动物园-鸡鸣寺-玄武湖-新街口-大报恩寺\r\nDAY3⃣️：南京博物院-明孝陵-美龄宫-音乐台-中山陵\r\n	\r\n?南京住宿建议\r\n1️⃣ 新街口商圈\r\n中心地带！地铁1/2号线交汇 ，去哪都方便，步行可达德基、明瓦廊等网红地，但价格较高\r\n?适合：预算充足/首次来南京的游客\r\n2️⃣ 夫子庙秦淮河\r\n夜游秦淮超方便，开窗就能看到秦淮河夜景，青旅/民宿集中，注意辨别，小心照骗！\r\n?适合：想体验老城南风情的文艺青年\r\n3️⃣ 鼓楼玄武湖周边\r\n离火车站近，步行到湖南路美食只需5分钟 ，性价比之选，安静又实惠，但部分老酒店设施较旧\r\n?适合：早起去玄武湖晨跑的养生党 /火车中转\r\n?【避坑指南】\r\n✅ 连锁酒店＞民宿（尤其带老人小孩）\r\n✅ 一定要看「最新差评」！装修/隔音问题藏不住','2025-06-29 00:00:00','2025-06-29 00:00:00'),('7d63b5e6-62ef-46a2-b329-58e62975d8b8','潮汕佛系游路线|3天2晚保姆级攻略~!','/images/cslx.jpg','2025-06-30','2025-07-02',35,'出行总花费1568.77元，主要在住宿、美食和交通。潮汕玩的都比较一般，美食值得体验，食材新鲜口感鲜嫩可口。本地肠粉+猪杂汤+牛肉火锅+生腌，一定要体验一下，赞赞赞！！','2025-07-01 20:33:06','2025-07-01 20:33:09');
/*!40000 ALTER TABLE `dispose_details` ENABLE KEYS */;

--
-- Table structure for table `disposes`
--

DROP TABLE IF EXISTS `disposes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `disposes` (
  `disposeId` char(36) NOT NULL COMMENT '自动生成UUid',
  `cover` varchar(255) NOT NULL COMMENT '行程封面图路径',
  `title` varchar(255) NOT NULL COMMENT '行程标题',
  `days` int(11) NOT NULL COMMENT '行程天数',
  `views` int(11) DEFAULT '0' COMMENT '浏览次数',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `dispose_detail_id` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`disposeId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `disposes`
--

/*!40000 ALTER TABLE `disposes` DISABLE KEYS */;
INSERT INTO `disposes` VALUES ('ba5d4b05-13fe-4178-bfdf-c6c1fd636977','/images/nj.png','南京Citywalk路线 | 3天2晚保姆级攻略❗️',3,2000,'2025-06-28 08:06:36','2025-06-28 08:06:36','39184a21-e309-435b-bee2-f17e9bd1b22f'),('d33d57b3-5eb8-467c-8165-36da53bfb4b5','/images/cs.jpg','潮汕佛系游路线|3天2晚保姆级攻略~!',5,2000,'2025-06-28 08:06:34','2025-06-28 08:06:34','7d63b5e6-62ef-46a2-b329-58e62975d8b8');
/*!40000 ALTER TABLE `disposes` ENABLE KEYS */;

--
-- Table structure for table `festivals`
--

DROP TABLE IF EXISTS `festivals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `festivals` (
  `festival_id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `date` varchar(255) NOT NULL,
  `cover` varchar(255) NOT NULL,
  `description` varchar(255) NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`festival_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `festivals`
--

/*!40000 ALTER TABLE `festivals` DISABLE KEYS */;
INSERT INTO `festivals` VALUES ('0c6d2b28-5639-4771-bf50-569e36bf5c9b','端午节','五月初五','/images/duanwujie.png','端午节，是中国四大传统节日之一，时间为农历五月初五，是集拜神祭祖、祈福辟邪、欢庆娱乐和饮食为一体的民俗大节。','2025-06-30 20:35:01','2025-06-30 20:35:01'),('0e275a5e-11cd-42a6-b582-449ab55c37cc','中秋节','八月十五','/images/zhongqiujie.png','中秋节（Mid-Autumn Festival），又称祭月节、月光诞、月亮节、拜月节、月娘节、团圆节、仲秋节、月夕等，是流行于中国众多民族中的传统节日，时间为农历八月十五，因其恰值三秋之半，故得此名','2025-06-30 20:35:01','2025-06-30 20:35:01'),('14972dfd-46e1-4224-8b8e-900e729f2928','清明节','三月初七','/images/qingming.png','清清明节，又称踏青节、行清节、三月节、祭祖节等，在每年4月4日至6日之间，是祭祀、祭祖和扫墓的节日。','2025-06-30 20:35:01','2025-06-30 20:35:01'),('1b9a0140-2978-40db-932b-f674ab98d51a','劳动节','五月一号','/images/laodongjie.png','每年的5月1日是国际劳动节,是全世界劳动人民的光辉节日。新中国成立后,中央人民政府于1949年12月规定5月1日为劳动节。','2025-06-30 20:35:01','2025-06-30 20:35:01'),('6f8d055e-2982-4862-9608-e14fd9b0493e','国庆节','十月一号','/images/guoqingjie.png','国庆节是由一个国家制定的用来纪念国家本身的法定节假日。它们通常是这个国家的独立、宪法的签署、元首诞辰或其他有重大纪念意义的周年纪念日。','2025-06-30 20:35:01','2025-06-30 20:35:01'),('ccb6f5e8-4a73-4b56-8eb7-5e8fd9d92a29','春节','正月初一','/images/chunjie.png','春节即中国农历新年，俗称新春、新岁、岁旦等，口头上又称过年、过大年，春节历史悠久，由上古时代岁首祈岁祭祀演变而来。','2025-06-30 20:35:01','2025-06-30 20:35:01');
/*!40000 ALTER TABLE `festivals` ENABLE KEYS */;

--
-- Table structure for table `raiders`
--

DROP TABLE IF EXISTS `raiders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `raiders` (
  `raiderId` varchar(255) NOT NULL COMMENT '攻略ID',
  `cover` varchar(255) NOT NULL COMMENT '攻略封面图路径',
  `title` varchar(255) NOT NULL COMMENT '攻略标题',
  `summary` varchar(255) NOT NULL COMMENT '攻略简介',
  `tags` json NOT NULL COMMENT '攻略标签',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `label` varchar(255) NOT NULL COMMENT '攻略分类',
  `raiders_detail_id` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`raiderId`),
  KEY `raider_detail_id` (`raiders_detail_id`),
  CONSTRAINT `raiders_ibfk_1` FOREIGN KEY (`raiders_detail_id`) REFERENCES `raiders_details` (`raiders_detail_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `raiders`
--

/*!40000 ALTER TABLE `raiders` DISABLE KEYS */;
INSERT INTO `raiders` VALUES ('13c1b50f-835a-4e64-9418-87331d08fa5a','/images/wgs.jpg','刚回来❗反穿武功山2天1夜攻略✅20个良心建议','武功山的美是真的?累也是真的?‍?\r\n如果出发前不做好万全准备，一定会累上加累?\r\n刚回来‼️','[\"江南\", \"山水\"]','2023-01-01 00:00:00','2023-01-01 00:00:00','nature','872f066e-4d41-4bed-8362-86caefa89a7e'),('20567c6d-199f-41ac-979d-37d99b4e5f5d','/images/beijinggugong.png','北京2天1夜｜保姆级旅游路线攻略，不绕路❗️','北京的魅力在于历史与潮流的交织，5天行程既能打卡经典','[\"北方\", \"首都\"]','2023-01-01 00:00:00','2023-01-01 00:00:00','history','b24371a9-6165-480a-b74c-d1e25a4942e3'),('305b5b9c-726c-46b9-9a21-3f8e2b0a6c91','/images/mstd.jpg','你们福州人嘴是真的严啊…?（3天16顿附地址）','江南水乡有很多美食，比如江南菜、江南汤、江南饭等。','[\"福州\", \"美食\"]','2023-01-01 00:00:00','2023-01-01 00:00:00','food','2e6469e1-e396-4447-8dce-7f8fe5b2cbcd'),('305b5b9c-726c-46b9-9a21-3f8e2b0a6c92','/images/guangzhouta.png','熬夜整理‼️广州纯吃+纯玩2日游攻略','广州会惩罚每个不做攻略的人！','[\"广州\"]','2023-01-01 00:00:00','2023-01-01 00:00:00','city','b4acd0e7-3b4d-4724-989c-bd57464c9d27'),('305b5b9c-726c-46b9-9a21-3f8e2b0a6c93','/images/3.jpg','人均6-8百?三天两夜畅玩神农架','去神农架可以先高铁到兴山站，然后换乘大巴直达木鱼镇，方便又实惠。到了当地，可以选择景区的换乘车，或者和同行小伙伴拼车，这样既方便又能节省开支。','[\"江南\", \"水乡\", \"美食\"]','2023-01-01 00:00:00','2023-01-01 00:00:00','adventure','f234ceff-a9b1-4051-8bf6-01d566e93efb'),('305b5b9c-726c-46b9-9a21-3f8e2b0a6c94','/images/hslx.jpg','湘潭韶山?红色之旅追寻伟人足迹??','?韶山是伟人故里\r\n这里不仅自然风光优美\r\n也充满了深厚的红色文化底蕴??\r\n带泡泡来韶山，让她感受红色文化和历史的温度\r\n是一次意义非凡的旅行','[\"故人\"]','2023-01-01 00:00:00','2023-01-01 00:00:00','red','3cbf8f73-18b8-4ddb-add4-bcc1705b6f50'),('49e06929-5de2-4b89-b250-35357a4fcd3d\"','/images/cs.jpg','三刷汕头了‼️懒人版超详细不走回头路攻略','头真的适合放假CityWalk‼️超chill的旅游城市，有时间一定要来汕头打卡～还有超级多好吃的等着你们','[\"潮州\", \"汕头\"]','2023-01-01 00:00:00','2023-01-01 00:00:00','family','08e4d6d5-7447-43ed-8144-9d49252bc626'),('85f77bc3-92e9-442a-8e5d-e604ceebe7ed','/images/pt.jpg','平潭岛?不要每个景点都去啊啊啊！！！','谁懂啊！花了一周时间在平潭岛上玩！发现根本不需要那么久....不过还好平潭岛很美，不过还是劝大家不要每个景点都跑一遍，因为我看到最后觉得有点腻了！花一半天时间整理值得去的景点和一些游玩建议，大家尽量不要踩坑哦~','[\"海边\", \"福建\"]','2023-01-01 00:00:00','2023-01-01 00:00:00','season','b24371a9-6165-480a-b74c-d1e25a4942e3'),('9227b4cb-9cc7-4f7b-b2c1-4fa841d60891','/images/3.jpg','江南水乡历史建筑攻略','江南水乡有很多历史建筑，比如宋城、宋楼、宋水等。','[\"江南\", \"水乡\", \"历史建筑\"]','2023-01-01 00:00:00','2023-01-01 00:00:00','nature','99e4297d-7b2d-4753-a552-3480b91689a4');
/*!40000 ALTER TABLE `raiders` ENABLE KEYS */;

--
-- Table structure for table `raiders_details`
--

DROP TABLE IF EXISTS `raiders_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `raiders_details` (
  `raiders_detail_id` char(36) NOT NULL COMMENT '攻略详情ID',
  `cover` json NOT NULL COMMENT '攻略封面图路径',
  `title` varchar(255) NOT NULL COMMENT '攻略标题',
  `tags` json NOT NULL COMMENT '攻略标签',
  `label` varchar(255) NOT NULL COMMENT '攻略分类',
  `content` text NOT NULL COMMENT '攻略内容',
  `createdAt` datetime NOT NULL COMMENT '创建时间',
  `updatedAt` datetime NOT NULL COMMENT '更新时间',
  `bestSeason` varchar(255) DEFAULT NULL COMMENT '最佳游玩时间',
  `budget` varchar(255) DEFAULT NULL COMMENT '费用预算',
  `days` varchar(255) DEFAULT NULL COMMENT '天数',
  `summary` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`raiders_detail_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `raiders_details`
--

/*!40000 ALTER TABLE `raiders_details` DISABLE KEYS */;
INSERT INTO `raiders_details` VALUES ('08e4d6d5-7447-43ed-8144-9d49252bc626','[\"/images/cs.jpg\"]','三刷汕头了‼️懒人版超详细不走回头路攻略','[\"潮州\", \"汕头\"]','潮汕文化','?【美食打卡】：\r\n✅春梅里鹅肉：?70+\r\n老字号鹅肉店，装修具有潮汕特色，卤水拼盘每桌必点‼️鹅肉香而不腻，鹅肝软绵香嫩，入口即化?\r\n✅方记洪顺牛肉火锅：?80+\r\n?肉质看得见的新鲜，牛骨汤底鲜甜?推荐吊龙、五花趾、匙仁、胸口油，湿炒粿条也是必点?\r\n✅物碗粥：?60+\r\n有白粥配生腌，也有海鲜粥，海鲜粥份量很大很鲜，爆炒鹅肠必点?很脆口?\r\n✅三姐妹肠粉：?10+\r\n很多本地人来吃，?牛肉肠粉份量大，牛肉很嫩，肠粉皮薄爽滑?还得是潮汕肠粉最好吃‼️\r\n✅潮汕四点金：?40+\r\n吃点白粥再吃生腌，生腌膏蟹满满，冰淇淋一样的口感，生腌生蚝?超肥美‼️\r\n✅鮀茶堂：?20\r\n汕头特色必喝茶饮‼️点了三江情浓，茶味浓郁醇厚?还有黑糖珍珠厚鲜乳，不能喝甜的一定要少糖?\r\n✅老山合：?60+\r\n每次去都要买！特色猪头棕，就像厚切的猪肉脯?，很香很有嚼劲～\r\n✅ 潮物集：?20+\r\n潮汕红桃粿衍生出的ip胖桃文创店，文创产品很全，有冰箱贴，明信片等?','2025-07-01 20:39:53','2025-07-01 20:39:55','3-5.9-11月','2000-3000','3','潮汕三天游'),('2e6469e1-e396-4447-8dce-7f8fe5b2cbcd','[\"/images/mstd.jpg\"]','福州纯吃攻略来了！附地址','[\"福州\", \"美食\"]','闽南文化','来福州三天…避开很火的网红店！！！\r\n找的都是本地人也会去吃的店子?基本不需要排队\r\n这边美食种类多又平价好吃…两人三天16顿人均400+','2025-07-01 21:06:19','2025-07-01 21:06:21','3-5，6-9','400','3','福州'),('35387e39-b773-4960-8f8d-9c3b02a8193b','[\"/images/pt.jpg\"]','平潭岛?不要每个景点都去啊啊啊！！','[\"海边\"]','海边文化','?毛泽东同志故居\r\n免费?，需预约。热门景点，排队人多，等待时间长，如果有时间排队可进去参观。\r\n	\r\n?铜像广场\r\n免费?，无需预约。铜像巍峨耸立，在铜像前瞻仰，心中充满敬仰与感慨。\r\n	\r\n?毛泽东同志纪念馆（生平展区）\r\n免费?，需预约。必去的展区，就在铜像广场附近，里面介绍了毛zhuxi的生平事迹。\r\n	\r\n?毛泽东同志纪念馆（专题展区）\r\n龙王头沙滩：离镇上很近，沙滩非常大，适合看日出（看完日出可以去得来速吃早餐）\r\n?仙人井：适合PLMM去打卡拍照，风景很绝，穿战袍去！！\r\n?镜沙：号称福建“小冰岛”，左边是干净的白沙滩，右边是黑色的礁石\r\n?长江澳：可以看到风车田，夏天这里有蓝眼泪，旁边有多小吃摊\r\n?北部湾玻璃栈道：强烈推荐！有一小段玻璃栈道，看日落的绝佳位置\r\n?猴研岛：祖国大陆离台湾最近的地方，这里也是世界三大风口之一，风巨巨巨大\r\n?坛南湾：有树林和白沙滩，沙子很软，沙滩边有专门的休息区域，适合带小朋友在海边玩\r\n?将军山：门票10元/人，是平潭最高点，视野开阔，能够看到海天一线，石头和悬崖上风景很绝\r\n?和平村：通向海边的公路，海边有很多渔船，这里也是看日落的绝佳地点','2025-07-01 21:10:08','2025-07-01 21:10:09','3-5.6-9','2000','2','红色旅行'),('3cbf8f73-18b8-4ddb-add4-bcc1705b6f50','[\"/images/hslx.jpg\"]','潭韶山?红色之旅追寻伟人足迹??','[\"红色\", \"仙人\"]','伟人故里','?毛泽东同志故居\r\n免费?，需预约。热门景点，排队人多，等待时间长，如果有时间排队可进去参观。\r\n	\r\n?铜像广场\r\n免费?，无需预约。铜像巍峨耸立，在铜像前瞻仰，心中充满敬仰与感慨。\r\n	\r\n?毛泽东同志纪念馆（生平展区）\r\n免费?，需预约。必去的展区，就在铜像广场附近，里面介绍了毛zhuxi的生平事迹。\r\n	\r\n?毛泽东同志纪念馆（专题展区）\r\n免费?，需预约。值得去，展出了毛zhuxi的生活用品，甚至还有工资单、每日开支单。','2025-07-01 21:10:08','2025-07-01 21:10:09','3-5.6-9','2000','2','红色旅行'),('872f066e-4d41-4bed-8362-86caefa89a7e','[\"/images/wgs.jpg\"]','刚回来❗反穿武功山2天1夜攻略✅20个良心建议','[\"江南\", \"山水\"]','徒步计划','?游玩建议\r\n⒈在龙山村登山口，需要缴10元卫生费✔\r\n⒉登山杖要2根，没带就买竹棍，2?/根\r\n⒊沿路补给很多，背不动的可以路上购买\r\n⒋别学网红穿吊带?会获得\"高原红+紫外线纹身\"永久套餐\r\n⒌轻装上阵，背包重量决定幸福指数?\r\n⒍一次性?床单记得带，客栈卫生真的很差\r\n⒎登山鞋：防滑、合脚的，不要选白鞋喔\r\n⒏云海玄机，雨后第二天必出云海☁️\r\n⒐金顶帐篷位置先到先得，建议4点前到达\r\n⒑难度有4?小白不要爬；\r\n⒒日出时间夏季大约5:20左右，金顶提前1小时占位✔️云中就还好\r\n⒓下载\"两步路\"离线轨迹防迷路?\r\n⒔建议金顶索道（25蚊）+中庵索道（50蚊）下山，徒步下山全是台阶?太伤膝盖；\r\n⒕旺季提前1周订房，淡季部分客栈关闭?\r\n⒖备现金?山顶信号弱，很多地方没有信号\r\n⒗客栈包早晚两顿饭，看日出、日落和星空都是不错的位置；夜里9点熄灯，需要提前洗澡和充电⛳\r\n⒘冲锋衣一定要带，晚上山顶很冷?夜间温度仅8—15℃\r\n⒙萍乡北站拼车至龙山村（40元/人），约1h?\r\n⒚返程景区门口拼车至萍乡北站，30元/人；也可以乘坐班车，15分钟/班（27元/人），约70分钟?\r\n⒛垃圾记得带走','2025-07-01 20:44:43','2025-07-01 20:44:45','3-5，6-9','2000-3000','2','武功山3天'),('99e4297d-7b2d-4753-a552-3480b91689a4','[\"/images/3.jpg\"]','?? 江南旅游攻略 | 最美水乡与古镇','[\"江南\"]','水乡文化','? D1-D2：杭州 | “人间天堂”\r\n? 抵达杭州：建议落地杭州萧山机场或高铁站\r\n? 必游景点：\r\n西湖（骑行/漫步，必看雷峰塔、断桥残雪）\r\n灵隐寺（千年古刹，求姻缘/事业）\r\n河坊街（吃地道小吃，品龙井茶）\r\n? 美食：西湖醋鱼、片儿川面、定胜糕\r\n-\r\n? D3-D4：苏州 | 最美园林+水乡\r\n? 杭州 → 苏州（高铁40分钟）\r\n? 必游景点：\r\n拙政园（中国四大园林之一）\r\n虎丘（斜塔+苏州第一名胜）\r\n平江路（古街+河边茶馆，超适合拍照）\r\n? 住宿推荐：苏州古城民宿 or 平江路沿岸酒店\r\n? 美食：松鼠桂鱼、蟹粉小笼包、奥灶面\r\n-\r\n? D5：乌镇 | 电影级水乡古镇\r\n? 苏州 → 乌镇（大巴约1.5小时）\r\n? 东西栅夜景超美！\r\n东栅：古老纯朴，适合白天游览\r\n西栅：夜景梦幻，灯火映水面超浪漫\r\n? 必体验：水上戏剧、夜游摇橹船、染布坊拍照\r\n? 美食：定胜糕、姑嫂饼、乌镇白水鱼\r\n-\r\n? D6-D7：上海 | 现代与古典结合\r\n? 乌镇 → 上海（大巴约2小时）\r\n? 行程推荐：\r\n外滩（夜景+万国建筑群）\r\n豫园&城隍庙（江南古典园林+地道小吃）\r\n田子坊（文艺街区，适合拍照）\r\n? 美食：蟹黄汤包、生煎包、小绍兴白斩鸡\r\n-\r\n江南，是一个来了还想再来的地方。水乡人家、小桥流水、千年园林，每个角落都充满故事。赶紧规划一场江南之旅吧！','2025-07-01 21:29:28','2025-07-01 21:29:31','3-5，6-9','2000','3','江南水乡'),('b24371a9-6165-480a-b74c-d1e25a4942e3','[\"/images/bj.png\"]','北京5日深度游攻略','[\"历史文化\"]','历史文化','?️住宿推荐：\r\n1️⃣崇文门/前门区域：方便早起看升旗，周边景点多。\r\n2️⃣珠市口地铁站附近「地铁7/8号线」号线被成为旅游线路。\r\n3️⃣南锣鼓巷/什刹海：文艺青年首选，胡同民宿体验京味儿生活。\r\n4️⃣三里屯/国贸：夜生活丰富，设计感酒店适合拍照（不考虑预算）\r\n5️⃣南锣鼓巷商业气息比较重，可以逛下胡同，购物需谨慎。\r\n6️⃣地铁上不允许饮食，注意文明出行。','2025-06-29 00:00:00','2025-06-29 00:00:00','3-5月，9-11月','3000-4000','2','北京2日深度游攻略'),('b4acd0e7-3b4d-4724-989c-bd57464c9d27','[\"/images/guangzhouta.png\"]','熬夜整理‼️广州纯吃+纯玩2日游攻略','[\"广州\", \"广东\"]','粤语','广州真的要做了攻略再来…不然真的很容易绕路❌熬夜整理的这篇攻略可以存下慢慢?！逛吃逛喝，看这一篇就够了✅广州特种兵2日游\r\n?Day1:陈家祠—永庆坊—上下九步行街—沙面岛—圣心大教堂—大佛寺\r\n?Day2:花城广场—广州大剧院—广东省博物馆—海心沙亚运—广州塔—珠江夜游','2025-07-01 21:10:08','2025-07-01 21:10:09','3-5.6-9','2000','2','广州两天游'),('f234ceff-a9b1-4051-8bf6-01d566e93efb','[\"/images/snj.jpg\"]','此生必去-神农架⛰️我自去见山','[\"探险\"]','户外文化','?三天两夜路线\r\nDay1：抵达木鱼镇→官门山景区（看熊猫、探秘地下暗河）→天生桥景区（穿越瀑布水帘洞）→晚上在木鱼镇品尝美食，体验当地夜市\r\nDay2：神农顶景区（观赏云海、邂逅金丝猴、徒步神农谷）→大九湖国家湿地公园（乘坐小火车赏晨雾、喂梅花鹿）→晚上入住坪阡古镇，吃一顿热气腾腾的腊蹄火锅\r\nDay3：天燕景区（打卡彩虹桥、探秘燕子洞）→红坪镇吃高山小土豆等小吃→返程\r\n宝子们，人均6 - 8百就能在神农架玩得超开心，赶紧码住这份攻略出发吧！','2025-07-01 21:10:08','2025-07-01 21:10:09','3-5.6-9','2000','2','神农架');
/*!40000 ALTER TABLE `raiders_details` ENABLE KEYS */;

--
-- Table structure for table `spot_details`
--

DROP TABLE IF EXISTS `spot_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `spot_details` (
  `spot_detail_id` char(36) NOT NULL COMMENT '景点详情ID',
  `title` varchar(255) NOT NULL COMMENT '景点详情标题',
  `images` json NOT NULL COMMENT '景点详情图片',
  `address` varchar(255) NOT NULL COMMENT '景点详情地址',
  `content` text NOT NULL COMMENT '景点详情内容',
  `openTime` varchar(255) NOT NULL COMMENT '景点详情开放时间',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`spot_detail_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `spot_details`
--

/*!40000 ALTER TABLE `spot_details` DISABLE KEYS */;
INSERT INTO `spot_details` VALUES ('320126e0-1ddd-421f-8a06-7d80d9032399','江南水乡','[\"/spot/jnsx1.jpg\", \"/spot/jnsx2.jpg\"]','长江中下游以南','江南好，风景旧曾谙；日出江花红胜火，春来江水绿如蓝。能不忆江南？”这首诗，总是把人们的思绪牵到风景如画的江南。江南，自古就享有人间天堂之美誉。这里河湖交错，水网纵横，小桥流水、古镇小城、田园村舍、如诗如画。江南水乡所处的长江三角洲和太湖水','08:30-17:00','2025-07-01 19:12:44','2025-07-01 19:12:48'),('4e84e13d-6087-4d9b-a374-1edc9b4b92f3','南澳岛','[\"/spot/nad (1).jpg\", \"/spot/nad (3).jpg\", \"/spot/nad (2).jpg\"]','南澳县，隶属于广东省汕头市，是广东省唯一的海岛县','南澳海域海域面积4600平方公里。从中国东南沿海一路南下的“海上丝绸之路”，以陶瓷为最重要交易商品，方圆130多平方公里的南澳岛，恰好扼其咽喉。从发现“南澳一号”的“三点金”（民间对南澳岛乌屿与半潮礁之间海域的俗称）海面北望，南澳岛77公里长的海岸','05:00-18:00','2025-07-01 19:18:48','2025-07-01 19:18:51'),('4f69ee71-9596-4f6b-90c8-75d8eb0c87ac','鼓浪屿','[\"/spot/gly1.jpg\", \"/spot/gly2.jpg\"]','福建省厦门市思明区','厦门市鼓浪屿风景名胜区，又称厦门市鼓浪屿旅游区，简称鼓浪屿景区，是位于福建省厦门市思明区鼓浪屿街道境内的旅游景区，鼓浪屿面积1.88平方千米。鼓浪屿景区是鼓浪屿－万石山风景名胜区的组成部分。','13:00-18:00','2025-07-01 19:32:15','2025-07-01 19:32:17'),('5f470d61-60b0-4840-b092-a4bb17224a39','安徽黄山','[\"/spot/ahhs1.jpg\", \"/spot/ahhs2.jpg\"]','安徽省黄山市境内','黄山境内分为温泉、云谷、玉屏、北海、松谷、钓桥、浮溪、洋湖、福固九个管理区，有千米以上高峰88座，其中“莲花”“光明顶”“天都”为黄山三大主峰，海拔均逾1800米。黄山境内有大量的文化遗存，如古蹬道、古楹联、古桥、古亭、古寺、古塔等，另有现存摩崖石刻300余处，孕育了中国山水画“黄山画派”；黄山境内动植物资源丰富，景区森林覆盖率为98.29％，林木绿化率达98.53％，已知脊椎动物达300余种，鸟类170余种；有“五岳归来不看山，黄山归来不看岳”之名','08:30-17:00（旺季）','2025-06-19 00:00:00','2025-06-19 00:00:00'),('8d2a4c4f-27b1-4287-b128-05736d59e23e','广州塔','[\"/spot/gzt1.jpg\", \"/spot/gzt2.jpg\"]','广东省广州市海珠区阅江西路222号(广州塔站B出口170米左右)','广州塔（英语：Canton Tower），又称广州新电视塔，昵称小蛮腰，位于中国广东省广州市海珠区（艺洲岛）赤岗塔附近，距离珠江南岸125米，与珠江新城、花城广场、海心沙岛隔江相望。','16:00-22:00','2025-07-01 19:41:28','2025-07-01 19:41:30'),('a6df30ec-2342-43eb-8bf5-360f3dc7b1a3','北京故宫','[\"/spot/bjgg1.jpg\", \"/spot/bjgg2.jpg\"]','北京市东城区景山前街4号','北京皇宫以南京皇宫为蓝本,规模稍大。新修的北京城周长四十五里,呈规则的方形,符合《周礼·考工记》中理想的都城的形制。永乐十九年(1421),明成祖下诏正式迁都北京 [89],改金陵应天府为南京,改北京顺天府为京师,但在南京仍设六部等中央机构,称南京某部,以南京为留都。','08:00-18:00','2025-07-01 19:29:24','2025-07-01 19:29:26'),('d4d9f834-306d-4877-8a42-e41d4f335c71','福建土楼','[\"/spot/fjtl1.jpg\", \"/spot/fjtl2.jpg\"]','福建省龙岩市永定区湖坑镇','永定土楼是中国古建筑的一朵奇葩，展示了客家人的智慧，具有防震、防火、防御等多种功能，通风和采光良好，冬暖夏凉。永定土楼的结构还体现了客家人世代相传的团结友爱传统。','08:00-18:00','2025-07-01 19:39:30','2025-07-01 19:39:33'),('df36ed23-9ba7-45df-8d68-2e5cc504acf7','武夷山','[\"/spot/wys1.jpg\", \"/spot/wys2.jpg\", \"/spot/wys3.jpg\"]','武夷山位于中国福建省西北部，具体地址为福建省南平市武夷山市，地处闽、赣两省交界处。','武夷山(英文名:Mount Wuyi),总面积达99975公顷 [56],位于福建省西北部与江西省的交界处,形成了北部长江下游支流与南部福建省闽江流域之间的分水岭;是中国东南部最高山脉,被称为“华东屋脊”;拥有110多座超过1000米的山峰(最高峰黄岗山,海拔2158米)。','09:00-18:00','2025-07-01 19:23:13','2025-07-01 19:23:17');
/*!40000 ALTER TABLE `spot_details` ENABLE KEYS */;

--
-- Table structure for table `spots`
--

DROP TABLE IF EXISTS `spots`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `spots` (
  `spotId` varchar(255) NOT NULL COMMENT '景点ID',
  `cover` varchar(255) NOT NULL COMMENT '景点封面图路径',
  `name` varchar(255) NOT NULL COMMENT '景点名称',
  `rating` float DEFAULT '0' COMMENT '评分',
  `comments` int(11) DEFAULT '0' COMMENT '评论数',
  `brief` varchar(255) NOT NULL COMMENT '景点简介',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `region` enum('north','central','east','south','west') DEFAULT NULL,
  `spot_detail_id` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`spotId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `spots`
--

/*!40000 ALTER TABLE `spots` DISABLE KEYS */;
INSERT INTO `spots` VALUES ('6c8458ad-7e76-4dc7-8a47-b09791ed43da','/images/anhuihuangshang.png','安徽黄山',4.2,123,'以奇松、怪石、云海、温泉和冬雪五绝闻名，被誉为“黄山归来不看岳”，是自然景观的极致代表','2025-07-01 10:24:41','2025-07-01 10:24:44','east','5afa3c1f-e957-46a2-b7d2-db47fd2ea43b'),('6e03118d-1ab9-4c9c-ab3e-a95ec95a9a76','/images/jiangnanshuixiang.png','江南水乡',5,100,'江南水乡是一个充满历史文化的城市，有很多古村落和古街，还有很多历史建筑。','2025-06-28 08:39:04','2025-06-28 08:39:04','north','320126e0-1ddd-421f-8a06-7d80d9032399'),('9663ae4c-27d8-470e-89cd-128bb4a25952','/images/nanaodao.png','南澳岛‌',3.1,999,'环岛公路自驾与青澳湾日出为亮点，渔港大排档推荐紫菜炒饭。‌‌\r\n环岛公路自驾与青澳湾日出为亮点，渔港大排档推荐紫菜炒饭。‌‌\r\n','2025-07-01 08:26:40','2025-07-01 08:26:45','east','4e84e13d-6087-4d9b-a374-1edc9b4b92f3'),('bd1e3dd3-e45c-c6a1-90b3-42a00bf40ce7','/images/wuyishang.png','武夷山',4,56,'作为世界自然与文化双遗产地，武夷山以丹霞地貌和茶文化闻名。九曲溪竹筏漂流可欣赏三十六峰奇景，天游峰云海尤为壮观，大红袍母树茶园更是茶爱好者必访之地。‌‌‌‌\r\n作为世界自然与文化双遗产地，武夷山以丹霞地貌和茶文化闻名。九曲溪竹筏漂流可欣赏三十六峰奇景，天游峰云海尤为壮观，大红袍母树茶园更是茶爱好者必访之地。‌‌‌‌作为世界自然与文化双遗产地，武夷山以丹霞地貌和茶文化闻名。九曲溪竹筏漂流可欣赏三十六峰奇景，天游峰云海尤为壮观，大红袍母树茶园更是茶爱好者必访之地','2025-06-28 08:39:10','2025-06-28 08:39:10','north','df36ed23-9ba7-45df-8d68-2e5cc504acf7'),('d1d7c60d-1b5a-4f81-aca3-9f534ca7b7d9','/Images/beijinggugong.png','北京故宫',5,333,'作为世界现存最大的木质宫殿群，故宫展现了明清两朝的辉煌历史，红墙黄瓦间蕴藏着丰富的文化遗产','2025-07-01 10:23:06','2025-07-01 10:23:09','north','a6df30ec-2342-43eb-8bf5-360f3dc7b1a3'),('d6ff87ee-1328-4e52-a187-992b34f3c432','/images/gulanyu.png','鼓浪屿',4.5,33,'厦门鼓浪屿以万国建筑和钢琴文化著称，日光岩俯瞰鹭岛全景，菽庄花园融合中西园林艺术。岛上文艺小店与闽南小吃（如黄胜记鱼丸）增添旅行趣味。‌‌','2025-06-28 08:39:08','2025-06-28 08:39:08','central','4f69ee71-9596-4f6b-90c8-75d8eb0c87ac'),('ef4b01c4-8491-4243-8ea1-0208f86324db','/images/fujiangtulou.png','福建土楼',3,88,'永定与南靖土楼为世界文化遗产，振成楼、承启楼等以独特圆形或方形结构展现客家智慧。云水谣古镇的古榕与溪水相映，适合体验原生态客家生活。‌‌‌‌\r\n','2025-06-28 08:39:09','2025-06-28 08:39:09','south','d4d9f834-306d-4877-8a42-e41d4f335c71'),('f96535cb-30ae-4121-abb4-ad8300f332ef','/images/guangzhouta.png','广州塔‌',2,11,'地标性建筑，高600米，488米户外观景台可俯瞰珠江全景，摩天轮与“极速云霄”跳楼机为特色项目。建议黄昏登塔观赏日落及夜景。‌‌‌‌','2025-06-28 08:39:10','2025-06-28 08:39:10','east','8d2a4c4f-27b1-4287-b128-05736d59e23e');
/*!40000 ALTER TABLE `spots` ENABLE KEYS */;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `userId` char(36) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`userId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES ('011d68e5-000d-43ac-abfb-9f6f1484c2a2','123t','qwe123','1062753426@qq.com','/default_avatar.jpg','2025-06-28 04:40:18','2025-06-28 04:40:18'),('1eb942bc-7683-4be6-9807-06eed32353eb','123t','qwe123','1062753426@qq.com','/default_avatar.jpg','2025-06-28 04:38:04','2025-06-28 04:38:04'),('338b465d-1265-4eba-9db4-7497a418b0c3','tuyser','qwe123123','1072753426@qq.com','/default_avatar.jpg','2025-06-28 04:35:40','2025-06-28 04:35:40'),('82041630-9b80-4690-9f78-e0d7d906f3ab','testuser','123456','test@example.com','/avatars/avatar_82041630-9b80-4690-9f78-e0d7d906f3ab_1751289596593.jpg','2025-06-27 13:30:15','2025-06-30 13:19:56'),('d9a7b816-41e1-4ace-9cde-22aa2661a962','123t','qwe123','1062753426@qq.com','/default_avatar.jpg','2025-06-28 04:39:36','2025-06-28 04:39:36');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;

--
-- Dumping routines for database 'travels'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-07-01 22:00:15

--
-- Table structure for table `course_schedule`
--

DROP TABLE IF EXISTS `course_schedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `course_schedule` (
  `course_id` int(11) NOT NULL AUTO_INCREMENT,
  `course_name` varchar(100) NOT NULL COMMENT '课程名称',
  `course_type` varchar(20) DEFAULT '必修' COMMENT '课程类型',
  `teacher` varchar(50) DEFAULT '' COMMENT '授课教师',
  `location` varchar(100) DEFAULT '' COMMENT '上课地点',
  `day_of_week` int(11) DEFAULT '1' COMMENT '星期几：1-7',
  `start_time` time DEFAULT NULL COMMENT '开始时间',
  `end_time` time DEFAULT NULL COMMENT '结束时间',
  `course_date` date DEFAULT NULL COMMENT '具体日期',
  `week_range` varchar(50) DEFAULT '1-16' COMMENT '周次范围',
  `credit` float DEFAULT '0' COMMENT '学分',
  `student_id` varchar(20) DEFAULT '10001' COMMENT '学生ID',
  `created_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`course_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course_schedule`
--

/*!40000 ALTER TABLE `course_schedule` DISABLE KEYS */;
INSERT INTO `course_schedule` (`course_name`, `course_type`, `teacher`, `location`, `day_of_week`, `start_time`, `end_time`, `course_date`, `week_range`, `credit`, `student_id`) VALUES
('高等数学', '必修', '张教授', '教学楼A201', 1, '08:00:00', '09:40:00', '2024-09-02', '1-16', 4.0, '10001'),
('大学英语', '必修', '李老师', '外语楼101', 2, '10:00:00', '11:40:00', '2024-09-03', '1-16', 3.0, '10001'),
('计算机基础', '必修', '王教授', '实验楼301', 3, '14:00:00', '15:40:00', '2024-09-04', '1-16', 3.5, '10001'),
('物理实验', '实验', '赵老师', '物理实验室', 4, '16:00:00', '17:40:00', '2024-09-05', '1-16', 2.0, '10001'),
('体育', '必修', '刘老师', '体育馆', 5, '08:00:00', '09:40:00', '2024-09-06', '1-16', 1.0, '10001');
/*!40000 ALTER TABLE `course_schedule` ENABLE KEYS */;

-- 考试安排表结构
CREATE TABLE exam_schedules (
  id INT AUTO_INCREMENT PRIMARY KEY,  -- 自增主键，唯一标识每条记录
  exam_name VARCHAR(100) NOT NULL,    -- 考试名称，非空
  exam_time DATETIME NOT NULL,        -- 考试时间，包含日期和具体时间
  exam_location VARCHAR(100) NOT NULL, -- 考试地点，非空
  exam_type VARCHAR(50) NOT NULL,     -- 考试类型（期中/期末/测验等）
  teacher VARCHAR(50) NOT NULL,       -- 监考老师
  student_id VARCHAR(20) NOT NULL,    -- 学生ID
  duration INT NOT NULL,              -- 考试时长（分钟）
  notes TEXT,                         -- 考试备注（可空）
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,  -- 记录创建时间
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP  -- 记录更新时间
);


-- 插入考试测试数据
INSERT INTO exam_schedules (
exam_name,exam_time, exam_location, teacher, student_id, duration, notes) 
VALUES ('高等数学期中考试', '2025-01-15 09:00:00', '教学楼A201', '期中考试', '张教授', '10001', 120, '闭卷考试，可带计算器'), 
('大学英语期末考试', '2025-01-20 14:00:00', '教学楼B105', '期末考试', '李老师', '10001', 120, '含听力和笔试部分'), 
('程序设计基础测验', '2025-01-10 10:30:00', '实验楼302', '平时测验', '王教授', '10001', 90, '上机考试，请提前检查环境'), 
('线性代数期末考试', '2025-01-25 09:00:00', '教学楼A301', '期末考试', '赵教授', '10001', 120, '可带A4纸公式表'), 
('物理实验考核', '2025-01-12 15:00:00', '物理实验楼101', '实验考核', '孙老师', '10001', 180, '分组实验，请准时到场');

--创建学科分类表
CREATE TABLE IF NOT EXISTS subjects (
  id INT AUTO_INCREMENT PRIMARY KEY,
  subject_code VARCHAR(20) NOT NULL UNIQUE COMMENT '学科代码',
  subject_name VARCHAR(50) NOT NULL COMMENT '学科名称',
  subject_icon VARCHAR(10) COMMENT '学科图标',
  description TEXT COMMENT '学科描述',
  category VARCHAR(20) DEFAULT 'discipline' COMMENT '分类：discipline=学科知识, science=科学实验等',
  sort_order INT DEFAULT 0 COMMENT '排序',
  is_active BOOLEAN DEFAULT TRUE COMMENT '是否激活',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  INDEX idx_category (category),
  INDEX idx_sort_order (sort_order)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='学科分类表';

--创建学科文章表
CREATE TABLE IF NOT EXISTS subject_articles (
  id INT AUTO_INCREMENT PRIMARY KEY,
  subject_id INT NOT NULL COMMENT '关联学科ID',
  title VARCHAR(200) NOT NULL COMMENT '文章标题',
  content LONGTEXT NOT NULL COMMENT '文章内容',
  description TEXT COMMENT '文章摘要',
  cover_image VARCHAR(200) COMMENT '封面图片',
  author VARCHAR(50) DEFAULT '系统' COMMENT '作者',
  view_count INT DEFAULT 0 COMMENT '浏览数',
  like_count INT DEFAULT 0 COMMENT '点赞数',
  share_count INT DEFAULT 0 COMMENT '分享数',
  difficulty_level VARCHAR(10) DEFAULT 'medium' COMMENT '难度级别：easy=简单, medium=中等, hard=困难',
  estimated_read_time INT COMMENT '预计阅读时间（分钟）',
  tags VARCHAR(200) COMMENT '标签，逗号分隔',
  is_published BOOLEAN DEFAULT TRUE COMMENT '是否发布',
  publish_time DATETIME COMMENT '发布时间',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  FOREIGN KEY (subject_id) REFERENCES subjects(id) ON DELETE CASCADE,
  INDEX idx_subject_id (subject_id),
  INDEX idx_publish_time (publish_time),
  INDEX idx_difficulty (difficulty_level),
  FULLTEXT INDEX idx_title_content (title, content)  -- 全文搜索
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='学科文章表';

--创建知识点表
CREATE TABLE IF NOT EXISTS knowledge_points (
  id INT AUTO_INCREMENT PRIMARY KEY,
  subject_id INT NOT NULL COMMENT '关联学科ID',
  point_name VARCHAR(100) NOT NULL COMMENT '知识点名称',
  point_content TEXT NOT NULL COMMENT '知识点内容',
  parent_id INT DEFAULT 0 COMMENT '父级知识点ID',
  level INT DEFAULT 1 COMMENT '层级',
  sort_order INT DEFAULT 0 COMMENT '排序',
  is_important BOOLEAN DEFAULT FALSE COMMENT '是否重点',
  related_articles VARCHAR(200) COMMENT '关联文章ID，逗号分隔',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  FOREIGN KEY (subject_id) REFERENCES subjects(id) ON DELETE CASCADE,
  INDEX idx_subject_id (subject_id),
  INDEX idx_parent_id (parent_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='知识点表';

--创建学习进度表
CREATE TABLE IF NOT EXISTS learning_progress (
  id INT AUTO_INCREMENT PRIMARY KEY,
  student_id VARCHAR(20) NOT NULL COMMENT '学生ID',
  subject_id INT NOT NULL COMMENT '学科ID',
  article_id INT COMMENT '文章ID',
  point_id INT COMMENT '知识点ID',
  progress_type VARCHAR(20) NOT NULL COMMENT '进度类型：read=阅读, complete=完成, review=复习',
  progress_value DECIMAL(5,2) DEFAULT 0 COMMENT '进度值',
  time_spent INT DEFAULT 0 COMMENT '花费时间（分钟）',
  last_study_time DATETIME COMMENT '最后学习时间',
  notes TEXT COMMENT '学习笔记',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  FOREIGN KEY (subject_id) REFERENCES subjects(id) ON DELETE CASCADE,
  FOREIGN KEY (article_id) REFERENCES subject_articles(id) ON DELETE CASCADE,
  INDEX idx_student_subject (student_id, subject_id),
  INDEX idx_student_article (student_id, article_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='学习进度表';

-- 插入语文相关文章
INSERT INTO subject_articles (subject_id, title, content, description, cover_image, difficulty_level, estimated_read_time, tags) VALUES 
(1, '古诗词鉴赏技巧', '古诗词是中国文化的瑰宝...详细内容...', '掌握古诗词鉴赏的基本方法和技巧', '/static/images/chinese1.jpg', 'medium', 15, '语文,古诗词,鉴赏'),
(1, '现代文阅读答题模板', '现代文阅读是考试的重点...详细内容...', '各类现代文阅读题型的答题模板和技巧', '/static/images/chinese2.jpg', 'easy', 10, '语文,阅读,答题技巧'),
(1, '作文开头结尾的写作方法', '好的开头是成功的一半...详细内容...', '教你写出吸引人的作文开头和有力的结尾', '/static/images/chinese3.jpg', 'medium', 20, '语文,作文,写作技巧');

-- 插入数学相关文章
INSERT INTO subject_articles (subject_id, title, content, description, cover_image, difficulty_level, estimated_read_time, tags) VALUES 
(2, '函数与方程解题技巧', '函数是数学的重要概念...详细内容...', '掌握函数与方程的基本解题方法', '/static/images/math1.jpg', 'hard', 25, '数学,函数,方程'),
(2, '几何证明题思路分析', '几何证明需要严密的逻辑...详细内容...', '几何证明题的常见思路和证明方法', '/static/images/math2.jpg', 'medium', 18, '数学,几何,证明'),
(2, '概率统计实际应用', '概率统计在生活中广泛应用...详细内容...', '概率统计知识在实际问题中的应用', '/static/images/math3.jpg', 'easy', 12, '数学,概率,统计');

-- 插入英语相关文章
INSERT INTO subject_articles (subject_id, title, content, description, cover_image, difficulty_level, estimated_read_time, tags) VALUES 
(3, '英语听力训练方法', '听力是英语学习的重要环节...详细内容...', '提高英语听力的有效训练方法', '/static/images/english1.jpg', 'easy', 8, '英语,听力,训练'),
(3, '英语写作常用句型', '掌握常用句型让写作更流畅...详细内容...', '英语写作中常用的句型和表达', '/static/images/english2.jpg', 'medium', 15, '英语,写作,句型'),
(3, '英语阅读理解技巧', '阅读理解需要策略和技巧...详细内容...', '提高英语阅读理解能力的技巧', '/static/images/english3.jpg', 'medium', 20, '英语,阅读,技巧');

-- 插入科学相关文章
INSERT INTO subject_articles (subject_id, title, content, description, cover_image, difficulty_level, estimated_read_time, tags) VALUES 
(4, '生活中的物理现象', '物理无处不在...详细内容...', '解析日常生活中常见的物理现象', '/static/images/science1.jpg', 'easy', 10, '科学,物理,生活'),
(4, '化学实验安全须知', '安全是化学实验的第一要务...详细内容...', '化学实验中的安全注意事项', '/static/images/science2.jpg', 'easy', 5, '科学,化学,实验安全'),
(4, '生物多样性保护', '保护生物多样性至关重要...详细内容...', '生物多样性的重要性和保护措施', '/static/images/science3.jpg', 'medium', 15, '科学,生物,环境保护');

-- 插入知识点数据
INSERT INTO knowledge_points (subject_id, point_name, point_content, parent_id, level, is_important) VALUES 
-- 语文知识点
(1, '古诗词鉴赏', '掌握古诗词的意象、意境、表现手法等', 0, 1, TRUE),
(1, '修辞手法', '比喻、拟人、夸张等修辞手法的识别和运用', 0, 1, TRUE),
(1, '文言文阅读', '文言文实词、虚词、句式等基础知识', 0, 1, TRUE),

-- 数学知识点
(2, '函数概念', '函数的定义、性质、图像等', 0, 1, TRUE),
(2, '几何证明', '平面几何和立体几何的证明方法', 0, 1, TRUE),
(2, '概率计算', '古典概型、几何概型的概率计算', 0, 1, FALSE),

-- 英语知识点
(3, '时态语态', '各种时态和语态的用法', 0, 1, TRUE),
(3, '从句结构', '名词性从句、定语从句、状语从句', 0, 1, TRUE),
(3, '词汇记忆', '高效记忆英语单词的方法', 0, 1, FALSE),

-- 科学知识点
(4, '物质的三态', '固体、液体、气体的特性和转化', 0, 1, TRUE),
(4, '能量守恒', '能量守恒定律的理解和应用', 0, 1, TRUE),
(4, '生态系统', '生态系统的组成和平衡', 0, 1, FALSE);

-- 学科文章详细视图
CREATE VIEW subject_articles_view AS
SELECT 
    sa.*,
    s.subject_name,
    s.subject_icon,
    s.description as subject_description,
    CASE 
        WHEN sa.difficulty_level = 'easy' THEN '简单'
        WHEN sa.difficulty_level = 'medium' THEN '中等'
        WHEN sa.difficulty_level = 'hard' THEN '困难'
        ELSE '未知'
    END as difficulty_text
FROM subject_articles sa
JOIN subjects s ON sa.subject_id = s.id
WHERE sa.is_published = TRUE;

-- 学科统计视图
CREATE VIEW subject_stats_view AS
SELECT 
    s.id,
    s.subject_name,
    s.subject_icon,
    COUNT(sa.id) as article_count,
    SUM(sa.view_count) as total_views,
    SUM(sa.like_count) as total_likes,
    COUNT(kp.id) as knowledge_point_count
FROM subjects s
LEFT JOIN subject_articles sa ON s.id = sa.subject_id AND sa.is_published = TRUE
LEFT JOIN knowledge_points kp ON s.id = kp.subject_id
GROUP BY s.id, s.subject_name, s.subject_icon;

-- 热门文章视图
CREATE VIEW popular_articles_view AS
SELECT 
    sa.*,
    s.subject_name,
    s.subject_icon,
    (sa.view_count + sa.like_count * 5 + sa.share_count * 3) as popularity_score
FROM subject_articles sa
JOIN subjects s ON sa.subject_id = s.id
WHERE sa.is_published = TRUE
ORDER BY popularity_score DESC
LIMIT 20;