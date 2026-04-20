-- ============================================================
-- FILE: data.sql
-- Database: myiphoneshop
-- Mô tả: Script seed dữ liệu mẫu cho toàn bộ hệ thống
-- Cách dùng: Chạy trong MySQL Workbench hoặc CLI sau khi đã tạo DB
-- Lưu ý: Password của tất cả user là "password123"
-- BCrypt hash: $2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy
-- ============================================================

USE myiphoneshop;

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE Cart_Detail;
TRUNCATE TABLE Cart;
TRUNCATE TABLE Order_Detail;
TRUNCATE TABLE Payment;
TRUNCATE TABLE `Order`;
TRUNCATE TABLE address;
TRUNCATE TABLE Iphone_Image;
TRUNCATE TABLE Iphone_Variant;
TRUNCATE TABLE Iphone;
TRUNCATE TABLE `Voucher`;
TRUNCATE TABLE Role_User;
TRUNCATE TABLE `User`;
TRUNCATE TABLE Role;
TRUNCATE TABLE Category;
SET FOREIGN_KEY_CHECKS = 1;

-- ============================================================
-- 1. ROLE
-- ============================================================
INSERT INTO Role (role_id, role_name, description) VALUES
(1, 'ADMIN', 'Quản trị viên hệ thống'),
(2, 'USER', 'Khách hàng thông thường');

-- ============================================================
-- 2. USER (50 users: 1 admin + 49 users)
-- Password: password123 | BCrypt hash bên dưới
-- ============================================================
INSERT INTO `User` (user_id, full_name, email, password_hash, phone_number, status, created_at, updated_at, reset_otp, otp_expiry, avatar_url) VALUES
(1,  'Admin System',     'admin@iphoneshop.vn',       '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0900000001', 'ACTIVE', '2024-01-01 00:00:00', '2024-01-01 00:00:00', NULL, NULL, NULL),
(2,  'Nguyễn Văn An',   'nguyenvanan@gmail.com',      '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234567', 'ACTIVE', '2024-01-05 09:00:00', '2024-01-05 09:00:00', NULL, NULL, NULL),
(3,  'Trần Thị Bích',   'tranthbich@gmail.com',       '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234568', 'ACTIVE', '2024-01-06 10:00:00', '2024-01-06 10:00:00', NULL, NULL, NULL),
(4,  'Lê Quang Huy',    'lequanghuy@gmail.com',       '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234569', 'ACTIVE', '2024-01-07 11:00:00', '2024-01-07 11:00:00', NULL, NULL, NULL),
(5,  'Phạm Minh Châu',  'phamminchau@gmail.com',      '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234570', 'ACTIVE', '2024-01-08 12:00:00', '2024-01-08 12:00:00', NULL, NULL, NULL),
(6,  'Hoàng Thị Dung',  'hoangthidung@gmail.com',     '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234571', 'ACTIVE', '2024-01-09 08:00:00', '2024-01-09 08:00:00', NULL, NULL, NULL),
(7,  'Vũ Đức Thành',    'vuducthanh@gmail.com',       '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234572', 'ACTIVE', '2024-01-10 09:30:00', '2024-01-10 09:30:00', NULL, NULL, NULL),
(8,  'Đặng Thị Lan',    'dangthilan@gmail.com',       '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234573', 'ACTIVE', '2024-01-11 10:15:00', '2024-01-11 10:15:00', NULL, NULL, NULL),
(9,  'Bùi Văn Kiên',    'buivankien@gmail.com',       '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234574', 'ACTIVE', '2024-01-12 11:00:00', '2024-01-12 11:00:00', NULL, NULL, NULL),
(10, 'Ngô Thị Mai',     'ngothimai@gmail.com',        '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234575', 'ACTIVE', '2024-01-13 14:00:00', '2024-01-13 14:00:00', NULL, NULL, NULL),
(11, 'Trịnh Công Sơn',  'trinhcongson@gmail.com',     '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234576', 'ACTIVE', '2024-01-14 08:45:00', '2024-01-14 08:45:00', NULL, NULL, NULL),
(12, 'Lý Thị Hoa',      'lythihoa@gmail.com',         '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234577', 'ACTIVE', '2024-01-15 09:00:00', '2024-01-15 09:00:00', NULL, NULL, NULL),
(13, 'Đinh Tiến Dũng',  'dinhtiendzung@gmail.com',    '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234578', 'ACTIVE', '2024-01-16 10:30:00', '2024-01-16 10:30:00', NULL, NULL, NULL),
(14, 'Nguyễn Thị Nhung','nguyenthinung@gmail.com',    '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234579', 'ACTIVE', '2024-01-17 11:15:00', '2024-01-17 11:15:00', NULL, NULL, NULL),
(15, 'Phan Văn Đức',    'phanvanduc@gmail.com',       '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234580', 'ACTIVE', '2024-01-18 12:00:00', '2024-01-18 12:00:00', NULL, NULL, NULL),
(16, 'Trương Thị Thu',  'truongthithu@gmail.com',     '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234581', 'ACTIVE', '2024-01-19 08:00:00', '2024-01-19 08:00:00', NULL, NULL, NULL),
(17, 'Hồ Văn Bình',     'hovanbinhh@gmail.com',       '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234582', 'ACTIVE', '2024-01-20 09:00:00', '2024-01-20 09:00:00', NULL, NULL, NULL),
(18, 'Lưu Thị Hiền',    'luuthihien@gmail.com',       '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234583', 'ACTIVE', '2024-01-21 10:00:00', '2024-01-21 10:00:00', NULL, NULL, NULL),
(19, 'Cao Minh Tuấn',   'caominhttuan@gmail.com',     '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234584', 'ACTIVE', '2024-01-22 11:00:00', '2024-01-22 11:00:00', NULL, NULL, NULL),
(20, 'Vương Thị Anh',   'vuongthianh@gmail.com',      '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234585', 'ACTIVE', '2024-01-23 12:00:00', '2024-01-23 12:00:00', NULL, NULL, NULL),
(21, 'Dương Văn Long',  'duongvanlong@gmail.com',     '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234586', 'ACTIVE', '2024-01-24 08:00:00', '2024-01-24 08:00:00', NULL, NULL, NULL),
(22, 'Tô Thị Linh',     'tothilinh@gmail.com',        '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234587', 'ACTIVE', '2024-01-25 09:00:00', '2024-01-25 09:00:00', NULL, NULL, NULL),
(23, 'Phùng Đức Khoa',  'phungduckhoa@gmail.com',     '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234588', 'ACTIVE', '2024-01-26 10:00:00', '2024-01-26 10:00:00', NULL, NULL, NULL),
(24, 'Trần Văn Hải',    'tranvanhai@gmail.com',       '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234589', 'ACTIVE', '2024-01-27 11:00:00', '2024-01-27 11:00:00', NULL, NULL, NULL),
(25, 'Lê Thị Phương',   'lethiphuong@gmail.com',      '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234590', 'ACTIVE', '2024-01-28 12:00:00', '2024-01-28 12:00:00', NULL, NULL, NULL),
(26, 'Nguyễn Thanh Tùng','nguyenthanhtung@gmail.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234591', 'ACTIVE', '2024-01-29 08:00:00', '2024-01-29 08:00:00', NULL, NULL, NULL),
(27, 'Bùi Thị Ngọc',   'buithingoc@gmail.com',       '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234592', 'ACTIVE', '2024-01-30 09:00:00', '2024-01-30 09:00:00', NULL, NULL, NULL),
(28, 'Đinh Văn Tuân',   'dinhvantuann@gmail.com',     '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234593', 'ACTIVE', '2024-02-01 10:00:00', '2024-02-01 10:00:00', NULL, NULL, NULL),
(29, 'Hoàng Minh Nhật', 'hoangminhnhat@gmail.com',   '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234594', 'ACTIVE', '2024-02-02 11:00:00', '2024-02-02 11:00:00', NULL, NULL, NULL),
(30, 'Lý Văn Cường',    'lyvanccuong@gmail.com',      '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234595', 'ACTIVE', '2024-02-03 12:00:00', '2024-02-03 12:00:00', NULL, NULL, NULL),
(31, 'Phan Thị Yến',    'phanthiyen@gmail.com',       '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234596', 'ACTIVE', '2024-02-04 08:00:00', '2024-02-04 08:00:00', NULL, NULL, NULL),
(32, 'Vũ Thành Nam',    'vuthanhnam@gmail.com',       '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234597', 'ACTIVE', '2024-02-05 09:00:00', '2024-02-05 09:00:00', NULL, NULL, NULL),
(33, 'Trần Thị Cẩm',   'tranthicam@gmail.com',       '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234598', 'ACTIVE', '2024-02-06 10:00:00', '2024-02-06 10:00:00', NULL, NULL, NULL),
(34, 'Nguyễn Quốc Việt','nguyenquocviet@gmail.com',  '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234599', 'ACTIVE', '2024-02-07 11:00:00', '2024-02-07 11:00:00', NULL, NULL, NULL),
(35, 'Đỗ Thị Hạnh',    'dothihanh@gmail.com',        '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234600', 'ACTIVE', '2024-02-08 12:00:00', '2024-02-08 12:00:00', NULL, NULL, NULL),
(36, 'Đoàn Văn Khải',   'doanvankhai@gmail.com',      '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234601', 'ACTIVE', '2024-02-09 08:00:00', '2024-02-09 08:00:00', NULL, NULL, NULL),
(37, 'Mai Thị Xuân',    'maithixuan@gmail.com',       '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234602', 'ACTIVE', '2024-02-10 09:00:00', '2024-02-10 09:00:00', NULL, NULL, NULL),
(38, 'Ngô Quang Vinh',  'ngoquangvinh@gmail.com',     '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234603', 'ACTIVE', '2024-02-11 10:00:00', '2024-02-11 10:00:00', NULL, NULL, NULL),
(39, 'Lê Thị Thu Hương','lethithuhuong@gmail.com',   '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234604', 'ACTIVE', '2024-02-12 11:00:00', '2024-02-12 11:00:00', NULL, NULL, NULL),
(40, 'Phạm Văn Quý',    'phamvanquy@gmail.com',       '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234605', 'ACTIVE', '2024-02-13 12:00:00', '2024-02-13 12:00:00', NULL, NULL, NULL),
(41, 'Cao Thị Thu Thảo','caothithuthao@gmail.com',   '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234606', 'ACTIVE', '2024-02-14 08:00:00', '2024-02-14 08:00:00', NULL, NULL, NULL),
(42, 'Trần Gia Hội',    'trangiahoii@gmail.com',      '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234607', 'ACTIVE', '2024-02-15 09:00:00', '2024-02-15 09:00:00', NULL, NULL, NULL),
(43, 'Nguyễn Thị Hải Yến','nguyenthihaiyenn@gmail.com','$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234608', 'ACTIVE', '2024-02-16 10:00:00', '2024-02-16 10:00:00', NULL, NULL, NULL),
(44, 'Bùi Quang Trường','buiquangtruong@gmail.com',  '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234609', 'ACTIVE', '2024-02-17 11:00:00', '2024-02-17 11:00:00', NULL, NULL, NULL),
(45, 'Dương Thị Loan',  'duongthiloan@gmail.com',     '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234610', 'ACTIVE', '2024-02-18 12:00:00', '2024-02-18 12:00:00', NULL, NULL, NULL),
(46, 'Hoàng Văn Tài',   'hoangvantai@gmail.com',      '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234611', 'ACTIVE', '2024-02-19 08:00:00', '2024-02-19 08:00:00', NULL, NULL, NULL),
(47, 'Lê Ngọc Hân',     'lengochan@gmail.com',        '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234612', 'ACTIVE', '2024-02-20 09:00:00', '2024-02-20 09:00:00', NULL, NULL, NULL),
(48, 'Hà Văn Phúc',     'havanphuc@gmail.com',        '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234613', 'ACTIVE', '2024-02-21 10:00:00', '2024-02-21 10:00:00', NULL, NULL, NULL),
(49, 'Nguyễn Bảo Châu', 'nguyenbaochau@gmail.com',   '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234614', 'ACTIVE', '2024-02-22 11:00:00', '2024-02-22 11:00:00', NULL, NULL, NULL),
(50, 'Trịnh Thị Hà',   'trinhthhha@gmail.com',       '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0901234615', 'ACTIVE', '2024-02-23 12:00:00', '2024-02-23 12:00:00', NULL, NULL, NULL);

