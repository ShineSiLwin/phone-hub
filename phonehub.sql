-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 18, 2025 at 04:06 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `phonehub`
--

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `content` text DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `brand_id` bigint(20) UNSIGNED NOT NULL,
  `thumbnail` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blogs`
--

INSERT INTO `blogs` (`id`, `title`, `slug`, `content`, `category_id`, `brand_id`, `thumbnail`, `created_at`, `updated_at`) VALUES
(4, 'ဆယ်သိန်းဝန်းကျင်မှရွေးချယ်စရာဖုန်းငါးလုံး', 'ဆယ်သိန်းဝန်းကျင်မှ-ရွေးချယ်စရာဖုန်းငါးလုံး', 'ပထမဆုံးအ နေနဲ့ကတော့ နိုင်ငံတော် brand ဖြစ်တယ့် Redmi note 14 pro နဲ့ note 15 pro ပါဘဲ။14 pro မှာဆိုရင် 6.67 inches AMOLED 120Hz 3000 nits peak brightness နဲ့ဆိုတော့ outdoor usage မှာလည်းအဆင် ပြေတယ်။IP 68/69 ပါလိုရေအနက်1.5mမှာ30minsထိစိမ်လိုရတယ်။မှန်ကိုလည်း Corning Gorilla glass Victus 2နဲ့ဆိုတော့တော်တော်လေးအကြမ်းခံတယ့်ထဲပါတယ်။ Android 14 ကိုမှ hyper os 2နဲ့ဆိုတော့ software experience ပိုင်းလည်း good တယ်။CPU ပိုင်းမှာလည်း dimensity 7300 Ultra ကြောင့် ဂိမ်းအတော်အသင့်ဆော့မယ် ဆိုရင်အဆင် ပြေတယ် ML လိုဂိမ်းမျိုးဆိုရင်တော့ရှယ်ဆော့လိုရတယ်။ပူတာလည်းသိပ်မရှိဘူး။battery life ကတော့ 5500 mah ဆိုတော့အားလည်းအမုန်းခံ charger ပိုင်းမှာတော့ သိပ်အားမရဘူး ‌‌ 45wနဲ့ဆိုတော့။ camera ပိုင်းကလည်းမဆိုးဘူး သူ့ဈေးတန်းမှာအတော်ကောင်းတယ်ပြောလိုရတယ်။သင်ကဆယ်သိန်းဝန်းကျင်သုံးမယ်ဆိုရင်မျက်စိမှိတ်ပီးဝယ်လိုရတယ်။ဒါနဲ့ screen က curved displayနော်😉', 2, 1, 'blogs/aX86mEnTMyxHUYisBCKPhT5fkw4hIRxv0Nzdbdvl.jpg', '2025-09-06 07:01:04', '2025-09-06 07:01:04'),
(5, '13 သိန်းဝန်းကျင်မှ flagship killer နဂါးဇိုး‌‌လေး', '13-သိန်းဝန်းကျင်မှ-flagship-killer-နဂါးဇိုး‌‌လေး', '13 သိန်းဝန်းကျင်မှာဘာဖုန်းဝယ်မရလဲမေးရင်တော့ဒီဖုန်းကသင့်အတွက်အဖြေဖြစ်မှာပါ။ snapdragon 8 gen 3 ရယ် 6.67ရှိတယ့် 68B color 120Hz OLED display ကသင့်အတွက် စိတ်ကျေနပ်စေမှာပါ ဂိမ်းဘဲဆော့မလားရုပ်ရှင်ဘဲကြည့်မလား video ဘဲရိုက်ဦးမလား လုံးဝ perfect နီးပါးပါဘဲ ဘက်ထရီနခံမှာလည်းပူစရာမလိုပါဘူး 6550mah battery silicon ကိုမှ 90wattနဲ့ဆိုတော့အားသွင်းကြာမှာအားမခံမှာလည်းပူစရာမလိုဘူ။video ပိုင်းမှာဆိုရင်လည်း 8k 24 fpsထိအမြင့်ဆုံးရိုက်နိုင်မှာဆိုတော့ video quality ကောင်း‌ေ တွကိုဖန်တီးနိုင်မှာဖြစ်ပါတယ်။ကောင်းတာတွေလည်းပြောပြီးပြီဆိုတော့မကောင်းတယ့်အချက်တွေကိုပြောပြပေးပါမယ်ခုက snapdragon 8 gen 3 ဆိုတော့ performance ကအရမ်းကာင်းပါတယ်ဒါကြောင့်ဂိမ်းကိုအရမ်းဆော့မယ့်သူတွေ အတွက်တာ့ အရမ်းပူပါတယ် သင်က cooling fan‌ေ လးတက်ဆော့မယ်ဆိုရင်တော့အဆင်‌ပြေပါတယ်။နောက်အချက်ကnotiနောက်ကျတယ့်ပြသနာပေါ့။ဒါပေမယ့်ဖြေရှင်းလိုရမယ့်အချက်တွေရှိပါတယ်။သင်က15သိန်းလည်းမကျော်ချင်ဘူး ဂိမ်းလည်းရှယ်ဖြုတ်ချင်တယ်ဆိုရင်တော့ k80သာမျက်စိမှိတ်ပြီးဝယ်လိုအကြံ ပေးချင်ပါတယ်', 2, 9, 'blogs/5miZ0seW6CiTZQfGR35KtzS42AnS4NdBtD3dNFPX.jpg', '2025-09-08 19:56:30', '2025-09-08 19:56:30'),
(6, 'ဟောင်းပေမယ့်ကောင်းနေဆဲ ပန်းသီးလေး', 'ဟောင်းပေမယ့်ကောင်းနေဆဲ-ပန်းသီးလေး', '1. Design & Build Quality\r\n ကpremium ဖြစ်တယ် \r\n\r\nCeramic Shield ကာကွယ်မှုကြောင့် durability ကလည်း ပိုမာကြောမယ်။\r\n\r\n\r\n\r\n2. Display (Super Retina XDR OLED)\r\n\r\n6.1-inch OLED screen က  color accurate  ဖြစ်တယ်\r\n\r\nHDR support‌ေ ပးတယ်\r\n\r\n\r\n\r\n3. Performance (A15 Bionic Chip)\r\n\r\nနေ့စဉ်အသုံးပြုမှုအတွက် အလုံးစုံမြန်ဆန်ပြီး gaming, editing, AR app များမှာပါ lag မရှိ။\r\n\r\n\r\n\r\n4. Camera Quality\r\n\r\nDual camera system (12MP wide + ultra-wide) က iPhone 12 ထက် light capture ကောင်းတယ်။\r\n\r\nNight mode အရမ်းကောင်းပြီး low-light ပုံတွေ sharp ဖြစ်တယ်။\r\n\r\nVideoပိုင်းမှာကတော့ Cinematic Mode လည်း ထည့်ပေးထားတယ်ဆို တော့ ရှေ့ကြည်နောက်ဝါး video quality ကိုအပြည့်အဝရပြီး 4k 60fps ထိအမြင့်ဆုံးရိုက်နိုင်မှာလည်းဖြစ်တယ် \r\nBattery ပိုင်းမှာတော့သိပ်အားမရဘူးပါ့ သူ့မှာက3240mah ဆိုတော့\r\n\r\nDaily use အတွက် တနေ့လုံး အဆင်မပြေနိုင်ဘူး။ဖုန်းကိုဖုန်းလိုသုံးမယ်ဆိုရင်တော့အဆင်ပြေနိုင်တယ်။လူသိများတယ့် refresh rate လိုခေါ်တယ့် iphone ရဲ့ ProMotion (120Hz) ကို တော့iPhone 13 Pro မှာသာ ထည့်ပေးထားတယ်။ဒီအချက်ကတော့ဝယ်ယူသူတွေအတွက်စဉ်းစားရမယ့်အချက်ပေါ့နော်။Scrolling smoothness အတွက် Android flagship များနဲ့ နှိင်းရင် ကျနော်သဘောမကျသေး။Still limited to 20W fast charging only (Android တချို phone တွေထက်အားသွင်း အနည်းနည်းနောက်ကျတယ်)။\r\n\r\nထွက်ထားတာကြာပြီဆိုပေမယ့် သိန်း20ကျော်ကျော်လေးဘဲသုံးမယ် brand new iphone လည်းကိုင်ချင်တယ်ဆိုရင်တော့ iphone 13 ကသင့်အတွက်ဖြစ်မှာပါ။ကိုယ်တိုင်သုံးချင်တာက long-term stability နဲ့ iOS ecosystem ကိုချစ်တဲ့သူတွေအတွက် iPhone 13 က လုံးဝမနောင်တရမယ့်ရွေးချယ်မှု ဖြစ်မယ်။iPhone 13 က balanced iPhone လိုပြောလိုရတယ်။', 1, 16, 'blogs/4fFIFqw3uWIHg23swaWIYzpih0MU5NlhzZVTkEG1.jpg', '2025-09-08 19:58:26', '2025-09-08 19:58:26'),
(8, '❝ ထိရက်စရာတောင်မရှိ ❞', 'ထိရက်စရာတောင်မရှိ', '✅ Camera ဦးစားပေးမယ်\r\n✅ ပါးပါးကျစ်ကျစ်ဒီဇိုင်းကြိုက်တယ်\r\n✅ Performance ကောင်းတာလည်းဖြစ်ရမယ် ဆိုရင်တော့ \r\n\r\n- Leica နဲ့ Collaborate လုပ်ထားတဲ့ Camera \r\nPortrait တွေနဲ့ Wide Shoot တွေမှာ တော်တော်ကိုလှသလို \r\nVlog ရိုက်တဲ့အခါမှာလည်း 32MP Dual Selfie ကကွက်တိ။\r\n\r\n- ဘေးဘောင်ပါးပါးလေးတွေနဲ့ Micro Curve Display သုံးပေးလို Premium Look ကိုရမှာဖြစ်သလို Matte ဘောင်လေးတွေကြောင့် ကိုင်ရတာလည်း Handfeeling အနှစ်ပဲ။ \r\n\r\n- Snapdragon 8s Gen 3 ရဲ့ Performance ကြောင့် Camera ခပ်ကြာကြာရိုက်လည်းအဆင်ပြေသလို Laggy ဖြစ်တာ Delay ဖြစ်တာတွေမရှိပဲ Daily Driver အနေနဲ့ Smooth ဖြစ်ဖြစ်သုံးနိုင်ဦးမှာ။ \r\n\r\nပြီးတော့ နူးညံအိစက်နေတဲ့ ဒီဇိုင်းကာလာအနေအထားလေးကလည်း သိပ်ကို ဆွဲဆောင်မှုအပြည့်နဲ့မို Xiaomi ရဲ့ Civi Lineup ထဲက Civi 4 Pro ကတော့ အားလုံးအသည်းစွဲအခုထိဖြစ်ဆဲပါပဲ။', 1, 16, 'blogs/BIfV37JbojdnLFxnM7PCHs5zyXGGVLAVjvQn0DJr.jpg', '2025-09-08 20:07:26', '2025-09-08 20:07:26'),
(9, '❝ Note 14 5G (China)  ကိုရွေးတော့မယ်ဆိုရင် ... ❞', '❝Note-14-5G-(China)-ကိုရွေးတော့မယ်ဆိုရင် ...❞', '(၇)သိန်းဝန်းကျင် Redmi ရဲ့ Note Series ထဲက Note 14 5G ဝယ်ဖိုရွေးမယ်ဆိုရင် ဒီဖုန်းက ကိုယ်နဲ့ အဆင်ပြေမယ့်ဖုန်းဟုတ်မဟုတ်နဲ့ ဘယ်သူတွေအတွက်လဲဆိုတာပြောပြပေးဦးမယ်။ \r\n\r\nဒီ Redmi Note 14 5G က (China Version) ဖြစ်ပြီး လိုတိုရှင်းပြောရမယ်ဆိုရင်တော့ All Rounder ကောင်းတဲ့ ဖုန်းတစ်လုံးရွေးမယ်ဆိုသူတွေအတွက်ပိုသင့်တော်ပါတယ်။ Display ကောင်းတာလေး, ဈေးလည်း သင့်တာလေးနဲ့ Performance Smooth တယ်ဆိုတဲ့ဖုန်းလိုချင်တာဆိုရင်ကွက်တိလိုပြောရမယ်။ Redmi ရဲ့ China Version ဖုန်းတွေဖြစ်တာကြောင့် Price to Performance ကလည်း အကြိုက်တွေ့စေဦးမှာပါ။ \r\n\r\n◾️6.67\" AMOLED, 120Hz Display က Social Media တွေနဲ့ ကိုယ်ကြည့်ချင်တဲ့ Platform က Contents တွေကိုစိတ်ကြိုက်အရသာရှိရှိကြည့်နိုင်တယ်။ \r\n\r\n◾️Dimensity 7025 Ultra ရဲ့ စွမ်းဆောင်ရည်ကလည်း Social Media တွေမကပဲ Daily use ကိုယ်သုံးတဲ့အပေါ်မှလည်း Smooth ဖြစ်တယ်ဆိုတဲ့ ခံစားချက်ကို ရရှိစေတယ်။  50MP Dual Camera ကလည်း ကိုယ်ရိုက်မယ့်ပေါ် မှာ ထွက်လာတဲ့ပုံထွက်တွေကို စိတ်တိုင်းကျစေမှာ။  5110mAh Battery နဲ့ 45W ကလည်း တစ်ရက်တာအတွက်လုံလောက်တယ်။ \r\n\r\nပြောရရင်တော့ China Version ဖြစ်နေတာကလွဲပြီး ကျန်တဲ့အပိုင်းတွေမှာတော့အဆင်ပြေတဲ့ကောင်လေးဖြစ်သလို လူကြီးသုံးရွေးလိုရတယ်။ လူငယ်သုံးပေါ့ပေါ့ပါးပါးလည်းအဆင်ပြေတယ်။', 2, 9, 'blogs/olAepG9QBYboh6i3YJrdlx2rCMdToHHDiarNPQC1.jpg', '2025-09-08 20:10:06', '2025-09-08 20:10:06'),
(10, '❝ အကြမ်းခံ Battery အကိတ်နဲ့ ပေါ့ပေါ့ပါးပါးပဲ  ❞', '❝အကြမ်းခံ-Battery-အကိတ်နဲ့-ပေါ့ပေါ့ပါးပါးပဲ❞', 'Huawei ရဲ့ Nova Y73 ကတော့ (၇)သိန်းကျော်ဝန်းကျင်ဆိုတဲ့ဈေးတန်းမှာ လူကြီးသုံးအနေနဲ့ဖြစ်ဖြစ်၊ Secondary Device အနေနဲ့ဖြစ်ဖြစ် တော်တော်ကိုရွေးလိုကောင်းပါတယ်။ ဒါမှ မဟုတ်ကိုယ်က အကြမ်းခံ၊ Battery ခပ်ကြီးကြီးနဲ့ Storage များတဲ့ဖုန်းကို အေးအေးဆေးဆေးလေးသုံးချင်သပဆိုရင်လည်းအိုကေတယ်။ \r\n\r\nအကြိုက်ဆုံးကတော့ Ai Features ပါတာရယ်၊ Battery အကြီးကြီးပါတာရယ် ဒီနှစ်ချက်နဲ့တင် Normal use အတွက်ပိုတောင်နေတယ်။ \r\n\r\n6620mAh Battery ကတစ်နေကုန်အသုံးခံသလို မီးပျက်တဲ့အချိန်တွေအတွက်အဆင်ပြေတယ်။ Huawei ရဲ့ Kirin 710A နဲ့ Harmony OS ရဲ့ Optimization ကလည်းတော်တော်ကို Smooth သလို Social Media Purpose အတွက်က‌တကယ်ပြောစရာမရှိဘုး။ 6.67\" IPS LCD 90 Hz Display လေးကတော့အရမ်းအားမရပေမယ့် အဆင်ပြေတဲ့အနေအထားကိုမှ Brightness ကောင်းကောင်းလည်းရတယ်။ 50MP Camera ပါမယ်။ အကြမ်းခံတယ်ဆိုထက်ပိုသလို Built Quality ကလည်းပေါ့ပါးပြီးတော်တော်ကောင်းတယ်။ \r\n\r\nပြောရရင်တော့ Performance ဦးစားပေးထားတဲ့ဖုန်းမဟုတ်ဘူး။ Daily use အနေနဲ့တော်တော်ကိုမှ အဆင်ပြေချောမွေ့တဲ့ဖုန်းလိုပြောရမယ်။', 2, 2, 'blogs/wjULJ4bbzs8id0Nd8UaCmuqahBxQPlYaPWQ8wD3z.jpg', '2025-09-08 20:12:28', '2025-09-08 20:12:28'),
(11, 'OnePlus 12 (5G)', 'OnePlus-12-(5G)', 'OnePlus 12 (5G) ဟာ Snapdragon 8 Gen 3 chipset, 6.82\" LTPO AMOLED 120Hz display နဲ့ 5,400mAh battery + 100W fast charging ပါဝင်သည့် flagship-level စမတ်ဖုန်းတစ်လုံး ဖြစ်ပြီး၊ performance, display brightness, battery life, charging အားလုံးကို ထိပ်တန်းအဆင့်ပေးစွမ်းနိုင်သော်လည်း၊ camera low-light quality အနည်းငယ်နောက်ကျခြင်း၊ IP rating က IP65 ပဲရှိခြင်းနဲ့ software support သက်တမ်း အနည်းငယ်ကန့်သတ်ထားတာတွေက အားနည်းချက်များ ဖြစ်ပါတယ်။ Value-for-money အရ flagship တန်းမှာ တန်ဖိုးမကျစရာမရှိတဲ့ ရွေးချယ်စရာကောင်းတစ်ခု ဖြစ်ပါတယ်။', 2, 10, 'blogs/hvxNTaop3W4U4pCVZFxDJFPB3iY0OxrqZ0efu509.jpg', '2025-09-11 11:48:48', '2025-09-11 11:48:48'),
(12, 'OnePlus 12R (5G)', 'OnePlus-12R-(5G)', 'OnePlus 12R (5G) ဟာ Snapdragon 8 Gen 2 ပါဝင်တဲ့ mid-range မဟုတ် flagship-level စမတ်ဖုန်းတစ်လုံးဖြစ်ပြီး— လက်ထားကိုင်ထိ ခံနိုင်မှု၊ အသံထွက်၊ ဘက်ထရီ အသုံးရှည်၊ 100 W SUPERVOOC အလျင်အမြန်အားသွင်းခြင်း၊ 6.78\" LTPO AMOLED 120 Hz ပြတ္ပြတ်ပြုံးပြုံးပြသခြင်း၊ ရုပ်ထွက်ကောင်းတဲ့ 50 MP Sony IMX890 ကင်မရာ (OIS ပါအောင်) ဆိုတာတွေကြောင့်, \"unmatched value\" ဖြစ်သွားတာပဲပေါ့။ ဝိုင်းယွန်းလိုမရသေးတဲ့ low-light camera အရည်အသွေးနည်းအတိုင်း, နောက်ကျလေးရှိပေမယ့်, everyday အသုံးပြုမှုအတွက်တော့ performance, battery, display တိုမှာ flagship သဘောကို ပေးပါတယ်—တကယ်လို ပိုရှားတဲ့ feature မလိုပဲချဉ်းကပ်တဲ့သူတွေအတွက်တော့ အလွန်သင့်လျော်တဲ့ ရွေးချယ်မှု ဖြစ်ပါတယ်။', 2, 10, 'blogs/tjG7ZyREUNNASPqyVJoxtRM57SyIaLUXUaKh8rK5.jpg', '2025-09-11 11:50:39', '2025-09-11 11:50:39'),
(13, 'OnePlus 13 (5G)', 'OnePlus-13-(5G)', 'OnePlus 13 (5G) ဟာ Snapdragon 8 Elite processor, 6,000 mAh လွယ်‌ခနဲ ဘက်ထရီနဲ့ (100 W wired + 50 W wireless charging), 6.82″ QHD+ LTPO OLED (1-120 Hz, 4500 nits peak brightness), up to 24 GB RAM နဲ့ 1 TB တောင် storage ပါဝင်ပြီး၊ flagship ပစ္စည်းအဖြစ် performance၊ display, battery life, charging စွမ်းဆောင်မှုတွေကို ခိုင်မာစွာလိုက်နာပါတယ်။ သို့သော် camera processing သည် Hasselblad ကြောင်းတည်တံ့ချက်ရှိသော်လည်း၊ software integration တိုးတက်မှုနည်းခြင်းနှင့် AI feature မလုံလောက်မှုအတွက် အနာဂတ်ပါဝင်နိုင်ပါတယ်။ Global launch January 2025 မှာဖြစ်ပြီး စျေးနှုန်းအသက်သာမှုအရ value ပေးနိုင်တဲ့ flagship တစ်ခုအဖြစ် အားထားစရာကောင်းပါတယ်။', 2, 10, 'blogs/Lw74EiQlYKGlPGNgNZBteW4CWQiaGIkvmNWzoYwS.jpg', '2025-09-11 11:51:56', '2025-09-11 11:51:56'),
(14, 'Infinix GT 30 Pro', 'Infinix-GT-30-Pro', 'Infinix GT 30 Pro ကို budget gaming phone အဖြစ်ထုတ်လုပ်ထားပြီး 6.78\" AMOLED 144Hz display, Dimensity 8350 Ultimate chipset, 5500mAh battery နဲ့ 45W fast/30W wireless charging စသည့် စွမ်းဆောင်ရည်မြင့် hardware တွေထည့်သွင်းပေးထားပါတယ်။ Gaming အတွက် ultrasonic triggers, 3D vapor chamber cooling, RGB backlights တို့ပါဝင်ပြီး စွမ်းဆောင်ရည်နဲ့ဖန်တီးမှုကို တစ်ပြိုင်နက်ထိတွေ့စေတယ်။ Camera က 108MP main sensor နဲ့ daily use အတွက်လုံလောက်သော်လည်း flagship level မဟုတ်ဘူး။ Software update support နည်းနည်းနည်းသော်လည်း စျေးနှုန်းချိုသာပြီး gaming-focused feature အပြည့်အဝ ပေးနိုင်တဲ့အတွက် အချိန်ကြာစွမ်းဆောင်ရည်လိုချင်သူ gamer တွေအတွက် ရွေးချယ်သင့်တဲ့ဖုန်းတစ်လုံးပါ။', 2, 11, 'blogs/eh05Z1kjIXgRgBzL3aTU7dxrkIZ3CYEVDqUOuo37.jpg', '2025-09-11 11:53:24', '2025-09-11 11:53:24'),
(15, 'Infinix Hot 40 Pro', 'Infinix-Hot-40-Pro', 'Infinix Hot 40 Pro က 6.78\" FHD+ 120Hz display, MediaTek Helio G99 chipset, 8GB RAM (expandable), 108MP main camera, 5000mAh battery နဲ့ 33W fast charging တို့ပါတဲ့ budget-friendly smartphone တစ်လုံးဖြစ်ပြီး—ကြီးမားပြီးမြန်ဆန်တဲ့ display, တော်တော်မိုက်တဲ့ camera performance နဲ့ တစ်နေ့လုံးခံနိုင်တဲ့ battery life ကိုပေးစွမ်းနိုင်သော်လည်း OLED မဟုတ်ခြင်း, software update အနည်းငယ်သာရနိုင်ခြင်း နဲ့ XOS bloatware အချို့ကြောင့် flagship-level အတွေ့အကြုံကို မရနိုင်ပါ။', 2, 11, 'blogs/9Mb2XnSC0F2EnrF7n2G10FBaNlOBmM4q2KC8erYc.jpg', '2025-09-11 11:54:42', '2025-09-11 11:54:42'),
(16, 'Infinix Hot 40i', 'Infinix-Hot-40i', 'Infinix Hot 40i သည် budget-friendly smartphone တစ်လုံးအဖြစ် 2023 ခုနှစ်တွင် မိတ်ဆက်ခဲ့ပြီး၊ သုံးစွဲသူများအတွက် အခြေခံအသုံးပြုမှုများကို အကောင်းဆုံးဖြစ်အောင် ပံ့ပိုးပေးနိုင်သော ဖုန်းတစ်လုံးဖြစ်ပါသည်။ 6.56-inch HD+ display (90Hz refresh rate)၊ UNISOC Tiger T606 processor၊ 50MP main camera နှင့် 32MP selfie camera တို့ပါဝင်ပြီး၊ 5000mAh battery သည် 18W fast charging ကို ထောက်ပံ့ပေးပါသည်။ Android 13 နှင့် XOS 13.5 operating system ကို အသုံးပြုထားပြီး၊ 4GB/8GB RAM နှင့် 128GB/256GB storage ရွေးချယ်နိုင်ပါသည်။ ဒီဖုန်းသည် အခြေခံအလုပ်များ၊ ဗီဒီယိုကြည့်ရှုခြင်း၊ ဂိမ်းကစားခြင်းများအတွက် အဆင်ပြေပြီး၊ အဆင့်မြင့် feature များမလိုအပ်သောသူများအတွက် သင့်တော်ပါသည်။', 2, 11, 'blogs/Gsh683dQDTuF0GTQVOG0WhW2AGBPqDiWzf2qCmvP.jpg', '2025-09-11 11:55:49', '2025-09-11 11:55:49'),
(17, 'Itel A80', 'Itel-A80', 'Itel A80 ကတော့ စျေးကိုင်ကျော စမတ်ဖုန်းတစ်လုံးဖြစ်ပြီး၊ 6.67-ଇင် IPS LCD display (HD+ resolution), 120Hz refresh rate, Unisoc T603 processor, 4GB RAM + 128GB internal storage, 50MP ရှေ့ကင်မရာ, 8MP selfie ကင်မရာနဲ့ 5000mAh ဘက်ထရီပါဝင်ပါတယ်။ အချို့အားကောင်းသော်လည်း ‘slow charging’ နဲ့ performance များသောအားဖြင့် မင်းကြည့်ထားသည့်အတိုင်း များစွာထောက်ပံ့ပေးနိုင်ပါဘူး။', 2, 12, 'blogs/B4bHxUNEDHOeWQwmaz2HQYT3JNouog1V7MXS8vtd.jpg', '2025-09-11 11:57:03', '2025-09-11 11:57:03'),
(18, 'Itel A90', 'Itel-A90', 'Itel A90 ဟာ entry-level စမတ်ဖုန်းတစ်လုံးဖြစ်ပြီး 6.6-အင် HD+ IPS LCD ဖန်သားပြင်နဲ့ 90Hz refresh rate ပါဝင်တာကြောင့် သုံးစွဲမူအတွေ့အကြုံက တော်တော်ပြေပြေနေစေပါတယ်။ အတွင်းပိုင်းမှာ Unisoc chipset, 3GB–4GB RAM (virtual RAM ထပ်မံထည့်နိုင်) နဲ့ 64GB–256GB storage ရွေးချယ်နိုင်တာကြောင့် အခြေခံအသုံးအဆောင်အတွက် လုံလောက်ပါတယ်။ ကင်မရာပိုင်းမှာ 13MP မျက်နှာကျောနှင့် 5–8MP selfie ကင်မရာပါဝင်ပြီး light ကောင်းတဲ့အချိန်မှာရလဒ်ကောင်းပေမယ့် ညအချိန်မှာတော့ အနည်းငယ်ကျဆင်းနိုင်ပါတယ်။ 5000mAh ဘက်ထရီကြောင့် တစ်နေ့လုံးအသုံးပြုနိုင်သော်လည်း 15W charging သာပါဝင်တာကြောင့် အားသွင်းအမြန်နှုန်းမှာ တောင့်တဖြည်းဖြည်းဖြစ်နိုင်ပါတယ်။ စျေးနှုန်းသင့်တင့်ပြီး durability (IP54 protection) ပါရှိတဲ့အတွက် အခြေခံအသုံးအဆောင်လိုသူတွေအတွက် ရေစီးကြောင်းမပျက်တဲ့ ရွေးချယ်မှုတစ်ခုဖြစ်ပါတယ်။', 2, 12, 'blogs/pJ1pa6EJrmOXELsGcWihaxmxehqBRrtIboOmb5n9.jpg', '2025-09-11 11:57:55', '2025-09-11 11:57:55'),
(19, 'Nothing CMF Phone 2 Pro', 'Nothing-CMF-Phone-2-Pro', 'Nothing CMF Phone 2 Pro ဟာ “stylish mid-budget” စမတ်ဖုန်း တစ်လုံးအဖြစ် အသုံးပြုသူတွေထဲက အားလုံးကို မိတ်ဆက်ပေးနိုင်တဲ့ စွမ်းဆောင်ရည်တွေနဲ့ လုပ်ဆောင်ချက်တွေပါဝင်ပါတယ်။ ဥရောပစျေးကဲ့သိုသောဈေးကွက်တွေမှာ €249 / £219 စတင်ရောင်းချပြီး, 6.77-inch AMOLED display, 120Hz refresh rate၊ HDR10+ support ပါဝင်သည်။ (GSMArena (https://www.gsmarena.com/nothing_cmf_phone_2_pro-review-2827p3.php?utm_source=chatgpt.com)) အတွင်းပိုင်းမှာ Mediatek Dimensity 7300 Pro (4nm) chipset, 8GB RAM + 128/256GB storage + microSD slot ပါဝင်ပြီး, 5,000mAh ဘက်ထရီ + 33W wired charging ပါဝင်သည်။ (GSMArena (https://www.gsmarena.com/nothing_cmf_phone_2_pro_5g-13821.php?utm_source=chatgpt.com)) ကင်မရာပိုင်းမှာ 50MP primary + 50MP telephoto (2× optical zoom) + 8MP ultrawide + 16MP front camera တိုပါတဲ့ triple rear setup နဲ့ selfie ကင်မရာပါဝင်ပြီး, main camera က iluminação ကောင်းတဲ့အချိန်တွေမှာ details, color, dynamic range စတာတွေ ရတယ်ဆိုရင် night mode/telephoto/video stabilization စတာတွေမှာတော့ အနည်းငယ်ကျဆင်းမှုတွေရှိတယ်။ (GSMArena (https://www.gsmarena.com/nothing_cmf_phone_2_pro-review-2827p5.php?utm_source=chatgpt.com)) ဘက်ထရီသုံးစွဲခြင်းမှာတော့ casual အသုံးပြုသူအတွက် တစ်နေ့လုံးလုံလောက်ပြီး, video streaming / web browsing တွေမှာလည်းတော်တော်ခံနိုင်ပါတယ်။ (GSMArena (https://m.gsmarena.com/nothing_cmf_phone_2_pro-review-2827p3.php?utm_source=chatgpt.com)) အားနည်းချက်တွေထဲမှာတော့ no wireless charging, single loudspeaker quality မထူးထူးခြားခြား, IP54 rating ကဖေ့သရေစို/ခြောက်ခြောက်ခံနိုင်စွမ်းနည်းခြင်း, gaming အတွက် high refresh rate မမြင့်မြတ်ဖို မလုံလောက်ခြင်း စတာတွေ ပါဝင်တယ်။ (GSMArena (https://www.gsmarena.com/nothing_cmf_phone_2_pro-review-2827p6.php?utm_source=chatgpt.com)) တစ်ကြောင်းချုပ်လိုရင် Nothing CMF Phone 2 Pro ဟာ စတိုင်လ်အရ သင့်တော်တဲ့ design + software + value တွေပါဝင်ပြီး “best bang-for-buck” ဖုန်းအဖြစ် ရွေးချယ်စရာတစ်ခုဖြစ်ပြီး, အသုံးပြုမှုလိုအပ်ချက်တွေနဲ့ ယှဉ်ပြိုင်ရွေးချယ်မှုတွေအပေါ် မူတည်ပြီး တန်ဖိုးရှိတဲ့ရွေးချယ်မှုပါ။ (', 2, 13, 'blogs/AoXHcWD5fvNiuRtM2tUaFF3uDF0V5NGIJMoy9qx7.jpg', '2025-09-11 12:01:26', '2025-09-11 12:01:26'),
(20, 'Nubia Neo 2 5G', 'Nubia-Neo-2-5G', 'Nubia Neo 2 5G သည် စျေးနှုန်းသင့်တင့်ပြီး gaming အတွက် အထူးသင့်တော်သော စမတ်ဖုန်းတစ်လုံးဖြစ်သည်။ 6.72‑လက်မ FHD+ IPS display နှင့် 120Hz refresh rate ပါဝင်ပြီး၊ gaming နှင့် daily use အတွက် စွမ်းဆောင်ရည်ကောင်းမွန်သည်။ Unisoc T820 processor နှင့် 8GB RAM (12GB virtual RAM ထပ်မံထည့်နိုင်) ပါဝင်ပြီး၊ 256GB UFS 3.1 storage ဖြင့် အမြန် data access ကို ပံ့ပိုးပေးသည်။ Dual shoulder triggers ပါဝင်သည့် Game Space 2.0 app ဖြင့် gaming experience ကို တိုးတက်စေသည်။ AnTuTu benchmark မှာ 509,974 คะแนน ရရှိခဲ့ပြီး၊ PUBG Mobile နှင့် Mobile Legends: Bang Bang ကဲ့သို့သော ဂိမ်းများကို medium မှ ultra settings အထိ ပြေးနိုင်သည်။ 6000mAh ဘက်ထရီနှင့် 33W fast charging ပါဝင်ပြီး၊ တစ်နေ့လုံး အသုံးပြုနိုင်သည့် battery life ကို ပံ့ပိုးပေးသည်။ 50MP main camera နှင့် 2MP depth sensor ပါဝင်သည့် dual rear camera setup ဖြင့် daylight မှာ အရည်အသွေးကောင်းမွန်သည့် ဓာတ်ပုံများ ရိုက်ကူးနိုင်ပြီး၊ low-light မှာ noise ပါလာနိုင်ပါသည်။ 16MP front camera ဖြင့် selfie များကို ရိုက်ကူးနိုင်သည်။ စျေးနှုန်း P9,999 မှာ ရောင်းချနေပြီး၊ gaming နှင့် multimedia အသုံးပြုသူများအတွက် အကောင်းဆုံးရွေးချယ်စရာတစ်ခုဖြစ်သည်။', 2, 14, 'blogs/qvSLVP9xoVp4MHvGWYCfzpQzTGum7G37fnuPQHgs.jpg', '2025-09-11 12:03:13', '2025-09-11 12:03:13'),
(21, 'Nubia Neo 3 5G', 'Nubia-Neo-3-5G', 'Nubia Neo 3 5G သည် gaming နှင့် multimedia အသုံးပြုသူများအတွက် စျေးနှုန်းသင့်တင့်ပြီး စွမ်းဆောင်ရည်ကောင်းမွန်သော စမတ်ဖုန်းတစ်လုံးဖြစ်သည်။ 6.8‑လက်မ FHD+ LCD display နှင့် 120Hz refresh rate ပါဝင်ပြီး၊ Unisoc T8300 5G processor နှင့် 8GB RAM (LPDDR4X)၊ 256GB UFS 3.1 storage တို့ပါဝင်သည်။ AnTuTu benchmark မှာ 510,000 အထိ ရရှိခဲ့ပြီး၊ PUBG Mobile နှင့် Mobile Legends: Bang Bang ကဲ့သို့သော ဂိမ်းများကို medium မှ ultra settings အထိ ပြေးနိုင်သည်။ 5000mAh ဘက်ထရီနှင့် 33W fast charging ပါဝင်ပြီး၊ တစ်နေ့လုံး အသုံးပြုနိုင်သည့် battery life ကို ပံ့ပိုးပေးသည်။ MyOS (Android 15) ကို အသုံးပြု၍ အသုံးပြုသူများအတွက် အဆင်ပြေသော interface နှင့် customization options များကို ပံ့ပိုးပေးသည်။ RGB lighting နှင့် gaming triggers ပါဝင်သည့် ဒီဇိုင်းသည် gaming experience ကို တိုးတက်စေသည်။ စျေးနှုန်း P9,999 မှာ ရောင်းချနေပြီး၊ gaming နှင့် multimedia အသုံးပြုသူများအတွက် အကောင်းဆုံးရွေးချယ်စရာတစ်ခုဖြစ်သည်။', 2, 14, 'blogs/eR9X4TKB5Uc9H38be4ItMJ5F7prAUJ5KDZRZ7MCJ.jpg', '2025-09-11 12:03:46', '2025-09-11 12:03:46');

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Samsung', '2025-08-29 10:23:46', '2025-08-29 10:23:46'),
(2, 'Huawei', '2025-08-29 10:23:57', '2025-08-29 10:23:57'),
(3, 'Tecno', '2025-08-29 10:24:08', '2025-08-29 10:24:08'),
(4, 'Vivo', '2025-08-29 10:24:16', '2025-08-29 10:24:16'),
(5, 'Oppo', '2025-08-29 10:24:20', '2025-08-29 10:24:20'),
(6, 'Realme', '2025-08-29 10:24:26', '2025-08-29 10:24:26'),
(7, 'Honor', '2025-08-29 10:24:34', '2025-08-29 10:24:34'),
(8, 'Mi(Official)', '2025-08-29 10:24:50', '2025-08-29 10:24:50'),
(9, 'Mi(China)', '2025-08-29 10:24:55', '2025-08-29 10:24:55'),
(10, 'Oneplus', '2025-08-29 10:25:04', '2025-08-29 10:25:04'),
(11, 'Infinix', '2025-08-29 10:25:14', '2025-08-29 10:25:14'),
(12, 'Itel', '2025-08-29 10:25:22', '2025-08-29 10:25:22'),
(13, 'Nothing', '2025-08-29 10:25:42', '2025-08-29 10:25:42'),
(14, 'Nubia', '2025-08-29 10:25:49', '2025-08-29 10:25:49'),
(15, 'Meizu', '2025-08-29 10:26:00', '2025-08-29 10:26:00'),
(16, 'Apple', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `phone_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `storage` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `carts`
--

