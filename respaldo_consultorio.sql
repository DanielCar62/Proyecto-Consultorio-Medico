-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         12.2.2-MariaDB - MariaDB Server
-- SO del servidor:              Win64
-- HeidiSQL Versión:             12.16.0.7229
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Volcando estructura de base de datos para consultorio_bd
CREATE DATABASE IF NOT EXISTS `consultorio_bd` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci */;
USE `consultorio_bd`;

-- Volcando estructura para tabla consultorio_bd.auth_group
CREATE TABLE IF NOT EXISTS `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla consultorio_bd.auth_group: ~2 rows (aproximadamente)
INSERT INTO `auth_group` (`id`, `name`) VALUES
	(1, 'Medico'),
	(2, 'Recepcionista');

-- Volcando estructura para tabla consultorio_bd.auth_group_permissions
CREATE TABLE IF NOT EXISTS `auth_group_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla consultorio_bd.auth_group_permissions: ~0 rows (aproximadamente)

-- Volcando estructura para tabla consultorio_bd.auth_permission
CREATE TABLE IF NOT EXISTS `auth_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla consultorio_bd.auth_permission: ~40 rows (aproximadamente)
INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
	(1, 'Can add log entry', 1, 'add_logentry'),
	(2, 'Can change log entry', 1, 'change_logentry'),
	(3, 'Can delete log entry', 1, 'delete_logentry'),
	(4, 'Can view log entry', 1, 'view_logentry'),
	(5, 'Can add permission', 3, 'add_permission'),
	(6, 'Can change permission', 3, 'change_permission'),
	(7, 'Can delete permission', 3, 'delete_permission'),
	(8, 'Can view permission', 3, 'view_permission'),
	(9, 'Can add group', 2, 'add_group'),
	(10, 'Can change group', 2, 'change_group'),
	(11, 'Can delete group', 2, 'delete_group'),
	(12, 'Can view group', 2, 'view_group'),
	(13, 'Can add user', 4, 'add_user'),
	(14, 'Can change user', 4, 'change_user'),
	(15, 'Can delete user', 4, 'delete_user'),
	(16, 'Can view user', 4, 'view_user'),
	(17, 'Can add content type', 5, 'add_contenttype'),
	(18, 'Can change content type', 5, 'change_contenttype'),
	(19, 'Can delete content type', 5, 'delete_contenttype'),
	(20, 'Can view content type', 5, 'view_contenttype'),
	(21, 'Can add session', 6, 'add_session'),
	(22, 'Can change session', 6, 'change_session'),
	(23, 'Can delete session', 6, 'delete_session'),
	(24, 'Can view session', 6, 'view_session'),
	(25, 'Can add paciente', 9, 'add_paciente'),
	(26, 'Can change paciente', 9, 'change_paciente'),
	(27, 'Can delete paciente', 9, 'delete_paciente'),
	(28, 'Can view paciente', 9, 'view_paciente'),
	(29, 'Can add historial clinico', 8, 'add_historialclinico'),
	(30, 'Can change historial clinico', 8, 'change_historialclinico'),
	(31, 'Can delete historial clinico', 8, 'delete_historialclinico'),
	(32, 'Can view historial clinico', 8, 'view_historialclinico'),
	(33, 'Can add cita', 7, 'add_cita'),
	(34, 'Can change cita', 7, 'change_cita'),
	(35, 'Can delete cita', 7, 'delete_cita'),
	(36, 'Can view cita', 7, 'view_cita'),
	(37, 'Can add receta', 10, 'add_receta'),
	(38, 'Can change receta', 10, 'change_receta'),
	(39, 'Can delete receta', 10, 'delete_receta'),
	(40, 'Can view receta', 10, 'view_receta'),
	(41, 'Can add historial', 11, 'add_historial'),
	(42, 'Can change historial', 11, 'change_historial'),
	(43, 'Can delete historial', 11, 'delete_historial'),
	(44, 'Can view historial', 11, 'view_historial');

-- Volcando estructura para tabla consultorio_bd.auth_user
CREATE TABLE IF NOT EXISTS `auth_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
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
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla consultorio_bd.auth_user: ~3 rows (aproximadamente)
INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
	(1, 'pbkdf2_sha256$1200000$z7Wwz1buSI8ILr0N6aTiAF$Ng1QK3MabESheI2T/h6+mZhSJhjZF1cMClUHOcYa8Gs=', '2026-04-22 23:59:43.903554', 1, 'admin', '', '', '', 1, 1, '2026-03-27 19:56:49.517528'),
	(2, 'pbkdf2_sha256$1200000$bsRD3lCSsCCdXOD0a6dqAm$0TVwGT+uC0uQTzF+F2fOxFLn7eCYOAOujzvpZIHIB5k=', '2026-03-31 23:40:50.867259', 0, 'Juan_medico', '', '', '', 1, 1, '2026-03-28 22:36:07.000000'),
	(3, 'pbkdf2_sha256$1200000$OR6BYVYpHha8ISNKGvk15q$aRcVdIA/EEC3Nq9Od1q3sgorvFkvz5iolbqDwrGFcm4=', '2026-03-31 23:39:55.064694', 0, 'Ana_recepcion', '', '', '', 0, 1, '2026-03-28 22:38:14.000000');

