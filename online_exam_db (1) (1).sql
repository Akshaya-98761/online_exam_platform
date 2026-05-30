-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3308:3308
-- Generation Time: Feb 16, 2026 at 12:27 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `online_exam_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `accounts_facultyprofile`
--

CREATE TABLE `accounts_facultyprofile` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `department` varchar(100) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `accounts_facultyprofile`
--

INSERT INTO `accounts_facultyprofile` (`id`, `user_id`, `department`, `phone`, `created_at`) VALUES
(1, 5, 'cse', '8328051076', '2025-12-23 15:15:18.901393'),
(2, 6, 'cse', '8328051076', '2025-12-23 15:44:45.584376'),
(3, 7, 'cse', '8328051076', '2025-12-24 08:53:13.450359'),
(4, 10, 'cse', '8328051076', '2026-02-16 10:28:47.134555');

-- --------------------------------------------------------

--
-- Table structure for table `accounts_studentprofile`
--

CREATE TABLE `accounts_studentprofile` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `enrollment_no` varchar(50) NOT NULL,
  `semester` varchar(10) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `accounts_studentprofile`
--

INSERT INTO `accounts_studentprofile` (`id`, `user_id`, `enrollment_no`, `semester`, `phone`, `created_at`) VALUES
(1, 2, '20mc1a0502', '6', '', '2025-12-23 15:08:49.127258'),
(3, 4, '20mc1a0541', '5', '', '2025-12-23 15:13:36.830993'),
(5, 9, '20mc1a0506', '6', '8328051076', '2025-12-24 09:04:34.807196'),
(7, 12, '20mc1a05090', '6', '8328051076', '2026-02-16 10:36:30.349561'),
(8, 13, '20mc1a0554', '6', '8328051076', '2026-02-16 11:05:00.238187');

-- --------------------------------------------------------

--
-- Table structure for table `accounts_user`
--

CREATE TABLE `accounts_user` (
  `id` bigint(20) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  `role` varchar(20) NOT NULL,
  `current_session_id` varchar(255) DEFAULT NULL,
  `last_device_fingerprint` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `accounts_user`
--

INSERT INTO `accounts_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`, `role`, `current_session_id`, `last_device_fingerprint`) VALUES
(1, 'pbkdf2_sha256$600000$K4kfCSZ7Nc4UmkLpMit6HF$bKkyM6rjBCg07zkaaJsPAEuANBMvndEsg1D0VIlH3xw=', NULL, 1, 'venky123', '', '', '', 1, 1, '2025-12-23 14:48:55.758404', 'student', NULL, NULL),
(2, 'pbkdf2_sha256$600000$fFP0H2rGcrvxbAx3KYjvg8$PXp/UUSTWXW2n2wTImmypHZQ1fKvFehr0ZobJf1NMi8=', NULL, 0, 'venky', 'venkat', 'narayana', 'venkatanarayanaa900@gmail.com', 0, 1, '2025-12-23 15:08:48.806746', 'student', NULL, NULL),
(3, 'pbkdf2_sha256$600000$nExDH38IBPRKIbwwT6ASBX$raWWyDVl2qG0gesnJ+dCndJ/t6fKSytgbz9gThOwTyo=', NULL, 0, 'nara123', 'venkat', 'narayana', 'venkatanarayanaa900@gmail.com', 0, 1, '2025-12-23 15:12:03.124776', 'student', NULL, NULL),
(4, 'pbkdf2_sha256$600000$HlVMMw7crRdgzMXk2Ni5vt$pTYrCq3EqrurW/PJhnmtZBQIklF2OjQjnIVwwGFG/YU=', '2025-12-23 15:13:36.837983', 0, 'ram1234', 'k', 'ram', 'venkatanarayanaa900@gmail.com', 0, 1, '2025-12-23 15:13:36.473043', 'student', 'y0laolg6wald48g6x09dq66kk07540g6', '000278ed400d7cc7521a466550e5a9bc'),
(5, 'pbkdf2_sha256$600000$dIBpDtDOPKkgZ6TKl91TOD$VZEDW/gf+jcs0HuB+WKuhwXQ/psCFtkiwfiUXjkRqa4=', '2025-12-23 15:15:18.910403', 0, 'admin502', 'narayana', 'atla', 'venkatanarayanaa900@gmail.com', 0, 1, '2025-12-23 15:15:18.591766', 'faculty', 'ff0z1cql1ze16ani42y9b9ac1mso7yyo', '000278ed400d7cc7521a466550e5a9bc'),
(6, 'pbkdf2_sha256$600000$4l5HnA1x4GzJZOUkQXgEox$JsgiZU3DEFTT7U0IDxggxsp/iQ3/DU8M3foHgkUih80=', '2025-12-23 15:44:45.597924', 0, 'admin504', 'narayana', 'atla', 'venkatanarayanaa900@gmail.com', 0, 1, '2025-12-23 15:44:44.769243', 'faculty', 'eu8xv6gj0t8bq3kjydjcw1o4yvlf4zkq', '000278ed400d7cc7521a466550e5a9bc'),
(7, 'pbkdf2_sha256$600000$vIcd4ECvTgAtgmnDeISlFa$bbS6HDTXE5qpN/PQyu/hc/k9yixRSKYBNz3EoyDMRYQ=', '2025-12-25 09:51:57.696097', 0, 'faculty', 'venkat', 'narayana', 'atla@gmail.com', 0, 1, '2025-12-24 08:53:12.578383', 'faculty', 'xmcg4zjnutqtsgxqev22366whxomu6q3', '000278ed400d7cc7521a466550e5a9bc'),
(8, 'pbkdf2_sha256$600000$3fH5UQpmXDfJyC504ovuJ6$sAWTv4CVFnnIjpkHb0wPkAvl8myqrqGmEXnGuggKVNQ=', NULL, 0, 'ram', 'k', 'ram', 'venkatanarayanaa900@gmail.com', 0, 1, '2025-12-24 09:03:37.872617', 'student', NULL, NULL),
(9, 'pbkdf2_sha256$600000$ppvnzxaCj8tXgWHDKQ9q85$RqP3hB3fjbHCoTP8IPjAWhaR+V+p8S2XZrMKUMlLIlY=', '2025-12-24 10:05:03.968623', 0, 'venky12', 'k', 'ram', 'venkatanarayanaa900@gmail.com', 0, 1, '2025-12-24 09:04:34.044241', 'student', '3hd6qxf5g1m68tdjmmne8emgz7bzo8to', '000278ed400d7cc7521a466550e5a9bc'),
(10, 'pbkdf2_sha256$600000$g7wy89EI68bTfRdvdo6ZaD$XuuQi/97PKH2YvlWORetfhUl8DVCHvXXaDbkz7RYQXA=', '2026-02-16 11:23:23.358807', 0, 'ram143', 'kasturi', 'ram143', 'ram@gmail.com', 0, 1, '2026-02-16 10:28:46.843527', 'faculty', 'hunvf5awgjkyhht7uq9gau08p4j0fzvw', '8f750c804bca56a0d5da3fd3b072f731'),
(11, 'pbkdf2_sha256$600000$E8GR1CvvBAciXoEqqsHKAx$1fVsuZnHvsxHpYgxHpvNphYO/KPK/JohRXHK5cKMm2E=', '2026-02-16 11:22:20.867225', 0, 'narayana', 'atla', 'narayana', 'venkat@gmail.com', 0, 1, '2026-02-16 10:35:54.871514', 'student', 'y6huwlccshe0ofnvcsenk1mle0hpzoxs', '8f750c804bca56a0d5da3fd3b072f731'),
(12, 'pbkdf2_sha256$600000$vP68PLizFV02iyDHeFsZVc$CtP5ImV0XKTgjs27hCwXAJiQ8FhRE+RooAxCTb3WlK8=', '2026-02-16 10:36:30.357821', 0, 'narayana1', 'atla', 'narayana', 'venkat@gmail.com', 0, 1, '2026-02-16 10:36:29.996659', 'student', 'modhtoxqm04tx3pof5svnaleq2328s4q', '8f750c804bca56a0d5da3fd3b072f731'),
(13, 'pbkdf2_sha256$600000$y3651xxhFRlJjwvU38nCtc$faytonJNte0x+QTA8PjsNP1O4V/eN+NtldxKbonjnSc=', '2026-02-16 11:22:50.073234', 0, 'siva', 'siva', 'siva', 'siva@gmail.com', 0, 1, '2026-02-16 11:04:59.981399', 'student', 'qzfr2kvqhpi99jpzuhof9z6qex080rzi', '8f750c804bca56a0d5da3fd3b072f731');

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add permission', 1, 'add_permission'),
(2, 'Can change permission', 1, 'change_permission'),
(3, 'Can delete permission', 1, 'delete_permission'),
(4, 'Can view permission', 1, 'view_permission'),
(5, 'Can add group', 2, 'add_group'),
(6, 'Can change group', 2, 'change_group'),
(7, 'Can delete group', 2, 'delete_group'),
(8, 'Can view group', 2, 'view_group'),
(9, 'Can add content type', 3, 'add_contenttype'),
(10, 'Can change content type', 3, 'change_contenttype'),
(11, 'Can delete content type', 3, 'delete_contenttype'),
(12, 'Can view content type', 3, 'view_contenttype'),
(13, 'Can add session', 4, 'add_session'),
(14, 'Can change session', 4, 'change_session'),
(15, 'Can delete session', 4, 'delete_session'),
(16, 'Can view session', 4, 'view_session'),
(17, 'Can add user', 5, 'add_user'),
(18, 'Can change user', 5, 'change_user'),
(19, 'Can delete user', 5, 'delete_user'),
(20, 'Can view user', 5, 'view_user'),
(21, 'Can add faculty profile', 6, 'add_facultyprofile'),
(22, 'Can change faculty profile', 6, 'change_facultyprofile'),
(23, 'Can delete faculty profile', 6, 'delete_facultyprofile'),
(24, 'Can view faculty profile', 6, 'view_facultyprofile'),
(25, 'Can add student profile', 7, 'add_studentprofile'),
(26, 'Can change student profile', 7, 'change_studentprofile'),
(27, 'Can delete student profile', 7, 'delete_studentprofile'),
(28, 'Can view student profile', 7, 'view_studentprofile'),
(29, 'Can add exam', 8, 'add_exam'),
(30, 'Can change exam', 8, 'change_exam'),
(31, 'Can delete exam', 8, 'delete_exam'),
(32, 'Can view exam', 8, 'view_exam'),
(33, 'Can add question', 9, 'add_question'),
(34, 'Can change question', 9, 'change_question'),
(35, 'Can delete question', 9, 'delete_question'),
(36, 'Can view question', 9, 'view_question'),
(37, 'Can add exam attempt', 10, 'add_examattempt'),
(38, 'Can change exam attempt', 10, 'change_examattempt'),
(39, 'Can delete exam attempt', 10, 'delete_examattempt'),
(40, 'Can view exam attempt', 10, 'view_examattempt'),
(41, 'Can add exam answer', 11, 'add_examanswer'),
(42, 'Can change exam answer', 11, 'change_examanswer'),
(43, 'Can delete exam answer', 11, 'delete_examanswer'),
(44, 'Can view exam answer', 11, 'view_examanswer'),
(45, 'Can add cheating log', 12, 'add_cheatinglog'),
(46, 'Can change cheating log', 12, 'change_cheatinglog'),
(47, 'Can delete cheating log', 12, 'delete_cheatinglog'),
(48, 'Can view cheating log', 12, 'view_cheatinglog'),
(49, 'Can add log entry', 13, 'add_logentry'),
(50, 'Can change log entry', 13, 'change_logentry'),
(51, 'Can delete log entry', 13, 'delete_logentry'),
(52, 'Can view log entry', 13, 'view_logentry');

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(6, 'accounts', 'facultyprofile'),
(7, 'accounts', 'studentprofile'),
(5, 'accounts', 'user'),
(13, 'admin', 'logentry'),
(2, 'auth', 'group'),
(1, 'auth', 'permission'),
(3, 'contenttypes', 'contenttype'),
(12, 'exams', 'cheatinglog'),
(8, 'exams', 'exam'),
(11, 'exams', 'examanswer'),
(10, 'exams', 'examattempt'),
(9, 'exams', 'question'),
(4, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2025-12-23 14:47:17.971099'),
(2, 'contenttypes', '0002_remove_content_type_name', '2025-12-23 14:47:18.017899'),
(3, 'auth', '0001_initial', '2025-12-23 14:47:18.171477'),
(4, 'auth', '0002_alter_permission_name_max_length', '2025-12-23 14:47:18.197186'),
(5, 'auth', '0003_alter_user_email_max_length', '2025-12-23 14:47:18.204722'),
(6, 'auth', '0004_alter_user_username_opts', '2025-12-23 14:47:18.208738'),
(7, 'auth', '0005_alter_user_last_login_null', '2025-12-23 14:47:18.215014'),
(8, 'auth', '0006_require_contenttypes_0002', '2025-12-23 14:47:18.218284'),
(9, 'auth', '0007_alter_validators_add_error_messages', '2025-12-23 14:47:18.223302'),
(10, 'auth', '0008_alter_user_username_max_length', '2025-12-23 14:47:18.227301'),
(11, 'auth', '0009_alter_user_last_name_max_length', '2025-12-23 14:47:18.233305'),
(12, 'auth', '0010_alter_group_name_max_length', '2025-12-23 14:47:18.239951'),
(13, 'auth', '0011_update_proxy_permissions', '2025-12-23 14:47:18.254771'),
(14, 'auth', '0012_alter_user_first_name_max_length', '2025-12-23 14:47:18.254771'),
(15, 'sessions', '0001_initial', '2025-12-23 15:09:40.091485'),
(16, 'admin', '0001_initial', '2025-12-24 08:52:18.170989'),
(17, 'admin', '0002_logentry_remove_auto_add', '2025-12-24 08:52:18.185776'),
(18, 'admin', '0003_logentry_add_action_flag_choices', '2025-12-24 08:52:18.199525'),
(19, 'exams', '0001_initial', '2026-02-16 11:17:03.878815');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('eu8xv6gj0t8bq3kjydjcw1o4yvlf4zkq', '.eJxVjEEOwiAQRe_C2pCCnQFcuu8ZyACDVA0kpV0Z765NutDtf-_9l_C0rcVvnRc_J3ERKE6_W6D44LqDdKd6azK2ui5zkLsiD9rl1BI_r4f7d1Col28dgAcGp6xhhKRTBrLKMWB2eHaGQRkEFbJBjYGB4mApGhyjMiGOpMX7A92NN8A:1vY4dB:RVymW0edq6q8Hl1acXJOjAkQu_SHq1aHEVozDpOH9Ws', '2025-12-23 16:49:01.233377'),
('qbu7zr5kxxgky22mdoax3vrojvy2iq4r', 'e30:1vrvqR:3XgAKVKnAEc7sYoZlx0OIRD4oeShwsselYqiIk_Wer8', '2026-02-16 11:28:47.134555');

-- --------------------------------------------------------

--
-- Table structure for table `exams_cheatinglog`
--

CREATE TABLE `exams_cheatinglog` (
  `id` bigint(20) NOT NULL,
  `timestamp` datetime(6) NOT NULL,
  `violation_type` varchar(100) NOT NULL,
  `details` longtext NOT NULL,
  `attempt_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `exams_cheatinglog`