INSERT INTO `carts` (`id`, `user_id`, `phone_id`, `quantity`, `created_at`, `updated_at`, `storage`) VALUES
(27, 3, 39, 1, '2025-09-11 09:31:17', '2025-09-11 09:31:17', NULL),
(28, 3, 16, 1, '2025-09-11 10:00:57', '2025-09-11 10:00:57', NULL),
(31, 4, 66, 2, '2025-09-11 11:58:42', '2025-09-11 11:58:50', '{\"id\":11,\"name\":\"8\\/256GB\",\"created_at\":\"2025-08-29T16:46:33.000000Z\",\"updated_at\":\"2025-08-29T16:46:33.000000Z\",\"pivot\":{\"phone_id\":66,\"storage_id\":11}}'),
(38, 7, 49, 1, '2025-09-15 11:11:52', '2025-09-15 11:11:52', NULL),
(39, 7, 7, 1, '2025-09-15 11:12:31', '2025-09-15 11:12:31', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'IOS', '2025-08-29 10:07:10', '2025-08-29 10:07:10'),
(2, 'Android', '2025-08-29 10:07:29', '2025-08-29 10:07:29');

-- --------------------------------------------------------

--
-- Table structure for table `colors`
--

CREATE TABLE `colors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `blog_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `comment` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `comments`
--