-- Volcando estructura para tabla consultorio_bd.auth_user_groups
CREATE TABLE IF NOT EXISTS `auth_user_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla consultorio_bd.auth_user_groups: ~2 rows (aproximadamente)
INSERT INTO `auth_user_groups` (`id`, `user_id`, `group_id`) VALUES
	(1, 2, 1),
	(2, 3, 2);

-- Volcando estructura para tabla consultorio_bd.auth_user_user_permissions
CREATE TABLE IF NOT EXISTS `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla consultorio_bd.auth_user_user_permissions: ~0 rows (aproximadamente)

-- Volcando estructura para tabla consultorio_bd.clinica_cita
CREATE TABLE IF NOT EXISTS `clinica_cita` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `fecha` date DEFAULT NULL,
  `hora` time(6) DEFAULT NULL,
  `paciente_id` bigint(20) NOT NULL,
  `atendida` tinyint(1) NOT NULL,
  `pagada` tinyint(1) NOT NULL,
  `en_consulta` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `clinica_cita_paciente_id_f4dc0bbc_fk_clinica_paciente_id` (`paciente_id`),
  CONSTRAINT `clinica_cita_paciente_id_f4dc0bbc_fk_clinica_paciente_id` FOREIGN KEY (`paciente_id`) REFERENCES `clinica_paciente` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla consultorio_bd.clinica_cita: ~1 rows (aproximadamente)
INSERT INTO `clinica_cita` (`id`, `fecha`, `hora`, `paciente_id`, `atendida`, `pagada`, `en_consulta`) VALUES
	(48, '2026-04-22', '18:57:00.000000', 26, 1, 1, 0);

-- Volcando estructura para tabla consultorio_bd.clinica_historial
CREATE TABLE IF NOT EXISTS `clinica_historial` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `fecha_consulta` date NOT NULL,
  `peso` varchar(10) DEFAULT NULL,
  `presion_arterial` varchar(10) DEFAULT NULL,
  `sintomas` longtext NOT NULL,
  `diagnostico` longtext NOT NULL,
  `tratamiento` longtext NOT NULL,
  `paciente_id` bigint(20) NOT NULL,
  `alergias` longtext DEFAULT NULL,
  `altura` varchar(10) DEFAULT NULL,
  `frecuencia_cardiaca` varchar(10) DEFAULT NULL,
  `temperatura` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `clinica_historial_paciente_id_c229bd3a_fk_clinica_paciente_id` (`paciente_id`),
  CONSTRAINT `clinica_historial_paciente_id_c229bd3a_fk_clinica_paciente_id` FOREIGN KEY (`paciente_id`) REFERENCES `clinica_paciente` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla consultorio_bd.clinica_historial: ~1 rows (aproximadamente)