--

INSERT INTO `exams_cheatinglog` (`id`, `timestamp`, `violation_type`, `details`, `attempt_id`) VALUES
(1, '2026-02-16 11:22:52.540462', 'TAB_SWITCH_WARNING', '', 2),
(2, '2026-02-16 11:22:56.484509', 'TAB_SWITCH', '', 2);

-- --------------------------------------------------------

--
-- Table structure for table `exams_exam`
--

CREATE TABLE `exams_exam` (
  `id` bigint(20) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` longtext NOT NULL,
  `duration_minutes` int(10) UNSIGNED NOT NULL CHECK (`duration_minutes` >= 0),
  `total_marks` int(10) UNSIGNED NOT NULL CHECK (`total_marks` >= 0),
  `passing_marks` int(10) UNSIGNED NOT NULL CHECK (`passing_marks` >= 0),
  `start_datetime` datetime(6) NOT NULL,
  `end_datetime` datetime(6) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `created_by_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `exams_exam`
--

INSERT INTO `exams_exam` (`id`, `title`, `description`, `duration_minutes`, `total_marks`, `passing_marks`, `start_datetime`, `end_datetime`, `is_active`, `created_at`, `created_by_id`) VALUES
(1, 'RVNS moc test', 'moc 1', 10, 10, 5, '2026-02-16 11:20:53.386655', '2026-02-16 11:20:53.386655', 1, '2026-02-16 11:20:53.387561', 10);

-- --------------------------------------------------------

--
-- Table structure for table `exams_examanswer`
--

CREATE TABLE `exams_examanswer` (
  `id` bigint(20) NOT NULL,
  `selected_answer` varchar(1) NOT NULL,
  `is_correct` tinyint(1) NOT NULL,
  `attempt_id` bigint(20) NOT NULL,
  `question_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `exams_examanswer`
--

INSERT INTO `exams_examanswer` (`id`, `selected_answer`, `is_correct`, `attempt_id`, `question_id`) VALUES
(2, 'B', 1, 1, 1),
(3, 'B', 1, 1, 2);

-- --------------------------------------------------------

--
-- Table structure for table `exams_examattempt`
--

CREATE TABLE `exams_examattempt` (
  `id` bigint(20) NOT NULL,
  `started_at` datetime(6) NOT NULL,
  `submitted_at` datetime(6) DEFAULT NULL,
  `obtained_marks` int(11) NOT NULL,
  `total_marks` int(10) UNSIGNED NOT NULL CHECK (`total_marks` >= 0),
  `is_passed` tinyint(1) NOT NULL,
  `status` varchar(20) NOT NULL,
  `session_id` varchar(255) NOT NULL,
  `device_fingerprint` varchar(255) NOT NULL,
  `exam_id` bigint(20) NOT NULL,
  `student_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `exams_examattempt`
--

INSERT INTO `exams_examattempt` (`id`, `started_at`, `submitted_at`, `obtained_marks`, `total_marks`, `is_passed`, `status`, `session_id`, `device_fingerprint`, `exam_id`, `student_id`) VALUES
(1, '2026-02-16 11:22:22.436349', '2026-02-16 11:22:30.932178', 10, 10, 1, 'submitted', '', '', 1, 11),
(2, '2026-02-16 11:22:51.659798', '2026-02-16 11:22:56.490506', 0, 10, 0, 'submitted', '', '', 1, 13);

-- --------------------------------------------------------

--
-- Table structure for table `exams_question`
--

CREATE TABLE `exams_question` (
  `id` bigint(20) NOT NULL,
  `question_text` longtext NOT NULL,
  `option_a` varchar(200) NOT NULL,
  `option_b` varchar(200) NOT NULL,
  `option_c` varchar(200) NOT NULL,
  `option_d` varchar(200) NOT NULL,
  `correct_answer` varchar(1) NOT NULL,
  `marks` int(10) UNSIGNED NOT NULL CHECK (`marks` >= 0),
  `created_at` datetime(6) NOT NULL,
  `exam_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `exams_question`
--

INSERT INTO `exams_question` (`id`, `question_text`, `option_a`, `option_b`, `option_c`, `option_d`, `correct_answer`, `marks`, `created_at`, `exam_id`) VALUES
(1, 'list is denoted with', '()', '[]', '{}', 'none', 'B', 5, '2026-02-16 11:21:26.708721', 1),
(2, 'dictionary is denoted with', '[]', '{}', '()', 'both a and b', 'B', 5, '2026-02-16 11:22:11.977548', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `accounts_facultyprofile`
--
ALTER TABLE `accounts_facultyprofile`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `accounts_facultyprofile_user_id` (`user_id`);

--
-- Indexes for table `accounts_studentprofile`
--
ALTER TABLE `accounts_studentprofile`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `enrollment_no` (`enrollment_no`),
  ADD UNIQUE KEY `accounts_studentprofile_user_id` (`user_id`);

--
-- Indexes for table `accounts_user`
--
ALTER TABLE `accounts_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_accounts_user_id` (`user_id`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indexes for table `exams_cheatinglog`
--
ALTER TABLE `exams_cheatinglog`
  ADD PRIMARY KEY (`id`),
  ADD KEY `exams_cheatinglog_attempt_id_2aa840b1_fk_exams_examattempt_id` (`attempt_id`);

--
-- Indexes for table `exams_exam`
--
ALTER TABLE `exams_exam`
  ADD PRIMARY KEY (`id`),
  ADD KEY `exams_exam_created_by_id_41730b16_fk_accounts_user_id` (`created_by_id`);

--
-- Indexes for table `exams_examanswer`
--
ALTER TABLE `exams_examanswer`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `exams_examanswer_attempt_id_question_id_1ad01413_uniq` (`attempt_id`,`question_id`),
  ADD KEY `exams_examanswer_question_id_b329b972_fk_exams_question_id` (`question_id`);

--
-- Indexes for table `exams_examattempt`
--
ALTER TABLE `exams_examattempt`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `exams_examattempt_exam_id_student_id_6754fa0e_uniq` (`exam_id`,`student_id`),
  ADD KEY `exams_examattempt_student_id_852934f6_fk_accounts_user_id` (`student_id`);

--
-- Indexes for table `exams_question`
--
ALTER TABLE `exams_question`
  ADD PRIMARY KEY (`id`),
  ADD KEY `exams_question_exam_id_85081c44_fk_exams_exam_id` (`exam_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `accounts_facultyprofile`
--
ALTER TABLE `accounts_facultyprofile`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `accounts_studentprofile`
--
ALTER TABLE `accounts_studentprofile`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `accounts_user`
--
ALTER TABLE `accounts_user`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `exams_cheatinglog`
--
ALTER TABLE `exams_cheatinglog`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `exams_exam`
--
ALTER TABLE `exams_exam`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `exams_examanswer`
--
ALTER TABLE `exams_examanswer`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `exams_examattempt`
--
ALTER TABLE `exams_examattempt`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `exams_question`
--
ALTER TABLE `exams_question`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `accounts_facultyprofile`
--
ALTER TABLE `accounts_facultyprofile`
  ADD CONSTRAINT `accounts_facultyprofile_user_id` FOREIGN KEY (`user_id`) REFERENCES `accounts_user` (`id`);

--
-- Constraints for table `accounts_studentprofile`
--
ALTER TABLE `accounts_studentprofile`
  ADD CONSTRAINT `accounts_studentprofile_user_id` FOREIGN KEY (`user_id`) REFERENCES `accounts_user` (`id`);

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_accounts_user_id` FOREIGN KEY (`user_id`) REFERENCES `accounts_user` (`id`);

--
-- Constraints for table `exams_cheatinglog`
--
ALTER TABLE `exams_cheatinglog`
  ADD CONSTRAINT `exams_cheatinglog_attempt_id_2aa840b1_fk_exams_examattempt_id` FOREIGN KEY (`attempt_id`) REFERENCES `exams_examattempt` (`id`);

--
-- Constraints for table `exams_exam`
--
ALTER TABLE `exams_exam`
  ADD CONSTRAINT `exams_exam_created_by_id_41730b16_fk_accounts_user_id` FOREIGN KEY (`created_by_id`) REFERENCES `accounts_user` (`id`);

--
-- Constraints for table `exams_examanswer`
--
ALTER TABLE `exams_examanswer`
  ADD CONSTRAINT `exams_examanswer_attempt_id_3ba11114_fk_exams_examattempt_id` FOREIGN KEY (`attempt_id`) REFERENCES `exams_examattempt` (`id`),
  ADD CONSTRAINT `exams_examanswer_question_id_b329b972_fk_exams_question_id` FOREIGN KEY (`question_id`) REFERENCES `exams_question` (`id`);

--
-- Constraints for table `exams_examattempt`
--
ALTER TABLE `exams_examattempt`
  ADD CONSTRAINT `exams_examattempt_exam_id_a836ae5c_fk_exams_exam_id` FOREIGN KEY (`exam_id`) REFERENCES `exams_exam` (`id`),
  ADD CONSTRAINT `exams_examattempt_student_id_852934f6_fk_accounts_user_id` FOREIGN KEY (`student_id`) REFERENCES `accounts_user` (`id`);

--
-- Constraints for table `exams_question`
--
ALTER TABLE `exams_question`
  ADD CONSTRAINT `exams_question_exam_id_85081c44_fk_exams_exam_id` FOREIGN KEY (`exam_id`) REFERENCES `exams_exam` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
