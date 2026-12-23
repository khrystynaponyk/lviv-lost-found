CREATE DATABASE  IF NOT EXISTS `lviv_lost_found` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `lviv_lost_found`;
-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: lviv_lost_found
-- ------------------------------------------------------
-- Server version	8.0.41

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `title` (`title`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Документи та картки','id-card'),(2,'Гаджети та електроніка','smartphone'),(3,'Ключі','key'),(4,'Гаманці, сумки та рюкзаки','briefcase'),(5,'Домашні тварини','paw-print'),(6,'Особисті речі та аксесуари','watch');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `claims`
--

DROP TABLE IF EXISTS `claims`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `claims` (
  `id` int NOT NULL AUTO_INCREMENT,
  `item_id` int NOT NULL,
  `sender_id` int NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_info` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('pending','approved','rejected') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_claims_item` (`item_id`),
  KEY `fk_claims_sender` (`sender_id`),
  CONSTRAINT `fk_claims_item` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_claims_sender` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `claims`
--

LOCK TABLES `claims` WRITE;
/*!40000 ALTER TABLE `claims` DISABLE KEYS */;
INSERT INTO `claims` VALUES (1,1,5,'Привіт! Здається, бачив твої AirPods у синьому чохлі біля 1-го корпусу Політехніки, підібрав і передав на вахту.','Telegram: @taras_b','pending','2026-12-08 16:50:24'),(2,4,6,'Добрий день, це мій гаманець! Там всередині моя картка Monobank на ім’я Вікторія.','+380631234505','approved','2026-12-08 16:50:24'),(3,8,2,'Мій брат загубив там Samsung у чорному чохлі, на заставці Говерла. Можемо зараз під’їхати на вокзал.','Telegram: @olena_lviv','pending','2026-12-08 16:50:24'),(4,12,8,'Знайшла вашу книгу, буде зручно зустрітися сьогодні о 18:00 в кафе \"CoffeLab\"?','+380688536805','pending','2026-12-08 17:58:29');
/*!40000 ALTER TABLE `claims` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `districts`
--

DROP TABLE IF EXISTS `districts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `districts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `city` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Львів',
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `districts`
--

LOCK TABLES `districts` WRITE;
/*!40000 ALTER TABLE `districts` DISABLE KEYS */;
INSERT INTO `districts` VALUES (1,'Львів','Галицький'),(2,'Львів','Франківський'),(3,'Львів','Сихівський'),(4,'Львів','Личаківський'),(5,'Львів','Шевченківський'),(6,'Львів','Залізничний');
/*!40000 ALTER TABLE `districts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `category_id` int NOT NULL,
  `district_id` int NOT NULL,
  `type` enum('lost','found') COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `secret_detail` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `event_date` date NOT NULL,
  `status` enum('active','returned') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_items_user` (`user_id`),
  KEY `fk_items_category` (`category_id`),
  KEY `fk_items_district` (`district_id`),
  CONSTRAINT `fk_items_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `fk_items_district` FOREIGN KEY (`district_id`) REFERENCES `districts` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `fk_items_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES (1,2,2,2,'lost','Загублено кейс від навушників Apple AirPods Pro 2','Випав із кишені куртки під час прогулянки біля головного корпусу Львівської політехніки або на вул. Степана Бандери.','Кейс у темно-синьому силіконовому чохлі з карабіном та невеликою подряпиною біля роз’єму зарядки.','/static/images/airpods.jpg','2026-12-05','active','2026-12-08 16:50:24'),(2,3,1,1,'found','Знайдено картку ЛеоКарт та студентський квиток','Знайшов на зупинці громадського транспорту біля площі Ринок (трамвайна зупинка). Картки лежали в прозорому пластиковому картхолдері.','Ім’я на студентському квитку — Богдан, факультет комп’ютерних наук, на звороті наклейка з котом.','/static/images/cards.jpg','2026-12-06','active','2026-12-08 16:50:24'),(3,4,3,3,'lost','Загублено зв’язку ключів із магнітним брелоком','Загубила в районі Стрийського автовокзалу або по дорозі до зупинки на вул. Стрийській близько 18:30.','Три ключі (один від домофона синього кольору) та в’язаний брелок у формі полуниці.','/static/images/keys_berry.jpg','2026-12-06','active','2026-12-08 16:50:24'),(4,5,4,5,'found','Знайдено чорний шкіряний гаманець у ТРЦ Forum Lviv','Залишили на столику на фуд-корті на 3-му поверсі. Всередині є банківські картки та трохи готівки. Передам власнику при підтвердженні вмісту.','Банківська картка Monobank на ім’я Вікторія та візитівка кав’ярні всередині.','/static/images/wallet.jpg','2026-12-04','returned','2026-12-08 16:50:24'),(5,6,5,4,'lost','Загубився рудий кіт у районі парку «Погулянка»','Вибіг із двору приватного будинку на вул. Вахнянина. Кіт домашній, трохи лякливий, відгукується на кличку Персик.','На шиї зелений світловідбивний нашийник без адресника, на лівому вусі невеликий шрам.','/static/images/cat.jpg','2026-12-07','active','2026-12-08 16:50:24'),(6,2,6,3,'found','Знайдено срібний браслет біля кінотеатру ім. Довженка','Лежав на лавці біля центрального входу на проспекті Червоної Калини ввечері.','Плетіння «бісмарк», на застібці вигравіювано дату «14.05».','/static/images/bracelet.jpg','2026-12-07','active','2026-12-08 16:50:24'),(7,3,4,3,'lost','Забуто темно-сірий рюкзак у трамваї №8','Їхав у напрямку Сихова, вийшов на зупинці «Вулиця Угорська» близько 14:15. Усередині конспекти та зарядний пристрій.','Рюкзак бренду Xiaomi, у передній кишені лежить синій павербанк Baseus і блокнот у клітинку.','/static/images/backpack.jpg','2026-12-03','active','2026-12-08 16:50:24'),(8,4,2,6,'found','Знайдено смартфон Samsung Galaxy на Головному вокзалі','Знайдено в залі очікування біля виходу на 1-й перон. Екран заблокований, телефон увімкнений, чекаю на дзвінок власника.','Чорний матовий чохол із вкладеною купюрою 50 грн під кришкою, на заставці фото гір.','/static/images/samsung.jpg','2026-12-07','active','2026-12-08 16:50:24'),(9,5,1,1,'lost','Загублено водійське посвідчення на проспекті Свободи','Ймовірно випало біля Оперного театру під час вечірньої прогулянки.','Посвідчення видане у 2024 році на ім’я Бондаренко Тарас Олегович.','/static/images/driver_license.jpg','2026-12-02','returned','2026-12-08 16:50:24'),(10,6,6,2,'found','Знайдено дитячий в’язаний шарф і рукавички у Стрийському парку','Висять на огорожі біля дитячого майданчика неподалік лебединого озера.','Гірчичний колір, на етикетці всередині підписано ручкою ім’я «Даринка».','/static/images/scarf.jpg','2026-12-06','active','2026-12-08 16:50:24'),(11,2,3,6,'found','Знайдено ключ від автомобіля Volkswagen біля Приміського вокзалу','Знайдено на парковці навпроти входу до Приміського вокзалу (вул. Городоцька).','Викидний ключ із шкіряним чохлом та металевим логотипом VW.','/static/images/car_key.jpg','2026-12-08','active','2026-12-08 16:50:24'),(12,3,2,4,'lost','Загублено електронну книгу PocketBook у маршрутці №24','Залишив на сидінні при виході біля Личаківського цвинтаря. Книга була в обкладинці.','Обкладинка темно-зеленого кольору з тисненням карти світу, всередині відкрита книга з програмування.','/static/images/ebook.jpg','2026-12-08','returned','2026-12-08 16:50:24'),(13,2,2,3,'lost','Забула ноутбук на зупинці Максимовича, був у сумці чорного кольору з ручкою зверху, залшила на зупинці, усередині ноутбук обклеєний наліпками і зарядне з перехідником, відбулося це приблизно о 16:00','Залишила на зупинці ноутбук, був у сумці чорного кольору з ручкою зверху, усередині теж чорний ноутбук обклеєний наліпками і зарядне з перехідником, відбулося це приблизно о 16:00','Обклеєний наліпками',NULL,'2026-12-08','active','2026-12-08 17:37:54');
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telegram` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` enum('user','admin') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Адміністратор Системи','admin@lostfound.lviv.ua','scrypt:demo_hash_admin','+380670000001','@lviv_lost_admin','admin','2026-12-08 16:50:24'),(2,'Гончаркнко Олена ','olenahoncharenko@gmail.com','scrypt:demo_hash_1','+380677651852','@olena_lviv','user','2026-12-08 16:50:24'),(3,'Герасимів Максим ','maksgerasumiv@gmail.com','scrypt:demo_hash_2','+380939486615','@maksym_g','user','2026-12-08 16:50:24'),(4,'Суховерська Софія ','sofiasykhoverskak@gmail.com','scrypt:demo_hash_3','+380509916397','@sofia','user','2026-12-08 16:50:24'),(5,'Чухніцький Тарас  ','taraschyhnitskij@gmail.com','scrypt:demo_hash_4','+380978620635','@taras_ch','user','2026-12-08 16:50:24'),(6,'Литвин Ірина ','irynalytvyn@gmail.com','scrypt:demo_hash_5','+380638529642','@ira_lytvyn','user','2026-12-08 16:50:24'),(7,'Назар Шурпета','nazarshyrpeta@gmail.com','scrypt:demo_hash_6','+380964974268','@nazar','user','2026-12-08 17:56:55'),(8,'Діана Романюк','dianaromanyuk@gmail.com','scrypt:demo_hash_7','+380688536805','@diana_r','user','2026-12-08 17:56:55'),(9,'Віталій Кравчук','vitaliikravchuk@gmail.com','scrypt:demo_hash_8','+380734704296','@vitalik','user','2026-12-08 17:56:55'),(10,'Анна Сидор','annasydor@gmail.com','scrypt:demo_hash_9','+380959696487','@anna','user','2026-12-08 17:56:55'),(11,'Богдан Лисенко','bohdanlysenko@gmail.com','scrypt:demo_hash_10','+380678648065','@bohdan_l','user','2026-12-08 17:56:55'),(12,'Марта Гаврилюк','martahavryliuk@gmail.com','scrypt:demo_hash_11','+380930862075','@marta','user','2026-12-08 17:56:55'),(13,'Роман Ткачук','romantkachuk@gmail.com','scrypt:demo_hash_12','+380508306303','@roman_tk','user','2026-12-08 17:56:55');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-23 17:52:40