-- ============================================================
-- 3. ROLE_USER
-- ============================================================
INSERT INTO Role_User (user_id, role_id) VALUES
(1, 1), -- admin
(1, 2),
(2, 2),(3, 2),(4, 2),(5, 2),(6, 2),(7, 2),(8, 2),(9, 2),(10, 2),
(11,2),(12,2),(13,2),(14,2),(15,2),(16,2),(17,2),(18,2),(19,2),(20,2),
(21,2),(22,2),(23,2),(24,2),(25,2),(26,2),(27,2),(28,2),(29,2),(30,2),
(31,2),(32,2),(33,2),(34,2),(35,2),(36,2),(37,2),(38,2),(39,2),(40,2),
(41,2),(42,2),(43,2),(44,2),(45,2),(46,2),(47,2),(48,2),(49,2),(50,2);

-- ============================================================
-- 4. CATEGORY
-- ============================================================
INSERT INTO Category (category_id, name, parent_id) VALUES
-- Root
(1,  'iPhone', NULL),
(2,  'Phụ kiện', NULL),
-- Sub of iPhone
(3,  'iPhone X Series',  1),
(4,  'iPhone 11 Series', 1),
(5,  'iPhone 12 Series', 1),
(6,  'iPhone 13 Series', 1),
(7,  'iPhone 14 Series', 1),
(8,  'iPhone 15 Series', 1),
(9,  'iPhone 16 Series', 1),
(10, 'iPhone 17 Series', 1),
-- Sub of Phụ kiện
(11, 'Ốp lưng',   2),
(12, 'Cáp sạc',   2),
(13, 'Tai nghe',  2),
(14, 'Bộ sạc',   2),
(15, 'Dán màn hình', 2);

-- ============================================================
-- 5. IPHONE (Products - iPhone X to iPhone 17)
-- ============================================================
INSERT INTO Iphone (iphone_id, name, description, category_id, price, is_deleted, created_at) VALUES
-- iPhone X Series (cat 3)
(1,  'iPhone X',      'iPhone X - Màn hình OLED 5.8 inch, Face ID thế hệ đầu tiên, chip A11 Bionic', 3, 6990000,  false, '2024-01-01 00:00:00'),
(2,  'iPhone XR',     'iPhone XR - Màn hình LCD 6.1 inch, Face ID, chip A12 Bionic, pin cực trâu', 3, 7490000,  false, '2024-01-01 00:00:00'),
(3,  'iPhone XS',     'iPhone XS - Màn hình OLED 5.8 inch, Face ID, chip A12 Bionic, chống nước IP68', 3, 8490000,  false, '2024-01-01 00:00:00'),
(4,  'iPhone XS Max', 'iPhone XS Max - Màn hình OLED 6.5 inch lớn nhất, Face ID, chip A12 Bionic', 3, 9490000,  false, '2024-01-01 00:00:00'),
-- iPhone 11 Series (cat 4)
(5,  'iPhone 11',          'iPhone 11 - Camera kép, màn hình 6.1 inch, chip A13 Bionic, Night Mode', 4, 8990000,  false, '2024-01-02 00:00:00'),
(6,  'iPhone 11 Pro',      'iPhone 11 Pro - Camera triple 3 ống kính, OLED 5.8 inch, chip A13 Bionic', 4, 12490000, false, '2024-01-02 00:00:00'),
(7,  'iPhone 11 Pro Max',  'iPhone 11 Pro Max - Camera triple, OLED 6.5 inch, pin dung lượng lớn', 4, 13990000, false, '2024-01-02 00:00:00'),
-- iPhone 12 Series (cat 5)
(8,  'iPhone 12',          'iPhone 12 - MagSafe, 5G, OLED 6.1 inch, chip A14 Bionic', 5, 10990000, false, '2024-01-03 00:00:00'),
(9,  'iPhone 12 Mini',     'iPhone 12 Mini - MagSafe, 5G, OLED 5.4 inch nhỏ gọn', 5, 9490000,  false, '2024-01-03 00:00:00'),
(10, 'iPhone 12 Pro',      'iPhone 12 Pro - MagSafe, 5G, LiDAR, OLED 6.1 inch, chip A14 Bionic', 5, 15990000, false, '2024-01-03 00:00:00'),
(11, 'iPhone 12 Pro Max',  'iPhone 12 Pro Max - MagSafe, 5G, LiDAR, OLED 6.7 inch, chip A14 Bionic', 5, 17990000, false, '2024-01-03 00:00:00'),
-- iPhone 13 Series (cat 6)
(12, 'iPhone 13',          'iPhone 13 - Cinematic Mode, OLED 6.1 inch, chip A15 Bionic', 6, 13490000, false, '2024-01-04 00:00:00'),
(13, 'iPhone 13 Mini',     'iPhone 13 Mini - Cinematic Mode, OLED 5.4 inch, chip A15 Bionic', 6, 11990000, false, '2024-01-04 00:00:00'),
(14, 'iPhone 13 Pro',      'iPhone 13 Pro - ProMotion 120Hz, LiDAR, OLED 6.1 inch, chip A15 Bionic', 6, 19990000, false, '2024-01-04 00:00:00'),
(15, 'iPhone 13 Pro Max',  'iPhone 13 Pro Max - ProMotion 120Hz, LiDAR, OLED 6.7 inch, chip A15 Bionic', 6, 22990000, false, '2024-01-04 00:00:00'),
-- iPhone 14 Series (cat 7)
(16, 'iPhone 14',          'iPhone 14 - Action mode camera, màn hình 6.1 inch, chip A15 Bionic', 7, 16990000, false, '2024-01-05 00:00:00'),
(17, 'iPhone 14 Plus',     'iPhone 14 Plus - Màn hình lớn 6.7 inch, pin siêu trâu, chip A15 Bionic', 7, 19990000, false, '2024-01-05 00:00:00'),
(18, 'iPhone 14 Pro',      'iPhone 14 Pro - Dynamic Island, chip A16 Bionic, Always-On Display', 7, 24990000, false, '2024-01-05 00:00:00'),
(19, 'iPhone 14 Pro Max',  'iPhone 14 Pro Max - Dynamic Island, chip A16 Bionic, 6.7 inch', 7, 27990000, false, '2024-01-05 00:00:00'),
-- iPhone 15 Series (cat 8)
(20, 'iPhone 15',          'iPhone 15 - Dynamic Island, USB-C, chip A16 Bionic, 6.1 inch', 8, 19990000, false, '2024-01-06 00:00:00'),
(21, 'iPhone 15 Plus',     'iPhone 15 Plus - Dynamic Island, USB-C, chip A16 Bionic, 6.7 inch', 8, 22990000, false, '2024-01-06 00:00:00'),
(22, 'iPhone 15 Pro',      'iPhone 15 Pro - Titanium, Action Button, USB-C 3.0, chip A17 Pro', 8, 27990000, false, '2024-01-06 00:00:00'),
(23, 'iPhone 15 Pro Max',  'iPhone 15 Pro Max - Titanium, Tetraprism camera, chip A17 Pro, 6.7 inch', 8, 32990000, false, '2024-01-06 00:00:00'),
-- iPhone 16 Series (cat 9)
(24, 'iPhone 16',          'iPhone 16 - Nút Camera Control, chip A18, quay phim 4K/120fps', 9, 22990000, false, '2024-01-07 00:00:00'),
(25, 'iPhone 16 Plus',     'iPhone 16 Plus - Camera Control, chip A18, màn hình 6.7 inch lớn', 9, 25990000, false, '2024-01-07 00:00:00'),
(26, 'iPhone 16 Pro',      'iPhone 16 Pro - Màn hình 6.3 inch, Camera Control, chip A18 Pro', 9, 29990000, false, '2024-01-07 00:00:00'),
(27, 'iPhone 16 Pro Max',  'iPhone 16 Pro Max - Màn hình 6.9 inch lớn nhất, Camera Control, chip A18 Pro', 9, 34990000, false, '2024-01-07 00:00:00'),
-- iPhone 17 Series (cat 10) - Dự đoán 2025
(28, 'iPhone 17',          'iPhone 17 - Thiết kế mỏng nhẹ hoàn toàn mới, chip A19, camera 48MP nâng cấp', 10, 24990000, false, '2025-09-15 00:00:00'),
(29, 'iPhone 17 Air',      'iPhone 17 Air - Phiên bản siêu mỏng, màn hình 6.6 inch, chip A19', 10, 27990000, false, '2025-09-15 00:00:00'),
(30, 'iPhone 17 Pro',      'iPhone 17 Pro - Vỏ nhôm-titan mới, camera 48MP Triple, chip A19 Pro', 10, 32990000, false, '2025-09-15 00:00:00'),
(31, 'iPhone 17 Pro Max',  'iPhone 17 Pro Max - Camera 48MP Periscope, chip A19 Pro, màn hình 6.9 inch', 10, 37990000, false, '2025-09-15 00:00:00');