INSERT INTO `comments` (`id`, `blog_id`, `name`, `comment`, `created_at`, `updated_at`) VALUES
(8, 10, 'Myo Min Thu', 'Good', '2025-09-11 20:04:29', '2025-09-11 20:04:29'),
(9, 21, 'Zaw Hein Htet', 'good', '2025-09-15 21:02:33', '2025-09-15 21:02:33');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_08_29_145624_create_brands_table', 2),
(5, '2025_08_29_145700_create_categories_table', 2),
(6, '2025_08_29_145741_create_phones_table', 2),
(7, '2025_08_29_145818_create_colors_table', 2),
(8, '2025_08_29_145851_create_storages_table', 2),
(9, '2025_08_29_145923_create_phone_storage_table', 2),
(10, '2025_08_29_145950_create_orders_table', 2),
(11, '2025_08_29_150024_add_slug_to_phones_table', 2),
(12, '2025_08_29_150152_add_stock_to_phones_table', 2),
(13, '2025_08_29_150224_add_username_to_users_table', 2),
(14, '2025_08_29_173249_create_blogs_table', 3),
(15, '2025_08_29_175145_make_content_nullable_in_blogs_table', 4),
(16, '2025_08_29_175400_make_category_nullable_in_blogs_table', 5),
(17, '2025_08_30_060403_create_wishlists_table', 6),
(18, '2025_08_30_063534_create_carts_table', 7),
(19, '2025_09_04_171426_add_receipt_to_orders_table', 8),
(20, '2025_09_10_064008_add_avatar_to_users_table', 9),
(21, '2025_09_10_165516_add_storage_to_orders_table', 10),
(22, '2025_09_10_170539_add_storage_to_cart_items_table', 11),
(23, '2025_09_10_171535_create_comments_table', 12),
(24, '2025_09_10_174654_remove_user_id_from_comments_table', 13),
(25, '2025_09_10_204248_add_is_admin_to_users_table', 14);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `phone_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `receipt` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `storage` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `phone_id`, `quantity`, `status`, `receipt`, `created_at`, `updated_at`, `storage`) VALUES
(22, 4, 68, 1, 'confirmed', 'receipts/jvder0T6tj7Je4j7yrcLLAL4jYDK4DiI4kdYgxP8.jpg', '2025-09-11 11:20:14', '2025-09-11 11:21:19', NULL),
(23, 4, 69, 1, 'confirmed', 'receipts/jvder0T6tj7Je4j7yrcLLAL4jYDK4DiI4kdYgxP8.jpg', '2025-09-11 11:20:14', '2025-09-11 11:21:22', NULL),
(24, 5, 12, 1, 'confirmed', 'receipts/A5iXaDmJoIzsxvyzeOxLmQPTAKYVMsLFzcv5vXwA.jpg', '2025-09-11 20:01:09', '2025-09-11 20:01:52', NULL),
(25, 5, 16, 1, 'confirmed', 'receipts/A5iXaDmJoIzsxvyzeOxLmQPTAKYVMsLFzcv5vXwA.jpg', '2025-09-11 20:01:09', '2025-09-11 20:01:56', NULL),
(26, 2, 40, 2, 'cancelled', 'receipts/NzVY4KtFKEXTOU0I8y8Xk8RCRy2z1flpS8U690lA.jpg', '2025-09-11 20:30:17', '2025-09-11 20:35:07', NULL),
(27, 2, 69, 1, 'confirmed', 'receipts/LHj6ABF3zNUemmL48T9YOhPQhxYQHGwR5s4RiQGh.jpg', '2025-09-11 20:42:12', '2025-09-11 20:42:37', NULL),
(28, 6, 38, 1, 'confirmed', 'receipts/XxvHrA2E0HACSl6DMfpj6e9rUap3qaCp0BkrbPbt.jpg', '2025-09-11 23:56:08', '2025-09-11 23:57:12', NULL),
(29, 7, 7, 2, 'confirmed', 'receipts/7zr5P2lcCyjtXliWmywqW9Xq5bgiEKxrWNIMLIS5.jpg', '2025-09-15 10:25:05', '2025-09-15 10:26:16', NULL),
(30, 8, 68, 2, 'confirmed', 'receipts/CiagRlVf1JJXamiUTbUIyf364AtCRvXNnpZaVd2o.jpg', '2025-09-15 20:56:27', '2025-09-15 20:58:25', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `phones`
--

CREATE TABLE `phones` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `brand_id` bigint(20) UNSIGNED DEFAULT NULL,
  `thumbnail` varchar(255) DEFAULT NULL,
  `description` text NOT NULL,
  `price` varchar(255) NOT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `model` varchar(255) NOT NULL,
  `display` varchar(255) NOT NULL,
  `resolution` varchar(255) NOT NULL,
  `os` varchar(255) NOT NULL,
  `chipset` varchar(255) NOT NULL,
  `main_camera` varchar(255) NOT NULL,
  `selfie_camera` varchar(255) NOT NULL,
  `features` varchar(255) NOT NULL,
  `battery` varchar(255) NOT NULL,
  `charging` varchar(255) NOT NULL,
  `charging_port` varchar(255) NOT NULL,
  `weight` varchar(255) NOT NULL,
  `dimensions` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `phones`
--

INSERT INTO `phones` (`id`, `name`, `slug`, `category_id`, `brand_id`, `thumbnail`, `description`, `price`, `stock`, `model`, `display`, `resolution`, `os`, `chipset`, `main_camera`, `selfie_camera`, `features`, `battery`, `charging`, `charging_port`, `weight`, `dimensions`, `created_at`, `updated_at`) VALUES
(2, 'Samsung Galaxy Z Fold 6 (5G)', 'samsung-galaxy-z-fold-6', 2, 1, 'thumbnails/RP5QNigiJDOLjlXKCn7qLwXFZrK1WnL8NNGndRF7.jpg', 'Samsung ရဲ့  Foldable ဖုန်းတွေထဲမှာ နောက်ဆုံးထွက်ရှိထားတဲ့ Samsung Galaxy Z Fold 6 (5G) မှာ Chipset အနေနဲ့ Qualcomm SM8650-AC Snapdragon 8 Gen 3 (4 nm) ကို သုံးထားလို့ Powerful ဖြစ်နေမယ့်အပြင် Foldable Dynamic LTPO AMOLED 2X, 120Hz, HDR10+, 2600 nits (peak) Display ကလည်း နေရောင်အောက်မှာပါ စိုတောက်နေတဲ့ အရောင်ထွက်နဲ့ အသုံးပြုနိုင်မှာပါ။ 4400 mAh Battery ကို 25W Fast Charging နဲ့ အားပြန်ဖြည့်သုံးနိုင်ပြီး Camera ကိုလည် 4 MP, f/1.8, 26mm (wide), 2.0µm, under display Selfie Camera ကိုသုံးထားလို့ ပုံထွက်တွေက ကြည်တောက်နေမှာပါ။', '4499000', 10, 'Galaxy Z Fold 6', '7.6 inches, Foldable Dynamic LTPO AMOLED 2X, 120Hz, HDR10+, 2600 nits (peak)', '1856 x 2160 pixels', 'Android 14, One UI 6.1.1', 'Qualcomm SM8650-AC Snapdragon 8 Gen 3 (4 nm)', '50 MP, 10 MP, 12 MP', '4 MP (Under Display)', 'Fingerprint (side-mounted), accelerometer, gyro, proximity, compass, barometer', 'Li-Po 4400 mAh, non-removable', '25W wired, QC2.0, 50% in 30 min (advertised) 15W wireless 4.5W reverse wireless', 'USB Type-C 3.2, OTG', '239 grams', '153.5mm x 132.6mm x 5.6mm', '2025-08-29 10:58:24', '2025-08-29 10:58:24'),
(7, 'Huawei Nova 13', 'huawei-nova-13', 2, 2, 'thumbnails/OkyZJA0gDopJkDimMmolcVR7ZnL9fQIebpq2XRjt.jpg', 'အမိုက်စား 60MP Front Camera နဲ့ 50 MP Ultra Vision Camera, 8MP Ultra-Wide Macro Camera လေးကြောင့် Nova 13လေးကတော့ အမှတ်တရတိုင်းကို ကြည်လင်စွာ မှတ်တမ်းတင်ထားနိုင်စေမှာပါ။ 5000mAh Battery ကိုမှ 100W Super Charge လည်းပါသေးတာမလို့ အမြန်ဆုံးနည်းနဲ့အားသွင်းလို့ရစေမှာပါ။  6.7″ Screen Sizeကိုမှ ပါးပါးလျလျလေးမလို့ သုံးရတာအဆင်ပြေစေမှာပါ။', '1429000', 8, 'Nova 13', '6.7 inches, OLED, 1B colors, HDR, 120Hz', '1084 x 2412 pixels', 'HarmonyOS 4.2', 'Kirin 8000', '50 MP, 8 MP', '60 MP', 'Fingerprint (under display, optical), accelerometer, gyro, compass', '5000 mAh', '100W wired, 3-50% in 10 min 5W reverse wired', 'USB Type-C 2.0, OTG', '0.3 kg', '17 × 8 × 0.8 cm', '2025-09-02 05:52:32', '2025-09-15 10:25:05'),
(8, 'Samsung A26 (5G)', 'samsung-a26(5G)', 2, 1, 'thumbnails/g8I4gORmVLiK09jHvxViSUN4cqMTP6HIwnX6Cvjd.jpg', 'လူငယ်ဆန်ဆန်အရောင် တည်ငြိမ်တဲ့ Design နဲ့ Samsung A26 လေးကတော့ 6.7 inches Screen Size လေးနဲ့ Super AMOLED Display ကြောင့်လည်း တောက်ပတဲ့ရုပ်ထွက်လေးကို ခံစားရစေမှာပါ။ Main Camera 50 MP, 8 MP , 2 MP နဲ့ Selfie Camera 13 MP တို့ကြောင့် ပုံလေးတွေကို လှလှလေးရိုက်ကူးလို့ရမှာပါ။ Chipsetကိုတော့ Exynos 1380 (4 nm) ကိုသုံးပေးထားပါတယ်။5000mAh Battery ကို 25W Charging နဲ့ဆိုတော့ အားအဝင်မြန်ပြီး အသုံးလည်းခံဦးမှာပါ။', '1419000', 10, 'A 26 (5G)', '6.7 inches, Super AMOLED, 120Hz', '1080 x 2340 pixels', 'Android 15, up to 6 major Android upgrades, One UI 7', 'Exynos 1380 (5 nm)', '50 MP, 8 MP , 2 MP', '13 MP', 'Fingerprint (side-mounted), accelerometer, gyro, compass ,Virtual proximity sensing ,Circle to Search', '5000 mAh', '25W wired', 'USB Type-C 2.0, OTG', '0.2 kg', '17 × 8 × 0.8 cm', '2025-09-02 05:59:42', '2025-09-02 05:59:42'),
(9, 'Samsung A06 (5G)', 'samsung-a06', 2, 1, 'thumbnails/d6BobrEJJsvOg21kCAGOvpf9fXBC5SCdkP5zaylh.jpg', 'Classic ဆန်ဆန်နဲ့ အသစ်ထွက်ရှိလာတဲ့ Samsung ရဲ့ Galaxy A06 မှာ Mediatek Dimensity 6300 (6 nm) Soc နဲ့ PLS LCD Display ကို သုံးထားလို့ Daily Task တွေအတွက် အဆင်ပြေချောမွေ့နေမှာပါ။ 50 MP Main Camer‌a နဲ့ 8 MP Selfie Camera ကြောင့် ပုံရိပ်တွေကို ကြည်ကြည်လင်လင်ရိုက်ကူးနိုင်မယ့်အပြင် Battery Capacity ကလည်း 5000 mAh မို့လို့ တနေ့လုံးအသုံးခံနေမှာဖြစ်ပြီး Charging အတွက်လည်း 25W Fast Charging ကိုသုံးထားပါတယ်။', '609000', 10, 'Samsung A06 (5G)', '6.7 inches,PLS LCD, 90Hz', '720 x 1600 pixels', 'Android 15, up to 4 major Android upgrades, One UI 7', 'Mediatek Dimensity 6300 (6 nm)', '50 MP, 2 MP', '8 MP', 'Fingerprint (side-mounted), accelerometer, gyro, proximity, compass', '5000 mAh', '25W wired', 'USB Type-C 2.0', '189 g (6.67 oz)', '167.3 x 77.3 x 8 mm (6.59 x 3.04 x 0.31 in)', '2025-09-02 06:03:21', '2025-09-02 06:03:21'),
(10, 'Samsung A16 (LTE)', 'samsung-a16', 2, 1, 'thumbnails/sQ8vjXJhoAnJ8A92rPfjUc3yM1cbq44N9X7cPYOw.jpg', '6.7″ Super AMOLED Display လေးနဲ့ A16 လေးက ပါးပါးလျလျလေးနဲ့ဆိုတော့ Screenကျယ်ကျယ် ပေါ့ပေါ့ပါးပါးသုံးမယ့်သူတွေ အကြိုက်တွေ့စေမှာပါ။ Camera လေးတွေအနေနဲ့တော့ 50MP, 5MP, 2MP စတဲ့ Main Camera လေးတွေအပြင် 13MP Front Camera လည်းပါသေးတော့ အခိုက်တန့်တိုင်းကို အကောင်းဆုံးမှတ်တမ်းထင်ထားနိုင်စေမှာပါ။ Mediatek Dimensity 6300 (6 nm) Chipset ကြောင့် Daily Use ကို အဆင်ပြေပြေသုံးနိုင်စေမှာပါ။ 5000mAh Battery လေးကို 25W Charge နဲ့ အားပြန်သွင်းလို့ရတော့ စိတ်ကြိုက်သုံးရုံပါပဲ။', '865000', 10, 'A16 (LTE)', '6.7 inches, Super AMOLED, 90Hz', '1080 x 2340 pixels', 'Android 14, up to 6 major Android upgrades, One UI 6.1', 'Mediatek Helio G99 (6 nm)', '50 MP, 5 MP, 2 MP', '13 MP', 'Fingerprint (side-mounted), accelerometer, compass', '5000 mAh, non-removable', '25W wired', 'USB Type-C 2.0', '0.3 kg', '17 × 8 × 0.8 cm', '2025-09-02 06:07:32', '2025-09-02 06:07:32'),
(12, 'Samsung S25 Ultra', 'samsung-s25-ultra', 2, 1, 'thumbnails/2tsbwo3achjjlV3plID3rZsnhZYqDLTndPtZSbX5.jpg', '6.9″full rectangle နဲ့ S25 Ultra လေးမှာ SPen လေးပါပါတယ်နော်။Main camera ပိုင်းကိုတော့ 200MP, 10MP, 50MP, 50MPအစရှိတဲ့ ကင်မရာ 4လုံးနဲ့ဆိုတော့ portrait ပဲရိုက်မလား ရှယ်ကြည်တဲ့ရုပ်ထွက်တွေအပြင် Selfie Camera 12 MP နဲ့ 4K, 1080p videoလေးတွေကိုအေးဆေးရိုက်ရုံပါပဲ။IP68 dust tight and water resistant နဲ့ဆိုတော့ ရေစင် ရေစိုတာအတွက်လည်း သိပ်စိတ်ပူစရာမလိုတော့ပါဘူး။side button ကိုဖိပြီးသိချင်တာလေးကိုပြောပြီး Google မှာအလွယ်တကူရှာဖွေနိုင်မယ့်အပြင် Circle to Search featureမှာလည်း S Penလေးနဲ့ ရှာချင်တဲ့အရာလေးကိုဝိုင်းလိုက်တာနဲ့ သူနဲ့တူတာတွေကိုရှာပေးမှာဖြစ်ပါတယ်။ Chipsetကတော့ Qualcomm SM8750-AB Snapdragon 8 Elite (3 nm)ကိုသုံးထားပါတယ်။ Batteryကလည်း Li-Ion 5000 mAh ဆိုတော့ တစ်ရက်တာကို အေးအေးဆေးဆေး ဖြတ်သန်းရုံပဲနော်။', '6680000', 9, 'Samsung S25 Ultra', '6.9 inches, Dynamic LTPO AMOLED 2X, 120Hz, HDR10+, 2600 nits (peak)', '1440 x 3120 pixels', 'Android 15, up to 7 major Android upgrades, One UI 7', 'Qualcomm SM8750-AB Snapdragon 8 Elite (3 nm)', '200 MP , 10 MP ,50 MP, 50 MP', '12 MP', 'Fingerprint (under display, ultrasonic), accelerometer, gyro, proximity, compass, barometer Samsung DeX, Samsung Wireless DeX (desktop experience support) Ultra Wideband (UWB) support', 'Li-Ion 5000 mAh, non-removable', '45W wired, PD3.0, 65% in 30 min 15W wireless (Qi2 Ready) 4.5W reverse wireless', 'USB Type-C 3.2, DisplayPort 1.2, OTG', '218 g', '162.8 mm x 77.6 mm x 8.2 mm', '2025-09-02 06:19:40', '2025-09-11 20:01:09'),
(14, 'Huawei Nova Y73', 'huawei-nova-y73', 2, 2, 'thumbnails/GzohgQ5fDC2tsc6Bbb6uZKN7LynH1ZlZtbmV8ZBx.jpg', 'Dynamic Design အရောင်ငြိမ်ငြိမ်လေးနဲ့ Huawei ရဲ့ Nova Y73 ကတော့ 6.67 inches,IPS LCD, 90Hz, 1000 nits (peak) Display ဖြစ်လို့ screen ကျယ်ကျယ် သွက်သွက်လေးသုံးလို့ရစေမှာပါ။ Chipset ပိုင်းမှာလည်း Kirin 710A (14 nm) ကိုသုံးထားပေးလို့ Daily Use အတွက်အဆင်ပြေပါတယ်။ Main Camera 50 MP နဲ့ Selfie Camera 8 MP ကြောင့် ပုံရိပ်တွေကိုကြည်ကြည်လင်လင် ရိုက်ကူးနိုင်မယ့်အပြင် Battery ကလည်း  6620 mAh ကိုမှ 40W Fast Charging နဲ့ဆိုတော့ ခဏလေးအားသွင်းပြီး တစ်နေ့လုံးစိတ်ကြိုက်သုံးရုံပါပဲ။ ချွေးစို ရေစင်တာလောက်ကို စိတ်ပူစရာမလိုအောင် IP64 water resistant ကိုသုံးထားပေးပါတယ်။', '679000', 10, 'Nova Y73', '6.67 inches,IPS LCD, 90Hz, 1000 nits (peak)', '720 x 1604 pixels', 'Android 12, EMUI 12', 'Kirin 710A (14 nm)', '50 MP', '8 MP', 'Fingerprint (side-mounted), accelerometer, proximity, compass', '6620 mAh', '40W wired 5W reverse wired', 'USB Type-C 2.0, OTG', '0.2 kg', '17 × 8 × 0.8 cm', '2025-09-02 06:24:24', '2025-09-02 06:24:24'),
(16, 'Samsung Galaxy Z Flip 6 (5G)', 'samsung-galaxy-z-flip-6', 2, 1, 'thumbnails/PhfYcjWDH8e98vdgzEcGQD0cpM1mPaatr4mLBknI.jpg', 'Samsung ရဲ့ Flip ထဲမှာ နောက်ဆုံးထွက်ရှိထားတဲ့ Samsung Galaxy Z Flip 6 (5G) မှာ Chipset အနေနဲ့ Qualcomm SM8650-AC Snapdragon 8 Gen 3 (4 nm) ကို သုံးထားလို့ Powerful ဖြစ်နေမယ့်အပြင် Foldable Dynamic LTPO AMOLED 2X, 120Hz, HDR10+, 2600 nits (peak) Display ကလည်း နေရောင်အောက်မှာပါ စိုတောက်နေတဲ့ အရောင်ထွက်နဲ့ အသုံးပြုနိုင်မှာပါ။ 4000 mAh Battery ကို 25W Fast Charging နဲ့ အားပြန်ဖြည့်သုံးနိုင်ပြီး Camera ကိုလည်း 50 MP Main Camera နဲ့ 12 MP Selfie Camera ကိုသုံးထားလို့ ပုံထွက်တွေက ကြည်တောက်နေမှာပါ။', '2999000', 9, 'Galaxy Z Flip 6', '6.7 inches, Foldable Dynamic LTPO AMOLED 2X, 120Hz, HDR10+, 2600 nits (peak)', '1080 x 2640 pixels', 'Android 14, One UI 6.1.1', 'Qualcomm SM8650-AC Snapdragon 8 Gen 3 (4 nm)', '50 MP, 12 MP', '10 MP', 'Fingerprint (side-mounted), accelerometer, gyro, proximity, compass, barometer', '4000 mAh, non-removable', '25W wired, QC2.0, 50% in 30 min (advertised) 15W wireless 4.5W reverse wireles', 'USB Type-C 3.2, OTG', '0.3 kg', '17 × 9 × 3 cm', '2025-09-02 06:37:53', '2025-09-11 20:01:09'),
(17, 'Huawei Nova 12s', 'huawei-nova-12s', 2, 2, 'thumbnails/VDB988Apz1IHKA8ulSMuuXYXteEctm2qwgKx5Hqh.jpg', 'ဒီဇိုင်းဆန်းလေးနဲ့ Nova 12S လေးကတော့ ပါးပါးလျလျလေးနဲ့ 6.7″ 120Hz OLED display ဆိုတော့ screen ကျယ်ကျယ် resolutionကြည်ကြည်လေးကိုခံစားလို့ရစေမှာပါ။ Main cameraအနေနဲ့ 50MP (Vision camera) ရယ် 8MP (Ultra Wide Macro Camera) နဲ့ selfie camera ကို 60MP (Ultra Wide Portrait camera) လေးတွေကိုသုံးထားတာကြောင့် အမှတ်တရတွေကို ကြည်ကြည်လင်လင်လေးမှတ်တမ်းတင်လို့ရနိုင်မှာပါ။ Battery capacity 4500mAh ကိုမှ 66W SuperCharge Turbo လည်းရတော့ အားသွင်းချိန်ကိုလည်းအကြာကြီးစောင့်နေစရာမလိုပါဘူး။ Chipset ကိုတော့ Qualcomm SM7325 Snapdragon 778G 4G (6 nm) ကိုသုံးပေးထားပါတယ်။', '1359000', 10, 'Nova 12s', '6.7 inches, OLED, 1B colors, HDR, 120Hz', '1084 x 2412 pixels', 'EMUI 14, no Google Play Services', 'Qualcomm SM7325-AE Snapdragon 778G+ 5G (6 nm)', '50 MP, 8 MP', '60 MP', 'Fingerprint (under display, optical), accelerometer, gyro, compass, color spectrum', '4500 mAh, non-removable', '66W wired, 3-62% in 15 min, 3-100% in 30 min (advertised) Reverse wired', 'USB Type-C 2.0, OTG', '0.3 kg', '17 × 8 × 0.8 cm', '2025-09-02 06:40:26', '2025-09-02 06:40:26'),
(18, 'Huawei Pura 70 (5G)', 'huawei-pura-70', 2, 2, 'thumbnails/m4urHlwqPUYqiXatdlCCpua4hmQr1LFvB1UbTKSv.jpg', 'Ultra Speed Snapshot လိုမျိုး Feature တွေပါတဲ့ အမိုက်စား Camera နှင့် Super Durable Kunlun Glass 2nd Gen တို့လို အကြမ်းစား Material တွေနဲ့ထွက်ရှိလာတဲ့ Huawei Pura 70  မှာ Kirin 9000S1 Cpu ကို သုံးပေးထားပါတယ်။ LTPO OLED, 1B colors, HDR, 120Hz, 2500 nits (peak) Display ကလည်း နေရောင်အောက်မှာပါ အေးဆေးသုံးနိုင်မယ့်အပြင်ကိုမှ 4900mAh Battery ကို 66W Fast Charging နဲ့ အားပြန်ဖြည့်ပြီး သုံးနိုင်မှာဆိုတော့ အားရစရာပါပဲ။ 50 MP Main Camera နဲ့ 13 MP Selfie Camera ကြောင့် ပုံကောင်းကောင်းတွေထုတ်ပေးနိုင်မှာပါ ။', '2149000', 10, 'Pura 70', '6.6 inches,LTPO OLED, 1B colors, HDR, 120Hz, 2500 nits (peak)', '1256 x 2760 pixels', 'EMUI 14.2 (International), HarmonyOS 4.2 (China)', 'Kirin 9000S1', '50 MP, 12 MP, 13 MP', '13 MP', 'Fingerprint (under display, optical), accelerometer, proximity, gyro, compass, color spectrum', 'Li-Po 4900 mAh, non-removable', '66W wired 50W wireless 7.5W reverse wireless 5W reverse wired', 'USB Type-C 3.1, OTG, DisplayPort 1.2', '0.3 kg', '16 × 8 × 2 cm', '2025-09-02 06:42:23', '2025-09-02 06:42:23'),
(19, 'Huawei Nova 13 Pro', 'huawei-nova-13pro', 2, 2, 'thumbnails/sGcmt29Z0tS1mZMqDv0bDDZV3076oJRrh32kwRHX.jpg', 'ခေတ်ဆန်ဆန် ဒီဇိုင်းလေးကိုမှ ကြိုက်တဲ့သူအတွက်ဆို Screen Size 6.76 ” နဲ့ Huawei Nova 13 Pro လေးက အကြိုက်တွေ့စေမှာပါ။ Display ပိုင်းမှာလည်း LTPO OLED နဲ့ 120Hz ဆိုတော့  resolution ကြည်ကြည်လေးကိုမှ သုံးရတာသွက်နေမှာပါနော်။ Main Camera ကို 50MP , 12MP, 8MP သုံးထားပေးပြီး Selfie Camera  8MP နဲ့ဆိုတော့  အမှတ်တရတွေကို ကြည်ကြည်လင်လင်လေးမှတ်တမ်းတင်လို့ရနိုင်မှာပါ။ Battery capacity 5000mAh ကိုမှ 100W Fast Charging လည်းရတော့ အားသွင်းချိန်ကိုလည်းအကြာကြီးစောင့်မနေရတော့ဘူးပေါ့။ IP 65 နဲ့ဆိုတော့ တော်ရုံရေနည်းနည်းပါးပါးစင်တာလောက်ကို စိတ်ပူစရာမလိုတော့ပါဘူးနော်။', '1959000', 10, 'Nova 13 Pro', '6.76 inches, LTPO OLED, 1B colors, HDR, 120Hz', '1224 x 2776 pixels', 'HarmonyOS 4.2', 'Kirin 8000', '50 MP, 12 MP , 8 MP', '8 MP', 'Fingerprint (under display, optical), accelerometer, gyro, compass', '5000 mAh, non-removable', '100W wired, 3-50% in 9 min 5W reverse wired', 'USB Type-C 2.0, OTG', '0.3 kg', '17 × 8 × 0.8 cm', '2025-09-02 06:45:16', '2025-09-02 06:49:08'),
(20, 'Tecno Camon 40', 'tecno-camon-40', 2, 3, 'thumbnails/CQuOI9AqvF3TEwf6OTD7gvZyzQk3B9BSFyx38yxy.jpg', 'ခပ်ဆန်းဆန်း Design ကိုမှ Premium Vibe လေးနဲ့ Tecno Camon 40 မှာ 6.78 inches ကို သုံးပေးထားတာမလို့ Screen ခပ်ကြီးကြီးနဲ့ မိမိုက်နေမှာပါ။Mediatek Helio G100 Ultimate (6 nm) နဲ့မလို့ Daily Task တွေကို အထစ်အငေါ့မရှိ လုပ်ဆောင်နိုင်မယ့်အပြင် 5200 mAh ကိုမှ 45W Fast Charging နဲ့ဆိုတော့ စိတ်ကြိုက်သုံးရုံပါပဲ။ကြည်ကြည်လင်လင်အမှတ်တရတွေကို ဖန်တီးဖို့အတွက်လည်း 50Mp Main Camera နဲ့ Selfie Camera 32 Mp ကို သုံးပေးထားပါတယ်။', '899900', 10, 'Camon 40', '6.78 inches, AMOLED, 120Hz', '1080 x 2436 pixels', 'Android 15, up to 3 major Android upgrades, HIOS 15', 'Mediatek Helio G100 Ultimate (6 nm)', '50 MP, 8 MP', '32 MP', 'Fingerprint (under display, optical), accelerometer, gyro, proximity, compass, Circle to Search', '5200 mAh', '45W wired, 50% in 23 min, 100% in 43 min', 'USB Type-C 2.0, OTG', '0.8 kg', '20 × 5 × 10 cm', '2025-09-02 06:52:53', '2025-09-02 06:52:53'),
(21, 'Tecno Camon 40 Pro', 'tecno-camon-40pro', 2, 3, 'thumbnails/zDazHKjNYJ8Al0b3SgMNTlLo6rY6S56VChV0VTc8.jpg', 'ပါးပါးကျစ်ကျစ် Design ကိုမှ Premium Vibe လေးနဲ့ Tecno Camon 40 Pro မှာ 6.78 inches Curved AMOLED Display ကိုသုံးထားပေးပါတယ်။အမိုက်စား AI Features တွေအပြင် Mediatek Helio G100 Ultimate (6 nm) 120Hz Refresh Rate နဲ့မလို့ Daily Task တွေကို အထစ်အငေါ့မရှိ လုပ်ဆောင်နိုင်ဦးမှာပါ။ Main Camera 50 MP , 8 MP နဲ့ Selfie Camera 50 MP ဖြစ်လို့ ကြည်လင်တဲ့ပုံရိပ်တွေအပြင် ညအချိန်မှာတောင် မိမိုက်တဲ့ရိုက်ချက်တွေကို ဖမ်းယူနိုင်မှာပါ။IP68/IP69 dust tight and water resistant ကိုသုံးထားတဲ့အတွက် ရေစိုနေရင်တောင်စိတ်ပူစရာမလိုတော့ပါဘူး ။5200 mAh ကိုမှ 45W Fast Charging နဲ့ဆိုတော့ စိတ်ကြိုက်သုံးရုံပါပဲ။', '999900', 10, 'Camon 40 Pro', '6.78 inches, AMOLED, 120Hz', '1080 x 2436 pixels', 'Android 15, up to 3 major Android upgrades, HIOS 15', 'Mediatek Helio G100 Ultimate (6 nm)', '50 MP, 8 MP', '50 MP', 'Fingerprint (under display, optical), accelerometer, gyro, proximity, compass,Circle to Search', '5200 mAh', '45W wired, 50% in 23 min, 100% in 43 min', 'USB Type-C 2.0, OTG', '0.8 kg', '20 × 5 × 10 cm', '2025-09-02 06:55:48', '2025-09-02 06:55:48'),
(22, 'Tecno Camon 40 Pro (5G)', 'tecno-camon-40pro(5G)', 2, 3, 'thumbnails/oMBITlbhf1Flrlhm94i4rRk9Ty4Lgqh7DgtDPsVY.jpg', 'ပါးပါးကျစ်ကျစ် Design ကိုမှ Premium Vibe လေးနဲ့ Tecno Camon 40 Pro မှာ 6.78 inches Curved AMOLED Display ကိုသုံးထားပေးပါတယ်။အမိုက်စား AI Features တွေအပြင် Mediatek Dimensity 7300 (4 nm) 144Hz Refresh Rate နဲ့မလို့ Daily Task တွေကို အထစ်အငေါ့မရှိ လုပ်ဆောင်နိုင်ဦးမှာပါ။ Main Camera 50 MP , 8 MP နဲ့ Selfie Camera 50 MP ဖြစ်လို့ ကြည်လင်တဲ့ပုံရိပ်တွေအပြင် ညအချိန်မှာတောင် မိမိုက်တဲ့ရိုက်ချက်တွေကို ဖမ်းယူနိုင်မှာပါ။IP68/IP69 dust tight and water resistant ကိုသုံးထားတဲ့အတွက် ရေစိုနေရင်တောင်စိတ်ပူစရာမလိုတော့ပါဘူး ။5200 mAh ကိုမှ 45W Fast Charging နဲ့ဆိုတော့ စိတ်ကြိုက်သုံးရုံပါပဲ။', '1249900', 10, 'Camon 40 Pro (5G)', '6.78 inches,AMOLED, 144Hz', '1080 x 2436 pixels', 'Android 15, up to 3 major Android upgrades, HIOS 15', 'Mediatek Dimensity 7300 (4 nm)', '50 MP, 8 MP', '50 MP', 'Fingerprint (under display, optical), accelerometer, gyro, proximity, compass , Circle to Search', '5200 mAh', '45W wired, 50% in 23 min, 100% in 43 min', 'USB Type-C 2.0, OTG', '0.2 kg', '15 × 10 × 10 cm', '2025-09-02 06:59:13', '2025-09-02 06:59:13'),
(23, 'Tecno Pova 7', 'tecno-pova-7', 2, 3, 'thumbnails/7w3WOBaOdgXlK90e90upU1Frc4iiJDgVBZaGp1H0.jpg', 'စွဲမက်ဖွယ်အရောင်ဒီဇိုင်းနဲ့ Tecno Pova 7 လေးကတော့ 6.78 inches Display , 120Hz လည်း Support ပေးသေးတာမလို့ စိုပြေချောမွေ့တဲ့ ရုပ်ထွက်တွေကို ခံစားရစေမှာပါ။ MediaTek Helio G100 Ultimate ကိုသုံးထားလို့ Daily Task တွေကို အထစ်အငေါ့မရှိလုပ်ဆောင်နိုင်ဦးမှာပါနော်။ Camera ပိုင်းကိုလည်း Main Camera 108 MP,2 MP နဲ့ Selfie Camera 8 MP ကိုသုံးထားပေးပါတယ်။ 7000mAh Battery ကိုမှ 45W Flash Charge နဲ့ဆိုတော့ စိတ်ကြိုက်သုံးခနလေးအားသွင်းလိုက်ရုံပါပဲ။', '559900', 10, 'Pova 7 (4G)', '6.78 inches,LCD, 120Hz FHD+', '1080 x 2460 pixels', 'Android 15', 'MediaTek Helio G100 Ultimate', '108 MP, 2 MP', '8 MP', 'Fingerprint (side mounted), accelerometer, proximity, gyro, compass', '7000 mAh', '45W wired', 'Type-C', '0.3 kg', '17 × 8 × 9 cm', '2025-09-02 07:01:55', '2025-09-02 07:01:55'),
(24, 'Vivo V50 (5G)', 'vivo-v50(5G)', 2, 4, 'thumbnails/b8SyYtS1IlBEwysSjBAfLoGUTC2AIciYDxODW7Mf.jpg', 'အမိုက်စားရိုက်ချက်တွေကို အကြမ်းစားဖန်တီးလို့ရမယ့် V50 လေးတော့ 50MP ZEISS Portrait Camera နဲ့ 50MP (Wide) ရယ် 50MP (119˚ Ultrawide) Main Camera တွေကြောင့် ကြည်လင်ပြတ်သားတဲ့ပုံတွေကို ရှယ်ပလန်နဲ့ရိုက်လို့ရမယ့်စေမှာပါ။ ကြာရှည်ခံတဲ့ 6000mAh Battery ကို 90W Flash Charge နဲ့ဆိုတော့ အခုအားသွင်း အခုအားပြည့်စေဦးမှာပါ။ Chipset အနေနဲ့ကိုတော့ Qualcomm  Snapdragon 7 Gen 3ကိုသုံးပေးထားလို့ ခပ်သွက်သွက် Performance ကို ခံစားရစေမှာပါ။ 6.77″ Screen Size ကျော့ရှင်းတဲ့ဒီဇိုင်းလေးကိုမှ IP68 & IP69 Dust & Water Resistance နဲ့ဆိုတော့ Underwater Vlog ရိုက်မယ်ဆိုလည်း အိုကေပါပဲ။', '2199800', 10, 'V50 (5G)', '6.77 inches, AMOLED, HDR10+, 120Hz, 1300 nits (HBM), 4500 nits (peak)', '1080 x 2392 pixels1080 x 2392 pixels', 'Android 15, up to 3 major Android upgrades, Funtouch 15', 'Snapdragon 7 Gen 3 (4 nm)', '50 MP, 50 MP', '50 MP', 'Fingerprint (under display, optical), accelerometer, gyro, proximity, compass', 'Si/C 6000 mAh', '90W wired, PD Reverse wired', 'USB Type-C 2.0, OTG', '0.3 kg', '17 × 8 × 0.8 cm', '2025-09-02 07:04:43', '2025-09-02 07:04:43'),
(25, 'Vivo V40 (5G)', 'vivo-v40(5G)', 2, 4, 'thumbnails/ktwNxClMffhWB6lfWF2QjGNopm3AUajvmLARxm6N.jpg', 'သွားတဲ့နေရာလေးတွေကို အမှတ်တရအနေနဲ့မှတ်တမ်းတင်ထားတတ်တဲ့သူတွေ ဖုန်းဝယ်ဖို့စဉ်းစားနေတယ်ဆိုရင် ZEISS Camera လေးပါတဲ့ V40 လေးက အကြိုက်တွေ့ကြစေမှာပါ။ 50MP (ZEISS Ultra Wide-Angle Camera) 50MP (ZEISS OIS Main Camera) စတဲ့ Main Cameraလေး2ခုရယ် 50MP (ZEISS Group Selfie Camera) စတဲ့ Selfie Camera လေးရယ်ကြောင့် ဖုန်းတစ်လုံးရှိရုံနဲ့ Professionalဆန်ဆန် အမိုက်စားပုံတွေကိုရိုက်လို့ရစေမှာပါ။ Chipset ကိုတော့ Qualcomm SM7550-AB Snapdragon 7 Gen 3 (4 nm)ကိုသုံးပေးထားပါတယ်။ Battery ကို Li-Ion 5500 mAh Battery Capacityကို 80W Fast Chargeလည်းရပါသေးတယ်။  6.78″ Screen Size ရှိပြီး ပါးပါးလေးနဲ့ တည်တည်ငြိမ်ငြိမ်ဒီဇိုင်းလေးမလို့ အမြင်အေးပြီးတော့ IP68 Water & Dust Resistance လည်းပါတော့ ရောက်လေရာမှာ အေးဆေးဓာတ်ဖမ်းရုံပါပဲ။', '1899800', 10, 'V40 (5G)', '6.78 inches,AMOLED, HDR10+, 120Hz, 4500 nits (peak)', '1260 x 2800 pixels', 'Android 14, Funtouch 14', 'Qualcomm SM7550-AB Snapdragon 7 Gen 3 (4 nm)', '50 MP, 50 MP', '50 MP', 'Fingerprint (under display, optical), accelerometer, gyro, proximity, compass', 'Li-Ion 5500 mAh, non-removable', '80W wired, PD , Reverse wired', 'USB Type-C 2.0, OTG', '0.4 kg', '20 × 10 × 8 cm', '2025-09-02 07:06:50', '2025-09-02 07:06:50'),
(26, 'Vivo V50 Lite', 'vivo-v50-lite', 2, 4, 'thumbnails/mawOzrayjimtslMx1qNBXiGEmmqkmhGzoextdkWS.jpg', 'ရိုးရိုးရှင်းရှင်းပါးပါးကျစ်လျစ်ဒီဇိုင်းလေးနဲ့ Vivo V50 Lite လေးကတော့ 6.77 inches Screen Size AMOLED Display နဲ့ဆိုတော့ Screen ကျယ်တာကြိုက်တဲ့သူတွေအတွက် အဆင်ပြေစေမှာပါ။Chipset အနေနဲ့ကိုတော့ Qualcomm SM6225 Snapdragon 685 (6 nm)ကိုသုံးပေးထားလို့ ခပ်သွက်သွက် Performance ကို ခံစားရစေမှာပါ။ Main Camera ကို 50MP, 2MP ကင်မရာတွေအပြင်  Selfie Camera ကိုလည်း 32MP သုံးပေးထားတာမလို့ ပုံလှလှလေးတွေကို စိတ်ကြိုက်ရိုက်နိုင်စေမှာပါ။IP65 dust tight and water resistant ဖြစ်လို့ တော်ရုံရေစင်တာလောက်ကို စိတ်ပူစရာမလိုတော့ပါဘူး။6500mAh Battery ကို 90W Flash Charge နဲ့ဆိုတော့ အဝသုံးရင်တောင် ခနလေးနဲ့အားပြန်ပြည့်စေမှာပါ။', '1299800', 10, 'V50 Lite', '6.77 inches,AMOLED, 120Hz, 1300 nits (HBM), 1800 nits (peak)', '1080 x 2392 pixels', 'Android 15, Funtouch 15', 'Qualcomm SM6225 Snapdragon 685 (6 nm)', '50 MP, 2 MP', '32 MP', 'Fingerprint (under display, optical), accelerometer, gyro, proximity, compass,Circle to Search', 'Li-Ion 6500 mAh', '90W wired, 50% in 27 min, 100% in 58 min', 'USB Type-C 2.0, OTG', '0.3 kg', '17 × 8 × 0.8 cm', '2025-09-02 07:09:13', '2025-09-02 07:09:13'),
(27, 'Oppo Reno 14 Pro (5G)', 'oppo-reno-14-pro', 2, 5, 'thumbnails/SIGHT5zEOYY4DhQj9xrSwnTYHjbzfni7oroj6UtU.jpg', 'ဆန်းသစ်တဲ့ 𝐈𝐫𝐢𝐝𝐞𝐬𝐜𝐞𝐧𝐭 𝐌𝐞𝐫𝐦𝐚𝐢𝐝 𝐃𝐞𝐬𝐢𝐠𝐧 နဲ့ Oppo Reno 14 Pro မှာ 6.83 inches, AMOLED, 1B colors, 120Hz Display ဖြစ်လို့ ကြည်လင်တဲ့ရုပ်ထွက်အပြင် သုံးရတာသွက်နေမှာပါနော်။ အသွက်လက်ဆုံး Performance တွေအသုံးပြုဖို့အတွက် Mediatek Dimensity 8450 (4 nm) Chipset ကိုသုံးထားပေးပါတယ်။ Main Camera Triple 50 MP နဲ့ Selfie Camera 50 MPရယ် အကြမ်းစား 𝐀𝐈 𝐂𝐚𝐦𝐞𝐫𝐚 တွေကြောင့် ပုံရိပ်တွေကို အလှပဆုံးဖမ်းယူနိုင်ဦးမှာပါ။ Battery Capacity 6200 mAh ကိုမှ 80W Charging နဲ့မို့လို့ ခဏပဲအားသွင်းပြီး အကြာကြီးအသုံးခံနေမှာပါနော်။တော်ရုံရေစင် ရေစိုတာလောက်ကို စိတ်ပူစရာမလိုအောင် dust/water resistant မှာ IP69 ထိသုံးထားပေးပါတယ်။', '2999900', 10, 'Reno 14 Pro (5G)', '6.83 inches,AMOLED, 1B colors, 120Hz, 3840Hz PWM, HDR10+, 600 nits (typ), 1200 nits (HBM)', '1272 x 2800 pixels', 'Android 15, ColorOS 15', 'Mediatek Dimensity 8450 (4 nm)', '50 MP, 50 MP , 50 MP', '50 MP', 'Fingerprint (under display, optical), accelerometer, gyro, proximity, compass', '6200 mAh', '80W wired, 13.5W PD, 33W UFCS, 33W PPS 50W wireless Reverse wired', 'USB Type-C 2.0, OTG', '0.3 kg', '15 × 10 × 10 cm', '2025-09-02 07:11:45', '2025-09-02 07:11:45'),
(28, 'Oppo Reno 14F (5G)', 'oppo-reno-14f(5G)', 2, 5, 'thumbnails/SsTdaLZKi2PjlYhdf2sTuXAVKxsKTD3lxVarjYwJ.jpg', 'Elegance Design နဲ့ Oppo Reno 14F မှာ 6.57″ AMOLED,120Hz Display ဖြစ်လို့ ရုပ်ထွက်ပိုင်းစိုပြေပြီးသုံးရတာသွက်နေစေမှာပါ။ Chipset ပိုင်းမှာလည်း Qualcomm SM6450 Snapdragon 6 Gen 1 (4 nm) ကိုသုံးထားပေးတဲ့အတွက် ခပ်မိုက်မိုက် Performance ကိုခံစားရစေမှာပါ။ Main Camera 50 MP , 8 MP , 2 MP နဲ့ selfie Camera 32 MP ဆိုတော့ ရိုက်ချက်တိုင်း ကြည်လင်အထာကျနေမှာပါနော်။ 6000mAh Battery ကိုမှ 45W Fast Charging နဲ့မို့လို့ ခဏပဲအားသွင်းပြီး အကြာကြီးအသုံးခံနေမှာပါနော်။ IP69 dust/water resistant နဲ့ဆိုတော့ တော်ရုံရေစိုတာလောက်ကို စိတ်ပူစရာမလိုတော့ပါဘူး။', '1549900', 10, 'Reno 14F (5G)', '6.57 inches,AMOLED, 1B colors, 120Hz, 600 nits (typ), 1400 nits (HBM)', '1080 x 2372 Pixels', 'Android 15, ColorOS 15', 'Qualcomm SM6450 Snapdragon 6 Gen 1 (4 nm)', '50 MP, 8 MP , 2 MP', '32 MP', 'Fingerprint (under display, optical), accelerometer, gyro, proximity, compass', '6000 mAh', '45W wired, PD2, QC2.0, 44W PPS Reverse wired', 'USB Type-C 2.0, OTG', '180 g', '158.1 mm, Width: 73.8 mm, and Thickness: 7.7 mm', '2025-09-02 07:15:36', '2025-09-02 07:15:36'),
(29, 'Oppo A60', 'oppo-a60', 2, 5, 'thumbnails/TwLmg8zJnZV5LDKIHnAoMjW6Sf9YVmuke8Uf5AvN.jpg', 'ပေါ့”ပါး” Body လေးနဲ့ အကြမ်းလည်းခံတဲ့ Oppo A60 ကတော့ 6.67 inches, IPS LCD, 90Hz, 950 nits (peak) Display ကြောင့်မို့ ရုပ်ရှင်ကြည့် Game ဆော့အိုခေပါတယ်။ Qualcomm SM6225 Snapdragon 680 4G (6 nm) ကလည်း Daily Use အတွက်ကြန့်ကြာမှု့မရှိသလောက်ပါပဲ။  Main Camera အနေနဲ့ 50 MP နဲ့ Selfie Camera 8 MP ကိုသုံးပေးထားလို့ ပုံတွေရိုက်တဲ့အခါလည်း ကြည်လင်နေမှာပါ။ 5000 mAh Capacity Battery ကို 45W Fast Charging နဲ့ အားသွင်းပြီးသုံးရတာမို့ Charging Time နည်းနည်းနဲ့ ကြာကြာလေးသုံးလို့ရပြီပေါ့။', '839900', 9, 'A60', '6.67 inches, IPS LCD, 90Hz, 950 nits (peak)', '720 x 1604 pixels', 'Android 14, ColorOS 14', 'Qualcomm SM6225 Snapdragon 680 4G (6 nm)', '50 MP, 2 MP', '8 MP', 'Fingerprint (side-mounted), accelerometer, proximity, compass', '5000 mAh, non-removable', '45W wired, 50% in 30 min (advertised)', 'USB Type-C 2.0, OTG', '0.3 kg', '17 × 8 × 2 cm', '2025-09-02 07:18:25', '2025-09-06 11:28:01'),
(30, 'Realme 14 (5G)', 'realme-14', 2, 6, 'thumbnails/8tcaZhrZfWZqUpL1mUQ1YAQ2Cj82tGZc0tZZdoZb.jpg', 'မြန်ဆန်သွက်လက်ပြီး သေသပ်တဲ့ Design နဲ့ Realme 14 လေးကတော့ 6.67 inches,AMOLED Esports Display ကိုသုံးထားပေးတဲ့အတွက် ကြည်တောက်ရှင်းခံစားမှုကိုရစေမှာပါ။ Chipset ပိုင်းမှာလည်း Qualcomm Snapdragon 6 Gen 4 (4 nm) နဲ့ဆိုတော့ Daliy Use ကိုပေါ့ပေါ့ပါးပါးသုံးလို့ရတဲ့အပြင် Gaming ပိုင်းမှာပါ အကြိုက်တွေ့စေမှာပါ။ Main Camera 50 MP, Selfie Camera 16 MP ဖြစ်လို့ အမှတ်တရတိုင်းကို ကြည်လင်ပြတ်သားစွာ မှတ်တမ်းတင်ရုံပါပဲ။ Battery 6000 mAh ဖြစ်လို့ တစ်နေ့လုံးအေးဆေးသုံးလို့ရမယ့်အပြင်  Bionic Cooling System နဲ့ဆိုတော့ Game ဆော့ချိန် Heat အလွန်အကျွံတက်မှာကို စိတ်ပူစရာမလိုတော့ပါဘူး။ IP 68/IP69 dust tight and water resistant မလို့ တော်ရုံရေစိုတာလောက်ကို အေးဆေးဖြတ်သန်းရုံပါပဲနော်။', '1399900', 0, 'Realme 14 (5G)', '6.67 inches,AMOLED, 120Hz, 2000 nits (peak)', '1080 x 2400 pixels', 'Android 15, Realme UI 6.0', 'Qualcomm Snapdragon 6 Gen 4 (4 nm)', '50 MP', '16 MP', 'Fingerprint (under display, optical), accelerometer, gyro, proximity, compass', 'Si/C Li-Ion 6000 mAh', '45W wired, 50% in 30 min Bypass charging', 'USB Type-C', '196g', 'Length: 163.15mm Width: 75.65mm Depth: 7.97mm', '2025-09-02 07:22:25', '2025-09-06 11:28:01'),
(31, 'Realme 14 Pro', 'realme-14-pro', 2, 6, 'thumbnails/iAERo95UXg9XwdY7qyQRuX7ZDXBzG0iAW7VxcV0O.jpg', 'အမြင်အေးစေမယ့်အလှလေး 14 Pro ကတော့ 120Hz Refresh Rate, 6.77″ Screen Size နဲ့မလို့ Screen ကြီးတာကြိုက်သူတွေအဆင်ပြေစေမှာပါ။ Camera ပိုင်းမှာလည်း Main Camera ကို 50MP Sony OIS Camera နဲ့ 16MP Selfie Camera တို့ကိုသုံးထားလို့ အမိုက်စားပုံတွေကို ရိုက်ကူးလို့ရစေမှာပါ။ Mediatek Dimensity 7300 Energy (4 nm) Chipset ကြောင့် Performance မသွက်မှာပူစရာမလိုပါဘူး။ 6000mAh Battery ကို 45W Charging နဲ့ဆိုတော့ တစ်ဝကြီးသုံးလို့ရစေမှာပါ။', '1999900', 10, 'Realme 14 Pro', '6.77 inches, OLED, 1B colors, 120Hz, 1400 nits (HBM), 4500 nits (peak)', '1080 x 2392 pixels', 'Android 15, Realme UI 6.0', 'Mediatek Dimensity 7300 Energy (4 nm)', '50 MP, 2 MP', '16 MP', 'Fingerprint (under display, optical), accelerometer, gyro, proximity, compass', '6000 mAh', '45W wired, 50% in 36 min', 'USB Type-C 2.0', '0.2 kg', '17 × 8 × 0.8 cm', '2025-09-08 10:56:08', '2025-09-08 10:56:08'),
(32, 'Realme 14T (5G)', 'realme-14-t', 2, 6, 'thumbnails/yhTRC3wJw2d0cz9GDeG870WNhIMShFT5YSG14YC6.jpg', 'အမိုက်စား AMOLED Display နဲ့ထွက်ရှိလာတဲ့ 14T လေးကတော့ IP69 Dust & Water Resistance တွေပါတော့ သာမာန်ရေစိုတာလောက်ကို ရင်ခုန်မှာမဟုတ်ပါဘူး။ 6000mAh Battery Capacity ကိုမှ 45W Fast Charge နဲ့ဆိုတော့ အားအမြန်ပြည့်စေဦးမှာပါ။ 50MP, 2MP Main Camera နဲ့ 16MP Selfie Camera တို့ကြောင့် ရုပ်ထွက်မလှမှာလည်း စိုးရိမ်စရာမလိုပါဘူး။ Mediatek Dimensity 6300 (6 nm) Chipset ကြောင့်မလို့ Performance ပိုင်းမှာလည်း အိုကေပါပဲ။', '1099900', 10, 'Realme 14T (5G)', '6.67 inches, AMOLED, 120Hz, 2100 nits (peak)', '1080 x 2400 pixels', 'Android 15, Realme UI 6.0', 'Mediatek Dimensity 6300 (6 nm)', '50 MP, 2 MP', '16 MP', 'Fingerprint (under display, optical), accelerometer, gyro, proximity, compass', '6000 mAh', '45W wired, 50% in 30 min', 'Type-C', '0.2 kg', '17 × 8 × 0.9 cm', '2025-09-08 10:59:00', '2025-09-08 10:59:00'),
(33, 'Honor 200 (5G)', 'honor-200', 2, 7, 'thumbnails/VdEhb3iq1nJRuXGT9oSxpKeVk7Z0AZJzBQOydEYj.jpg', 'Studio Level Portrait Camera နဲ့ အကြမ်းစားပုံရိပ်တွေကြောင့် Portrait လို့တင်စားခံထားရတဲ့ Honor 200(5G) မှာ 50 MP Main Camera ကို Honor AI Portrait Engine နဲ့ တွဲသုံးထားလို့ ပုံထွက် Quality က Amazing  ပါပဲ။ Chipset ကိုလည်း Qualcomm SM7550-AB Snapdragon 7 Gen 3 (4 nm) ကို သုံးထားပြီး OLED, 1B colors, 120Hz, HDR, 4000 nits (peak) နဲ့မို့ Gaming ရော Social Media ပိုင်းအတွက်ပါလုံလောက်တဲ့ Performance နဲ့ Display Panel ဖြစ်နေမှာပါ။ 5200 mAh Battery ကိုလည်း 100W Fast Charging နဲ့အားပြန်ဖြည့်ပြီးသုံးနိုင်မှာပါ။', '1899000', 10, 'Honor 200', '6.7 inches, OLED, 1B colors, 120Hz, HDR, 4000 nits (peak)', '1200 x 2664 pixels', 'Android 14, MagicOS 8', 'Qualcomm SM7550-AB Snapdragon 7 Gen 3 (4 nm)', '50 MP, 50 MP, 12 MP', '50 MP', 'Fingerprint (under display, optical), accelerometer, gyro, compass, ultrasound proximity', 'Si/C 5200 mAh, non-removable', '100W wired, 57% in 15 min (advertised)', 'USB Type-C 2.0, OTG', '0.3 kg', '18 × 9 × 3 cm', '2025-09-08 11:02:16', '2025-09-08 11:02:16'),
(34, 'Honor 400 Pro (5G)', 'honor-400-Pro', 2, 7, 'thumbnails/zExoxwePUFEw3jZNG3nc27qZXBRg2yg0EJyIo2tH.jpg', 'တည်ငြိမ်တဲ့ Color လေးနဲ့ Premium ဆန်တဲ့ Honor 400 Pro လေးက 6.7″ Screen Size AMOLED Display လေးဆိုတော့ Screenကျယ်ကျယ်လေးနဲ့ သုံးရတာအဆင်ပြေစေမှာပါ။ 200MP Ultra-clear AI Main Camera, 12MP Ultara Wide Camera, 50MP Telephoto Camera နဲ့ 50MP Protrati Selfie Camera လေးတို့ကြောင့် ကြည်လင်တဲ့ရုပ်ထွက်ကို ရိုက်ကူးလို့ရစေမှာပါ။ 6000mAh Battery Capacity နဲ့ 100W SuperCharge Charging တို့ကြောင့် အားကုန်သွားလည်း ခနလေးနဲ့အားပြန်ပြည့်စေမှာပါ။ Snapdragon 8 Gen 3 ‌Chipset ကြောင့် Performance မကောင်းမှာ စိုးရိမ်စရာမလိုပါဘူး။ IP68 & IP69 Water Resistance ကြောင့် တော်ရုံရေစိုတာ ရေစင်တာတွေအတွက် အေးဆေးပါပဲ။', '2499000', 10, 'Honor 400 Pro', '6.7 inches, AMOLED, 1B colors, 120Hz, 3840Hz PWM, HDR Vivid, 5000 nits (peak)', '1280 x 2800 pixels', 'Android 15, up to 6 major Android upgrades, MagicOS 9', 'Snapdragon 8 Gen 3', '200 MP, 50 MP, 12 MP', '50 MP', 'Fingerprint (under display, optical), accelerometer, compass, proximity (ultrasonic)', '6000 mAh', '100W', 'USB Type-C 2.0, OTG', '0.3 kg', '17 × 8 × 0.9 cm', '2025-09-08 11:04:45', '2025-09-08 11:04:45'),
(36, 'Xiaomi 15 Ultra (5G) (Official)', 'xiaomi-15-ultra', 2, 8, 'thumbnails/D3aNMWshqgpYga4EFTvBO8zem9hAmqQJbHBXxjhW.jpg', 'အကြမ်းစားကင်မရာ အမိုက်စားဒီဇိုင်းနဲ့ 15 Ultra လေးကတော့ 50MP (Wide), 50MP (Telephoto), 50MP (Ultrawide), 200MP (Periscope Telephoto) တွေနဲ့ 32MP Selfie Camera ကြောင့် ပေါ့ပေါ့ပါးပါးဓာတ်ပဲဖမ်းမလား Vlogပဲရိုက်မလား အိုကေစေမှာပါ။ 6.73″ LTPO Display ကြောင့် ရုပ်ထွက်မကြည်မှာပူစရာမလိုပါဘူး။ Qualcomm SM8750-AB Snapdragon 8 Elite (3 nm) Chipset ကြောင့် ခပ်သွက်သွက် Performance ကိုခံစားရစေမှာပါ။ ကြာရှည်ခံတဲ့ 5410mAh Battery ကို 90W Hyper Charge နဲ့ 80W Wireless Super Charge တို့ကြောင့် ခနလေးပဲအားသွင်းရင်တောင် အားပြည့်နေစေမှာပါ။', '4990000', 10, '15 Ultra', '6.73 inches, LTPO AMOLED, 68B colors, 120Hz, Dolby Vision, HDR10+, HDR Vivid, 3200 nits (peak)', '1440 x 3200 pixels', 'Android 15, up to 4 major Android upgrades, HyperOS 2', 'Qualcomm SM8750-AB Snapdragon 8 Elite (3 nm)', '50 MP, 50 MP, 50 Mp, 200MP', '32 MP', 'Fingerprint (under display, ultrasonic), accelerometer, proximity, gyro, compass, barometer', 'Si/C Li-Ion 5410 mAh', '90W wired, PD3.0, QC3+ 80W wireless 10W reverse wireless', 'USB Type-C 3.2 Gen 2, DisplayPort, OTG', '0.3 kg', '17 × 8 × 0.95 cm', '2025-09-08 11:09:57', '2025-09-08 11:09:57'),
(37, 'Redmi Note 14 Pro Plus (5G) (Official)', 'redmi-note-14-pro-plus', 2, 8, 'thumbnails/Wtsk2CVHqs5YCta8Mb0KhNOwnwZuqhiyKvChZ2PR.jpg', 'ပြိုင်ပွဲတိုင်းကို နိုင်ပွဲထပ်အောင်ကူညီပေးနိုင်တဲ့ Snapdragon 7s Gen 3 Chip နဲ့ ကြည့်ရတာကို အရသာရှိ‌နေတဲ့  6.67 inches AMOLED Display တို့အပြင် အမှတ်တရတိုင်းကို မှတ်မှတ်ရရ ရိုက်ကူးနိုင်တဲ့ 200 MP (Wide), 8 MP (Ultra wide), 2 MP (Macro)Main Camera နဲ့ 20 MP (Wide) Selfie Camera တို့လည်းပါဝင်ပါသေးတယ်။ 5110 mAh Battery နဲ့ အမြန်အားဖြည့်ပေးနိုင်တဲ့ 120W Fast Charging ကြောင့်တစ်နေကုန် အကြိုက်သုံးအေးဆေးသုံးနိုင်ပါတယ်။ တော်ရုံရေစိုတာလောက်ကို စိတ်ပူစရာမလိုအောင် IP68 dust/water resistant ကိုသုံးထားပေးပါတယ်။', '1749000', 10, 'Note 14 Pro Plus', '6.67 inches, AMOLED, 68B colors, 120Hz, HDR10+, Dolby Vision, 3000 nits (peak)', '1220 x 2712 pixels', 'Android 14, up to 3 major Android upgrades, HyperOS', 'Qualcomm SM7635 Snapdragon 7s Gen 3 (4 nm)', '200 MP, 8 MP , 2 MP', '20 MP', 'Fingerprint (under display, optical), accelerometer, gyro, compass, proximity', '5110 mAh, non-removable', '120W wired', 'USB Type-C 2.0, OTG', '0.4 kg', '20 × 10 × 8 cm', '2025-09-08 11:12:18', '2025-09-08 11:12:18'),
(38, 'Redmi Note 14 Pro (5G) (Official)', 'Redmi-note-14-pro', 2, 8, 'thumbnails/1U6g8YmHzxHqi81S8hZyUQHjQhPAy7GHAjgS6QeY.jpg', 'ရုပ်ထွက်ပိုင်းအရမ်းမိုက်ပြီး အလွင့်စား Features တွေပါဝင်တဲ့ Redmi Note 14 Pro လေးမှာ 6.67 inches ရှိတဲ့ AMOLED Curved Display ကို အသုံးပြုပေးထားတဲ့အတွက် စိုပြေတောက်ပတဲ့ ရုပ်ထွက်တွေကိုခံစားရမှာပါ။Mediatek Dimensity 7300 Ultra (4 nm) Chipset သုံးထားပေးတဲ့အတွက် Performance ပိုင်းမှာလည်း လုံးဝမိမိုက်နေဦးမှာပါ။ ကြည်လင်ပြတ်သားတဲ့ Main Camera 200 MP ,8 MP (ultrawide),2 MP (macro) နဲ့ Selfie Camera 20 MP ဆိုတော့ အမှတ်တရတိုင်းကို ကောင်းမွန်တဲ့ရုပ်ထွက်နဲ့မှတ်တမ်းတင်နိုင်ဦးမှာပါ။IP68 dust/water resistant နဲ့ဆိုတော့ ရေစင် တော်ရုံရေစိုတာလောက်ကို အေးဆေးလေးပါပဲ။5110 mAh Battery ကိုမှ 45W Fast Charging နဲ့ဆိုတော့ အားသွင်းချိန်ကြာမှာလည်း စိတ်ပူစရာမလိုတော့ပါဘူးနော်။', '1219000', 9, 'Note 14 Pro (5G) (Official)', '6.67 inches,AMOLED, 68B colors, 120Hz, HDR10+, Dolby Vision, 3000 nits (peak)', '1220 x 2712 pixels', 'Android 14, up to 3 major Android upgrades, HyperOS', 'Mediatek Dimensity 7300 Ultra (4 nm)', '200 MP, 8 MP , 2 MP', '20 MP', 'Fingerprint (under display, optical), accelerometer, gyro, compass, proximity', '5110 mAh, non-removable', '45W wired, PD', 'USB Type-C 2.0, OTG', '0.4 kg', '20 × 10 × 8 cm', '2025-09-08 11:14:56', '2025-09-11 23:56:08'),
(39, 'Honor Magic 6 Pro', 'honor-magic-6-pro', 2, 7, 'thumbnails/hidjGF2OzoPOPAVocSTQZnsqB0csvYixHAWM9CQg.jpg', 'ပုံရိုက်ရင် ရုပ်ထွက်ကောင်းမှကြိုက်တဲ့သူတွေအတွက် magic ဆန်တဲ့ ကင်မရာတွေရယ် အကြမ်းဆုံး display ရယ်ကိုသုံးပေးထားတဲ့ အမိုက်စား Magic 6 Pro လေးရှိပါတယ်။ 6.80″ screen လေးရယ် LTPO OLED display ရယ်ကြောင့် screen ကျယ်ကျယ်လေးနဲ့သုံးရတာသွက်လက်စေမှာပါ။ 50MP, 180MP, 50MP ဆိုတဲ့ အကြမ်းစား main camera 3ခုရယ် 50MP selfie camera လေးရယ်ကြောင့် ရိုက်လိုက်တိုင်းmagic ဆန်ဆန်မိမိုက်နေလို့ ကင်မရာပိုင်းအသားပေးရတာကြိုက်တဲ့သူတွေ အကြိုက်တွေ့စေမှာပါ။ Qualcomm SM8650-AB Snapdragon 8 Gen 3 (4 nm) chipset လေးကြောင့်လည်း performance လေးကိုလည်း စိုးရိမ်စရာမလိုတော့ပါဘူး။ Battery ကိုလည်း 5600mAh Silicon-carbon battery ကိုသုံးထားလို့ အကြာကြီးသုံးလို့ရမယ့်အပြင် 80W supercharge လည်းပါတော့ ဖုန်းအားမပြည့်မှာစိတ်ပူစရာမလိုပါဘူး။ IP68 Dust & Water resistance ကြောင့်လည်း ကြမ်းချင်သလောက်ကြမ်း ရေစိုချင်သလောက်စို ဘာမှရင်ခုန်နေစရာမလိုပါဘူး။', '4399000', 10, 'Magic 6 Pro', '6.8 inches, LTPO OLED, 1B colors, 120Hz, Dolby Vision, HDR, 1600 nits (HBM), 5000 nits (peak)', '1280 x 2800 pixels', 'Android 14, MagicOS 8', 'Qualcomm SM8650-AB Snapdragon 8 Gen 3 (4 nm)', '50 MP, 180MP, 50 MP', '50 MP', 'Fingerprint (under display, optical), Face ID, accelerometer, gyro, proximity, compass, color spectrum', 'Si/C 5600 mAh, non-removable', '80W wired 66W wireless Reverse wireless 5W reverse wired', 'USB Type-C 3.2, DisplayPort 1.2, OTG', '0.3 kg', '17 × 8 × 0.9 cm', '2025-09-08 11:17:31', '2025-09-08 11:17:31'),
(40, 'Xiaomi Civi 3 (5G) ( China Version )', 'xiaomi-civi-3', 2, 9, 'thumbnails/B6ppyhFiGtP7LeXFOGcS1U5Noo4RqinTSvBwtGcP.jpg', 'Xiaomi ထဲမှာ လူကြိုက်များပြီး ကင်မာရာ အကောင်းဆုံးဆိုတဲ့ Xiaomi Civi 3 လေးက 6.55 inches AMOLED Display နဲ့ 50 MP Main camera လေးနဲ့အတူလှပတဲ့အမှတ်တရတွေကိုလည်း ပုံဖြစ်လှလှပပသိမ်းထားနိုင်ပြီး Video တွေကိုလည်း 4K@30fps အထိရိုက်ကူးနိုင်မှာဖြစ်ပါတယ်။\r\nSelfie camera လေးကိုလည်း 32 MP Dual camera အထိအသုံးပြုထားပြီး Video တွေကိုလည်း 1080p@30/60fps အထိရိုက်ကူးနိုင်တာမလို့ Vlogger တွေနဲ့ Selfie camera ကိုအသုံးများတဲ့သူတွေအတွက်ဆိုသင့်တော်ပါတယ်။\r\nPerformance အနေနဲ့ Mediatek Dimensity 8200 Ultra (4 nm) ကိုအသုံးပြုထားတာမို့ Game ဆော့မယ်ဆိုလည်း အဆင်ပြေပါတယ်။\r\nBattery Life ကတော့ Li-Po 4500 mAh ဖြစ်ပါဝင်ပြီး 67W fast charging အားသွင်းစနစ်ပါဝင်ပါသည်။', '1240000', 8, 'Civi 3', '6.55 inches, AMOLED, 68B colors, 120Hz, Dolby Vision, HDR10+, 1500 nits (peak)', '1080 x 2400 pixels', 'Android 13, MIUI 14', 'Mediatek Dimensity 8200 Ultra (4 nm)', '50 MP, 8 MP, 2 MP', '32 MP, 32 MP', 'Fingerprint (under display, optical), accelerometer, gyro, proximity, compass, color spectrum', 'Li-Po 4500 mAh, non-removable', '67W wired, PD3.0, 100% in 38 minutes', 'USB Type-C 2.0, OTG', '0.2 kg', '15 × 15 × 10 cm', '2025-09-08 11:20:43', '2025-09-11 20:30:17'),
(42, 'Redmi K80 Pro (5G) (China)', 'redmi-k-80-pro', 2, 9, 'thumbnails/84l19wEGojfRUaNesJbMl63c7R3unNAzODWW0qUa.jpg', 'ခပ်မိုက်မိုက်ဒီဇိုင်းပုံစံလေးနဲ့ ထပ်ရောက်ရှိလာတဲ့ Redmi K80 Pro လေးကတော့ Screen Size 6.67 inches အပြင် Refresh Rate 120Hz လေးနဲ့မို့ သွက်သွက်လေးအသုံးပြုချင်တဲ့သူအတွက်အဆင်ပြေနေစေမှာပါ။ IP68 dust/water resistant ဖြစ်တဲ့အတွက် ရေစင်/ရေစိုတာကို စိတ်ပူစရာမလိုတော့ပါဘူးနော်။ Qualcomm SM8750-AB Snapdragon 8 Elite (3 nm) Chipset ကိုလည်း သုံးထားပေးတဲ့အတွက် Game သမားအတွက် အဆင်ပြေစေမှာပါ။  Main Camera ကို Dual 50 MP, 32 MP အပြင် Selfie Camera ကိုလည်း 20MP သုံးထားပေးတာမို့ ကြည်လင်ပြတ်သားတဲ့ပုံထွက်လေးကို ရရှိစေမှာပါ။ Si/C 6000 mAh Battery လေးကိုမှ 120W Charging နဲ့ဆိုတော့ အားကုန်ရင်တောင် အမြန်ဆုံးအားပြန်ဖြည့်နိုင်တာမို့ ကြာကြာသုံးချင်တဲ့သူတွေအတွက် ကွက်တိဖြစ်နေမှာပါ။', '1980000', 10, 'Redmi K80 Pro', '6.67 inches,OLED, 68B colors, 120Hz, Dolby Vision, HDR10+, 1800 nits (HBM), 3200 nits (peak)', '1440 x 3200 pixels', 'Android 15, HyperOS 2', 'Qualcomm SM8750-AB Snapdragon 8 Elite (3 nm)', 'Dual 50 MP, 32 MP', '20 MP', 'Fingerprint (under display, ultrasonic), accelerometer, proximity, gyro, compass, color spectrum', 'Si/C 6000 mAh', '120W wired, PD3.0, QC3+, 100% in 28 min (advertised)', 'USB Type-C, OTG', '0.7 kg', '17 × 8 × 0.9 cm', '2025-09-08 11:37:12', '2025-09-08 11:37:12'),
(43, 'Oneplus 12 (5G)', 'oneplus-12', 2, 10, 'thumbnails/q0ij0KTHgDAFpkM8p1yx3TlWo5OuyNmaUn15pREp.jpg', 'Build Quality ရော Performance ပိုင်းမှာပါ Premium ဆန်လွန်းတဲ့ Oneplus 12 မှာ 6.82 inches, LTPO AMOLED, 1B colors, 120Hz, Dolby Vision, HDR10+, 600 nits (typ), 1600 nits (HBM), 4500 nits (peak) Display ကိုသုံးပေးထားလို့ အခန်းထဲမှာရောနေရောင်အောက်မှာပါ စိုတောက်နေမယ့် ရုပ်ထွက်ကိုခံစားရမှာပါ။ Qualcomm SM8650-AB Snapdragon 8 Gen 3 (4 nm) Soc ကလည်း အကြမ်းစား Performance တွေထုတ်ပေးနေမှာဖြစ်ပြီး Li-Po 5400 mAh Battery ကို 100W Fast Charging နဲ့ အားသွင်းရမှာဆိုတော့ တဝကြီးကြမ်းလို့ရပြီပေါ့။ 50MP Main Camera နဲ့ Selfie Camera 32 MP ကြောင့် ရိုက်ချက်တိုင်းကလည်း ကြည်တောက်ရှင်းပါပဲ။', '3599000', 10, 'Oneplus 12', '6.82 inches, LTPO AMOLED, 1B colors, 120Hz, Dolby Vision, HDR10+, 600 nits (typ), 1600 nits (HBM), 4500 nits (peak)', '1440 x 3168 pixels', 'Android 14, OxygenOS 14 (International), ColorOS 14 (China)', 'Qualcomm SM8650-AB Snapdragon 8 Gen 3 (4 nm)', '50 MP, 48 MP, 64MP', '32 MP', 'Fingerprint (under display, optical), accelerometer, gyro, proximity, compass, color spectrum', 'Li-Po 5400 mAh, non-removable', '100W wired, PD, QC, 1-100% in 26 min (International), 50W wireless, 1-100% in 55 min (advertised)', 'USB Type-C 3.2, OTG', '0.3 kg', '17 × 8 × 2 cm', '2025-09-08 11:39:46', '2025-09-08 11:39:46'),
(44, 'Oneplus 13 (5G)', 'oneplus-13', 2, 10, 'thumbnails/9Rdgs8j64TS4MfGbkvLFApQuFI7ZqVd3qBTovwoY.jpg', 'Premium ဆန်ဆန် Design လေးနဲ့ Oneplus 13 ကတော့ 6.82 inches,LTPO 4.1 AMOLED, 1B colors, 120Hz Display ဖြစ်လို့ ရုပ်ထွက်ပိုင်းစိုပြေပြီးသုံးရတာသွက်နေစေမှာပါ။Chipset ပိုင်းမှာလည်း Qualcomm SM8750-AB Snapdragon 8 Elite (3 nm) ကိုသုံးထားပေးတဲ့အတွက် ခပ်မိုက်မိုက် Performance ကိုခံစားရစေမှာပါ။ Main Camera Triple 50 MP နဲ့ Selfie Camera 32 MP ကြောင့် လှပရှင်းလင်းတဲ့ ပုံရိပ်တွေကို တိတိကျကျရိုက်ကူးနိုင်မှာပါ။ 6000 mAh Battery ကို 100W Fast Charging နဲ့ အားသွင်းရမှာဆိုတော့ တဝကြီးသုံးလို့ရပြီပေါ့။IP68/IP69 dust tight and water resistant ဖြစ်လို့ တော်ရုံရေစင်တာလောက်ကို စိတ်ပူစရာမလိုတော့ပါဘူး။', '3999000', 10, 'Oneplus 13', '6.82 inches, LTPO 4.1 AMOLED, 1B colors, 120Hz, 2160Hz PWM, Dolby Vision, HDR10+, HDR Vivid, 800 nits (typ), 1600 nits (HBM), 4500 nits (peak)', '1440 x 3168 pixels', 'Android 15, up to 4 major Android upgrades, OxygenOS 15 (International), ColorOS 15 (China)', 'Qualcomm SM8750-AB Snapdragon 8 Elite (3 nm)', '50 MP, 50 MP , 50 MP', '32 MP', 'Fingerprint (under display, ultrasonic), accelerometer, gyro, proximity, compass, barometer,Circle to Search', 'Si/C Li-Ion 6000 mAh', '100W wired, PD, QC, 50% in 13 min, 100% in 36 min 50W wireless 10W reverse wireless 5W reverse wired', 'USB Type-C 3.2, OTG', '0.3 kg', '15 × 10 × 10 cm', '2025-09-08 11:42:10', '2025-09-08 11:42:10'),
(46, 'Infinix GT 30 Pro', 'infinix-gt-30-pro', 2, 11, 'thumbnails/g7lupGvCVmussF6FFp1SHQfixhpVmqlUcx6JXqaD.jpg', 'Gaming Vibe Design ရယ် Player တွေအကြိုက်တွေစေမဲ့ GT Trigger နဲ့ အနိုင်ပွဲတွေရယူဖို့ အတွက်ဆို Infinix GT 30 Pro လေးကိုရွေးချယ်လိုက်ပါနော်။ 6.78 inches,AMOLED,144Hz Display ဖြစ်လို့ ရုပ်ထွက်ပိုင်းမိမိုက်ပြီး သုံးရတာသွက်နေစေမှာပါ။ Chipset ပိုင်းမှာလည်း Mediatek Dimensity 8350 Ultimate (4 nm) ဖြစ်လို့ Gaming Performance ကောင်းကောင်းနဲ့ရှယ်ကြမ်းလို့ရဦးမှာပါ။အမှတ်တရတွေကို ကြည်ကြည်လင်လင် မှတ်တမ်းတင်နိုင်ရန်အတွက်လည်း Main Camera 108 MP, 8 MP နဲ့ Selfie Camera 13 MP ကိုသုံးထားပေးပါတယ်။ 5500 mAh Battery ကိုမှ 45W Fast Charging နဲ့ဆိုတော့ တစ်နေ့လုံးစိတ်ကြိုက်သုံးရုံပါပဲ။', '1499900', 10, 'GT 30 Pro', '6.78 inches,AMOLED, 1B colors, 144Hz, 2304Hz PWM, 700 nits (typ), 1600 nits (peak), 4500 nits (peak)', '1224 x 2720 pixels', 'Android 15, up to 2 major Android upgrades, XOS 15', 'Mediatek Dimensity 8350 Ultimate (4 nm)', '108 MP, 8 MP', '13 MP', 'Fingerprint (under display, optical), accelerometer, proximity, compass, gyro', '5500 mAh', '45W wired 30W wireless 10W reverse wired 5W reverse wireless Bypass Charging 2', 'USB Type-C 2.0, OTG', '0.2 kg', '16 × 7 × 0.8 cm', '2025-09-08 11:46:17', '2025-09-08 11:46:17'),
(49, 'Itel S25 Ultra', 'itel-s25-ultra', 2, 12, 'thumbnails/9GP9e3KiJpV1XPGq4G02Kyyr3wUfjClY5ffUl5sY.jpg', 'တည်ငြိမ်တဲ့ဒီဇိုင်း 6.78″ Curved AMOLED Display လေးနဲ့ S25 Ultra ကတော့ ပါးပါးလျလျလေးနဲ့မလို့ သုံးရတာအကြိုက်တွေ့စေမှာပါ။ IP64 Dust & Water Resistant ကြောင့် တော်ရုံရေစိုတာလောက်ကို မှုမှာမဟုတ်ပါဘူး။ Unisoc T620 (12 nm) Chipset ကြောင့် သွက်လပ်တဲ့ Performanceကိုခံစားရစေမှာပါ။ 5000mAh ကို 18W Fast Charge နဲ့မလို့ အားကုန်လည်းခနလေးနဲ့အားပြည့်စေမှာပါ။ 50MP Main Camera နဲ့ 32MP Selfie Camera တို့ကြောင့် ရုပ်ထွက်ကလည်း အိုကေနေဦးမှာပါ။', '699900', 10, 'S25 Ultra', '6.78 inches, AMOLED, 1B colors, 120Hz, 1000 nits (HBM), 1400 nits (peak)', '1080 x 2436 pixels', 'Android 14, up to 2 major Android upgrades, itel OS 14.5', 'Unisoc T620 (12 nm)', '50 MP', '32 MP', 'Fingerprint (under display, optical)', '5000 mAh', '18W wired, bypass charging', 'USB Type-C 2.0', '0.2 kg', '18 × 5 × 0.7 cm', '2025-09-08 11:52:57', '2025-09-08 11:52:57'),
(50, 'Itel S25', 'itel-s-25', 2, 12, 'thumbnails/hGNCzAccd66n5DgfG1dVPfNFxJVg0UxMhVM2sQEn.jpg', 'ကြည်လင်တဲ့ရုပ်ထွက်နဲ့ 6.78″ AMOLED Display နဲ့ S25 လေးကတော့ Screenကျယ်တာကြိုက်တဲ့သူတွေ အကြိုက်တွေ့စေမှာပါ။ Chipset ကိုတော့ Unisoc T620 (12 nm) ကိုသုံးပေးထားပါတယ်။ Camera ပိုင်းကိုတော့ 50MP Main Camera နဲ့ 32MP Selfie Cameraကြောင့် ကြည်လင်တဲ့ပုံလေးတွေကို ရိုက်ကူးလို့ရစေမှာပါ။ 5000mAh Battery ကို 18 W Fast Charging နဲ့ဆိုတော့ Daily Use ပေါ့ပေါ့ပါးပါးသုံးမယ့်သူတွေအကြိုက်တွေ့စေမှာပါ။', '559900', 10, 'S25', '6.78 inches, AMOLED, 1B colors, 120Hz, 1200 nits (HBM), 1800 nits (peak)', '1080 x 2436 pixels', 'Android 14, up to 2 major Android upgrades, itel OS 14.5', 'Unisoc T620 (12 nm)', '50 MP', '32 MP', 'Fingerprint (under display, optical)', '5000 mAh', '18W wired, bypass charging', 'USB Type-C 2.0', '0.3 kg', '18 × 5 × 0.8 cm', '2025-09-08 11:55:39', '2025-09-08 11:55:39'),
(51, 'Itel S24', 'itel-s-24', 2, 12, 'thumbnails/1btzjXh79R7v4MjuF6MiuSI6uYmsR1l1ih6rwisu.jpg', 'Itel ရဲ့ S24 လေးကတော့ 6.6″ Punch-hold display လေးကို 9.9Hz Refresh rate ဆိုတော့ မြင်ကွင်းကျယ်ကျယ်နဲ့ သုံးရတာအဆင်ပြေစေမှာပါ။ Chipset ကို Helio G91 Ultra Power Processor သုံးထားလို့ performance မသွက်မှာစိုးရိမ်စရာမလိုပါဘူး။ 108MP ultra clear camera ကြောင့် ရိုက်ချက်တိုင်းကို မိမိုက်နေစေမှာပါ။ Battery ကိုလည်း အကြာကြီးခံမယ့် 5000mAh ကိုသုံးထားပေးပြီး 18W fast charging ကိုလည်း support ပေးတော့ အဝသုံး ခနလေးအားသွင်းရုံပါပဲ။', '499900', 10, 'S24', '6.6 inches, Punch-hole HD+ Display', '1612 x 720 pixels', 'itel OS 13', 'Helio G91 Ultra Power Processor', '108 MP', '8 MP', 'Fingerprint (sided-mounted)', '5000 mAh, non-removable', '18 W (Quick Charge)', 'Type-C', '0.3 kg', '17 × 7.5 × 0.9 cm', '2025-09-08 11:58:03', '2025-09-08 11:58:03'),
(52, 'Nothing Phone 3a Pro', 'nothing-phone-3a-pro', 2, 13, 'thumbnails/O3U0EfRyymlwFmkwf6VymsxwMtBSDrMyks4SVClW.jpg', 'Unique ဖြစ်တဲ့ Design နဲ့ Nothing Phone 3a Pro ကတော့ 6.77 inches,AMOLED, 1B colors, 120Hz Display ကြောင့် screen ကျယ်ကျယ် သုံးရတာသွက်သွက်လေးနဲ့  ရုပ်ထွက်ပိုင်းကြည်ရှင်းနေမှာပါ။ Chipset ကိုလည်း Qualcomm SM7635 Snapdragon 7s Gen 3 (4 nm) ကိုသုံးထားပေးတဲ့အတွက် performance ပိုင်းမှာသိပ်စိတ်ပူစရာမလိုပါဘူး။ Main Camera 50 MP, 50 MP ,8 MP ရယ် Selfie Camera 50 MP နဲ့ဆိုတော့ အမိုက်စားပုံရိပ်တွေအပြင် ကြည်လင်တဲ့ရိုက်ချက်တွေကိုလည်း ခံစားရစေမှာပါ။ 5000 mAh Battery ကိုမှ 50W Charging လည်း Support တာမလို့ အားကုန်သွားရင်အကြာကြီးစောင့်ပြီးအားသွင်းစရာမလိုပဲ ခနလေးနဲ့အားပြည့်စေမှာပါ။', '2260000', 10, 'Nothing Phone 3a Pro', '6.77 inches, AMOLED, 1B colors, 120Hz, 2160Hz PWM, HDR10+, 800 nits (typ), 1300 nits (HBM), 3000 nits (peak)', '1080 x 2392 pixels', 'Android 15, up to 3 major Android upgrades, Nothing OS 3.1', 'Qualcomm SM7635 Snapdragon 7s Gen 3 (4 nm)', '50 MP, 50 MP , 8 MP', '50 MP', 'Fingerprint (under display, optical), accelerometer, gyro, proximity, compass ,Circle to Search', '5000 mAh', '50W wired, 50% in 19 min, 100% in 56 min', 'USB Type-C 2.0, OTG', '211 g', '163.5 x 77.5 x 8.4 mm', '2025-09-08 12:03:18', '2025-09-08 12:03:18'),
(53, 'Nothing Phone 3a', 'nothing-phone-3a', 2, 13, 'thumbnails/37lSTZYOKEKglv3gh7opOMhBti1BKn4UK0Ekn6KC.jpg', 'ဆန်းသစ်တဲ့ဒီဇိုင်းလေးနဲ့ Nothing ရဲ့  Nothing Phone 3a ကတော့ 6.77 inches, AMOLED, 1B colors, 120Hz Display ဖြစ်လို့ သုံးရတာသွက်သွက်လေးနဲ့  ရုပ်ထွက်ပိုင်းကြည်ရှင်းနေမှာပါ။ Chipset ပိုင်းကိုလည်း Qualcomm SM7635 Snapdragon 7s Gen 3 (4 nm) ကိုသုံးထားပေးပါတယ်။ Main Camera 50 MP , 50 MP ရယ် 8 MP နဲ့ Selfie Camera 32 MP ကြောင့် Quality ကောင်းကောင်းနဲ့ ပုံတွေကိုရိုက်ကူးနိုင်မှာပါ။ Battery Capacity 5000 mAh ကိုမှ 50W Fast Charging နဲ့ အားပြည်ဖြည့်ပြီးသုံးနိုင်တာမို့ ခဏအားသွင်းပြီး စိတ်ကြိုက်သုံးရုံပဲပေါ့။IP64 dust and water resistant ဖြစ်လို့ တော်ရုံရေစိုတာလောက်ကို စိတ်ပူစရာမလိုတော့ပါဘူးနော်။', '1580000', 10, 'Nothing Phone 3a', '6.77 inches,AMOLED, 1B colors, 120Hz, 2160Hz PWM, HDR10+, 800 nits (typ), 1300 nits (HBM), 3000 nits (peak)', '1080 x 2392 pixels', 'Android 15, up to 3 major Android upgrades, Nothing OS 3.1', 'Qualcomm SM7635 Snapdragon 7s Gen 3 (4 nm)', '50 MP, 50 MP ,8 MP', '32 MP', 'Fingerprint (under display, optical), accelerometer, gyro, proximity, compass ,Circle to Search', '5000 mAh', '50W wired, 50% in 19 min, 100% in 56 min', 'USB Type-C 2.0, OTG', '201 grams', '6.44 x 3.05 x 0.33', '2025-09-08 12:45:47', '2025-09-08 12:45:47'),
(54, 'Nothing CMF Phone 2 Pro', 'nothing-cmf-phone-2-pro', 2, 13, 'thumbnails/bXHnBQaUf4qkeJRx3ha9rtJM1JgpRtSDj7K4yosg.jpg', 'စိတ်ဝင်စားစရာ တမူထူးခြားတဲ့ Design နဲ့ Nothing ရဲ့ CMF Phone 2 Pro ကတော့ 6.77 inches, AMOLED Display ကြောင့်screen ကျယ်ကျယ် resolutionကြည်ကြည်လေးကိုခံစားလို့ရစေမှာပါ။ Chipset ပိုင်းမှာလည်း Mediatek Dimensity 7300 Pro (4 nm)  ကိုသုံးထားလို့ Design ပိုင်းတင်မကပဲ Performance ပိုင်းပါ Perfect ဖြစ်နေမှာပါ။Main cameraအနေနဲ့ 50MP , 50MP ,  ရယ် 8MP (Ultra Wide) နဲ့ selfie camera  h16MP လေးတွေကိုသုံးထားတာကြောင့် အမှတ်တရတွေကို ကြည်ကြည်လင်လင်လေးမှတ်တမ်းတင်လို့ရနိုင်မှာပါ။ Battery Capacity ကလည်း 5000mAh ကိုမှ 33W Charge နဲ့ဆိုတော့ ခနလေးအားသွင်း တစ်ဝသုံးရုံပါပဲ။IP54 dust and water resistant  ဖြစ်လို့ တော်ရုံရေစင်တာလောက်ကို စိတ်ပူစရာမလိုတော့ပါဘူး။', '1200000', 10, 'Nothing CMF Phone 2 Pro', '6.77 inches,AMOLED, 1B colors, 120Hz, 2160Hz PWM, HDR10+, 800 nits (typ), 1300 nits (HBM), 3000 nits (peak)', '1080 x 2392 pixels', 'Android 15, up to 3 major Android upgrades, Nothing OS 3.2', 'Mediatek Dimensity 7300 Pro (4 nm)', '50 MP, 50 MP , 8 MP', '16 MP', 'Fingerprint (under display, optical), accelerometer, gyro, proximity, compass', '5000 mAh', '33W wired 5W reverse wired', 'USB Type-C', '185 grams', '164 x 78 x 7.8', '2025-09-08 13:05:37', '2025-09-08 13:05:37'),
(55, 'Nubia Red Magic 10 Pro', 'nubia-red-magic-10-pro', 2, 14, 'thumbnails/qpsXDLRMLKfOF4gSiwGgZL0rkxH306ysmNlzj8uc.jpg', 'Nubia ရဲ့ Red Magic 10 Pro လေးကတော့ 6.85″ Screen Size, Premium ဆန်ဆန် Vibeကို ခံစားစေရပြီးတော့ Game အမိုက်စားဆော့ချင်တဲ့သူတွေ အကြိုက်တွေ့စေမှာပါ။ ကင်မရာတွေကိုတော့ 50MP, 50MP, 2MP Main Camera နဲ့ 16MP Selife Camera တို့ကို သုံးပေးထားပါတယ်။ Qualcomm SM8750-AB Snapdragon 8 Elite Chipset ကြောင့် ခပ်သွက်သွက် Performance ကိုလည်း ခံစားရစေမှာပါ။ ကြာရှည်ခံတဲ့ 7050mAh Battery ရယ် အားအမြန်ဝင်စေမယ့် 100W Fast Charging ရယ်ဆိုတော့ တစ်ဝကြီးသုံးရုံပါပဲ။ Shoulder Triggers ရော Cooling Vent ရော ပါတာကြောင့် Gamerတွေ အကြိုက်တွေ့စေမှာပါ။', '3799900', 10, 'Red Magic 10 Pro', '6.85 inches, AMOLED, 1B colors, 144Hz, 2000 nits (peak)', '1216 x 2688 pixels', 'Android 15, up to 1 major Android update and 2 Redmagic OS updates, Redmagic OS 10', 'Qualcomm SM8750-AB Snapdragon 8 Elite', '50 MP, 50 MP, 2 MP', '16 MP', 'Fingerprint (under display, optical), accelerometer, gyro, proximity, compass', '7050 mAh', '100W wired', 'USB Type-C 3.2 Gen 2, OTG', '0.3 kg', '17 × 8 × 0.9 cm', '2025-09-08 13:08:07', '2025-09-08 13:08:07'),
(56, 'Nubia Neo 3 GT (5G)', 'nubia-neo-3-gt', 2, 14, 'thumbnails/NrxFVn9jKpAg6cnbV4BKLpVjNw9WG7vKCgwHFr66.jpg', 'ပြိုင်ပွဲတိုင်းကို အနိုင်ပိုင်းမယ့်အကြည့်တွေအပြင် Gaming Vibe  ဒီဇိုင်းလေးနဲ့ Nubia Neo 3 GT ကတော့ Gamer တွေအတွက်အကြိုက်တွေ့စေမှာပါ။ သူ့မှာ 6.8inches, 120Hz OLED Gaming  Display ဖြစ်လို့ရုပ်ထွက်ပိုင်းကြည်တောက်ရှင်းနေမှာပါ။ Chipset ပိုင်းမှာလည်းUnisoc T9100 (6 nm)ကိုသုံးထားပေးတဲ့အတွက် Performance ပိုင်းမှာလည်း ခပ်သွက်သွက်အဆင်ပြေစေမှာပါ။ 6000 mAh Battery Capacity ကိုမှ 80 W Super Fast Charging နဲ့ဆိုတော့ ခဏလေးနဲ့အားပြန်ဖြည့်ပြီးသုံးနိုင်မှာပါ။ Dual Gaming Shoulder Triggersပါလို့ Game ဆော့တဲ့အခါပိုပြီးအဆင်ပြေပါတယ်။', '1299900', 10, 'Nubia Neo 3 GT (5G)', '6.8 inches, OLED, 120Hz, 1300 nits (peak)', '1080 x 2392 pixels', 'Android 15', 'Unisoc T9100 (6 nm)', '50 MP, 2 MP', '16 MP', 'Fingerprint (under display, optical), accelerometer, gyro, compass, proximity', '6000 mAh', '80W wired Bypass Chargings', 'USB Type-C', '208 grams', '166 x 76.1 x 8.5 mm', '2025-09-08 13:24:53', '2025-09-08 13:24:53');
INSERT INTO `phones` (`id`, `name`, `slug`, `category_id`, `brand_id`, `thumbnail`, `description`, `price`, `stock`, `model`, `display`, `resolution`, `os`, `chipset`, `main_camera`, `selfie_camera`, `features`, `battery`, `charging`, `charging_port`, `weight`, `dimensions`, `created_at`, `updated_at`) VALUES
(57, 'Nubia Z70 Ultra', 'nubia-z70-ultra', 2, 14, 'thumbnails/hJ4d6MftCrxnViUCDk6WGb4CVmQuxKbpujjH7FRJ.jpg', 'အမြင်ဆန်းတဲ့ဒီဇိုင်းနဲ့ အမိုက်စားထွက်ရှိလာတဲ့ Z70 Ultra လေးကတော့ 6.85″ Screen Size လေးကို 144Hz Refresh Rate လေးနဲ့ဆိုတော့ သုံးရတာသွက်နေစေမှာပါ။ Chipset ပိုင်းကိုတော့ Snapdragon 8 Elite (3 nm) ကိုသုံးပေးထားတာမလို့ Multitask တွေကို အဆင်ပြေပြေလုပ်လို့ရစေမှာပါ။ ကင်မရာပိုင်းကိုတော့ 50MP (Main Camera), 50MP (Ultra-Wide Camera) နဲ့ 64MP (Telephoto Camera) တွေရယ် Front Camera 16MP ကိုသုံးပေးထားတာမလို့ ကြည်လင်တဲ့ရိုက်ချက်တွေကို ဖန်တီးနိုင်စေမှာပါ။ Battery ပိုင်းမှာတော့ 6150mAHကို 80W Super Fast Charging နဲ့ဆိုတော့ ခနအားသွင်းပြီး စိတ်ကြိုက်သုံးရုံပါပဲ။', '3699900', 10, 'Z70 Ultra', '6.85 inches, AMOLED, 1B colors, 144Hz, HDR10, 2000 nits (peak)6.85 inches, AMOLED, 1B colors, 144Hz, HDR10, 2000 nits (peak)', '1216 x 2688 pixels', 'Android 15, Nebula AIOS', 'Snapdragon 8 Elite (3 nm)', '50 MP (Main Camera), 50 MP (Ultra-wide), 64MP (Telephoto Camera)', '16 MP', 'Fingerprint (under display, optical), accelerometer, gyro, proximity, compass', '6150 mAh', '80W wired, PD3.0, QC4', 'USB Type-C 3.2, OTG', '0.3 kg', '15 × 8 × 0.9 cm', '2025-09-08 13:27:30', '2025-09-08 13:27:30'),
(58, 'Meizu Lucky 08', 'meizu-lucky-80', 2, 15, 'thumbnails/8trFJmvwX0F6ykwJlxnW7wLEDGecbsYumNWqemjq.jpg', 'တမူထူးခြားတဲ့ဒီဇိုင်းနဲ့ Meizu Lucky 08 လေးက 6.78 inches,LTPO AMOLED, 1B colors, 144Hz Display ဖြစ်လို့ ရုပ်ထွက်ပိုင်းစိုတောက်နေပြီး မြင်ကွင်းကျယ်ကျယ်နဲ့မိမိုက်နေမှာပါ။ Qualcomm SM7435-AB Snapdragon 7s Gen 2 (4 nm) Chipset နဲ့ဆိုတော့ Daily Task အပြင် Gaming ပိုင်းမှာပါ Performance သွက်သွက်နဲ့ကြမ်းရုံပါပဲနော်။ Main Camera 108 MP,2 MP နဲ့ Selfie Camera 8 MP တို့ကြောင့် ကြည်တောက်ရှင်းနေတဲ့ရိုက်ချက်တွေကို ဖန်တီးနိုင်ဦးမှာပါ။ 6000mAh Battery ကိုသုံးထားပြီး 45W Fast Charging နဲ့ဆိုတော့ ခဏလေးအားသွင်း တစ်နေကုန်အမုန်းသုံးရုံပဲပေါ့။', '849000', 10, 'Lucky 08', '6.78 inches,LTPO AMOLED, 1B colors, 144Hz, HDR, 800 nits (typ), 5000 nits (peak)', '1264 x 2780 pixels', 'Flyme AIOS', 'Qualcomm SM7435-AB Snapdragon 7s Gen 2 (4 nm)', '108 MP, 2 MP', '8 MP', 'Fingerprint (under display, optical), accelerometer, gyro, proximity, compass', '6000 mAh', '45W wired, QC4+, PD3.0, PPS', 'USB Type-C', '0.2 kg', '15 × 10 × 10 cm', '2025-09-08 13:40:34', '2025-09-08 13:40:34'),
(59, 'Meizu Note 21 Pro', 'meizu-note-21-pro', 2, 15, 'thumbnails/RoXj9hi49a6tArXXWN429uUZaS3DXxvZ8EqOzEXn.jpg', 'ပြန်လည်ဆန်းသစ်မှုတွေနဲ့အတူ Meizu ရဲ့ Note 21 Pro လေးမှာတော့ Mediatek ရဲ့ Helio G99 (6 nm)  နှင့် Full HD+ Display ကို အသုံးပြုထားပေးတာကြောင့် Normal User တွေအတွက် အဆင်ပြေပြေအသုံးပြုလို့ရစေမှာပါ။ 64MP Main Camera နဲ့ 13MP Selfie Camera ကို အသုံးပြုထားပေးတာမလို့ ကြည်ကြည်လင်လင် အမှတ်တရတွေကို ဖန်တီးနိုင်မယ့်အပြင် 5000 mAh ကိုမှ 30W Fast Charging နဲ့ဆိုတော့ အားအကြာကြီးသွင်းနေစရာလဲ မလိုတော့ပါဘူး။', '699000', 10, 'Note 21 Pro', '6.78 inches, Full HD+, 120Hz', 'Full HD+', 'Flyme OS', 'Mediatek Helio G99 (6 nm)', '64 MP, 2 MP', '13 MP', 'Fingerprint (side-mounted)', '5000 mAh, non-removable', '30W wired', 'USB Type-C', '0.3 kg', '18 × 9 × 3 cm', '2025-09-08 13:43:03', '2025-09-08 13:43:03'),
(60, 'Meizu Mblu 22 Pro', 'meizu-mblu-22-pro', 2, 15, 'thumbnails/pnR0SGY8YgNbkWoLzRhq3mBddP3dvIjHSor03mq4.jpg', 'Mblu 22 Proလေးက 6.79″ Screen Size လေးကိုမှ 120Hz Refresh Rate နဲ့ဆိုတော့ ရုပ်ထွက်မကောင်းမှာ ပူစရာမလိုပါဘူး။  5000mAh Battery Capacity ကို 18W Fast Charging နဲ့ဆိုတော့ အားကုန်သွားလည်း အကြာကြီးစောင့်စရာမလိုပါဘူး။ ကင်မရာပိုင်းကို Main Camera 50MP, 2MP နဲ့ Selfie Camera 8MP တို့ကို သုံးပေးထားတာကြောင့် ကြည်လင်တဲ့ရုပ်ထွက်ကို ရိုက်ကူးလို့ရစေမှာပါ။ Mediatek Helio G81 (12 nm) ကြောင့် ပေါ့ပေါ့ပါးပါး Daily Use အတွက်အဆင်ပြေစေမှာပါ။', '339000', 10, 'Mblu 22 Pro', '6.79 inches, TFT LCD, 120Hz, 400 nits (HBM)', '720 x 1640 pixels', 'Android 15', 'Mediatek Helio G81 (12 nm)', '50 MP, 2 MP', '8 MP', 'Fingerprint (side-mounted), accelerometer, proximity', '5000 mAh', '18W wired', 'USB Type-C 2.0, OTG', '0.3 kg', '16 × 8 × 0.9 cm', '2025-09-08 13:45:51', '2025-09-08 13:45:51'),
(61, 'iPhone 16 (Single Sim)', 'iphone-16', 1, 16, 'thumbnails/FjNKzyNQpAUomE0rC8gS3VNxc05lL1uRDeXfxxts.jpg', 'Clean Look ဖြစ်တဲ့ Design ,Color အသစ်အဆန်းလေးတွေနဲ့အတူထွက်ရှိလာတဲ့ Apple ရဲ့ Iphone 16 လေးမှာ Super Retina XDR OLED Display ကိုသုံးပေးထားတာကြောင့် Quality ပြည့်မီတဲ့ ရုပ်ထွက်တွေကို ရှယ်ခံစားနိုင်ဦးမှာပါ။Daily Task တွေကို သွက်သွက်လက်လက်လုပ်ဆောင်နိုင်မယ့် Apple A18 (3 nm) အပြင် Camera ကလည်း 48MP OIS Main Lens, 12 MP Ultra Wide Lensတွေနဲ့ဆိုတော့ ဘယ်အချိန်မှာ ဘယ်လိုပဲရိုက်ရိုက် ကြည်တောက်ရှင်းပုံရိပ်တွေကို ဖန်တီးလို့ရနေဦးမှာပါ။Li-Ion 3561 mAh ကိုမှ မိနစ် 30အားသွင်းရုံနဲ့ 50% ဝန်းကျင် အားဝင်မယ့် Fast Charging စနစ်လည်း Support ထားပါသေးတယ်။', '3560000', 10, 'iPhone 16', '6.1 inches, Super Retina XDR OLED, HDR10, Dolby Vision, 1000 nits (typ), 2000 nits (HBM)', '1179 x 2556 pixels', 'iOS 18', 'Apple A18 (3 nm)', '48 MP, 12 MP', '12 MP', 'Face ID, accelerometer, gyro, proximity, compass, barometer, Ultra Wideband (UWB) support (gen2 chip),Emergency SOS, Messages and Find My via satellite', 'Li-Ion, non-removable', 'Wired, PD2.0, 50% in 30 min (advertised),25W wireless (MagSafe),4.5W reverse wired', 'USB Type-C 2.0, DisplayPort', '0.5 kg', '20 × 10 × 5 cm', '2025-09-11 08:56:06', '2025-09-11 08:56:06'),
(62, 'iPhone 16 Pro (Single Sim)', 'iphone-16-pro', 1, 16, 'thumbnails/bSW3iN5a2jrpLjBK0YZNdbSFaWphZZAnUFX3hExS.jpg', 'ခမ်းနားလှပတဲ့ Titanium Design, ကိုင်ဆောင်ထားချိန်တိုင်းမှာ Premium Vibe အပြည့်နဲ့ Apple ရဲ့ 16 Pro မှာတော့ Productive အဖြစ်ဆုံး Apple A18 Pro (3 nm) Chipset နဲ့အတူ ပွဲထွက်လာခဲ့ပါတယ်။LTPO Super Retina XDR OLED Display ကိုသုံးပေးထားတာကြောင့် ကြည်လင်တောက်ပနေမယ့် ရုပ်ထွက်တွေကိုလည်း Full View နဲ့ ကြည့်နိုင်ဦးမှာပါ။ပုံရိပ်တိုင်းကို Detail ကျကျနဲ့ သဘာဝကျကျ ဖန်တီးပေးမယ့် 48MP Pro Camera System နဲ့အတူ အသစ်ပါဝင်လာတဲ့ Apple Intelligence Features တွေကြောင့် ထင်မှတ်ထားတာထက်ပိုပြီးအသုံးဝင်နေဦးမှာပါ။Li-Ion 3582 mAh Battery ကိုသုံးပေးထားပြီး နာရီဝက်ဝန်းကျင်အတွင်း 50% ထိအားပြည့်နိုင်မယ့် 25W Fast Charging လည်း Support ပေးထားပါသေးတယ်။', '4470000', 10, 'iPhone 16 Pro', '6.3 inches, LTPO Super Retina XDR OLED, 120Hz, HDR10, Dolby Vision, 1000 nits (typ), 2000 nits (HBM)', '1206 x 2622 pixels', 'iOS 18', 'Apple A18 Pro (3 nm)', '48 MP, 12 MP, 48 MP', '12 MP', 'Face ID, accelerometer, gyro, proximity, compass, barometer, Ultra Wideband (UWB) support (gen2 chip), Emergency SOS, Messages and Find My via satellite', 'Li-Ion, non-removable', 'Wired, PD2.0, 50% in 30 min (advertised),  25W wireless (MagSafe), 4.5W reverse wired', 'USB Type-C 3.2 Gen 2, DisplayPort', '0.5 kg', '16 × 10 × 7 cm', '2025-09-11 08:58:33', '2025-09-11 08:58:33'),
(63, 'iPhone 16e (Single Sim)', 'iphone-16-e', 1, 16, 'thumbnails/sBF8gZoe6D1SXXkS83QJVhN0SCtSv2igsXTh7rzr.jpg', 'ကင်မရာတစ်လုံးတည်းနဲ့ ကြမ်းထားတဲ့ 16e လေးကတော့ 48MP Fusion Camera ကြောင့်မလို့ ရိုက်ချက်တွေမှာ Camera 2လုံးစာလောက်နီးပါးကြည်လင်နေစေမှာပြီးတော့ Selfie Camera 12MP ကြောင့် မိမိရဲ့အလှပဆုံးအခိုက်တန့်တွေကို ရိုက်ကူးလို့ရစေမှာပါ။ 6.1″ Super Retina XDR Display ကြောင့်မလို့ သုံးရတာလည်း Smoothဖြစ်စေမှာပါ။ A18 Chipset ကြောင့်မလို့ အမိုက်စား Performance တွေကိုလည်း ခံစားစေရမှာပါ။ Li-lon 4005 mAh ကြောင့်မလို့ ကြာရှည်ခံတဲ့ Battery Life ကို တစ်ဝကြီးသုံးရုံပါပဲ။', '2920000', 10, '16e', '6.1 inches, Super Retina XDR OLED, HDR10, 800 nits (HBM), 1200 nits (peak)', '1170 x 2532 pixels', 'iOS 18.3.1', 'Apple A18', '48 MP', '12 MP', 'Face ID, accelerometer, gyro, proximity, compass, barometer Emergency SOS, Messages and Find My via satellite', 'Li-Ion 4005 mAh', 'Wired, 50% in 30 min 7.5W wireless (Qi)', 'USB Type-C 2.0', '0.2 kg', '15 × 8 × 0.8 cm', '2025-09-11 09:00:32', '2025-09-11 09:00:32'),
(64, 'iPhone 13 (Single Sim)', 'iphone-13', 1, 16, 'thumbnails/j8hFkrCzyFgaZJhX9uMHvKsNzOK0i6L2LiXIq0DE.jpg', 'iPhone 13 ကတော့ Display ပိုင်းမှာ 6.1 inches inches Super Retina XDR OLED display နဲ့ Performance ပိုင်းမှာ A15 Bionic chip ကို အသုံးပြုပေးထားပါတယ်။\r\n12 MP Dual camera နဲ့ ဓါတ်ပုံများကို စိတ်ကြိုက်ရိုက်ကူးနိုင်ပြီး Video တွေကိုလည်း 4K@24/25/30/60fps, 1080p@30/60/120fps အထိရိုက်ကူးနိုင်မှာဖြစ်ပါတယ်။Selfie camera ကိုတော့ 12 MP ကင်မရာကို ထည့်သွင်းအသုံးပြုပေးထားပါတယ်။\r\nBattery Life ကတော့ Li-Ion 3240 mAh ကိုသုံးထားတာဖြစ်ပါတယ်။', '2190000', 10, 'Apple iPhone 13', '6.1 inches, Super Retina XDR OLED, HDR10, Dolby Vision, 800 nits (HBM), 1200 nits (peak)', '1170 x 2532 pixels', 'iOS 15, upgradable to iOS 16.5, planned upgrade to iOS 17', 'Apple A15 Bionic (5 nm)', '12 MP, 12 MP', '12 MP', 'Face ID, accelerometer, gyro, proximity, compass, barometer, Ultra Wideband (UWB) support', 'Li-Ion 3240 mAh, non-removable (12.41 Wh)', 'Wired, PD2.0, 50% in 30 min (advertised), 15W wireless (MagSafe), 7.5W wireless (Qi)', 'USB-C to Lightning cable', '0.3 kg', '15 × 10 × 10 cm', '2025-09-11 09:03:07', '2025-09-11 09:03:07'),
(65, 'iPhone 15 (Single Sim)', 'iphone-15', 1, 16, 'thumbnails/ph8LMyHGPxqfQp7hYq27sdKyAITl5tER5Jbd7e9M.jpg', 'iPhone 15 မှာဆိုရင် 6.1 inches Super Retina XDR display နဲ့ A16 Bionic chip ကို အသုံးပြုပေးထားပါတယ်။\r\n48 MP Main camera ကြောင့် Video တွေကိုလည်း 4K 24/25/30/60 fpsအထိရိုက်ကူးနိုင်မှာဖြစ်ပြီး Selfie camera လေးကိုလည်း 12MP အထိအသုံးပြုပေးထားပါတယ်။\r\nPerformance အနေနဲ့ Apple ရဲ့ A16 Bionic (4 nm) ကို သုံးပေးထားပြီး Battery ပိုင်းမှာဆိုရင်လည်း Li-Ion 3349 mAh Battery ကို အသုံးပြုပေးထားတာမို့ တစ်နေ့တာအတွက် လုံလောက်တဲ့ ပမာဏပါပဲ။\r\nနောက်ပြီး Accident ဖြစ်တဲ့အခါမှာ Emergency Call ခေါ်ပေးမယ့် SOS via satellite ဆိုတဲ့ Feature အသစ်လည်း ထည့်သွင်းပေးထားပါသေးတယ်။', '2880000', 10, 'iPhone 15', '6.1 inches, Super Retina XDR OLED, HDR10, Dolby Vision, 1000 nits (HBM), 2000 nits (peak)', '1179 x 2556 pixels', 'iOS 17', 'Apple A16 Bionic (4 nm)', '48 MP, 12 MP', '12 MP', 'Face ID, accelerometer, gyro, proximity, compass, barometer, Ultra Wideband 2 (UWB) support, Emergency SOS via satellite (SMS sending/receiving)', 'Li-Ion 3349 mAh, non-removable', 'Wired, 50% in 30 min,15W wireless (MagSafe),7.5W wireless (Qi),4.5W reverse wired', 'USB-C connector', '0.3 kg', '15 × 15 × 10 cm', '2025-09-11 09:07:22', '2025-09-11 09:07:22'),
(66, 'iPhone 16 Pro Max (Single Sim)', 'iphone-16-promax', 1, 16, 'thumbnails/4jml9bxO2CAIZJBe1dEqX7ybpiH1nOHOkF1q7lfk.jpg', 'ခမ်းနားလှပတဲ့ Titanium Design, ကိုင်ဆောင်ထားချိန်တိုင်းမှာ Premium Vibe အပြည့်နဲ့ Apple ရဲ့ 16 Pro Max မှာတော့ Productive အဖြစ်ဆုံး Apple A18 Pro (3 nm) Chipset နဲ့အတူ ပွဲထွက်လာခဲ့ပါတယ်။LTPO Super Retina XDR OLED Display ကိုသုံးပေးထားတာကြောင့် ကြည်လင်တောက်ပနေမယ့် ရုပ်ထွက်တွေကိုလည်း Full View နဲ့ ကြည့်နိုင်ဦးမှာပါ။ပုံရိပ်တိုင်းကို Detail ကျကျနဲ့ သဘာဝကျကျ ဖန်တီးပေးမယ့် 48MP Pro Camera System နဲ့အတူ အသစ်ပါဝင်လာတဲ့ Apple Intelligence Features တွေကြောင့် ထင်မှတ်ထားတာထက်ပိုပြီးအသုံးဝင်နေဦးမှာပါ။တစ်နေ့တာအတွက် လုံလောက်စေမယ့် Li-Ion 4685 mAh Battery ကိုသုံးပေးထားပြီး နာရီဝက်ဝန်းကျင်အတွင်း 50% ထိအားပြည့်နိုင်မယ့် 25W Fast Charging လည်း Support ပေးထားပါသေးတယ်။', '5290000', 10, 'iPhone 16 Pro Max', '6.9 inches, LTPO Super Retina XDR OLED, 120Hz, HDR10, Dolby Vision, 1000 nits (typ), 2000 nits (HBM)', '1320 x 2868 pixels', 'iOS 18', 'Apple A18 Pro (3 nm)', '48 MP, 12 MP, 48 MP', '12 MP', 'Face ID, accelerometer, gyro, proximity, compass, barometer, Ultra Wideband (UWB) support (gen2 chip), Emergency SOS, Messages and Find My via satellite', 'Li-Ion, non-removable', 'Wired, PD2.0, 50% in 30 min (advertised), 25W wireless (MagSafe), 4.5W reverse wired', 'USB Type-C 3.2 Gen 2, DisplayPort', '0.5 kg', '17 × 8 × 5 cm', '2025-09-11 09:09:52', '2025-09-11 09:09:52'),
(67, 'Oneplus Nord CE4 Lite (5G)', 'oneplus-nord-ce4-lite', 2, 10, 'thumbnails/HKFhGeBBqH22gPbjI5imeqOSX4SSwID2pXHRRiYo.jpg', 'ကြော့ရှင်းပြီး Premium Look အပြည့်ရစေတဲ့ Oneplus Nord CE 4 Lite (5G) မှာ Qualcomm SM6375 Snapdragon 695 5G (6 nm) Soc ကိုသုံးထားပြီး Display ကလည်း AMOLED, 120Hz, 600 nits (typ), 1200 nits (HBM), 2100 nits (peak) မို့လို့ Gaming ပိုင်းရော Daily Use အတွက်ပါ Smooth ဖြစ်နေတဲ့ Experience ကိုခံစားရစေမှာပါ။ Main Camera အနေနဲ့ Sony ရဲ့ 50 MP, f/1.8, 25mm (wide), 1/1.95″, 0.8µm, PDAF, OIS နဲ့ 16 MP, f/2.4, 24mm (wide) Selfie Camera ကိုသုံးထားလို့ Quality Photo တွေရိုက်ကူးနိုင်မှာပါ။ 5110 mAh Capacity Battery ကိုလည်း 80W Super Fast Charging နဲ့ အားပြန်ဖြည့်ပြီးသုံးနိုင်လို့ ခဏအားသွင်းပြီး စိတ်ကြိုက်သုံးရုံပါပဲ။', '1149000', 10, 'Nord CE4 Lite', '6.67 inches, AMOLED, 120Hz, 600 nits (typ), 1200 nits (HBM), 2100 nits (peak)', '1080 x 2400 pixels', 'Android 14, OxygenOS 14', 'Qualcomm SM6375 Snapdragon 695 5G (6 nm)', '50 MP, 2 MP', '16 MP', 'Fingerprint (under display, optical), accelerometer, gyro, proximity, compass', '5110 mAh, non-removable', '80W wired, 100% in 50 min (advertised)', 'USB Type-C 2.0, OTG', '0.3 kg', '15 × 12 × 3 cm', '2025-09-11 09:14:46', '2025-09-11 09:14:46'),
(68, 'Infinix Note 40s', 'infinix-note-40s', 2, 11, 'thumbnails/fJs4s9XnyP45XqiMIF1GOkmWoV2XF3wXmogS8ZQg.jpg', 'Elegant Design နဲ့ 3D Curved Screen ကြောင့် Popular ဖြစ်နေတဲ့ Infinix Note 40s မှာ MediaTek Helio G99 Ultimate CPU ကို သုံးထားပြီး 3D-Curved 120Hz AMOLED Display နဲ့မို့လို့ Smooth ဖြစ်နေတဲ့ Experience ကိုရစေမှာပါ။ 108MP Super-Zoom Main Camera နဲ့ 32MP Selfie နဲ့ ပုံကောင်းကောင်းတွေရိုက်ကူးနိုင်မယ့်အပြင် 5000mAh Battery ကိုလည်း 33W Fast Charging နဲ့ အားပြန်ဖြည့်ပြီးသုံးမှာဖြစ်လို့ အားသွင်းချိန်မြန်ဆန်ပြီး တနေ့တာအေးဆေးအသုံးခံနေမှာပါ။', '749900', 7, 'Infinix Note 40s', '6.78 inches, 3D-Curved 120Hz AMOLED Display', 'FHD+ 1080*2436', 'XOS 14', 'MediaTek Helio G99 Ultimate', '108 MP, 2 MP', '32 MP', 'Fingerprint (under display, optical), accelerometer, gyro, proximity, compass', '5000mAh (TYP)', '33W MAX', 'USB Type-C 2.0, OTG', '0.3 kg', '18 × 15 × 3 cm', '2025-09-11 09:18:07', '2025-09-15 20:56:27'),
(69, 'Infinix Note 50', 'infinix-note-50', 2, 11, 'thumbnails/HrhHE1K9nbTQ6YoxA36KTI1Y6ZliSml8w156Ljxf.jpg', 'Premium ဆန်ဆန်ဒီဇိုင်းနဲ့ အကြမ်းခံတဲ့ Infinix Note 50 လေးကတော့ 6.78 inches, AMOLED Display အပြင် 144Hz Refresh Rate ဖြစ်လို့ သုံးရတာ Smooth ဖြစ်နေမှာပါ။ Chipset ပိုင်းမှာလည်း Mediatek Helio G100 Ultimate (6 nm) သုံးထားပေးတဲ့အတွက် performance ပိုင်းမကောင်းမှာပူစရာမလိုပါဘူး။ Main Camera 50 MP,2MP နဲ့ Selfie Camera 13 MP ကိုသုံးထားတာမလို့ ကြည်လင်တဲ့ပုံလေးတွေကို  ရိုက်လို့ရစေမှာပါ။  Battery Capacity 5200 mAh ကို 45W Fast Charge လည်း Support တာမလို့ အားကုန်သွားရင်အကြာကြီးစောင့်ပြီးအားသွင်းစရာမလိုပဲ ခနလေးနဲ့အားပြည့်စေမှာပါ။IP64 dust tight and water resistant ဆိုတော့ တော်ရုံရေစင်တာလောက်ကို အေးဆေးပါပဲ။', '849900', 8, 'Infinix Note 50', '6.78 inches,AMOLED, 1B colors, 144Hz, 1300 nits (peak)', '1080 x 2436 pixels', 'Android 15, up to 2 major Android upgrades, XOS 15', 'Mediatek Helio G100 Ultimate (6 nm)', '50 MP, 2 MP', '13 MP', 'Fingerprint (under display, optical), accelerometer, gyro, proximity, compass', '5200 mAh', '45W wired, 100% in 60 min 30W wireless MagCharge 10W Reverse wired Reverse wireless Bypass Charging', 'USB Type-C 2.0, OTG', '0.3 kg', '17 × 8 × 0.8 cm', '2025-09-11 09:20:49', '2025-09-11 20:42:12');

-- --------------------------------------------------------

--
-- Table structure for table `phone_storage`
--

CREATE TABLE `phone_storage` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `phone_id` bigint(20) UNSIGNED NOT NULL,
  `storage_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `phone_storage`