INSERT INTO `clinica_historial` (`id`, `fecha_consulta`, `peso`, `presion_arterial`, `sintomas`, `diagnostico`, `tratamiento`, `paciente_id`, `alergias`, `altura`, `frecuencia_cardiaca`, `temperatura`) VALUES
	(31, '2026-04-22', '80', '120/80', 'Dolor de cabeza', 'Migraña', 'Ibuprofeno de 500mg ', 26, 'Ninguna', '1.80', '75', '36.5');

-- Volcando estructura para tabla consultorio_bd.clinica_paciente
CREATE TABLE IF NOT EXISTS `clinica_paciente` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre_completo` varchar(50) NOT NULL,
  `fecha_nacimiento` date NOT NULL,
  `contacto_emergencia` varchar(100) NOT NULL,
  `telefono` varchar(10) DEFAULT NULL,
  `correo` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla consultorio_bd.clinica_paciente: ~1 rows (aproximadamente)
INSERT INTO `clinica_paciente` (`id`, `nombre_completo`, `fecha_nacimiento`, `contacto_emergencia`, `telefono`, `correo`) VALUES
	(26, 'Alfredo Carmona', '2000-02-24', '', '5523659825', 'alfredo@gmail.com');

-- Volcando estructura para tabla consultorio_bd.clinica_receta
CREATE TABLE IF NOT EXISTS `clinica_receta` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `medicamentos` longtext NOT NULL,
  `historial_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `clinica_receta_historial_id_a3db9adb_fk_clinica_historial_id` (`historial_id`),
  CONSTRAINT `clinica_receta_historial_id_a3db9adb_fk_clinica_historial_id` FOREIGN KEY (`historial_id`) REFERENCES `clinica_historial` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla consultorio_bd.clinica_receta: ~0 rows (aproximadamente)

-- Volcando estructura para tabla consultorio_bd.django_admin_log
CREATE TABLE IF NOT EXISTS `django_admin_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) unsigned NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla consultorio_bd.django_admin_log: ~8 rows (aproximadamente)
INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
	(1, '2026-03-28 22:32:18.654266', '1', 'medico', 1, '[{"added": {}}]', 2, 1),
	(2, '2026-03-28 22:32:36.344193', '2', 'Recepcionista', 1, '[{"added": {}}]', 2, 1),
	(3, '2026-03-28 22:32:45.693721', '1', 'Medico', 2, '[{"changed": {"fields": ["Name"]}}]', 2, 1),
	(4, '2026-03-28 22:36:08.186703', '2', 'Juan_medico', 1, '[{"added": {}}]', 4, 1),
	(5, '2026-03-28 22:37:06.872957', '2', 'Juan_medico', 2, '[{"changed": {"fields": ["Groups"]}}]', 4, 1),
	(6, '2026-03-28 22:38:15.505384', '3', 'Ana_recepcion', 1, '[{"added": {}}]', 4, 1),
	(7, '2026-03-28 22:38:24.007456', '3', 'Ana_recepcion', 2, '[{"changed": {"fields": ["Groups"]}}]', 4, 1),
	(8, '2026-03-29 03:05:50.124899', '1', 'Daniel', 1, '[{"added": {}}]', 9, 1),
	(9, '2026-03-30 04:22:05.375380', '2', 'Juan_medico', 2, '[{"changed": {"fields": ["Staff status"]}}]', 4, 1);

-- Volcando estructura para tabla consultorio_bd.django_content_type
CREATE TABLE IF NOT EXISTS `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla consultorio_bd.django_content_type: ~10 rows (aproximadamente)
INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
	(1, 'admin', 'logentry'),
	(2, 'auth', 'group'),
	(3, 'auth', 'permission'),
	(4, 'auth', 'user'),
	(5, 'contenttypes', 'contenttype'),
	(6, 'sessions', 'session'),
	(7, 'clinica', 'cita'),
	(8, 'clinica', 'historialclinico'),
	(9, 'clinica', 'paciente'),
	(10, 'clinica', 'receta'),
	(11, 'clinica', 'historial');

