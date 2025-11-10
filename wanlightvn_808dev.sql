-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: localhost:3306
-- Thời gian đã tạo: Th1 22, 2024 lúc 09:52 PM
-- Phiên bản máy phục vụ: 10.3.39-MariaDB-cll-lve
-- Phiên bản PHP: 8.1.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `wanlightvn_808dev`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `Banks`
--

CREATE TABLE `Banks` (
  `id` int(11) NOT NULL,
  `name` text NOT NULL,
  `chutaikhoan` text NOT NULL,
  `sotaikhoan` text NOT NULL,
  `toithieu` text NOT NULL,
  `image` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `CpanelPackage`
--

CREATE TABLE `CpanelPackage` (
  `id` int(11) NOT NULL,
  `disk` text NOT NULL,
  `bandwidth` text NOT NULL,
  `addondomain` text NOT NULL,
  `subdomain` text NOT NULL,
  `server` text NOT NULL,
  `package` text NOT NULL,
  `price` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Đang đổ dữ liệu cho bảng `CpanelPackage`
--

INSERT INTO `CpanelPackage` (`id`, `disk`, `bandwidth`, `addondomain`, `subdomain`, `server`, `package`, `price`) VALUES
(2, '1,000 MB', 'Không Giới Hạn', 'Không Giới Hạn', 'Không Giới Hạn', 'aaaaaaaaa', 'vn2', '5000'),
(3, '1000MB', 'Không Giới Hạn', 'Không Giới Hạn', 'Không Giới Hạn', 'vn', 'vn1', '3000'),
(6, '2000MB', 'Không Giới Hạn', 'Không Giới Hạn', 'Không Giới Hạn', 'vn', 'vn2', '6000'),
(7, '3000MB', 'Không Giới Hạn', 'Không Giới Hạn', 'Không Giới Hạn', 'vn', 'vn3', '9000'),
(8, '4000MB', 'Không Giới Hạn', 'Không Giới Hạn', 'Không Giới Hạn', 'vn', 'vn4', '12000'),
(9, '5000MB', 'Không Giới Hạn', 'Không Giới Hạn', 'Không Giới Hạn', 'vn', 'vn5', '15000'),
(10, '9999MB', 'Không Giới Hạn', 'Không Giới Hạn', 'Không Giới Hạn', 'vn', 'superpackage', '20000'),
(11, '300MB', 'Không giới hạn', 'Không giới hạn', 'Không giới hạn', 'vnese', 'vnese_1', '0');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `DanhMuc`
--

CREATE TABLE `DanhMuc` (
  `id` int(11) NOT NULL,
  `name` text NOT NULL,
  `image` text NOT NULL,
  `time_date` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `DanhSachCode`
--

CREATE TABLE `DanhSachCode` (
  `id` int(11) NOT NULL,
  `username` text NOT NULL,
  `name` text NOT NULL,
  `theme` text NOT NULL,
  `time` text NOT NULL,
  `price` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `DanhSachLogo`
--

CREATE TABLE `DanhSachLogo` (
  `id` int(11) NOT NULL,
  `username` text NOT NULL,
  `name` text NOT NULL,
  `theme` text NOT NULL,
  `status` text NOT NULL,
  `time` text NOT NULL,
  `logo_output` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Đang đổ dữ liệu cho bảng `DanhSachLogo`
--

INSERT INTO `DanhSachLogo` (`id`, `username`, `name`, `theme`, `status`, `time`, `logo_output`) VALUES
(16, 'khoi080gm', 'test', '13', '1', '1705823999', ' '),
(17, 'khoi080gm', 'minhkhoi', '24', '1', '1705890452', ' https://i.imgur.com/9dEHw2C.png');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `DanhSachWeb`
--

CREATE TABLE `DanhSachWeb` (
  `id` int(11) NOT NULL,
  `username` text NOT NULL,
  `domain` text NOT NULL,
  `taikhoan` text NOT NULL,
  `matkhau` text NOT NULL,
  `status` text NOT NULL,
  `theme` text NOT NULL,
  `time` text NOT NULL,
  `orvertime` text NOT NULL,
  `ghichu` text DEFAULT NULL,
  `timesuspended` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `DataCard`
--

CREATE TABLE `DataCard` (
  `id` int(11) NOT NULL,
  `username` text NOT NULL,
  `pin` text NOT NULL,
  `serial` text NOT NULL,
  `amount` text NOT NULL,
  `type` text NOT NULL,
  `status` text NOT NULL,
  `time` text NOT NULL,
  `requestid` text NOT NULL,
  `date` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Đang đổ dữ liệu cho bảng `DataCard`
--

INSERT INTO `DataCard` (`id`, `username`, `pin`, `serial`, `amount`, `type`, `status`, `time`, `requestid`, `date`) VALUES
(27, 'anlight', '448757632918147', '10009717909147', '50000', 'VIETTEL', '2', '1705827630', '1527373214', '21/01/2024'),
(28, 'khoi080gm', '114521763021453', '10009615740800', '10000', 'VIETTEL', '2', '1705890189', '4318871700', '22/01/2024');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `Dots`
--

CREATE TABLE `Dots` (
  `id` int(11) NOT NULL,
  `dot` text NOT NULL,
  `price` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `Hostings`
--

CREATE TABLE `Hostings` (
  `id` int(11) NOT NULL,
  `username` text DEFAULT NULL,
  `domain` text DEFAULT NULL,
  `email` text DEFAULT NULL,
  `package` text DEFAULT NULL,
  `server` text DEFAULT NULL,
  `status` text DEFAULT NULL,
  `time` text DEFAULT NULL,
  `orvertime` text DEFAULT NULL,
  `timesuspended` text DEFAULT NULL,
  `taikhoan` text DEFAULT NULL,
  `matkhau` text DEFAULT NULL,
  `lidokhoa` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `MaGiamGia`
--

CREATE TABLE `MaGiamGia` (
  `id` int(11) NOT NULL,
  `code` text NOT NULL,
  `gioihan` int(11) NOT NULL,
  `luotdung` int(11) NOT NULL,
  `loai` text NOT NULL,
  `amount` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `MauLogo`
--

CREATE TABLE `MauLogo` (
  `id` int(11) NOT NULL,
  `name` text NOT NULL,
  `image` text NOT NULL,
  `price` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Đang đổ dữ liệu cho bảng `MauLogo`
--

INSERT INTO `MauLogo` (`id`, `name`, `image`, `price`) VALUES
(11, 'Logo Mẫu 1', 'https://i.imgur.com/lFRby1R.jpg', '20000'),
(12, 'Logo Mẫu 2 (Ver 1)', 'https://i.imgur.com/LPkma79.png', '20000'),
(13, 'Logo Mẫu 2 (Ver 2)', 'https://i.imgur.com/mFLaLYI.png', '20000'),
(14, 'Logo Mẫu 3', 'https://i.imgur.com/NSsc8jR.png', '20000'),
(15, 'Logo Mẫu 4', 'https://i.imgur.com/S2NDP71.png', '20000'),
(16, 'Logo Mẫu 5', 'https://i.imgur.com/usy7rut.png', '20000'),
(17, 'Logo Mẫu 6', 'https://i.imgur.com/oUGG9Af.png', '20000'),
(18, 'Logo Mẫu 7', 'https://i.imgur.com/Ym10TDD.png', '20000'),
(19, 'Logo Mẫu 8', 'https://i.imgur.com/17BZR2g.png', '20000'),
(20, 'Logo Mẫu 9', 'https://i.imgur.com/pPxhe43.png', '20000'),
(21, 'Logo Mẫu 10', 'https://i.imgur.com/GbIfXF7.png', '20000'),
(23, 'Logo Mẫu 11', 'https://i.imgur.com/UhOVVpv.png', '20000'),
(24, 'Logo Mẫu 12', 'https://i.imgur.com/9dEHw2C.png', '20000');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `Products`
--

CREATE TABLE `Products` (
  `id` int(11) NOT NULL,
  `danhmuc` text NOT NULL,
  `name` text NOT NULL,
  `description` text NOT NULL,
  `image` text NOT NULL,
  `images` text NOT NULL,
  `price` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ServerName`
--

CREATE TABLE `ServerName` (
  `id` int(11) NOT NULL,
  `name` text DEFAULT NULL,
  `uname` text DEFAULT NULL,
  `ssl_key` text DEFAULT NULL,
  `backup` text DEFAULT NULL,
  `hostname` text DEFAULT NULL,
  `whmusername` text DEFAULT NULL,
  `whmpassword` text DEFAULT NULL,
  `ip` text DEFAULT NULL,
  `nameserver1` text DEFAULT NULL,
  `nameserver2` text DEFAULT NULL,
  `value` text DEFAULT NULL,
  `ghichu` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `SourceCode`
--

CREATE TABLE `SourceCode` (
  `id` int(11) NOT NULL,
  `name` text NOT NULL,
  `description` text NOT NULL,
  `price` int(255) NOT NULL,
  `code` text NOT NULL,
  `image` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `System32`
--

CREATE TABLE `System32` (
  `id` int(11) NOT NULL,
  `img_dm1` varchar(100) DEFAULT NULL,
  `img_dm2` varchar(100) DEFAULT NULL,
  `img_dm3` varchar(100) DEFAULT NULL,
  `img_dm4` varchar(100) DEFAULT NULL,
  `name_dv1` varchar(100) DEFAULT NULL,
  `name_dv2` varchar(100) DEFAULT NULL,
  `name_dv3` varchar(100) DEFAULT NULL,
  `name_dv4` varchar(100) DEFAULT NULL,
  `date_cron` text DEFAULT NULL,
  `keywords` varchar(100) DEFAULT NULL,
  `partner_id` text DEFAULT NULL,
  `partner_key` text DEFAULT NULL,
  `token_momo` text DEFAULT NULL,
  `modal` text DEFAULT NULL,
  `title` text DEFAULT NULL,
  `name_npt` varchar(100) DEFAULT NULL,
  `img_npt` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `sitename` text DEFAULT NULL,
  `image` text DEFAULT NULL,
  `shortcut_icon` text DEFAULT NULL,
  `script` text DEFAULT NULL,
  `zalo1` varchar(100) DEFAULT NULL,
  `zalo2` varchar(100) DEFAULT NULL,
  `facebook1` varchar(100) DEFAULT NULL,
  `facebook2` varchar(100) DEFAULT NULL,
  `quantri1` varchar(100) DEFAULT NULL,
  `quantri2` varchar(100) DEFAULT NULL,
  `name_ytb1` varchar(100) DEFAULT NULL,
  `name_ytb2` varchar(100) DEFAULT NULL,
  `youtube1` varchar(100) DEFAULT NULL,
  `youtube2` varchar(100) DEFAULT NULL,
  `email1` varchar(100) DEFAULT NULL,
  `email2` varchar(100) DEFAULT NULL,
  `gift_money` varchar(100) DEFAULT NULL,
  `hostname` varchar(100) DEFAULT NULL,
  `postsmtp` varchar(100) DEFAULT NULL,
  `emailsmtp` varchar(100) DEFAULT NULL,
  `passsmtp` varchar(100) DEFAULT NULL,
  `blockf12` varchar(100) DEFAULT NULL,
  `apikey` varchar(100) DEFAULT NULL,
  `blockctrlu` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Đang đổ dữ liệu cho bảng `System32`
--

INSERT INTO `System32` (`id`, `img_dm1`, `img_dm2`, `img_dm3`, `img_dm4`, `name_dv1`, `name_dv2`, `name_dv3`, `name_dv4`, `date_cron`, `keywords`, `partner_id`, `partner_key`, `token_momo`, `modal`, `title`, `name_npt`, `img_npt`, `description`, `sitename`, `image`, `shortcut_icon`, `script`, `zalo1`, `zalo2`, `facebook1`, `facebook2`, `quantri1`, `quantri2`, `name_ytb1`, `name_ytb2`, `youtube1`, `youtube2`, `email1`, `email2`, `gift_money`, `hostname`, `postsmtp`, `emailsmtp`, `passsmtp`, `blockf12`, `apikey`, `blockctrlu`) VALUES
(1, 'https://i.imgur.com/AidUcx8.jpg', 'https://i.imgur.com/ZV16VOR.jpg', 'https://i.imgur.com/fe1Yezz.jpg', 'https://i.imgur.com/CE2sqmo.jpg', 'Dịch Vụ Tạo Website', 'Dịch Vụ Code Website', 'Dịch Vụ Tạo Logo', 'Dịch Vụ Lưu Trữ', '1699143182', NULL, '17112439306', 'c6505bb1cc7456bd6a697354c7be4f5c', 'NULL', 'Beta', 'SellCodeGiaRe.Site - Hệ Thống Thiết Kế Website, Shop Game, Cung Cấp Hosting Và Mã Nguồn Giá Rẻ!', '808DEV', 'https://i.imgur.com/I6YyD2i.jpg', 'SellCodeGiaRe.Site - Hệ Thống Thiết Kế Website, Shop Game, Cung Cấp Hosting Và Mã Nguồn Giá Rẻ!', 'https://i.imgur.com/U3a8eos.png', 'https://i.imgur.com/U3a8eos.png', 'https://preview.redd.it/i-draw-a-furina-version-of-the-genshin-app-icon-v0-rhf7u8v051vb1.png?auto=webp&s=e631f988687b3bbadb0b351465753af50ef19853', '&lt;style&gt;\n\n.contact-button-group {\n    right: 20px;\n    bottom: 20px;\n    display: flex;\n    z-index: 99999;\n    position: fixed;\n    transition: all 250ms ease-in-out 0s;\n    flex-direction: column-reverse;\n  }\n  \n  .contact-head:hover {\n    box-shadow: rgb(0 0 0 / 25%) 0px 5px 11px 1px;\n  }\n  .contact-head {\n    color: #4f46e5;\n    width: 50px;\n    cursor: pointer;\n    height: 50px;\n    margin: 0px auto;\n    display: block;\n    z-index: 9999;\n    position: relative;\n    box-shadow: rgb(0 0 0 / 20%) 0px 2px 6px 1px;\n    text-align: center;\n    transition: all 250ms ease-in-out 0s;\n    visibility: visible;\n    -webkit-user-select: none;\n       -moz-user-select: none;\n        -ms-user-select: none;\n            user-select: none;\n    border-radius: 50%;\n    background-size: cover;\n    text-decoration: none;\n    background-color: #4f46e5;\n    background-image: none;\n    background-repeat: no-repeat;\n    background-position: center center;\n    outline: none !important;\n    max-width: none !important;\n  }\n  \n  .contact-head-icon {\n    top: 50%;\n    left: 50%;\n    color: rgb(255, 255, 255);\n    z-index: 1;\n    position: absolute;\n    font-size: 20px;\n    transform: translate(-50%, -50%);\n    text-align: center;\n    transition: all 250ms ease-in-out 0s;\n  }\n  .contact-head-label {\n    opacity: 1;\n    visibility: visible;\n  }\n  .contact-head-label {\n    top: 50%;\n    color: rgb(255, 255, 255);\n    right: 55px;\n    margin: 0px;\n    padding: 5px 15px;\n    z-index: 1;\n    position: absolute;\n    font-size: 11px;\n    transform: translateY(-50%);\n    background: #4f46e5;\n    box-shadow: none;\n    text-align: end;\n    transition: all 0.2s ease-out 0s;\n    font-family: unset;\n    line-height: initial;\n    white-space: nowrap;\n    border-radius: 3px;\n  }\n  .contact-button {\n    color: rgb(255, 255, 255);\n    width: 42px;\n    cursor: pointer;\n    height: 42px;\n    margin: 0px auto 10px;\n    display: block;\n    opacity: 1;\n    position: relative;\n    box-shadow: rgb(0 0 0 / 20%) 0px 2px 6px 1px;\n    text-align: center;\n    transition: all 250ms ease-in-out 0s;\n    visibility: visible;\n    -webkit-user-select: none;\n       -moz-user-select: none;\n        -ms-user-select: none;\n            user-select: none;\n    border-radius: 50%;\n    background-size: cover;\n    text-decoration: none;\n    background-image: none;\n    background-repeat: no-repeat;\n    background-position: center center;\n    outline: none !important;\n    max-width: none !important;\n  }\n  .button-icon {\n    top: 50%;\n    left: 50%;\n    color: rgb(255, 255, 255);\n    z-index: 1;\n    position: absolute;\n    font-size: 16px;\n    transform: translate(-50%, -50%);\n    text-align: center;\n    transition: all 0.2s ease-out 0s;\n  }\n  .contact-label {\n    top: 50%;\n    color: rgb(255, 255, 255);\n    right: 55px;\n    margin: 0px;\n    padding: 5px 15px;\n    z-index: 1;\n    position: absolute;\n    font-size: 12px;\n    transform: translateY(-50%);\n    box-shadow: none;\n    text-align: end;\n    transition: all 0.2s ease-out 0s;\n    font-family: unset;\n    line-height: initial;\n    white-space: nowrap;\n    border-radius: 3px;\n    min-width: 117px;\n  }\n  \n  .button-closed {\n    opacity: 0;\n    visibility: hidden;\n    margin-bottom: -30px;\n    pointer-events: none;\n  }\n  .button-closed .contact-label {\n    opacity: 0;\n    visibility: hidden;\n  }\n  \n  .button-head-opened .contact-head-label {\n    opacity: 0;\n    visibility: hidden;\n  }\n  .zalo-button,\n  .zalo-button .contact-label {\n    background: rgb(0, 145, 255);\n  }\n  .group-zalo-button,\n  .group-zalo-button .contact-label {\n    background: #215585;\n  }\n  .messenger-button,\n  .messenger-button .contact-label {\n    background: rgb(0, 106, 255);\n  }\n  .telegram-button,\n  .telegram-button .contact-label {\n    background: rgb(0, 136, 204);\n  }\n  .facebook-button,\n  .facebook-button .contact-label {\n    background: rgb(66, 103, 178);\n  }\n  .phone-button,\n  .phone-button .contact-label {\n    background: rgb(250, 69, 69);\n  }\n  .mobile-logo {\n    transform: translateX(-50%);\n    left: 50%;\n    position: absolute;\n  }\n  .mobile-logo img {\n    max-height: 40px;\n    width: auto;\n  }\n&lt;/style&gt;\n\n&lt;div class=&quot;contact-button-group&quot;&gt;\n&lt;a role=&quot;button&quot; class=&quot;contact-head&quot;&gt;\n&lt;i class=&quot;fa fa-user-circle contact-head-icon&quot;&gt;&lt;/i&gt;\n&lt;div class=&quot;contact-head-label&quot;&gt;Liên hệ &amp; hỗ trợ&lt;/div&gt;\n&lt;/a&gt;\n&lt;a role=&quot;button&quot; class=&quot;contact-button zalo-button button-closed&quot; href=&quot;https://zalo.me/g/qjfswq246&quot; target=&quot;_blank&quot; rel=&quot;nofollow&quot;&gt;\n&lt;i aria-hidden=&quot;true&quot; class=&quot;fa fa-comment button-icon&quot;&gt;&lt;/i&gt;\n&lt;div class=&quot;contact-label&quot;&gt;Nhóm Zalo &lt;/div&gt;\n&lt;/a&gt;\n&lt;a role=&quot;button&quot; class=&quot;contact-button zalo-button button-closed&quot; href=&quot;https://zalo.me/0913398060&quot; target=&quot;_blank&quot; rel=&quot;nofollow&quot;&gt;\n&lt;i aria-hidden=&quot;true&quot; class=&quot;fa fa-comment button-icon&quot;&gt;&lt;/i&gt;\n&lt;div class=&quot;contact-label&quot;&gt;Nhắn tin Zalo&lt;/div&gt;\n&lt;/a&gt;\n&lt;a role=&quot;button&quot; class=&quot;contact-button messenger-button button-closed&quot; href=&quot;https://www.facebook.com/hoanganapi&quot; target=&quot;_blank&quot; rel=&quot;nofollow&quot;&gt;\n&lt;i aria-hidden=&quot;true&quot; class=&quot;fa  fa-comment button-icon&quot;&gt;&lt;/i&gt;\n&lt;div class=&quot;contact-label&quot;&gt;Nhắn tin Facebook 1&lt;/div&gt;\n&lt;/a&gt;\n&lt;a role=&quot;button&quot; class=&quot;contact-button messenger-button button-closed&quot; href=&quot;https://www.facebook.com/100082075544731&quot; target=&quot;_blank&quot; rel=&quot;nofollow&quot;&gt;\n&lt;i aria-hidden=&quot;true&quot; class=&quot;fa  fa-comment button-icon&quot;&gt;&lt;/i&gt;\n&lt;div class=&quot;contact-label&quot;&gt;Nhắn tin Facebook 2&lt;/div&gt;\n&lt;/a&gt;\n&lt;/div&gt;\n&lt;script&gt;\n    $(document).ready(function(){\n    $(&quot;.contact-head&quot;).click(function(){\n        $(&quot;.contact-button&quot;).toggleClass(&quot;button-closed&quot;);\n    });\n});\n\n&lt;/script&gt;', '0913398060', 'Không Sử Dụng', 'https://facebook.com/hoanganapi', 'https://www.facebook.com/100082075544731', 'Hoàng An', 'Minh Khôi', 'An Light', 'Khoi808Gm', 'https://youtube.com/@anlight1234', '', 'anlighttt@gmail.com', 'minhkhoikenhmoi@gmail.com', '1000', 'smtp.gmail.com', '587', 'hoangancoderx@gmail.com', 'yuxppkonjaowxzkx', 'on', '', 'on');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `TranIDMomo`
--

CREATE TABLE `TranIDMomo` (
  `id` int(11) NOT NULL,
  `requestid` text NOT NULL,
  `amount` text NOT NULL,
  `comment` text NOT NULL,
  `time` text NOT NULL,
  `nameBank` text NOT NULL,
  `status` text NOT NULL,
  `date` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `Users`
--

CREATE TABLE `Users` (
  `id` int(11) NOT NULL,
  `username` text DEFAULT NULL,
  `password` text DEFAULT NULL,
  `email` text DEFAULT NULL,
  `monney` text DEFAULT NULL,
  `time` text DEFAULT NULL,
  `level` text DEFAULT NULL,
  `date_online` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Đang đổ dữ liệu cho bảng `Users`
--

INSERT INTO `Users` (`id`, `username`, `password`, `email`, `monney`, `time`, `level`, `date_online`) VALUES
(232, 'anlight', '527d6075a293114b32868f3bee2ec532', 'anlighttt@gmail.com', '0', '1705822780', 'admin', '1705934720'),
(233, 'khoi080gm', '48886c282e9c1704bda97bd266654181', 'minhkhoikenhmoi@gmail.com', '999959999', '1705822821', 'admin', '1705930214'),
(234, 'thangk11', 'b85c2a9755e8f0a6d0d6a48d23f2a242', 'cocainit2580@gmail.com', '0', '1705824623', NULL, '1705824805'),
(235, 'Dat20112005', '4f40bcdcd0094e02a7596ea237baf236', 'doanthaicaomy2512@gmail.com', '0', '1705826536', NULL, '1705826547'),
(236, 'an808', '4529b60ffab53976d23a13f2b8e720b5', 'cskh.cardvip5s@gmail.com', '1000', '1705932710', NULL, '1705932735');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `Banks`
--
ALTER TABLE `Banks`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `CpanelPackage`
--
ALTER TABLE `CpanelPackage`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `DanhMuc`
--
ALTER TABLE `DanhMuc`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `DanhSachCode`
--
ALTER TABLE `DanhSachCode`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `DanhSachLogo`
--
ALTER TABLE `DanhSachLogo`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `DanhSachWeb`
--
ALTER TABLE `DanhSachWeb`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `DataCard`
--
ALTER TABLE `DataCard`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `Dots`
--
ALTER TABLE `Dots`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `Hostings`
--
ALTER TABLE `Hostings`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `MaGiamGia`
--
ALTER TABLE `MaGiamGia`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `MauLogo`
--
ALTER TABLE `MauLogo`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `Products`
--
ALTER TABLE `Products`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `ServerName`
--
ALTER TABLE `ServerName`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `SourceCode`
--
ALTER TABLE `SourceCode`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `System32`
--
ALTER TABLE `System32`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `TranIDMomo`
--
ALTER TABLE `TranIDMomo`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `Users`
--
ALTER TABLE `Users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `Banks`
--
ALTER TABLE `Banks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT cho bảng `CpanelPackage`
--
ALTER TABLE `CpanelPackage`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT cho bảng `DanhMuc`
--
ALTER TABLE `DanhMuc`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT cho bảng `DanhSachCode`
--
ALTER TABLE `DanhSachCode`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT cho bảng `DanhSachLogo`
--
ALTER TABLE `DanhSachLogo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT cho bảng `DanhSachWeb`
--
ALTER TABLE `DanhSachWeb`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT cho bảng `DataCard`
--
ALTER TABLE `DataCard`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT cho bảng `Dots`
--
ALTER TABLE `Dots`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT cho bảng `Hostings`
--
ALTER TABLE `Hostings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT cho bảng `MaGiamGia`
--
ALTER TABLE `MaGiamGia`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT cho bảng `MauLogo`
--
ALTER TABLE `MauLogo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT cho bảng `Products`
--
ALTER TABLE `Products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT cho bảng `ServerName`
--
ALTER TABLE `ServerName`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT cho bảng `SourceCode`
--
ALTER TABLE `SourceCode`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT cho bảng `System32`
--
ALTER TABLE `System32`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `TranIDMomo`
--
ALTER TABLE `TranIDMomo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `Users`
--
ALTER TABLE `Users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=237;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