--

INSERT INTO `phone_storage` (`id`, `phone_id`, `storage_id`, `created_at`, `updated_at`) VALUES
(3, 2, 12, NULL, NULL),
(4, 2, 13, NULL, NULL),
(11, 7, 12, NULL, NULL),
(12, 8, 11, NULL, NULL),
(13, 9, 5, NULL, NULL),
(14, 9, 8, NULL, NULL),
(15, 10, 6, NULL, NULL),
(16, 10, 10, NULL, NULL),
(19, 12, 12, NULL, NULL),
(20, 12, 13, NULL, NULL),
(22, 14, 11, NULL, NULL),
(24, 16, 12, NULL, NULL),
(25, 16, 13, NULL, NULL),
(26, 17, 11, NULL, NULL),
(27, 18, 12, NULL, NULL),
(29, 20, 11, NULL, NULL),
(30, 21, 11, NULL, NULL),
(31, 22, 11, NULL, NULL),
(32, 23, 10, NULL, NULL),
(33, 23, 11, NULL, NULL),
(34, 24, 12, NULL, NULL),
(35, 25, 11, NULL, NULL),
(36, 26, 11, NULL, NULL),
(37, 27, 13, NULL, NULL),
(38, 28, 11, NULL, NULL),
(39, 29, 11, NULL, NULL),
(40, 30, 12, NULL, NULL),
(41, 31, 12, NULL, NULL),
(42, 32, 11, NULL, NULL),
(43, 33, 12, NULL, NULL),
(44, 34, 13, NULL, NULL),
(46, 36, 13, NULL, NULL),
(47, 37, 13, NULL, NULL),
(48, 38, 11, NULL, NULL),
(49, 38, 12, NULL, NULL),
(50, 39, 13, NULL, NULL),
(51, 40, 12, NULL, NULL),
(52, 40, 13, NULL, NULL),
(53, 42, 12, NULL, NULL),
(54, 42, 13, NULL, NULL),
(55, 43, 15, NULL, NULL),
(56, 44, 15, NULL, NULL),
(59, 46, 12, NULL, NULL),
(62, 49, 11, NULL, NULL),
(63, 50, 10, NULL, NULL),
(64, 51, 10, NULL, NULL),
(65, 51, 11, NULL, NULL),
(66, 52, 12, NULL, NULL),
(67, 53, 10, NULL, NULL),
(68, 53, 12, NULL, NULL),
(69, 54, 10, NULL, NULL),
(70, 55, 12, NULL, NULL),
(71, 56, 12, NULL, NULL),
(72, 57, 12, NULL, NULL),
(73, 58, 12, NULL, NULL),
(74, 59, 11, NULL, NULL),
(75, 60, 6, NULL, NULL),
(76, 60, 9, NULL, NULL),
(77, 60, 11, NULL, NULL),
(78, 61, 10, NULL, NULL),
(79, 61, 11, NULL, NULL),
(80, 62, 10, NULL, NULL),
(81, 62, 11, NULL, NULL),
(82, 63, 10, NULL, NULL),
(83, 63, 11, NULL, NULL),
(84, 64, 10, NULL, NULL),
(85, 65, 10, NULL, NULL),
(86, 66, 10, NULL, NULL),
(87, 66, 11, NULL, NULL),
(88, 67, 11, NULL, NULL),
(89, 68, 11, NULL, NULL),
(90, 69, 11, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('74QtQRoi92bdIOOqQwGIqRg7GnmIFHPjbexSAtnm', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoia0NucExuSkNiWmNpbmwyODN2WWNXR0RvVzdkWHdPVlE3S1BDQ2l1ciI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9vcmRlcnMiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aTozO30=', 1757993306),
('UnxM53EyhKTRAT7Gh46seesTfOG5Uy8lGCXUIbK7', 8, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiYlFXdG9MZkkyRVo5cU80SFNwZVdxQXVXVTVYMmRGT3N4SEpldFVCOSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzAwOiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYmxvZ3MvMTMtJUUxJTgwJTlFJUUxJTgwJUFEJUUxJTgwJTk0JUUxJTgwJUJBJUUxJTgwJUI4JUUxJTgwJTlEJUUxJTgwJTk0JUUxJTgwJUJBJUUxJTgwJUI4JUUxJTgwJTgwJUUxJTgwJUJCJUUxJTgwJTg0JUUxJTgwJUJBJUUxJTgwJTk5JUUxJTgwJUJFLWZsYWdzaGlwLWtpbGxlci0lRTElODAlOTQlRTElODAlODIlRTElODAlQUIlRTElODAlQjglRTElODAlODclRTElODAlQUQlRTElODAlQUYlRTElODAlQjglRTIlODAlOEMlRTIlODAlOEMlRTElODAlOUMlRTElODAlQjElRTElODAlQjgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aTo4O30=', 1757993571),
('V4SLNq4h2pn9nhsMbNWcxFBeINu9f0YTqYBR0cjG', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiUnMwelVOaVJCZUxkVDl6aXZPN1dMekVGWGE4ZThLdGQwbWtvVTNnSyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9kYXNoYm9hcmQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aTozO30=', 1758026549);

-- --------------------------------------------------------

--
-- Table structure for table `storages`
--

CREATE TABLE `storages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `storages`
--

INSERT INTO `storages` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, '2/16GB', '2025-08-29 10:14:35', '2025-08-29 10:14:35'),
(2, '2/32GB', '2025-08-29 10:15:11', '2025-08-29 10:15:11'),
(3, '3/32GB', '2025-08-29 10:15:21', '2025-08-29 10:15:21'),
(4, '3/64GB', '2025-08-29 10:15:31', '2025-08-29 10:15:31'),
(5, '4/64GB', '2025-08-29 10:15:40', '2025-08-29 10:15:40'),
(6, '4/128GB', '2025-08-29 10:15:48', '2025-08-29 10:15:48'),
(7, '6/64GB', '2025-08-29 10:15:58', '2025-08-29 10:15:58'),
(8, '6/128GB', '2025-08-29 10:16:06', '2025-08-29 10:16:06'),
(9, '6/256GB', '2025-08-29 10:16:14', '2025-08-29 10:16:14'),
(10, '8/128GB', '2025-08-29 10:16:24', '2025-08-29 10:16:24'),
(11, '8/256GB', '2025-08-29 10:16:33', '2025-08-29 10:16:33'),
(12, '12/256GB', '2025-08-29 10:16:42', '2025-08-29 10:16:42'),
(13, '12/512GB', '2025-08-29 10:16:53', '2025-08-29 10:16:53'),
(14, '12/1TB', '2025-08-29 10:17:04', '2025-08-29 10:17:04'),
(15, '16/1TB', '2025-08-29 10:17:12', '2025-08-29 10:17:12');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `is_admin` tinyint(1) NOT NULL DEFAULT 0,
  `avatar` varchar(255) DEFAULT NULL,
  `username` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `is_admin`, `avatar`, `username`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(2, 'Tin Aung Cho', 'tinaungcho@gmail.com', 0, NULL, 'tintin', NULL, '$2y$12$qGfEbxBW0P9y1fr6bSMwaugn41NATEzlJzuyYOU2xtFL9FFlRO/9u', NULL, '2025-09-09 23:50:33', '2025-09-09 23:50:33'),
(3, 'Shine si lwin', 'shinesilwin@gmail.com', 1, NULL, 'shine', NULL, '$2y$12$4/87PLL7VHiSrBYh8lS45uW2TogKDGfcNsgZllRMCTCU9NVwwumjy', NULL, '2025-09-10 14:17:26', '2025-09-10 14:17:26'),
(4, 'Aung Kaung Min', 'aungkaungmin@gmail.com', 0, NULL, 'aungkaungmin', NULL, '$2y$12$xfQnhUZZXRGhRvC0ogJN4OIXUUUZ1EMqovNQyQl8/17.ZHd.z.NC6', NULL, '2025-09-11 11:19:05', '2025-09-11 11:19:05'),
(5, 'Myo Min Thu', 'myominthu@gmail.com', 0, NULL, 'myo', NULL, '$2y$12$HOe8l3oO3acLSXsnrlxNsuwzIt1ox65bsHCH8fUQWuyUhyPpq.j9S', NULL, '2025-09-11 19:58:24', '2025-09-11 19:58:24'),
(6, 'Su Su', 'susu@gmail.com', 0, NULL, 'susu', NULL, '$2y$12$dWPbfldeFI4KL8JdfinTHue7Rp/RjrlbK7X9iRyZAkfucfyfSRwcq', NULL, '2025-09-11 23:54:11', '2025-09-11 23:54:11'),
(7, 'Tun Tun Myint', 'tuntun@gmail.com', 0, NULL, 'tuntun', NULL, '$2y$12$hMfmFeLGnGzyxVA6ULOxku7mTuAQI.kdR6hmfCn16Hp3bb6hZX7j.', NULL, '2025-09-15 10:24:19', '2025-09-15 10:24:19'),
(8, 'Zaw Hein Htet', 'zawheinhtet@gmail.com', 0, NULL, 'zawheinhtet', NULL, '$2y$12$mQrWx7Qmwx4H3aLylnuN2O5dJittzzeo9ZBspEAFmhixyva63c4uy', NULL, '2025-09-15 20:52:46', '2025-09-15 20:52:46');

-- --------------------------------------------------------

--
-- Table structure for table `wishlists`
--

CREATE TABLE `wishlists` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `phone_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `wishlists`
--

INSERT INTO `wishlists` (`id`, `user_id`, `phone_id`, `created_at`, `updated_at`) VALUES
(16, 5, 10, '2025-09-11 19:59:08', '2025-09-11 19:59:08'),
(18, 7, 7, '2025-09-15 10:24:28', '2025-09-15 10:24:28');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blogs_slug_unique` (`slug`),
  ADD KEY `blogs_category_id_foreign` (`category_id`),
  ADD KEY `blogs_brand_id_foreign` (`brand_id`);

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `carts_user_id_phone_id_unique` (`user_id`,`phone_id`),
  ADD KEY `carts_phone_id_foreign` (`phone_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `colors`
--
ALTER TABLE `colors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `comments_blog_id_foreign` (`blog_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_user_id_foreign` (`user_id`),
  ADD KEY `orders_phone_id_foreign` (`phone_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `phones`
--
ALTER TABLE `phones`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `phones_slug_unique` (`slug`),
  ADD KEY `phones_category_id_foreign` (`category_id`),
  ADD KEY `phones_brand_id_foreign` (`brand_id`);

--
-- Indexes for table `phone_storage`
--
ALTER TABLE `phone_storage`
  ADD PRIMARY KEY (`id`),
  ADD KEY `phone_storage_phone_id_foreign` (`phone_id`),
  ADD KEY `phone_storage_storage_id_foreign` (`storage_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `storages`
--
ALTER TABLE `storages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_username_unique` (`username`);

--
-- Indexes for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `wishlists_user_id_phone_id_unique` (`user_id`,`phone_id`),
  ADD KEY `wishlists_phone_id_foreign` (`phone_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `colors`
--
ALTER TABLE `colors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `phones`
--
ALTER TABLE `phones`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=74;

--
-- AUTO_INCREMENT for table `phone_storage`
--
ALTER TABLE `phone_storage`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=100;

--
-- AUTO_INCREMENT for table `storages`
--
ALTER TABLE `storages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `wishlists`
--
ALTER TABLE `wishlists`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `blogs`
--
ALTER TABLE `blogs`
  ADD CONSTRAINT `blogs_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `blogs_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_phone_id_foreign` FOREIGN KEY (`phone_id`) REFERENCES `phones` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `carts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `comments_blog_id_foreign` FOREIGN KEY (`blog_id`) REFERENCES `blogs` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_phone_id_foreign` FOREIGN KEY (`phone_id`) REFERENCES `phones` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `phones`
--
ALTER TABLE `phones`
  ADD CONSTRAINT `phones_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `phones_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `phone_storage`
--
ALTER TABLE `phone_storage`
  ADD CONSTRAINT `phone_storage_phone_id_foreign` FOREIGN KEY (`phone_id`) REFERENCES `phones` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `phone_storage_storage_id_foreign` FOREIGN KEY (`storage_id`) REFERENCES `storages` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD CONSTRAINT `wishlists_phone_id_foreign` FOREIGN KEY (`phone_id`) REFERENCES `phones` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `wishlists_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