-- Volcando estructura para tabla consultorio_bd.django_migrations
CREATE TABLE IF NOT EXISTS `django_migrations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla consultorio_bd.django_migrations: ~23 rows (aproximadamente)
INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
	(1, 'contenttypes', '0001_initial', '2026-03-27 19:49:20.852244'),
	(2, 'auth', '0001_initial', '2026-03-27 19:49:21.157202'),
	(3, 'admin', '0001_initial', '2026-03-27 19:49:21.219835'),
	(4, 'admin', '0002_logentry_remove_auto_add', '2026-03-27 19:49:21.225811'),
	(5, 'admin', '0003_logentry_add_action_flag_choices', '2026-03-27 19:49:21.230731'),
	(6, 'contenttypes', '0002_remove_content_type_name', '2026-03-27 19:49:21.278641'),
	(7, 'auth', '0002_alter_permission_name_max_length', '2026-03-27 19:49:21.308064'),
	(8, 'auth', '0003_alter_user_email_max_length', '2026-03-27 19:49:21.327323'),
	(9, 'auth', '0004_alter_user_username_opts', '2026-03-27 19:49:21.332856'),
	(10, 'auth', '0005_alter_user_last_login_null', '2026-03-27 19:49:21.361025'),
	(11, 'auth', '0006_require_contenttypes_0002', '2026-03-27 19:49:21.363036'),
	(12, 'auth', '0007_alter_validators_add_error_messages', '2026-03-27 19:49:21.369230'),
	(13, 'auth', '0008_alter_user_username_max_length', '2026-03-27 19:49:21.388176'),
	(14, 'auth', '0009_alter_user_last_name_max_length', '2026-03-27 19:49:21.407495'),
	(15, 'auth', '0010_alter_group_name_max_length', '2026-03-27 19:49:21.426375'),
	(16, 'auth', '0011_update_proxy_permissions', '2026-03-27 19:49:21.432943'),
	(17, 'auth', '0012_alter_user_first_name_max_length', '2026-03-27 19:49:21.452260'),
	(18, 'clinica', '0001_initial', '2026-03-27 19:49:21.627031'),
	(19, 'sessions', '0001_initial', '2026-03-27 19:49:21.655472'),
	(20, 'clinica', '0002_remove_cita_estado_remove_cita_medico_and_more', '2026-03-29 01:28:10.772422'),
	(21, 'clinica', '0003_historial_alter_receta_historial_and_more', '2026-03-29 02:45:18.163707'),
	(22, 'clinica', '0004_remove_cita_correo_remove_cita_nombre_paciente_and_more', '2026-03-29 03:45:25.325229'),
	(23, 'clinica', '0005_paciente_telefono', '2026-03-29 04:12:20.030504'),
	(24, 'clinica', '0006_remove_paciente_alergias_remove_paciente_dni_and_more', '2026-03-30 03:45:43.833398'),
	(25, 'clinica', '0007_cita_atendida', '2026-03-30 04:59:55.931256'),
	(26, 'clinica', '0008_cita_pagada', '2026-03-30 05:20:56.594041'),
	(27, 'clinica', '0009_cita_en_consulta', '2026-03-30 18:32:16.323840'),
	(28, 'clinica', '0010_historial_alergias_historial_altura_and_more', '2026-03-31 02:33:32.882093'),
	(29, 'clinica', '0011_alter_historial_altura_and_more', '2026-03-31 03:23:25.922905');

-- Volcando estructura para tabla consultorio_bd.django_session
CREATE TABLE IF NOT EXISTS `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla consultorio_bd.django_session: ~1 rows (aproximadamente)
INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
	('e4ymtrjeydrw1bvhd5zp2bcsgax9b0ty', '.eJxVjMsOwiAQRf-FtSGUdoC6dO83kGFmkKqBpI-V8d-1SRe6veec-1IRt7XEbZE5TqzOqlen3y0hPaTugO9Yb01Tq-s8Jb0r-qCLvjaW5-Vw_w4KLuVbYyAch9D3nctJDFs2HhiEvYdkApCnbnTWD2SBMlDAkYNPmcQaRwOo9wfpIDgT:1w7HrE:fQ_PdcWFgbdUiOOJtPpnXktqCn7EWyONsQIBULzT47I', '2026-04-13 19:01:04.498552');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
