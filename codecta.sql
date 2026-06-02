SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

-- --------------------------------------------------------
-- 1. TABLA: usuarios (Se crea primero porque las otras la referencian)
-- --------------------------------------------------------

DROP TABLE IF EXISTS `usuarios`;
CREATE TABLE `usuarios` (
  `id_usuario` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `dni` varchar(8) NOT NULL,
  `password` varchar(255) NOT NULL,
  `facial_web` text,
  `huella_web` text,
  `embedding` text DEFAULT NULL, -- <--- Tu nueva columna especial
  `rol` enum('admin','usuario') DEFAULT 'usuario',
  `estado` enum('activo','bloqueado') DEFAULT 'activo',
  `intentos_fallidos` int DEFAULT '0',
  `fecha_registro` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `ultimo_acceso` datetime DEFAULT NULL,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `dni` (`dni`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `usuarios` (`id_usuario`, `nombre`, `dni`, `password`, `facial_web`, `huella_web`, `embedding`, `rol`, `estado`, `intentos_fallidos`, `fecha_registro`, `ultimo_acceso`) VALUES
(1, '', '', '', '', '', NULL, 'usuario', 'activo', 0, '2026-05-30 01:07:52', NULL),
(2, 'Giancarlo torres', '1234567', '1234567', '0', '1', NULL, 'usuario', 'activo', 0, '2026-05-30 17:18:19', '2026-05-31 11:38:31');

-- --------------------------------------------------------
-- 2. TABLA: accesos
-- --------------------------------------------------------

DROP TABLE IF EXISTS `accesos`;
CREATE TABLE `accesos` (
  `id_acceso` int NOT NULL AUTO_INCREMENT,
  `id_usuario` int NOT NULL,
  `fecha` date NOT NULL,
  `hora` time NOT NULL,
  `estado_acceso` enum('permitido','denegado') NOT NULL,
  `metodo_acceso` enum('facial','huella','contraseña') NOT NULL,
  `dispositivo` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_acceso`),
  KEY `id_usuario` (`id_usuario`),
  CONSTRAINT `accesos_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `accesos` (`id_acceso`, `id_usuario`, `fecha`, `hora`, `estado_acceso`, `metodo_acceso`, `dispositivo`) VALUES
(1, 2, '2026-05-30', '12:18:41', 'permitido', 'huella', 'App Codecta Android'),
(2, 2, '2026-05-30', '12:19:20', 'permitido', 'huella', 'App Codecta Android'),
(3, 2, '2026-05-30', '12:19:36', 'permitido', 'huella', 'App Codecta Android'),
(4, 2, '2026-05-30', '12:19:44', 'permitido', 'huella', 'App Codecta Android'),
(5, 2, '2026-05-30', '12:36:11', 'permitido', 'contraseña', 'App Codecta Android'),
(6, 2, '2026-05-30', '12:40:02', 'permitido', 'contraseña', 'App Codecta Android'),
(7, 2, '2026-05-30', '12:40:06', 'permitido', 'contraseña', 'App Codecta Android'),
(8, 2, '2026-05-30', '12:43:06', 'permitido', 'huella', 'App Codecta Android'),
(9, 2, '2026-05-30', '16:15:16', 'permitido', 'huella', 'App Codecta Android'),
(10, 2, '2026-05-30', '16:20:31', 'permitido', 'contraseña', 'App Codecta Android'),
(11, 2, '2026-05-30', '16:20:34', 'permitido', 'contraseña', 'App Codecta Android'),
(12, 2, '2026-05-30', '16:21:55', 'permitido', 'contraseña', 'App Codecta Android'),
(13, 2, '2026-05-30', '16:22:09', 'permitido', 'huella', 'App Codecta Android'),
(14, 2, '2026-05-30', '16:22:32', 'permitido', 'huella', 'App Codecta Android'),
(15, 2, '2026-05-30', '16:22:34', 'permitido', 'huella', 'App Codecta Android'),
(16, 2, '2026-05-30', '16:22:53', 'permitido', 'huella', 'App Codecta Android'),
(17, 2, '2026-05-30', '16:23:24', 'permitido', 'huella', 'App Codecta Android'),
(18, 2, '2026-05-30', '16:24:42', 'permitido', 'huella', 'App Codecta Android'),
(19, 2, '2026-05-30', '16:24:42', 'permitido', 'huella', 'App Codecta Android'),
(20, 2, '2026-05-30', '16:24:47', 'permitido', 'huella', 'App Codecta Android'),
(21, 2, '2026-05-30', '16:25:17', 'permitido', 'huella', 'App Codecta Android'),
(22, 2, '2026-05-30', '16:46:43', 'permitido', 'contraseña', 'App Codecta Android'),
(23, 2, '2026-05-30', '16:46:46', 'permitido', 'contraseña', 'App Codecta Android'),
(24, 2, '2026-05-30', '16:54:57', 'permitido', 'contraseña', 'App Codecta Android'),
(25, 2, '2026-05-30', '16:54:59', 'permitido', 'contraseña', 'App Codecta Android'),
(26, 2, '2026-05-30', '17:03:04', 'permitido', 'contraseña', 'App Codecta Android'),
(27, 2, '2026-05-30', '17:03:35', 'permitido', 'contraseña', 'App Codecta Android'),
(28, 2, '2026-05-30', '17:10:04', 'permitido', 'contraseña', 'App Codecta Android'),
(29, 2, '2026-05-30', '17:10:30', 'permitido', 'contraseña', 'App Codecta Android'),
(30, 2, '2026-05-30', '17:13:22', 'permitido', 'contraseña', 'App Codecta Android'),
(31, 2, '2026-05-30', '17:13:26', 'permitido', 'contraseña', 'App Codecta Android'),
(32, 2, '2026-05-30', '17:41:17', 'permitido', 'contraseña', 'App Codecta Android'),
(33, 2, '2026-05-30', '17:41:26', 'permitido', 'contraseña', 'App Codecta Android'),
(34, 2, '2026-05-30', '17:41:38', 'permitido', 'contraseña', 'App Codecta Android'),
(35, 2, '2026-05-30', '17:42:11', 'permitido', 'huella', 'App Codecta Android'),
(36, 2, '2026-05-30', '17:47:44', 'permitido', 'contraseña', 'App Codecta Android'),
(37, 2, '2026-05-30', '17:48:07', 'permitido', 'contraseña', 'App Codecta Android'),
(38, 2, '2026-05-30', '17:50:12', 'permitido', 'contraseña', 'App Codecta Android'),
(39, 2, '2026-05-30', '17:50:35', 'permitido', 'contraseña', 'App Codecta Android'),
(40, 2, '2026-05-30', '17:59:40', 'permitido', 'huella', 'App Codecta Android'),
(41, 2, '2026-05-30', '17:59:43', 'permitido', 'huella', 'App Codecta Android'),
(42, 2, '2026-05-30', '17:59:48', 'permitido', 'huella', 'App Codecta Android'),
(43, 2, '2026-05-31', '11:33:55', 'permitido', 'contraseña', 'App Codecta Android'),
(44, 2, '2026-05-31', '11:34:01', 'permitido', 'contraseña', 'App Codecta Android'),
(45, 2, '2026-05-31', '11:34:25', 'permitido', 'contraseña', 'App Codecta Android'),
(46, 2, '2026-05-31', '11:38:31', 'permitido', 'contraseña', 'App Codecta Android'),
(47, 2, '2026-05-31', '11:38:40', 'permitido', 'contraseña', 'App Codecta Android'),
(48, 2, '2026-05-31', '11:38:58', 'permitido', 'contraseña', 'App Codecta Android'),
(49, 2, '2026-05-31', '11:39:59', 'permitido', 'contraseña', 'App Codecta Android'),
(50, 2, '2026-05-31', '11:40:02', 'permitido', 'contraseña', 'App Codecta Android');

-- --------------------------------------------------------
-- 3. TABLA: alertas
-- --------------------------------------------------------

DROP TABLE IF EXISTS `alertas`;
CREATE TABLE `alertas` (
  `id_alerta` int NOT NULL AUTO_INCREMENT,
  `tipo_alerta` varchar(100) NOT NULL,
  `descripcion` text NOT NULL,
  `nivel` enum('bajo','medio','alto') DEFAULT 'medio',
  `fecha` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_alerta`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `alertas` (`id_alerta`, `tipo_alerta`, `descripcion`, `nivel`, `fecha`) VALUES
(1, 'Puerta Abierta', 'La puerta Giancarlo torres fue abierta usando contraseña', 'bajo', '2026-05-30 22:10:04'),
(2, 'Puerta Cerrada', 'La puerta fue cerrada manualmente por Giancarlo torres', 'bajo', '2026-05-30 22:10:30'),
(3, 'Puerta Abierta', 'La puerta Giancarlo torres fue abierta usando contraseña', 'bajo', '2026-05-30 22:13:22'),
(4, 'Puerta Cerrada', 'La puerta fue cerrada manualmente por Giancarlo torres', 'bajo', '2026-05-30 22:13:26'),
(5, 'Puerta Abierta', 'La puerta Giancarlo torres fue abierta usando contraseña', 'bajo', '2026-05-30 22:41:26'),
(6, 'Puerta Cerrada', 'La puerta fue cerrada manualmente por Giancarlo torres', 'bajo', '2026-05-30 22:41:38'),
(7, 'Puerta Abierta', 'La puerta Giancarlo torres fue abierta usando contraseña', 'bajo', '2026-05-30 22:50:35'),
(8, 'Puerta Cerrada', 'La puerta fue cerrada manualmente por Giancarlo torres', 'bajo', '2026-05-30 22:59:43'),
(9, 'Puerta Abierta', 'La puerta Giancarlo torres fue abierta usando contraseña', 'bajo', '2026-05-31 16:34:01'),
(10, 'Puerta Cerrada', 'La puerta fue cerrada manualmente por Giancarlo torres', 'bajo', '2026-05-31 16:34:25'),
(11, 'Puerta Abierta', 'La puerta Giancarlo torres fue abierta usando contraseña', 'bajo', '2026-05-31 16:38:40'),
(12, 'Puerta Cerrada', 'La puerta fue cerrada manualmente por Giancarlo torres', 'bajo', '2026-05-31 16:38:58'),
(13, 'Puerta Abierta', 'La puerta Giancarlo torres fue abierta usando contraseña', 'bajo', '2026-05-31 16:39:59'),
(14, 'Puerta Cerrada', 'La puerta fue cerrada manualmente por Giancarlo torres', 'bajo', '2026-05-31 16:40:02');

-- --------------------------------------------------------
-- 4. TABLA: dispositivos
-- --------------------------------------------------------

DROP TABLE IF EXISTS `dispositivos`;
CREATE TABLE `dispositivos` (
  `id_dispositivo` int NOT NULL AUTO_INCREMENT,
  `nombre_puerta` varchar(100) NOT NULL,
  `id_usuario` int NOT NULL,
  `estado` enum('abierta','cerrada','bloqueada') DEFAULT 'cerrada',
  `fecha_registro` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_dispositivo`),
  KEY `id_usuario` (`id_usuario`),
  CONSTRAINT `dispositivos_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `dispositivos` (`id_dispositivo`, `nombre_puerta`, `id_usuario`, `estado`, `fecha_registro`) VALUES
(1, 'Puerta Principal', 2, 'cerrada', '2026-05-30 17:18:19');

COMMIT;