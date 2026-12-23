CREATE DATABASE IF NOT EXISTS lviv_lost_found
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

GRANT ALL PRIVILEGES ON lviv_lost_found.* TO 'jupyter_user'@'localhost';
FLUSH PRIVILEGES;

USE lviv_lost_found;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS claims;
DROP TABLE IF EXISTS items;
DROP TABLE IF EXISTS districts;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    telegram VARCHAR(64),
    role ENUM('user', 'admin') NOT NULL DEFAULT 'user',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL UNIQUE,
    icon VARCHAR(50)
) ENGINE=InnoDB;

CREATE TABLE districts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    city VARCHAR(50) NOT NULL DEFAULT 'Львів',
    name VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    category_id INT NOT NULL,
    district_id INT NOT NULL,
    type ENUM('lost', 'found') NOT NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT NOT NULL,
    secret_detail TEXT NOT NULL,
    image_url VARCHAR(255),
    event_date DATE NOT NULL,
    status ENUM('active', 'returned') NOT NULL DEFAULT 'active',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_items_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_items_category FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE RESTRICT,
    CONSTRAINT fk_items_district FOREIGN KEY (district_id) REFERENCES districts(id) ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE claims (
    id INT AUTO_INCREMENT PRIMARY KEY,
    item_id INT NOT NULL,
    sender_id INT NOT NULL,
    message TEXT NOT NULL,
    contact_info VARCHAR(150) NOT NULL,
    status ENUM('pending', 'approved', 'rejected') NOT NULL DEFAULT 'pending',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_claims_item FOREIGN KEY (item_id) REFERENCES items(id) ON DELETE CASCADE,
    CONSTRAINT fk_claims_sender FOREIGN KEY (sender_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB;

INSERT INTO users (id, name, email, password_hash, phone, telegram, role) VALUES
(1, 'Адміністратор Системи', 'admin@lostfound.lviv.ua', 'scrypt:demo_hash_admin', '+380670000001', '@lviv_lost_admin', 'admin'),
(2, 'Олена Ковальчук', 'olena.kovalchuk@gmail.com', 'scrypt:demo_hash_1', '+380671234501', '@olena_lviv', 'user'),
(3, 'Максим Мельник', 'maks.melnyk@gmail.com', 'scrypt:demo_hash_2', '+380931234502', '@maksym_m', 'user'),
(4, 'Софія Савчук', 'sofia.savchuk@gmail.com', 'scrypt:demo_hash_3', '+380501234503', '@sofia_sv', 'user'),
(5, 'Тарас Бондаренко', 'taras.bond@gmail.com', 'scrypt:demo_hash_4', '+380971234504', '@taras_b', 'user'),
(6, 'Ірина Литвин', 'iryna.lytvyn@gmail.com', 'scrypt:demo_hash_5', '+380631234505', '@ira_lytvyn', 'user');

INSERT INTO categories (id, title, icon) VALUES
(1, 'Документи та картки', 'id-card'),
(2, 'Гаджети та електроніка', 'smartphone'),
(3, 'Ключі', 'key'),
(4, 'Гаманці, сумки та рюкзаки', 'briefcase'),
(5, 'Домашні тварини', 'paw-print'),
(6, 'Особисті речі та аксесуари', 'watch');

INSERT INTO districts (id, city, name) VALUES
(1, 'Львів', 'Галицький'),
(2, 'Львів', 'Франківський'),
(3, 'Львів', 'Сихівський'),
(4, 'Львів', 'Личаківський'),
(5, 'Львів', 'Шевченківський'),
(6, 'Львів', 'Залізничний');

INSERT INTO items (id, user_id, category_id, district_id, type, title, description, secret_detail, image_url, event_date, status) VALUES
(1, 2, 2, 2, 'lost',
 'Загублено кейс від навушників Apple AirPods Pro 2',
 'Випав із кишені куртки під час прогулянки біля головного корпусу Львівської політехніки або на вул. Степана Бандери.',
 'Кейс у темно-синьому силіконовому чохлі з карабіном та невеликою подряпиною біля роз’єму зарядки.',
 '/static/images/airpods.jpg', '2026-12-05', 'active'),
(2, 3, 1, 1, 'found',
 'Знайдено картку ЛеоКарт та студентський квиток',
 'Знайшов на зупинці громадського транспорту біля площі Ринок (трамвайна зупинка). Картки лежали в прозорому пластиковому картхолдері.',
 'Ім’я на студентському квитку — Богдан, факультет комп’ютерних наук, на звороті наклейка з котом.',
 '/static/images/cards.jpg', '2026-12-06', 'active'),
(3, 4, 3, 3, 'lost',
 'Загублено зв’язку ключів із магнітним брелоком',
 'Загубила в районі Стрийського автовокзалу або по дорозі до зупинки на вул. Стрийській близько 18:30.',
 'Три ключі (один від домофона синього кольору) та в’язаний брелок у формі полуниці.',
 '/static/images/keys_berry.jpg', '2026-12-06', 'active'),
(4, 5, 4, 5, 'found',
 'Знайдено чорний шкіряний гаманець у ТРЦ Forum Lviv',
 'Залишили на столику на фуд-корті на 3-му поверсі. Всередині є банківські картки та трохи готівки. Передам власнику при підтвердженні вмісту.',
 'Банківська картка Monobank на ім’я Вікторія та візитівка кав’ярні всередині.',
 '/static/images/wallet.jpg', '2026-12-04', 'returned'),
(5, 6, 5, 4, 'lost',
 'Загубився рудий кіт у районі парку «Погулянка»',
 'Вибіг із двору приватного будинку на вул. Вахнянина. Кіт домашній, трохи лякливий, відгукується на кличку Персик.',
 'На шиї зелений світловідбивний нашийник без адресника, на лівому вусі невеликий шрам.',
 '/static/images/cat.jpg', '2026-12-07', 'active'),
(6, 2, 6, 3, 'found',
 'Знайдено срібний браслет біля кінотеатру ім. Довженка',
 'Лежав на лавці біля центрального входу на проспекті Червоної Калини ввечері.',
 'Плетіння «бісмарк», на застібці вигравіювано дату «14.05».',
 '/static/images/bracelet.jpg', '2026-12-07', 'active'),
(7, 3, 4, 3, 'lost',
 'Забуто темно-сірий рюкзак у трамваї №8',
 'Їхав у напрямку Сихова, вийшов на зупинці «Вулиця Угорська» близько 14:15. Усередині конспекти та зарядний пристрій.',
 'Рюкзак бренду Xiaomi, у передній кишені лежить синій павербанк Baseus і блокнот у клітинку.',
 '/static/images/backpack.jpg', '2026-12-03', 'active'),
(8, 4, 2, 6, 'found',
 'Знайдено смартфон Samsung Galaxy на Головному вокзалі',
 'Знайдено в залі очікування біля виходу на 1-й перон. Екран заблокований, телефон увімкнений, чекаю на дзвінок власника.',
 'Чорний матовий чохол із вкладеною купюрою 50 грн під кришкою, на заставці фото гір.',
 '/static/images/samsung.jpg', '2026-12-07', 'active'),
(9, 5, 1, 1, 'lost',
 'Загублено водійське посвідчення на проспекті Свободи',
 'Ймовірно випало біля Оперного театру під час вечірньої прогулянки.',
 'Посвідчення видане у 2024 році на ім’я Бондаренко Тарас Олегович.',
 '/static/images/driver_license.jpg', '2026-12-02', 'returned'),
(10, 6, 6, 2, 'found',
 'Знайдено дитячий в’язаний шарф і рукавички у Стрийському парку',
 'Висять на огорожі біля дитячого майданчика неподалік лебединого озера.',
 'Гірчичний колір, на етикетці всередині підписано ручкою ім’я «Даринка».',
 '/static/images/scarf.jpg', '2026-12-06', 'active'),
(11, 2, 3, 6, 'found',
 'Знайдено ключ від автомобіля Volkswagen біля Приміського вокзалу',
 'Знайдено на парковці навпроти входу до Приміського вокзалу (вул. Городоцька).',
 'Викидний ключ із шкіряним чохлом та металевим логотипом VW.',
 '/static/images/car_key.jpg', '2026-12-08', 'active'),
(12, 3, 2, 4, 'lost',
 'Загублено електронну книгу PocketBook у маршрутці №24',
 'Залишив на сидінні при виході біля Личаківського цвинтаря. Книга була в обкладинці.',
 'Обкладинка темно-зеленого кольору з тисненням карти світу, всередині відкрита книга з програмування.',
 '/static/images/ebook.jpg', '2026-12-08', 'active');

INSERT INTO claims (id, item_id, sender_id, message, contact_info, status) VALUES
(1, 1, 5, 'Привіт! Здається, бачив твої AirPods у синьому чохлі біля 1-го корпусу Політехніки, підібрав і передав на вахту.', 'Telegram: @taras_b', 'pending'),
(2, 4, 6, 'Добрий день, це мій гаманець! Там всередині моя картка Monobank на ім’я Вікторія.', '+380631234505', 'approved'),
(3, 8, 2, 'Мій брат загубив там Samsung у чорному чохлі, на заставці Говерла. Можемо зараз під’їхати на вокзал.', 'Telegram: @olena_lviv', 'pending');