-- ============================================================
-- 6. IPHONE_VARIANT
-- SKU format: IPH{model_suffix}-{COLOR}-{SIZE}
-- ============================================================
INSERT INTO Iphone_Variant (variant_id, iphone_id, sku, color, size, price, stock_quantity, is_deleted) VALUES
-- iPhone X (id=1)
(1,  1, 'IPHX-BLACK-128', 'BLACK', 'Gb_128', 6990000,  15, false),
(2,  1, 'IPHX-GRAY-128',  'GRAY',  'Gb_128', 6990000,  10, false),
-- iPhone XR (id=2)
(3,  2, 'IPHXR-BLACK-64',  'BLACK', 'Gb_64',  7490000, 20, false),
(4,  2, 'IPHXR-WHITE-64',  'WHITE', 'Gb_64',  7490000, 15, false),
(5,  2, 'IPHXR-BLUE-128',  'BLUE',  'Gb_128', 7990000, 18, false),
-- iPhone XS (id=3)
(6,  3, 'IPHXS-BLACK-64',  'BLACK', 'Gb_64',  8490000, 10, false),
(7,  3, 'IPHXS-GRAY-64',   'GRAY',  'Gb_64',  8490000, 8,  false),
(8,  3, 'IPHXS-BLACK-256', 'BLACK', 'Gb_256', 9490000, 12, false),
-- iPhone XS Max (id=4)
(9,  4, 'IPHXSMAX-BLACK-64',  'BLACK', 'Gb_64',  9490000, 10, false),
(10, 4, 'IPHXSMAX-GRAY-256',  'GRAY',  'Gb_256', 10490000, 8, false),
-- iPhone 11 (id=5)
(11, 5, 'IPH11-BLACK-64',  'BLACK', 'Gb_64',  8990000,  25, false),
(12, 5, 'IPH11-WHITE-64',  'WHITE', 'Gb_64',  8990000,  20, false),
(13, 5, 'IPH11-GREEN-128', 'GREEN', 'Gb_128', 9490000,  18, false),
-- iPhone 11 Pro (id=6)
(14, 6, 'IPH11PRO-GRAY-64',   'GRAY',  'Gb_64',  12490000, 15, false),
(15, 6, 'IPH11PRO-BLACK-256', 'BLACK', 'Gb_256', 14490000, 10, false),
-- iPhone 11 Pro Max (id=7)
(16, 7, 'IPH11PROMAX-GRAY-64',  'GRAY',  'Gb_64',  13990000, 12, false),
(17, 7, 'IPH11PROMAX-BLACK-256','BLACK', 'Gb_256', 16490000, 8,  false),
-- iPhone 12 (id=8)
(18, 8, 'IPH12-BLACK-64',  'BLACK', 'Gb_64',  10990000, 30, false),
(19, 8, 'IPH12-BLUE-128',  'BLUE',  'Gb_128', 11990000, 25, false),
(20, 8, 'IPH12-WHITE-256', 'WHITE', 'Gb_256', 12990000, 20, false),
-- iPhone 12 Mini (id=9)
(21, 9, 'IPH12MINI-BLACK-64',  'BLACK', 'Gb_64',  9490000,  20, false),
(22, 9, 'IPH12MINI-WHITE-128', 'WHITE', 'Gb_128', 10490000, 15, false),
-- iPhone 12 Pro (id=10)
(23, 10, 'IPH12PRO-GRAY-128',   'GRAY',  'Gb_128', 15990000, 18, false),
(24, 10, 'IPH12PRO-BLACK-256',  'BLACK', 'Gb_256', 17490000, 10, false),
-- iPhone 12 Pro Max (id=11)
(25, 11, 'IPH12PROMAX-GRAY-128', 'GRAY',  'Gb_128', 17990000, 12, false),
(26, 11, 'IPH12PROMAX-BLUE-256', 'BLUE',  'Gb_256', 19990000, 8,  false),
-- iPhone 13 (id=12)
(27, 12, 'IPH13-BLACK-128',  'BLACK', 'Gb_128', 13490000, 35, false),
(28, 12, 'IPH13-PINK-128',   'PINK',  'Gb_128', 13490000, 30, false),
(29, 12, 'IPH13-BLUE-256',   'BLUE',  'Gb_256', 14990000, 25, false),
-- iPhone 13 Mini (id=13)
(30, 13, 'IPH13MINI-BLACK-128',  'BLACK', 'Gb_128', 11990000, 18, false),
(31, 13, 'IPH13MINI-PINK-256',   'PINK',  'Gb_256', 13490000, 12, false),
-- iPhone 13 Pro (id=14)
(32, 14, 'IPH13PRO-GRAY-128',  'GRAY',  'Gb_128', 19990000, 20, false),
(33, 14, 'IPH13PRO-TITAN-256', 'TITAN', 'Gb_256', 21990000, 15, false),
(34, 14, 'IPH13PRO-BLACK-512', 'BLACK', 'Gb_512', 24990000, 10, false),
-- iPhone 13 Pro Max (id=15)
(35, 15, 'IPH13PROMAX-GRAY-128',  'GRAY',  'Gb_128', 22990000, 15, false),
(36, 15, 'IPH13PROMAX-TITAN-256', 'TITAN', 'Gb_256', 24990000, 10, false),
-- iPhone 14 (id=16)
(37, 16, 'IPH14-BLACK-128',  'BLACK', 'Gb_128', 16990000, 40, false),
(38, 16, 'IPH14-BLUE-256',   'BLUE',  'Gb_256', 18490000, 30, false),
(39, 16, 'IPH14-PINK-128',   'PINK',  'Gb_128', 16990000, 25, false),
-- iPhone 14 Plus (id=17)
(40, 17, 'IPH14PLUS-BLACK-128',  'BLACK', 'Gb_128', 19990000, 20, false),
(41, 17, 'IPH14PLUS-BLUE-256',   'BLUE',  'Gb_256', 21990000, 15, false),
-- iPhone 14 Pro (id=18)
(42, 18, 'IPH14PRO-GRAY-128',   'GRAY',  'Gb_128', 24990000, 25, false),
(43, 18, 'IPH14PRO-TITAN-256',  'TITAN', 'Gb_256', 26990000, 20, false),
(44, 18, 'IPH14PRO-BLACK-512',  'BLACK', 'Gb_512', 29990000, 12, false),
-- iPhone 14 Pro Max (id=19)
(45, 19, 'IPH14PROMAX-TITAN-256',  'TITAN', 'Gb_256', 27990000, 20, false),
(46, 19, 'IPH14PROMAX-BLACK-512',  'BLACK', 'Gb_512', 30990000, 15, false),
(47, 19, 'IPH14PROMAX-GRAY-1TB',   'GRAY',  'Tb_1',   34990000, 8,  false),
-- iPhone 15 (id=20)
(48, 20, 'IPH15-BLACK-128',  'BLACK', 'Gb_128', 19990000, 50, false),
(49, 20, 'IPH15-PINK-128',   'PINK',  'Gb_128', 19990000, 40, false),
(50, 20, 'IPH15-BLUE-256',   'BLUE',  'Gb_256', 21990000, 35, false),
(51, 20, 'IPH15-GREEN-256',  'GREEN', 'Gb_256', 21990000, 30, false),
-- iPhone 15 Plus (id=21)
(52, 21, 'IPH15PLUS-BLACK-128',  'BLACK', 'Gb_128', 22990000, 25, false),
(53, 21, 'IPH15PLUS-BLUE-256',   'BLUE',  'Gb_256', 24990000, 20, false),
-- iPhone 15 Pro (id=22)
(54, 22, 'IPH15PRO-TITAN-128',  'TITAN', 'Gb_128', 27990000, 30, false),
(55, 22, 'IPH15PRO-BLACK-256',  'BLACK', 'Gb_256', 29990000, 25, false),
(56, 22, 'IPH15PRO-WHITE-512',  'WHITE', 'Gb_512', 32990000, 15, false),
-- iPhone 15 Pro Max (id=23)
(57, 23, 'IPH15PROMAX-TITAN-256',  'TITAN', 'Gb_256', 32990000, 25, false),
(58, 23, 'IPH15PROMAX-BLACK-512',  'BLACK', 'Gb_512', 35990000, 18, false),
(59, 23, 'IPH15PROMAX-WHITE-1TB',  'WHITE', 'Tb_1',   39990000, 10, false),
-- iPhone 16 (id=24)
(60, 24, 'IPH16-BLACK-128',  'BLACK', 'Gb_128', 22990000, 60, false),
(61, 24, 'IPH16-WHITE-128',  'WHITE', 'Gb_128', 22990000, 50, false),
(62, 24, 'IPH16-PINK-256',   'PINK',  'Gb_256', 24990000, 45, false),
(63, 24, 'IPH16-BLUE-256',   'BLUE',  'Gb_256', 24990000, 40, false),
-- iPhone 16 Plus (id=25)
(64, 25, 'IPH16PLUS-BLACK-128',  'BLACK', 'Gb_128', 25990000, 30, false),
(65, 25, 'IPH16PLUS-WHITE-256',  'WHITE', 'Gb_256', 27990000, 25, false),
(66, 25, 'IPH16PLUS-BLUE-512',   'BLUE',  'Gb_512', 30990000, 15, false),
-- iPhone 16 Pro (id=26)
(67, 26, 'IPH16PRO-GRAY-128',   'GRAY',  'Gb_128', 29990000, 35, false),
(68, 26, 'IPH16PRO-TITAN-256',  'TITAN', 'Gb_256', 31990000, 30, false),
(69, 26, 'IPH16PRO-BLACK-512',  'BLACK', 'Gb_512', 34990000, 20, false),
(70, 26, 'IPH16PRO-WHITE-1TB',  'WHITE', 'Tb_1',   37990000, 12, false),
-- iPhone 16 Pro Max (id=27)
(71, 27, 'IPH16PROMAX-TITAN-256',  'TITAN', 'Gb_256', 34990000, 30, false),
(72, 27, 'IPH16PROMAX-BLACK-512',  'BLACK', 'Gb_512', 37990000, 25, false),
(73, 27, 'IPH16PROMAX-WHITE-1TB',  'WHITE', 'Tb_1',   41990000, 15, false),
-- iPhone 17 (id=28)
(74, 28, 'IPH17-BLACK-128',  'BLACK', 'Gb_128', 24990000, 100, false),
(75, 28, 'IPH17-WHITE-128',  'WHITE', 'Gb_128', 24990000, 80,  false),
(76, 28, 'IPH17-BLUE-256',   'BLUE',  'Gb_256', 26990000, 70,  false),
(77, 28, 'IPH17-PINK-256',   'PINK',  'Gb_256', 26990000, 60,  false),
-- iPhone 17 Air (id=29)
(78, 29, 'IPH17AIR-BLACK-128',  'BLACK', 'Gb_128', 27990000, 80, false),
(79, 29, 'IPH17AIR-WHITE-256',  'WHITE', 'Gb_256', 29990000, 60, false),
(80, 29, 'IPH17AIR-BLUE-512',   'BLUE',  'Gb_512', 32990000, 40, false),
-- iPhone 17 Pro (id=30)
(81, 30, 'IPH17PRO-TITAN-128',   'TITAN', 'Gb_128', 32990000, 60, false),
(82, 30, 'IPH17PRO-BLACK-256',   'BLACK', 'Gb_256', 34990000, 50, false),
(83, 30, 'IPH17PRO-WHITE-512',   'WHITE', 'Gb_512', 37990000, 35, false),
(84, 30, 'IPH17PRO-GRAY-1TB',    'GRAY',  'Tb_1',   41990000, 20, false),
-- iPhone 17 Pro Max (id=31)
(85, 31, 'IPH17PROMAX-TITAN-256', 'TITAN', 'Gb_256', 37990000, 50, false),
(86, 31, 'IPH17PROMAX-BLACK-512', 'BLACK', 'Gb_512', 40990000, 40, false),
(87, 31, 'IPH17PROMAX-WHITE-1TB', 'WHITE', 'Tb_1',   44990000, 25, false),
(88, 31, 'IPH17PROMAX-GRAY-1TB',  'GRAY',  'Tb_1',   44990000, 20, false);

-- ============================================================
-- 7. IPHONE_IMAGE (thumbnail cho mỗi sản phẩm)
-- ============================================================
INSERT INTO Iphone_Image (image_id, iphone_id, image_url, is_thumbnail) VALUES
(1,  1,  'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-x-black-select-2017_GEO_EMEA_LANG_en-BN?wid=640&hei=650', true),
(2,  2,  'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-xr-black-select-201809?wid=640&hei=650', true),
(3,  3,  'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-xs-silver-select-2018?wid=640&hei=650', true),
(4,  4,  'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-xs-max-gold-select-201809?wid=640&hei=650', true),
(5,  5,  'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-11-black-select-2019?wid=640&hei=650', true),
(6,  6,  'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-11pro-midnight-select-201909?wid=640&hei=650', true),
(7,  7,  'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-11-pro-max-midnight-select-201909?wid=640&hei=650', true),
(8,  8,  'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-12-black-select-2020?wid=640&hei=650', true),
(9,  9,  'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-12-mini-black-select-2020?wid=640&hei=650', true),
(10, 10, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-12-pro-graphite-select?wid=640&hei=650', true),
(11, 11, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-12-pro-max-graphite-select?wid=640&hei=650', true),
(12, 12, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-13-midnight-select-2021?wid=640&hei=650', true),
(13, 13, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-13-mini-midnight-select-2021?wid=640&hei=650', true),
(14, 14, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-13-pro-graphite-select?wid=640&hei=650', true),
(15, 15, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-13-pro-max-graphite-select?wid=640&hei=650', true),
(16, 16, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-14-black-select-202209?wid=640&hei=650', true),
(17, 17, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-14-plus-black-select-202210?wid=640&hei=650', true),
(18, 18, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-14-pro-deep-purple-select?wid=640&hei=650', true),
(19, 19, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-14-pro-max-deep-purple-select?wid=640&hei=650', true),
(20, 20, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-15-black-select-202309?wid=640&hei=650', true),
(21, 21, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-15-plus-black-select-202309?wid=640&hei=650', true),
(22, 22, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-15-pro-black-titanium-select?wid=640&hei=650', true),
(23, 23, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-15-pro-max-black-titanium-select?wid=640&hei=650', true),
(24, 24, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-16-black-select-202409?wid=640&hei=650', true),
(25, 25, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-16-plus-black-select-202409?wid=640&hei=650', true),
(26, 26, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-16-pro-black-titanium-select?wid=640&hei=650', true),
(27, 27, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-16-pro-max-black-titanium-select?wid=640&hei=650', true),
(28, 28, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-17-black-select-202509?wid=640&hei=650', true),
(29, 29, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-17-air-black-select-202509?wid=640&hei=650', true),
(30, 30, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-17-pro-black-titanium-select?wid=640&hei=650', true),
(31, 31, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-17-pro-max-black-titanium-select?wid=640&hei=650', true),
-- Extra non-thumbnail images cho 1 số model phổ biến
(32, 20, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-15-pink-select-202309?wid=640&hei=650', false),
(33, 24, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-16-pink-select-202409?wid=640&hei=650', false),
(34, 26, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-16-pro-desert-titanium-select?wid=640&hei=650', false),
(35, 28, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-17-blue-select-202509?wid=640&hei=650', false),
(36, 30, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-17-pro-titan-select?wid=640&hei=650', false),
(37, 31, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-17-pro-max-titan-select?wid=640&hei=650', false),
(38, 22, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-15-pro-white-titanium-select?wid=640&hei=650', false),
(39, 23, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-15-pro-max-white-titanium-select?wid=640&hei=650', false),
(40, 12, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-13-pink-select-2021?wid=640&hei=650', false),
(41, 16, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-14-blue-select-202209?wid=640&hei=650', false),
(42, 18, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-14-pro-gold-select?wid=640&hei=650', false),
(43, 27, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-16-pro-max-white-titanium-select?wid=640&hei=650', false),
(44, 29, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-17-air-white-select-202509?wid=640&hei=650', false),
(45, 8,  'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-12-blue-select-2020?wid=640&hei=650', false),
(46, 14, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-13-pro-sierra-blue-select?wid=640&hei=650', false),
(47, 19, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-14-pro-max-gold-select?wid=640&hei=650', false),
(48, 25, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-16-plus-pink-select-202409?wid=640&hei=650', false),
(49, 21, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-15-plus-blue-select-202309?wid=640&hei=650', false),
(50, 15, 'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-13-pro-max-alpine-green-select?wid=640&hei=650', false);

-- ============================================================
-- 8. VOUCHER (50 vouchers)
-- ============================================================
INSERT INTO `Voucher` (voucher_id, code, discount_percent, max_discount, min_order_value, usage_limit, used_count, valid_from, valid_to, is_active) VALUES
(1,  'WELCOME10',    10.00, 500000,   1000000,  1000, 45,  '2024-01-01 00:00:00', '2026-12-31 23:59:59', true),
(2,  'SUMMER20',     20.00, 1000000,  5000000,  500,  120, '2024-06-01 00:00:00', '2026-08-31 23:59:59', true),
(3,  'SALE15',       15.00, 750000,   2000000,  300,  85,  '2024-03-01 00:00:00', '2026-06-30 23:59:59', true),
(4,  'NEWUSER5',     5.00,  200000,   500000,   2000, 350, '2024-01-01 00:00:00', '2026-12-31 23:59:59', true),
(5,  'FLASH25',      25.00, 1500000,  10000000, 200,  198, '2024-11-11 00:00:00', '2026-11-11 23:59:59', true),
(6,  'TET2024',      12.00, 600000,   3000000,  400,  210, '2024-02-01 00:00:00', '2026-02-28 23:59:59', true),
(7,  'IPHONE17',     10.00, 2000000,  25000000, 300,  55,  '2025-09-15 00:00:00', '2026-12-31 23:59:59', true),
(8,  'PRO20OFF',     20.00, 3000000,  20000000, 150,  78,  '2024-04-01 00:00:00', '2026-09-30 23:59:59', true),
(9,  'BACKTOSHOOL',  8.00,  400000,   2000000,  800,  220, '2024-08-01 00:00:00', '2026-09-15 23:59:59', true),
(10, 'FREESHIP100',  5.00,  100000,   300000,   5000, 980, '2024-01-01 00:00:00', '2026-12-31 23:59:59', true),
(11, 'VIP30',        30.00, 5000000,  30000000, 50,   12,  '2024-01-01 00:00:00', '2026-12-31 23:59:59', true),
(12, 'LOYAL15',      15.00, 1000000,  5000000,  200,  65,  '2024-02-01 00:00:00', '2026-12-31 23:59:59', true),
(13, 'MIDYEAR18',    18.00, 900000,   4000000,  250,  88,  '2024-06-15 00:00:00', '2026-07-15 23:59:59', true),
(14, 'BLACKFRI25',   25.00, 2000000,  10000000, 300,  295, '2024-11-25 00:00:00', '2026-11-30 23:59:59', true),
(15, 'CYBER22',      22.00, 1800000,  8000000,  200,  145, '2024-11-27 00:00:00', '2026-12-02 23:59:59', true),
(16, 'THANKYOU5',    5.00,  250000,   1000000,  1000, 430, '2024-01-01 00:00:00', '2026-12-31 23:59:59', true),
(17, 'PREMIUM20',    20.00, 2500000,  15000000, 100,  38,  '2024-03-01 00:00:00', '2026-12-31 23:59:59', true),
(18, 'BIRTHDAY20',   20.00, 1000000,  3000000,  500,  175, '2024-01-01 00:00:00', '2026-12-31 23:59:59', true),
(19, 'DOUBLE11',     11.00, 550000,   2500000,  400,  400, '2024-11-01 00:00:00', '2026-11-30 23:59:59', true),
(20, 'XMAS15',       15.00, 750000,   4000000,  300,  260, '2024-12-20 00:00:00', '2026-12-26 23:59:59', true),
(21, 'NEWYEAR10',    10.00, 500000,   2000000,  500,  189, '2024-12-31 00:00:00', '2026-01-05 23:59:59', true),
(22, 'SPR2025',      12.00, 600000,   3000000,  350,  55,  '2025-03-01 00:00:00', '2026-05-31 23:59:59', true),
(23, 'SEPT2025',     8.00,  400000,   2000000,  600,  95,  '2025-09-01 00:00:00', '2026-09-30 23:59:59', true),
(24, 'APPLE17',      15.00, 3000000,  25000000, 200,  42,  '2025-09-15 00:00:00', '2026-12-31 23:59:59', true),
(25, 'MEGA30',       30.00, 6000000,  20000000, 80,   22,  '2024-07-07 00:00:00', '2026-07-14 23:59:59', true),
(26, 'STUDENT10',    10.00, 500000,   2000000,  1000, 312, '2024-01-01 00:00:00', '2026-12-31 23:59:59', true),
(27, 'WORK15',       15.00, 750000,   3000000,  400,  98,  '2024-01-01 00:00:00', '2026-12-31 23:59:59', true),
(28, 'REFER20',      20.00, 1000000,  4000000,  300,  75,  '2024-01-01 00:00:00', '2026-12-31 23:59:59', true),
(29, 'FIRST50',      50.00, 500000,   500000,   10000,5000,'2024-01-01 00:00:00', '2026-12-31 23:59:59', true),
(30, 'TRADE10',      10.00, 800000,   5000000,  400,  60,  '2024-04-01 00:00:00', '2026-12-31 23:59:59', true),
(31, 'ECO5',         5.00,  200000,   1000000,  2000, 750, '2024-01-01 00:00:00', '2026-12-31 23:59:59', true),
(32, 'FLASH50',      50.00, 1000000,  10000000, 100,  99,  '2024-10-10 00:00:00', '2026-10-11 23:59:59', false),
(33, 'XTRA25',       25.00, 2000000,  8000000,  200,  55,  '2024-05-01 00:00:00', '2026-06-30 23:59:59', true),
(34, 'AUG18',        18.00, 900000,   5000000,  300,  88,  '2024-08-01 00:00:00', '2026-08-31 23:59:59', true),
(35, 'PAYQR10',      10.00, 500000,   2000000,  500,  210, '2024-01-01 00:00:00', '2026-12-31 23:59:59', true),
(36, 'WEEKEND12',    12.00, 600000,   3000000,  400,  140, '2024-01-01 00:00:00', '2026-12-31 23:59:59', true),
(37, 'LUXURY25',     25.00, 5000000,  25000000, 100,  18,  '2024-06-01 00:00:00', '2026-12-31 23:59:59', true),
(38, 'EARLYBIRD15',  15.00, 750000,   4000000,  300,  65,  '2024-01-01 00:00:00', '2026-12-31 23:59:59', true),
(39, 'PROMAX20',     20.00, 3000000,  20000000, 150,  42,  '2024-01-01 00:00:00', '2026-12-31 23:59:59', true),
(40, 'TITAN15',      15.00, 2000000,  15000000, 200,  35,  '2024-01-01 00:00:00', '2026-12-31 23:59:59', true),
(41, 'GRAND20',      20.00, 2000000,  10000000, 200,  88,  '2024-06-01 00:00:00', '2026-12-31 23:59:59', true),
(42, 'HALF50',       50.00, 300000,   600000,   1000, 999, '2024-01-01 00:00:00', '2026-01-31 23:59:59', false),
(43, 'SUPER35',      35.00, 3500000,  15000000, 150,  28,  '2024-07-01 00:00:00', '2026-12-31 23:59:59', true),
(44, 'COMBO10',      10.00, 600000,   3000000,  500,  78,  '2024-01-01 00:00:00', '2026-12-31 23:59:59', true),
(45, 'BANK15',       15.00, 750000,   4000000,  300,  115, '2024-01-01 00:00:00', '2026-12-31 23:59:59', true),
(46, 'CASHBACK8',    8.00,  400000,   2000000,  700,  235, '2024-01-01 00:00:00', '2026-12-31 23:59:59', true),
(47, 'HNY2026',      15.00, 750000,   3000000,  400,  180, '2025-12-31 00:00:00', '2026-01-10 23:59:59', true),
(48, 'LOVE14',       14.00, 700000,   4000000,  300,  142, '2026-02-10 00:00:00', '2026-02-16 23:59:59', true),
(49, 'MARCH8',       8.00,  400000,   2000000,  500,  95,  '2026-03-06 00:00:00', '2026-03-10 23:59:59', true),
(50, 'EARTH22',      12.00, 600000,   2500000,  400,  38,  '2026-04-18 00:00:00', '2026-04-22 23:59:59', true);

-- ============================================================
-- 9. ADDRESS (50 addresses cho users 2-50, mỗi user 1 địa chỉ)
-- ============================================================
INSERT INTO address (address_id, user_id, recipient_name, phone_number, shipping_address, is_default) VALUES
(1,  2,  'Nguyễn Văn An',    '0901234567', '123 Lê Lợi, P. Bến Nghé, Q.1, TP.HCM', true),
(2,  3,  'Trần Thị Bích',    '0901234568', '45 Nguyễn Trãi, P.7, Q.5, TP.HCM', true),
(3,  4,  'Lê Quang Huy',     '0901234569', '67 Hoàng Văn Thụ, P.15, Q. Phú Nhuận, TP.HCM', true),
(4,  5,  'Phạm Minh Châu',   '0901234570', '89 Trần Hưng Đạo, P. Cầu Ông Lãnh, Q.1, TP.HCM', true),
(5,  6,  'Hoàng Thị Dung',   '0901234571', '12 Bạch Đằng, P.2, Q. Gò Vấp, TP.HCM', true),
(6,  7,  'Vũ Đức Thành',     '0901234572', '34 Phan Đình Phùng, P.17, Q. Phú Nhuận, TP.HCM', true),
(7,  8,  'Đặng Thị Lan',     '0901234573', '56 Điện Biên Phủ, P.22, Q. Bình Thạnh, TP.HCM', true),
(8,  9,  'Bùi Văn Kiên',     '0901234574', '78 Cách Mạng Tháng 8, P.10, Q.3, TP.HCM', true),
(9,  10, 'Ngô Thị Mai',      '0901234575', '90 Lý Tự Trọng, P. Bến Thành, Q.1, TP.HCM', true),
(10, 11, 'Trịnh Công Sơn',   '0901234576', '101 Nguyễn Chí Thanh, Q.11, TP.HCM', true),
(11, 12, 'Lý Thị Hoa',       '0901234577', '22 Bình Phú, P. Bình Phú, Q.6, TP.HCM', true),
(12, 13, 'Đinh Tiến Dũng',   '0901234578', '33 Tân Thành, P. Tân Thành, Q.5, TP.HCM', true),
(13, 14, 'Nguyễn Thị Nhung', '0901234579', '44 Phạm Ngũ Lão, P. Phạm Ngũ Lão, Q.1, TP.HCM', true),
(14, 15, 'Phan Văn Đức',     '0901234580', '55 Ba Tháng Hai, P.11, Q.10, TP.HCM', true),
(15, 16, 'Trương Thị Thu',   '0901234581', '66 Sư Vạn Hanh, P.13, Q.10, TP.HCM', true),
(16, 17, 'Hồ Văn Bình',      '0901234582', '77 Đinh Tiên Hoàng, P.1, Q. Bình Thạnh, TP.HCM', true),
(17, 18, 'Lưu Thị Hiền',     '0901234583', '88 Xô Viết Nghệ Tĩnh, P.19, Q. Bình Thạnh, TP.HCM', true),
(18, 19, 'Cao Minh Tuấn',    '0901234584', '99 Quang Trung, P.14, Q. Gò Vấp, TP.HCM', true),
(19, 20, 'Vương Thị Anh',    '0901234585', '110 Kha Vạn Cân, P. Linh Đông, Q. Thủ Đức, TP.HCM', true),
(20, 21, 'Dương Văn Long',   '0901234586', '15 Hùng Vương, Hoàn Kiếm, Hà Nội', true),
(21, 22, 'Tô Thị Linh',      '0901234587', '28 Nguyễn Du, Hai Bà Trưng, Hà Nội', true),
(22, 23, 'Phùng Đức Khoa',   '0901234588', '37 Lê Duẩn, Đống Đa, Hà Nội', true),
(23, 24, 'Trần Văn Hải',     '0901234589', '46 Kim Liên, Đống Đa, Hà Nội', true),
(24, 25, 'Lê Thị Phương',    '0901234590', '55 Láng Hạ, Ba Đình, Hà Nội', true),
(25, 26, 'Nguyễn Thanh Tùng','0901234591', '64 Đội Cấn, Ba Đình, Hà Nội', true),
(26, 27, 'Bùi Thị Ngọc',     '0901234592', '73 Hoàng Diệu, Ba Đình, Hà Nội', true),
(27, 28, 'Đinh Văn Tuân',    '0901234593', '82 Trần Phú, Hà Đông, Hà Nội', true),
(28, 29, 'Hoàng Minh Nhật',  '0901234594', '91 Nguyễn Văn Linh, Long Biên, Hà Nội', true),
(29, 30, 'Lý Văn Cường',     '0901234595', '100 Giải Phóng, Hoàng Mai, Hà Nội', true),
(30, 31, 'Phan Thị Yến',     '0901234596', '12 Lê Thánh Tông, Ngô Quyền, Hải Phòng', true),
(31, 32, 'Vũ Thành Nam',     '0901234597', '23 Điện Biên Phủ, Hồng Bàng, Hải Phòng', true),
(32, 33, 'Trần Thị Cẩm',    '0901234598', '34 Trần Phú, Ngô Quyền, Hải Phòng', true),
(33, 34, 'Nguyễn Quốc Việt', '0901234599', '45 Lê Lợi, Hải Châu, Đà Nẵng', true),
(34, 35, 'Đỗ Thị Hạnh',     '0901234600', '56 Hùng Vương, Hải Châu, Đà Nẵng', true),
(35, 36, 'Đoàn Văn Khải',    '0901234601', '67 Nguyễn Văn Linh, Thanh Khê, Đà Nẵng', true),
(36, 37, 'Mai Thị Xuân',     '0901234602', '78 Phan Chu Trinh, Hải Châu, Đà Nẵng', true),
(37, 38, 'Ngô Quang Vinh',   '0901234603', '89 Trần Phú, Nha Trang, Khánh Hòa', true),
(38, 39, 'Lê Thị Thu Hương', '0901234604', '100 Lê Lợi, Buôn Ma Thuột, Đắk Lắk', true),
(39, 40, 'Phạm Văn Quý',     '0901234605', '11 Nguyễn Tất Thành, Quy Nhơn, Bình Định', true),
(40, 41, 'Cao Thị Thu Thảo', '0901234606', '22 Lý Tự Trọng, Cần Thơ', true),
(41, 42, 'Trần Gia Hội',     '0901234607', '33 Hoà Bình, Ninh Kiều, Cần Thơ', true),
(42, 43, 'Nguyễn Thị Hải Yến','0901234608','44 Trần Hưng Đạo, Vĩnh Long', true),
(43, 44, 'Bùi Quang Trường', '0901234609', '55 Nguyễn Trãi, Mỹ Tho, Tiền Giang', true),
(44, 45, 'Dương Thị Loan',   '0901234610', '66 Hùng Vương, Long Xuyên, An Giang', true),
(45, 46, 'Hoàng Văn Tài',    '0901234611', '77 Lê Lợi, Huế, Thừa Thiên Huế', true),
(46, 47, 'Lê Ngọc Hân',      '0901234612', '88 Trần Phú, Hội An, Quảng Nam', true),
(47, 48, 'Hà Văn Phúc',      '0901234613', '99 Lý Thái Tổ, Vinh, Nghệ An', true),
(48, 49, 'Nguyễn Bảo Châu',  '0901234614', '110 Nguyễn Du, Hạ Long, Quảng Ninh', true),
(49, 50, 'Trịnh Thị Hà',    '0901234615', '121 Phan Đình Phùng, Thái Nguyên', true),
(50, 2,  'Văn phòng HCM',    '0901234567', '200 Nguyễn Bỉnh Khiêm, P.1, Q.1, TP.HCM', false);

-- ============================================================
-- 10. ORDER (50 orders)
-- ============================================================
INSERT INTO `Order` (order_id, user_id, status, order_date, total_amount, shipping_address, note, guest_name, guest_phone, guest_email, voucher_code, discount_amount) VALUES
(1,  2,  'COMPLETED', '2024-02-01 10:00:00', 19490000,  '123 Lê Lợi, P. Bến Nghé, Q.1, TP.HCM', NULL, NULL, NULL, NULL, 'WELCOME10', 500000),
(2,  3,  'COMPLETED', '2024-02-05 14:00:00', 22990000,  '45 Nguyễn Trãi, P.7, Q.5, TP.HCM', 'Giao giờ hành chính', NULL, NULL, NULL, NULL, 0),
(3,  4,  'COMPLETED', '2024-02-10 09:00:00', 13490000,  '67 Hoàng Văn Thụ, P.15, Q. Phú Nhuận, TP.HCM', NULL, NULL, NULL, NULL, 'SALE15', 750000),
(4,  5,  'COMPLETED', '2024-02-15 11:00:00', 27990000,  '89 Trần Hưng Đạo, P. Cầu Ông Lãnh, Q.1, TP.HCM', NULL, NULL, NULL, NULL, 'SUMMER20', 1000000),
(5,  6,  'COMPLETED', '2024-02-20 13:00:00', 32990000,  '12 Bạch Đằng, P.2, Q. Gò Vấp, TP.HCM', NULL, NULL, NULL, NULL, NULL, 0),
(6,  7,  'COMPLETED', '2024-03-01 10:00:00', 24990000,  '34 Phan Đình Phùng, P.17, Q. Phú Nhuận, TP.HCM', 'Gọi trước 30 phút', NULL, NULL, NULL, NULL, 0),
(7,  8,  'COMPLETED', '2024-03-05 15:00:00', 14490000,  '56 Điện Biên Phủ, P.22, Q. Bình Thạnh, TP.HCM', NULL, NULL, NULL, NULL, 'NEWUSER5', 200000),
(8,  9,  'COMPLETED', '2024-03-10 09:00:00', 29990000,  '78 Cách Mạng Tháng 8, P.10, Q.3, TP.HCM', NULL, NULL, NULL, NULL, 'TET2024', 600000),
(9,  10, 'COMPLETED', '2024-03-15 11:00:00', 34990000,  '90 Lý Tự Trọng, P. Bến Thành, Q.1, TP.HCM', NULL, NULL, NULL, NULL, NULL, 0),
(10, 11, 'COMPLETED', '2024-03-20 14:00:00', 19990000,  '101 Nguyễn Chí Thanh, Q.11, TP.HCM', 'NOTE: Cần hóa đơn VAT', NULL, NULL, NULL, 'PRO20OFF', 1000000),
(11, 12, 'COMPLETED', '2024-04-01 10:00:00', 9490000,   '22 Bình Phú, P. Bình Phú, Q.6, TP.HCM', NULL, NULL, NULL, NULL, NULL, 0),
(12, 13, 'COMPLETED', '2024-04-05 13:00:00', 26990000,  '33 Tân Thành, P. Tân Thành, Q.5, TP.HCM', NULL, NULL, NULL, NULL, 'SUMMER20', 1000000),
(13, 14, 'COMPLETED', '2024-04-10 11:00:00', 37990000,  '44 Phạm Ngũ Lão, P. Phạm Ngũ Lão, Q.1, TP.HCM', NULL, NULL, NULL, NULL, NULL, 0),
(14, 15, 'COMPLETED', '2024-04-15 09:00:00', 17490000,  '55 Ba Tháng Hai, P.11, Q.10, TP.HCM', NULL, NULL, NULL, NULL, 'LOYAL15', 750000),
(15, 16, 'COMPLETED', '2024-05-01 14:00:00', 32990000,  '66 Sư Vạn Hanh, P.13, Q.10, TP.HCM', NULL, NULL, NULL, NULL, 'FLASH25', 1500000),
(16, 17, 'COMPLETED', '2024-05-10 10:00:00', 11990000,  '77 Đinh Tiên Hoàng, P.1, Q. Bình Thạnh, TP.HCM', NULL, NULL, NULL, NULL, NULL, 0),
(17, 18, 'COMPLETED', '2024-05-15 13:00:00', 29990000,  '88 Xô Viết Nghệ Tĩnh, P.19, Q. Bình Thạnh, TP.HCM', 'Giao trước 18h', NULL, NULL, NULL, 'MIDYEAR18', 900000),
(18, 19, 'COMPLETED', '2024-06-01 09:00:00', 22990000,  '99 Quang Trung, P.14, Q. Gò Vấp, TP.HCM', NULL, NULL, NULL, NULL, NULL, 0),
(19, 20, 'COMPLETED', '2024-06-10 11:00:00', 16990000,  '110 Kha Vạn Cân, P. Linh Đông, Q. Thủ Đức, TP.HCM', NULL, NULL, NULL, NULL, 'BACKTOSHOOL', 400000),
(20, 21, 'SHIPPING',  '2024-06-20 14:00:00', 40990000,  '15 Hùng Vương, Hoàn Kiếm, Hà Nội', NULL, NULL, NULL, NULL, 'VIP30', 5000000),
(21, 22, 'SHIPPING',  '2024-07-01 10:00:00', 21990000,  '28 Nguyễn Du, Hai Bà Trưng, Hà Nội', NULL, NULL, NULL, NULL, NULL, 0),
(22, 23, 'CONFIRMED', '2024-07-10 13:00:00', 26990000,  '37 Lê Duẩn, Đống Đa, Hà Nội', 'Để ngoài cổng', NULL, NULL, NULL, 'STUDENT10', 500000),
(23, 24, 'CONFIRMED', '2024-07-15 09:00:00', 34990000,  '46 Kim Liên, Đống Đa, Hà Nội', NULL, NULL, NULL, NULL, NULL, 0),
(24, 25, 'CONFIRMED', '2024-07-20 11:00:00', 24990000,  '55 Láng Hạ, Ba Đình, Hà Nội', NULL, NULL, NULL, NULL, 'WORK15', 750000),
(25, 26, 'PENDING',   '2024-07-25 14:00:00', 44990000,  '64 Đội Cấn, Ba Đình, Hà Nội', NULL, NULL, NULL, NULL, 'TITAN15', 2000000),
(26, 27, 'PENDING',   '2024-08-01 10:00:00', 32990000,  '73 Hoàng Diệu, Ba Đình, Hà Nội', NULL, NULL, NULL, NULL, NULL, 0),
(27, 28, 'PENDING',   '2024-08-05 13:00:00', 19990000,  '82 Trần Phú, Hà Đông, Hà Nội', 'Cẩn thận hàng dễ vỡ', NULL, NULL, NULL, 'NEWUSER5', 200000),
(28, 29, 'CANCELLED', '2024-08-10 11:00:00', 37990000,  '91 Nguyễn Văn Linh, Long Biên, Hà Nội', NULL, NULL, NULL, NULL, NULL, 0),
(29, 30, 'CANCELLED', '2024-08-15 09:00:00', 27990000,  '100 Giải Phóng, Hoàng Mai, Hà Nội', NULL, NULL, NULL, NULL, NULL, 0),
(30, 31, 'COMPLETED', '2024-08-20 14:00:00', 13490000,  '12 Lê Thánh Tông, Ngô Quyền, Hải Phòng', NULL, NULL, NULL, NULL, 'WELCOME10', 500000),
-- Guest orders
(31, NULL,'COMPLETED','2024-09-01 10:00:00', 24990000,  'Số 5, Đường Trường Sa, Bình Thạnh, TP.HCM', NULL, 'Khách Vô Danh', '0911111111', 'guest1@mail.com', NULL, 0),
(32, NULL,'COMPLETED','2024-09-05 14:00:00', 19990000,  'Số 10, Lê Văn Sỹ, Q.3, TP.HCM', NULL, 'Nguyễn Khách Hàng', '0922222222', 'guest2@mail.com', NULL, 0),
(33, NULL,'SHIPPING', '2024-09-10 09:00:00', 29990000,  '40 Nguyễn Thái Học, Q.1, TP.HCM', NULL, 'Trần Tên Guest', '0933333333', 'guest3@mail.com', NULL, 0),
(34, NULL,'PENDING',  '2024-09-15 11:00:00', 37990000,  '50 Phạm Văn Nghị, Bình Chánh, TP.HCM', NULL, 'Lê Khách Bộ', '0944444444', 'guest4@mail.com', NULL, 0),
-- Back to registered users
(35, 32, 'COMPLETED', '2024-09-20 14:00:00', 22990000,  '23 Điện Biên Phủ, Hồng Bàng, Hải Phòng', NULL, NULL, NULL, NULL, NULL, 0),
(36, 33, 'COMPLETED', '2024-09-25 10:00:00', 34990000,  '34 Trần Phú, Ngô Quyền, Hải Phòng', NULL, NULL, NULL, NULL, 'PROMAX20', 3000000),
(37, 34, 'COMPLETED', '2024-10-01 13:00:00', 16990000,  '45 Lê Lợi, Hải Châu, Đà Nẵng', NULL, NULL, NULL, NULL, NULL, 0),
(38, 35, 'SHIPPING',  '2024-10-05 09:00:00', 26990000,  '56 Hùng Vương, Hải Châu, Đà Nẵng', 'Giao buổi sáng', NULL, NULL, NULL, NULL, 0),
(39, 36, 'CONFIRMED', '2024-10-10 11:00:00', 41990000,  '67 Nguyễn Văn Linh, Thanh Khê, Đà Nẵng', NULL, NULL, NULL, NULL, 'GRAND20', 2000000),
(40, 37, 'PENDING',   '2024-10-15 14:00:00', 19990000,  '78 Phan Chu Trinh, Hải Châu, Đà Nẵng', NULL, NULL, NULL, NULL, NULL, 0),
(41, 38, 'COMPLETED', '2024-10-20 10:00:00', 29990000,  '89 Trần Phú, Nha Trang, Khánh Hòa', NULL, NULL, NULL, NULL, 'LOYAL15', 1000000),
(42, 39, 'COMPLETED', '2024-10-25 13:00:00', 24990000,  '100 Lê Lợi, Buôn Ma Thuột, Đắk Lắk', NULL, NULL, NULL, NULL, NULL, 0),
(43, 40, 'COMPLETED', '2024-11-01 09:00:00', 19990000,  '11 Nguyễn Tất Thành, Quy Nhơn, Bình Định', NULL, NULL, NULL, NULL, 'BACKTOSHOOL', 400000),
(44, 41, 'SHIPPING',  '2024-11-05 11:00:00', 32990000,  '22 Lý Tự Trọng, Cần Thơ', NULL, NULL, NULL, NULL, NULL, 0),
(45, 42, 'CONFIRMED', '2024-11-10 14:00:00', 22990000,  '33 Hoà Bình, Ninh Kiều, Cần Thơ', NULL, NULL, NULL, NULL, 'REFER20', 1000000),
(46, 43, 'PENDING',   '2024-11-15 10:00:00', 37990000,  '44 Trần Hưng Đạo, Vĩnh Long', NULL, NULL, NULL, NULL, NULL, 0),
(47, 44, 'COMPLETED', '2024-11-20 13:00:00', 26990000,  '55 Nguyễn Trãi, Mỹ Tho, Tiền Giang', NULL, NULL, NULL, NULL, 'PAYQR10', 500000),
(48, 45, 'COMPLETED', '2024-11-25 11:00:00', 44990000,  '66 Hùng Vương, Long Xuyên, An Giang', NULL, NULL, NULL, NULL, 'BLACK25', 0),
(49, 46, 'COMPLETED', '2024-12-01 09:00:00', 16990000,  '77 Lê Lợi, Huế, Thừa Thiên Huế', NULL, NULL, NULL, NULL, NULL, 0),
(50, 47, 'SHIPPING',  '2024-12-05 14:00:00', 34990000,  '88 Trần Phú, Hội An, Quảng Nam', NULL, NULL, NULL, NULL, 'XTRA25', 2000000);

-- ============================================================
-- 11. ORDER_DETAIL (50 chi tiết đơn hàng)
-- ============================================================
INSERT INTO Order_Detail (detail_id, order_id, variant_id, product_name, quantity, price, color, size) VALUES
(1,  1,  49, 'iPhone 15 128GB Pink',         1, 19990000, 'PINK',  'Gb_128'),
(2,  2,  52, 'iPhone 15 Plus 128GB Black',   1, 22990000, 'BLACK', 'Gb_128'),
(3,  3,  27, 'iPhone 13 128GB Black',        1, 13490000, 'BLACK', 'Gb_128'),
(4,  4,  57, 'iPhone 15 Pro Max 256GB Titan',1, 32990000, 'TITAN', 'Gb_256'),
(5,  5,  57, 'iPhone 15 Pro Max 256GB Titan',1, 32990000, 'TITAN', 'Gb_256'),
(6,  6,  43, 'iPhone 14 Pro 256GB Titan',    1, 26990000, 'TITAN', 'Gb_256'),
(7,  7,  27, 'iPhone 13 128GB Black',        1, 13490000, 'BLACK', 'Gb_128'),
(8,  8,  68, 'iPhone 16 Pro 256GB Titan',    1, 31990000, 'TITAN', 'Gb_256'),
(9,  9,  71, 'iPhone 16 Pro Max 256GB Titan',1, 34990000, 'TITAN', 'Gb_256'),
(10, 10, 50, 'iPhone 15 256GB Blue',         1, 21990000, 'BLUE',  'Gb_256'),
(11, 11, 21, 'iPhone 12 Mini 64GB Black',    1, 9490000,  'BLACK', 'Gb_64'),
(12, 12, 68, 'iPhone 16 Pro 256GB Titan',    1, 31990000, 'TITAN', 'Gb_256'),
(13, 13, 73, 'iPhone 16 Pro Max 1TB White',  1, 41990000, 'WHITE', 'Tb_1'),
(14, 14, 38, 'iPhone 14 256GB Blue',         1, 18490000, 'BLUE',  'Gb_256'),
(15, 15, 58, 'iPhone 15 Pro Max 512GB Black',1, 35990000, 'BLACK', 'Gb_512'),
(16, 16, 30, 'iPhone 13 Mini 128GB Black',   1, 11990000, 'BLACK', 'Gb_128'),
(17, 17, 69, 'iPhone 16 Pro 512GB Black',    1, 34990000, 'BLACK', 'Gb_512'),
(18, 18, 53, 'iPhone 15 Plus 256GB Blue',    1, 24990000, 'BLUE',  'Gb_256'),
(19, 19, 37, 'iPhone 14 128GB Black',        1, 16990000, 'BLACK', 'Gb_128'),
(20, 20, 87, 'iPhone 16 Pro Max 1TB White',  1, 41990000, 'WHITE', 'Tb_1'),
(21, 21, 41, 'iPhone 14 Plus 256GB Blue',    1, 21990000, 'BLUE',  'Gb_256'),
(22, 22, 65, 'iPhone 16 Plus 256GB White',   1, 27990000, 'WHITE', 'Gb_256'),
(23, 23, 71, 'iPhone 16 Pro Max 256GB Titan',1, 34990000, 'TITAN', 'Gb_256'),
(24, 24, 74, 'iPhone 17 128GB Black',        1, 24990000, 'BLACK', 'Gb_128'),
(25, 25, 87, 'iPhone 17 Pro Max 1TB White',  1, 44990000, 'WHITE', 'Tb_1'),
(26, 26, 57, 'iPhone 15 Pro Max 256GB Titan',1, 32990000, 'TITAN', 'Gb_256'),
(27, 27, 49, 'iPhone 15 128GB Pink',         1, 19990000, 'PINK',  'Gb_128'),
(28, 28, 72, 'iPhone 16 Pro Max 512GB Black',1, 37990000, 'BLACK', 'Gb_512'),
(29, 29, 45, 'iPhone 14 Pro Max 256GB Titan',1, 27990000, 'TITAN', 'Gb_256'),
(30, 30, 27, 'iPhone 13 128GB Black',        1, 13490000, 'BLACK', 'Gb_128'),
(31, 31, 74, 'iPhone 17 128GB Black',        1, 24990000, 'BLACK', 'Gb_128'),
(32, 32, 48, 'iPhone 15 128GB Black',        1, 19990000, 'BLACK', 'Gb_128'),
(33, 33, 69, 'iPhone 16 Pro 512GB Black',    1, 34990000, 'BLACK', 'Gb_512'),
(34, 34, 72, 'iPhone 16 Pro Max 512GB Black',1, 37990000, 'BLACK', 'Gb_512'),
(35, 35, 53, 'iPhone 15 Plus 256GB Blue',    1, 24990000, 'BLUE',  'Gb_256'),
(36, 36, 71, 'iPhone 16 Pro Max 256GB Titan',1, 34990000, 'TITAN', 'Gb_256'),
(37, 37, 37, 'iPhone 14 128GB Black',        1, 16990000, 'BLACK', 'Gb_128'),
(38, 38, 68, 'iPhone 16 Pro 256GB Titan',    1, 31990000, 'TITAN', 'Gb_256'),
(39, 39, 86, 'iPhone 17 Pro Max 512GB Black',1, 40990000, 'BLACK', 'Gb_512'),
(40, 40, 49, 'iPhone 15 128GB Pink',         1, 19990000, 'PINK',  'Gb_128'),
(41, 41, 69, 'iPhone 16 Pro 512GB Black',    1, 34990000, 'BLACK', 'Gb_512'),
(42, 42, 74, 'iPhone 17 128GB Black',        1, 24990000, 'BLACK', 'Gb_128'),
(43, 43, 48, 'iPhone 15 128GB Black',        1, 19990000, 'BLACK', 'Gb_128'),
(44, 44, 57, 'iPhone 15 Pro Max 256GB Titan',1, 32990000, 'TITAN', 'Gb_256'),
(45, 45, 53, 'iPhone 15 Plus 256GB Blue',    1, 24990000, 'BLUE',  'Gb_256'),
(46, 46, 72, 'iPhone 16 Pro Max 512GB Black',1, 37990000, 'BLACK', 'Gb_512'),
(47, 47, 68, 'iPhone 16 Pro 256GB Titan',    1, 31990000, 'TITAN', 'Gb_256'),
(48, 48, 87, 'iPhone 17 Pro Max 1TB White',  1, 44990000, 'WHITE', 'Tb_1'),
(49, 49, 37, 'iPhone 14 128GB Black',        1, 16990000, 'BLACK', 'Gb_128'),
(50, 50, 71, 'iPhone 16 Pro Max 256GB Titan',1, 34990000, 'TITAN', 'Gb_256');

-- ============================================================
-- 12. PAYMENT (50 payments)
-- ============================================================
INSERT INTO Payment (payment_id, order_id, status, payment_method, amount, transaction_date, transaction_code) VALUES
(1,  1,  'PAID',   'QR',  19490000, '2024-02-01 10:05:00', 'TXN20240201001'),
(2,  2,  'PAID',   'COD', 22990000, '2024-02-05 15:00:00', 'TXN20240205002'),
(3,  3,  'PAID',   'QR',  13490000, '2024-02-10 09:10:00', 'TXN20240210003'),
(4,  4,  'PAID',   'COD', 27990000, '2024-02-15 12:00:00', 'TXN20240215004'),
(5,  5,  'PAID',   'QR',  32990000, '2024-02-20 13:05:00', 'TXN20240220005'),
(6,  6,  'PAID',   'COD', 24990000, '2024-03-01 11:00:00', 'TXN20240301006'),
(7,  7,  'PAID',   'QR',  14490000, '2024-03-05 15:10:00', 'TXN20240305007'),
(8,  8,  'PAID',   'COD', 29990000, '2024-03-10 10:00:00', 'TXN20240310008'),
(9,  9,  'PAID',   'QR',  34990000, '2024-03-15 11:08:00', 'TXN20240315009'),
(10, 10, 'PAID',   'COD', 19990000, '2024-03-20 14:02:00', 'TXN20240320010'),
(11, 11, 'PAID',   'QR',  9490000,  '2024-04-01 10:03:00', 'TXN20240401011'),
(12, 12, 'PAID',   'COD', 26990000, '2024-04-05 13:05:00', 'TXN20240405012'),
(13, 13, 'PAID',   'QR',  37990000, '2024-04-10 11:07:00', 'TXN20240410013'),
(14, 14, 'PAID',   'COD', 17490000, '2024-04-15 09:04:00', 'TXN20240415014'),
(15, 15, 'PAID',   'QR',  32990000, '2024-05-01 14:06:00', 'TXN20240501015'),
(16, 16, 'PAID',   'COD', 11990000, '2024-05-10 10:09:00', 'TXN20240510016'),
(17, 17, 'PAID',   'QR',  29990000, '2024-05-15 13:03:00', 'TXN20240515017'),
(18, 18, 'PAID',   'COD', 22990000, '2024-06-01 09:01:00', 'TXN20240601018'),
(19, 19, 'PAID',   'QR',  16990000, '2024-06-10 11:04:00', 'TXN20240610019'),
(20, 20, 'UNPAID', 'COD', 40990000, NULL,                   NULL),
(21, 21, 'UNPAID', 'COD', 21990000, NULL,                   NULL),
(22, 22, 'PAID',   'QR',  26990000, '2024-07-10 13:05:00', 'TXN20240710022'),
(23, 23, 'PAID',   'QR',  34990000, '2024-07-15 09:02:00', 'TXN20240715023'),
(24, 24, 'UNPAID', 'COD', 24990000, NULL,                   NULL),
(25, 25, 'UNPAID', 'COD', 44990000, NULL,                   NULL),
(26, 26, 'UNPAID', 'COD', 32990000, NULL,                   NULL),
(27, 27, 'UNPAID', 'COD', 19990000, NULL,                   NULL),
(28, 28, 'REFUNDED','QR', 37990000, '2024-08-10 11:05:00', 'TXN20240810028'),
(29, 29, 'REFUNDED','COD',27990000, '2024-08-15 09:03:00', 'TXN20240815029'),
(30, 30, 'PAID',   'QR',  13490000, '2024-08-20 14:05:00', 'TXN20240820030'),
(31, 31, 'PAID',   'COD', 24990000, '2024-09-01 10:08:00', 'TXN20240901031'),
(32, 32, 'PAID',   'QR',  19990000, '2024-09-05 14:03:00', 'TXN20240905032'),
(33, 33, 'UNPAID', 'COD', 29990000, NULL,                   NULL),
(34, 34, 'UNPAID', 'QR',  37990000, NULL,                   NULL),
(35, 35, 'PAID',   'QR',  22990000, '2024-09-20 14:05:00', 'TXN20240920035'),
(36, 36, 'PAID',   'COD', 34990000, '2024-09-25 10:03:00', 'TXN20240925036'),
(37, 37, 'PAID',   'QR',  16990000, '2024-10-01 13:06:00', 'TXN20241001037'),
(38, 38, 'UNPAID', 'COD', 26990000, NULL,                   NULL),
(39, 39, 'UNPAID', 'QR',  41990000, NULL,                   NULL),
(40, 40, 'UNPAID', 'COD', 19990000, NULL,                   NULL),
(41, 41, 'PAID',   'QR',  29990000, '2024-10-20 10:04:00', 'TXN20241020041'),
(42, 42, 'PAID',   'COD', 24990000, '2024-10-25 13:07:00', 'TXN20241025042'),
(43, 43, 'PAID',   'QR',  19990000, '2024-11-01 09:05:00', 'TXN20241101043'),
(44, 44, 'UNPAID', 'COD', 32990000, NULL,                   NULL),
(45, 45, 'UNPAID', 'QR',  22990000, NULL,                   NULL),
(46, 46, 'UNPAID', 'COD', 37990000, NULL,                   NULL),
(47, 47, 'PAID',   'QR',  26990000, '2024-11-20 13:05:00', 'TXN20241120047'),
(48, 48, 'PAID',   'COD', 44990000, '2024-11-25 11:08:00', 'TXN20241125048'),
(49, 49, 'PAID',   'QR',  16990000, '2024-12-01 09:04:00', 'TXN20241201049'),
(50, 50, 'UNPAID', 'COD', 34990000, NULL,                   NULL);

-- ============================================================
-- 13. CART (50 carts - 1 cho mỗi user)
-- ============================================================
INSERT INTO Cart (cart_id, user_id, updated_at) VALUES
(1,  1,  '2024-04-20 10:00:00'),
(2,  2,  '2024-04-19 11:00:00'),
(3,  3,  '2024-04-19 12:00:00'),
(4,  4,  '2024-04-18 13:00:00'),
(5,  5,  '2024-04-18 14:00:00'),
(6,  6,  '2024-04-17 09:00:00'),
(7,  7,  '2024-04-17 10:00:00'),
(8,  8,  '2024-04-16 11:00:00'),
(9,  9,  '2024-04-16 12:00:00'),
(10, 10, '2024-04-15 13:00:00'),
(11, 11, '2024-04-15 14:00:00'),
(12, 12, '2024-04-14 09:00:00'),
(13, 13, '2024-04-14 10:00:00'),
(14, 14, '2024-04-13 11:00:00'),
(15, 15, '2024-04-13 12:00:00'),
(16, 16, '2024-04-12 13:00:00'),
(17, 17, '2024-04-12 14:00:00'),
(18, 18, '2024-04-11 09:00:00'),
(19, 19, '2024-04-11 10:00:00'),
(20, 20, '2024-04-10 11:00:00'),
(21, 21, '2024-04-10 12:00:00'),
(22, 22, '2024-04-09 13:00:00'),
(23, 23, '2024-04-09 14:00:00'),
(24, 24, '2024-04-08 09:00:00'),
(25, 25, '2024-04-08 10:00:00'),
(26, 26, '2024-04-07 11:00:00'),
(27, 27, '2024-04-07 12:00:00'),
(28, 28, '2024-04-06 13:00:00'),
(29, 29, '2024-04-06 14:00:00'),
(30, 30, '2024-04-05 09:00:00'),
(31, 31, '2024-04-05 10:00:00'),
(32, 32, '2024-04-04 11:00:00'),
(33, 33, '2024-04-04 12:00:00'),
(34, 34, '2024-04-03 13:00:00'),
(35, 35, '2024-04-03 14:00:00'),
(36, 36, '2024-04-02 09:00:00'),
(37, 37, '2024-04-02 10:00:00'),
(38, 38, '2024-04-01 11:00:00'),
(39, 39, '2024-03-31 12:00:00'),
(40, 40, '2024-03-31 13:00:00'),
(41, 41, '2024-03-30 14:00:00'),
(42, 42, '2024-03-30 09:00:00'),
(43, 43, '2024-03-29 10:00:00'),
(44, 44, '2024-03-29 11:00:00'),
(45, 45, '2024-03-28 12:00:00'),
(46, 46, '2024-03-28 13:00:00'),
(47, 47, '2024-03-27 14:00:00'),
(48, 48, '2024-03-27 09:00:00'),
(49, 49, '2024-03-26 10:00:00'),
(50, 50, '2024-03-26 11:00:00');

-- ============================================================
-- 14. CART_DETAIL (50 items in cart)
-- ============================================================
INSERT INTO Cart_Detail (cart_detail_id, cart_id, variant_id, quantity) VALUES
(1,  1,  85, 1),  -- Admin cart: iPhone 17 Pro Max Titan 256GB
(2,  2,  76, 1),  -- iPhone 17 256GB Blue
(3,  3,  60, 2),  -- iPhone 16 128GB Black x2
(4,  4,  79, 1),  -- iPhone 17 Air 256GB White
(5,  5,  75, 1),  -- iPhone 17 128GB White
(6,  6,  82, 1),  -- iPhone 17 Pro 256GB Black
(7,  7,  55, 1),  -- iPhone 15 Pro 256GB Black
(8,  8,  58, 1),  -- iPhone 15 Pro Max 512GB Black
(9,  9,  71, 1),  -- iPhone 16 Pro Max 256GB Titan
(10, 10, 68, 1),  -- iPhone 16 Pro 256GB Titan
(11, 11, 28, 2),  -- iPhone 13 128GB Pink x2
(12, 12, 50, 1),  -- iPhone 15 256GB Blue
(13, 13, 64, 1),  -- iPhone 16 Plus 128GB Black
(14, 14, 43, 1),  -- iPhone 14 Pro 256GB Titan
(15, 15, 81, 1),  -- iPhone 17 Pro 128GB Titan
(16, 16, 37, 1),  -- iPhone 14 128GB Black
(17, 17, 69, 1),  -- iPhone 16 Pro 512GB Black
(18, 18, 53, 1),  -- iPhone 15 Plus 256GB Blue
(19, 19, 74, 1),  -- iPhone 17 128GB Black
(20, 20, 87, 1),  -- iPhone 17 Pro Max 1TB White
(21, 21, 52, 2),  -- iPhone 15 Plus 128GB Black x2
(22, 22, 67, 1),  -- iPhone 16 Pro 128GB Gray
(23, 23, 72, 1),  -- iPhone 16 Pro Max 512GB Black
(24, 24, 85, 1),  -- iPhone 17 Pro Max Titan 256GB
(25, 25, 83, 1),  -- iPhone 17 Pro 512GB White
(26, 26, 88, 1),  -- iPhone 17 Pro Max 1TB Gray
(27, 27, 48, 1),  -- iPhone 15 128GB Black
(28, 28, 62, 1),  -- iPhone 16 256GB Pink
(29, 29, 44, 1),  -- iPhone 14 Pro 512GB Black
(30, 30, 27, 2),  -- iPhone 13 128GB Black x2
(31, 31, 33, 1),  -- iPhone 13 Pro 256GB Titan
(32, 32, 54, 1),  -- iPhone 15 Pro 128GB Titan
(33, 33, 46, 1),  -- iPhone 14 Pro Max 512GB Black
(34, 34, 45, 1),  -- iPhone 14 Pro Max 256GB Titan
(35, 35, 57, 1),  -- iPhone 15 Pro Max 256GB Titan
(36, 36, 65, 1),  -- iPhone 16 Plus 256GB White
(37, 37, 63, 1),  -- iPhone 16 256GB Blue
(38, 38, 86, 1),  -- iPhone 17 Pro Max 512GB Black
(39, 39, 77, 1),  -- iPhone 17 256GB Pink
(40, 40, 51, 1),  -- iPhone 15 256GB Green
(41, 41, 73, 1),  -- iPhone 16 Pro Max 1TB White
(42, 42, 80, 1),  -- iPhone 17 Air 512GB Blue
(43, 43, 84, 1),  -- iPhone 17 Pro 1TB Gray
(44, 44, 78, 1),  -- iPhone 17 Air 128GB Black
(45, 45, 56, 1),  -- iPhone 15 Pro 512GB White
(46, 46, 59, 1),  -- iPhone 15 Pro Max 1TB White
(47, 47, 47, 1),  -- iPhone 14 Pro Max 1TB Gray
(48, 48, 70, 1),  -- iPhone 16 Pro 1TB White
(49, 49, 41, 1),  -- iPhone 14 Plus 256GB Blue
(50, 50, 66, 1);  -- iPhone 16 Plus 512GB Blue

-- ============================================================
-- DONE! Tổng kết số liệu:
-- Role: 2 | User: 50 | Category: 15 | Iphone: 31 | IphoneVariant: 88
-- IphoneImage: 50 | Voucher: 50 | Address: 50 | Order: 50
-- OrderDetail: 50 | Payment: 50 | Cart: 50 | CartDetail: 50
-- ============================================================
