-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 21-10-2025 a las 03:59:56
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `practicastech`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cv_access_requests`
--

CREATE TABLE `cv_access_requests` (
  `id` int(11) NOT NULL,
  `pasantia_id` int(11) NOT NULL,
  `empresa_id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `estado` enum('pendiente','aprobada','rechazada') NOT NULL DEFAULT 'pendiente',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `responded_at` timestamp NULL DEFAULT NULL,
  `notified` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cv_access_requests`
--

INSERT INTO `cv_access_requests` (`id`, `pasantia_id`, `empresa_id`, `usuario_id`, `estado`, `created_at`, `responded_at`, `notified`) VALUES
(2, 6, 6, 9, 'aprobada', '2025-10-09 00:08:24', '2025-10-09 03:38:21', 1),
(3, 1, 1, 9, 'aprobada', '2025-10-09 00:22:52', '2025-10-09 03:38:16', 1),
(6, 8, 1, 7, 'aprobada', '2025-10-09 03:40:24', '2025-10-09 03:41:09', 1),
(7, 8, 1, 6, 'aprobada', '2025-10-09 03:48:54', '2025-10-09 03:49:30', 1),
(8, 8, 1, 4, 'rechazada', '2025-10-09 03:53:49', '2025-10-09 03:54:17', 0),
(9, 8, 1, 4, 'aprobada', '2025-10-09 03:54:30', '2025-10-09 03:54:42', 1),
(10, 8, 1, 4, 'aprobada', '2025-10-09 03:54:50', '2025-10-09 03:55:15', 1),
(11, 8, 1, 4, 'aprobada', '2025-10-09 03:55:03', '2025-10-09 03:55:49', 1),
(12, 8, 1, 4, 'aprobada', '2025-10-09 03:55:28', '2025-10-09 03:55:43', 1),
(13, 8, 1, 4, 'rechazada', '2025-10-09 03:56:06', '2025-10-09 04:00:44', 0),
(14, 8, 1, 12, 'aprobada', '2025-10-09 03:59:26', '2025-10-09 04:00:10', 1),
(15, 8, 1, 16, 'rechazada', '2025-10-09 04:02:09', '2025-10-09 04:02:40', 0),
(16, 8, 1, 16, 'aprobada', '2025-10-09 04:03:01', '2025-10-09 04:06:24', 1),
(17, 8, 1, 17, 'aprobada', '2025-10-09 05:21:36', '2025-10-14 14:03:43', 1),
(18, 8, 1, 19, 'aprobada', '2025-10-09 07:31:59', '2025-10-09 07:33:43', 1),
(19, 8, 1, 25, 'aprobada', '2025-10-11 22:43:36', '2025-10-11 22:47:29', 1),
(20, 8, 1, 29, 'aprobada', '2025-10-11 22:52:02', '2025-10-11 23:11:47', 1),
(21, 6, 6, 25, 'aprobada', '2025-10-12 00:04:17', '2025-10-12 00:05:04', 1),
(22, 9, 1, 19, 'aprobada', '2025-10-14 11:14:55', '2025-10-14 11:24:30', 1),
(23, 9, 1, 4, 'aprobada', '2025-10-14 11:25:57', '2025-10-14 11:26:22', 1),
(24, 9, 1, 15, 'aprobada', '2025-10-14 11:31:19', '2025-10-14 11:31:42', 1),
(25, 9, 1, 9, 'aprobada', '2025-10-14 11:34:07', '2025-10-14 11:34:26', 1),
(26, 9, 1, 11, 'aprobada', '2025-10-14 11:42:14', '2025-10-14 11:42:39', 1),
(27, 9, 1, 5, 'aprobada', '2025-10-14 12:09:37', '2025-10-14 12:10:04', 1),
(28, 9, 1, 6, 'aprobada', '2025-10-14 12:15:37', '2025-10-14 12:16:05', 1),
(29, 9, 1, 12, 'aprobada', '2025-10-14 12:32:54', '2025-10-14 12:33:19', 1),
(30, 9, 1, 14, 'aprobada', '2025-10-14 13:18:17', '2025-10-14 13:18:55', 1),
(31, 9, 1, 16, 'aprobada', '2025-10-14 13:49:56', '2025-10-14 13:50:17', 1),
(32, 9, 1, 7, 'aprobada', '2025-10-15 00:23:26', '2025-10-15 00:24:00', 1),
(33, 6, 6, 7, 'aprobada', '2025-10-15 00:33:20', '2025-10-15 00:33:32', 1),
(34, 10, 6, 4, 'aprobada', '2025-10-15 01:10:41', '2025-10-15 01:39:56', 1),
(35, 12, 6, 4, 'aprobada', '2025-10-15 01:39:17', '2025-10-15 01:40:04', 1),
(36, 12, 6, 30, 'aprobada', '2025-10-15 02:08:38', '2025-10-15 02:10:48', 1),
(42, 18, 1, 4, 'aprobada', '2025-10-20 12:32:10', '2025-10-20 12:32:16', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empresas`
--

CREATE TABLE `empresas` (
  `id_empresa` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `telefono` varchar(30) DEFAULT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `sitio_web` varchar(255) DEFAULT NULL,
  `cuit` varchar(20) NOT NULL,
  `industria` enum('Desarrollo de software') DEFAULT 'Desarrollo de software',
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp(),
  `reset_token` varchar(64) DEFAULT NULL,
  `reset_expira` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empresas`
--

INSERT INTO `empresas` (`id_empresa`, `nombre`, `email`, `password`, `telefono`, `direccion`, `sitio_web`, `cuit`, `industria`, `fecha_creacion`, `reset_token`, `reset_expira`) VALUES
(1, 'Termotanq', 'termo@gmail.com', '$2y$10$zwxjw/HASnXTAjHEa5UbD.iympU4ktpGyTtyP/qLWarzcdXDt6kTC', '3834765432', 'Maipú esquina Felipe Varela', 'https://www.ejemplo-ficticio.com/miapp/pagina?id=123', '20-43657655-3', 'Desarrollo de software', '2025-09-23 16:11:39', NULL, NULL),
(4, 'Termotanq', 'termoo@gmail.com', '$2y$10$YAjecRQI6oD2Ok.I7XBfBeFYDBnOzLJokenzjJFE5RxNh7e28QJyO', '3834765432', 'Maipú esquina Felipe Varela', 'https://www.ejemplo-ficticio.com/miapp/pagina?id=1234', '20-43657654-3', 'Desarrollo de software', '2025-09-23 16:14:18', NULL, NULL),
(5, 'loco@gmail.com', 'loco@gmail.com', '$2y$10$QFs3MgBIed0Cfmqy9/bAT.fBJnI4IRccJVoCzZLe6Tp5a57s02MPK', '3834764532', 'Maipú esquina Felipe Varela', 'https://www.ejemplo-ficticioo.com/miapp/pagina?id=1234', '20-43657658-3', 'Desarrollo de software', '2025-09-26 15:35:49', NULL, NULL),
(6, 'Cristian Pinneta', 'cris@gmail.com', '$2y$10$AOkrJYRaHG2JQLSYE9bu0uiD9Jh0YYPm6H2Q6VuadbqelI/t0L.QK', '3834654362', 'Maipú esquina Felipe Varela', 'https://www.ejemplo-ficticioopo.com/miapp/pagina?id=1234', '20-43657454-3', 'Desarrollo de software', '2025-09-26 15:56:05', NULL, NULL),
(7, 'Industrias Jalil', 'lucasrodrigo6523@gmail.com', '$2y$10$tHyvodxMAoA6lfk8YK6qoeuyZjGGCncNPynktVLi8YLsHLsUffQda', '3834688171', 'Maipú esquina Felipe Varela', 'https://www.industriasjalil.com', '20-43654654-3', 'Desarrollo de software', '2025-10-09 06:56:41', NULL, NULL),
(9, 'Industrias Espert', 'lucastas21@gmail.com', '$2y$10$CT9mBcxpIc5BOPtr4hUZw./maYj28inD9QQL89WMxCsilMe6ENrzq', '3834681871', 'Maipú esquina Felipe Varela', 'https://www.industrias-espert.com', '20-43637654-3', 'Desarrollo de software', '2025-10-09 07:02:06', NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mensajes`
--

CREATE TABLE `mensajes` (
  `id_mensaje` int(11) NOT NULL,
  `id_empresa` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `remitente` enum('empresa','usuario') NOT NULL,
  `contenido` text NOT NULL,
  `fecha_envio` datetime DEFAULT current_timestamp(),
  `leido` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `mensajes`
--

INSERT INTO `mensajes` (`id_mensaje`, `id_empresa`, `id_usuario`, `remitente`, `contenido`, `fecha_envio`, `leido`) VALUES
(1, 1, 7, 'empresa', 'Hola ana', '2025-10-01 12:08:14', 0),
(2, 1, 7, 'empresa', 'Hola ana, como estas?', '2025-10-01 12:10:07', 0),
(3, 1, 7, 'empresa', 'Hola ana, como estas?', '2025-10-01 12:10:15', 0),
(4, 1, 7, 'empresa', 'Hola ana, como estas?', '2025-10-01 12:10:23', 0),
(5, 1, 7, 'empresa', 'Hola ana', '2025-10-01 12:11:40', 0),
(6, 1, 9, 'empresa', 'Que onda rey', '2025-10-01 12:15:33', 0),
(7, 1, 9, 'empresa', 'Que onda rey', '2025-10-01 12:16:07', 0),
(8, 1, 9, 'empresa', 'Que onda rey', '2025-10-01 12:17:01', 0),
(9, 1, 9, 'empresa', 'rey', '2025-10-01 12:19:58', 0),
(10, 1, 9, 'empresa', 'Hola querido', '2025-10-01 12:27:03', 0),
(11, 1, 9, 'empresa', 'good', '2025-10-01 12:30:13', 0),
(12, 1, 9, 'empresa', 'hola', '2025-10-01 12:31:00', 0),
(13, 6, 9, 'empresa', 'Que onda papu', '2025-10-01 12:35:24', 0),
(14, 6, 9, 'empresa', 'gil', '2025-10-01 12:55:44', 0),
(15, 6, 9, 'usuario', 'Hola cris', '2025-10-01 12:56:14', 0),
(16, 6, 9, 'empresa', 'pos', '2025-10-01 12:59:57', 0),
(17, 6, 9, 'empresa', 'Hola', '2025-10-01 13:04:53', 0),
(18, 6, 9, 'usuario', 'que pasa pa', '2025-10-01 13:05:19', 0),
(19, 6, 9, 'empresa', 'maico', '2025-10-01 13:21:04', 0),
(20, 6, 7, 'empresa', 'Hola ana', '2025-10-01 13:41:34', 0),
(21, 6, 7, 'usuario', 'Hola Cristian', '2025-10-01 13:42:04', 0),
(22, 6, 7, 'empresa', 'Anaaaaa', '2025-10-01 13:43:55', 0),
(23, 6, 7, 'usuario', 'Cristiaaaan', '2025-10-01 13:44:15', 0),
(24, 6, 9, 'empresa', 'Que onda pa', '2025-10-01 13:47:23', 0),
(25, 6, 9, 'usuario', 'Que onda crisss', '2025-10-01 13:48:21', 0),
(26, 6, 9, 'usuario', 'Hola cris, soy lucas probando', '2025-10-01 14:12:02', 0),
(27, 6, 9, 'empresa', 'ok', '2025-10-01 14:20:46', 0),
(28, 6, 9, 'empresa', 'Ola', '2025-10-08 19:51:21', 0),
(29, 1, 7, 'empresa', 'Ana necesito tu cv', '2025-10-08 23:10:09', 0),
(30, 1, 12, 'empresa', 'hola', '2025-10-09 01:19:30', 0),
(31, 1, 4, 'usuario', 'Hola termotanq', '2025-10-09 01:20:42', 0),
(32, 1, 4, 'empresa', 'Hola pedro', '2025-10-09 01:21:09', 0),
(33, 1, 16, 'empresa', 'Hola cardenal', '2025-10-09 01:24:42', 0),
(34, 1, 16, 'empresa', 'hola', '2025-10-09 01:32:29', 0),
(35, 1, 16, 'usuario', 'Hola, como estas?', '2025-10-09 01:35:59', 0),
(36, 1, 16, 'empresa', '?', '2025-10-09 01:36:29', 0),
(37, 1, 16, 'empresa', 'hola', '2025-10-09 01:41:05', 0),
(38, 1, 12, 'empresa', 'Hola guido', '2025-10-09 01:47:09', 0),
(39, 1, 16, 'empresa', 'hola', '2025-10-09 02:10:30', 0),
(40, 1, 12, 'empresa', 'Hola guido', '2025-10-09 02:10:49', 0),
(41, 1, 4, 'empresa', 'Hola pedro', '2025-10-09 02:11:10', 0),
(42, 1, 29, 'empresa', 'L', '2025-10-14 08:09:23', 0),
(43, 1, 19, 'usuario', 'Uf', '2025-10-14 11:46:42', 0),
(44, 1, 4, 'usuario', 'gg', '2025-10-14 20:55:05', 0),
(45, 1, 19, 'empresa', 'gg', '2025-10-16 11:31:48', 0),
(46, 1, 1, 'empresa', 'Hola juan', '2025-10-16 12:17:37', 0),
(47, 1, 2, 'empresa', 'ada', '2025-10-16 12:18:09', 0),
(48, 1, 19, 'empresa', 'Hola lucas', '2025-10-16 12:39:39', 0),
(49, 1, 19, 'empresa', 'que pasa rey', '2025-10-16 12:39:58', 0),
(50, 1, 19, 'empresa', 'Hola', '2025-10-16 12:40:51', 0),
(51, 1, 19, 'empresa', 'Hola', '2025-10-16 12:41:07', 0),
(52, 1, 19, 'empresa', 'que pasa rey', '2025-10-16 12:41:25', 0),
(53, 1, 19, 'empresa', 'Hola', '2025-10-16 12:58:05', 0),
(54, 1, 19, 'empresa', 'dad', '2025-10-16 13:00:50', 0),
(55, 1, 19, 'empresa', 'Hola', '2025-10-16 13:01:33', 0),
(56, 1, 19, 'usuario', 'Que pasa rey', '2025-10-16 13:02:19', 0),
(57, 1, 19, 'empresa', 'Hola lucas', '2025-10-16 13:11:29', 0),
(58, 1, 19, 'usuario', 'Hola termotan, como estas?', '2025-10-16 13:12:15', 0),
(59, 1, 4, 'empresa', 'Hola', '2025-10-16 13:53:41', 0),
(60, 1, 19, 'empresa', 'Holaxxx', '2025-10-16 13:56:06', 0),
(61, 1, 19, 'empresa', 'REY', '2025-10-16 14:05:54', 0),
(62, 1, 19, 'empresa', 'señor', '2025-10-16 14:06:11', 0),
(63, 1, 7, 'empresa', 'HoLA ANA', '2025-10-16 14:06:38', 0),
(64, 1, 7, 'usuario', 'ogogoogogg', '2025-10-16 14:07:10', 0),
(65, 1, 16, 'empresa', 'asdsa', '2025-10-16 14:24:40', 0),
(66, 6, 4, 'usuario', 'mmm', '2025-10-17 10:14:50', 0),
(67, 1, 7, 'empresa', 'Hola ana', '2025-10-20 09:22:32', 0),
(68, 1, 15, 'empresa', 'Hola', '2025-10-20 22:22:48', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `notificaciones`
--

CREATE TABLE `notificaciones` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `tipo` varchar(50) NOT NULL,
  `mensaje` text NOT NULL,
  `leida` tinyint(1) DEFAULT 0,
  `fecha_creacion` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `notificaciones`
--

INSERT INTO `notificaciones` (`id`, `usuario_id`, `tipo`, `mensaje`, `leida`, `fecha_creacion`) VALUES
(1, 19, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontent', 0, '2025-10-14 11:21:14'),
(2, 19, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca ingeniera', 0, '2025-10-14 11:22:32'),
(3, 19, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontent', 0, '2025-10-14 11:30:07'),
(4, 19, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontent', 0, '2025-10-14 11:36:28'),
(5, 19, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontent', 0, '2025-10-14 11:39:16'),
(6, 19, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontent', 0, '2025-10-14 11:40:45'),
(7, 25, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca ingeniera', 0, '2025-10-14 11:41:39'),
(8, 30, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca Pasante para Desarrollo Backend (Java/Python))', 0, '2025-10-14 23:09:15'),
(9, 19, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontent', 0, '2025-10-16 10:38:40'),
(10, 15, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontent', 0, '2025-10-16 10:48:54'),
(11, 19, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontent', 0, '2025-10-16 10:49:30'),
(12, 19, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontent', 0, '2025-10-16 10:49:56'),
(13, 19, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontent', 0, '2025-10-16 10:51:15'),
(14, 19, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontent', 0, '2025-10-16 10:56:39'),
(15, 19, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontent', 0, '2025-10-16 10:57:32'),
(16, 19, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca ingeniera', 0, '2025-10-16 11:01:41'),
(17, 19, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontent', 0, '2025-10-16 11:11:50'),
(18, 19, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontent', 0, '2025-10-16 11:12:24'),
(19, 19, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontent', 0, '2025-10-16 11:12:39'),
(20, 19, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontent', 0, '2025-10-16 11:20:25'),
(21, 19, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontent', 0, '2025-10-16 11:22:38'),
(22, 19, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontent', 0, '2025-10-16 11:28:28'),
(23, 19, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontent', 0, '2025-10-16 11:28:52'),
(24, 19, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontent', 0, '2025-10-16 11:30:24'),
(25, 19, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontent', 0, '2025-10-16 11:30:43'),
(26, 19, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontent', 0, '2025-10-16 11:32:13'),
(27, 19, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontent', 0, '2025-10-16 11:36:19'),
(28, 19, 'contratacion', 'Has sido contratado/a para la pasantía: ..', 0, '2025-10-16 11:40:47'),
(29, 19, 'contratacion', 'Has sido contratado/a para la pasantía: ..', 0, '2025-10-16 12:01:59'),
(30, 19, 'contratacion', 'Has sido contratado/a para la pasantía: .,.,', 0, '2025-10-16 12:04:13'),
(31, 19, 'contratacion', 'Has sido contratado/a para la pasantía: .,.,', 0, '2025-10-16 12:44:15'),
(32, 19, 'contratacion', 'Has sido contratado/a para la pasantía: .,.,', 0, '2025-10-16 12:52:20'),
(33, 19, 'contratacion', 'Has sido contratado/a para la pasantía: .,.,', 0, '2025-10-16 14:08:11'),
(34, 4, 'contratacion', 'Has sido contratado/a para la pasantía: dsada', 0, '2025-10-16 14:26:50'),
(35, 12, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontentttt', 0, '2025-10-16 14:28:30'),
(36, 9, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontentttt', 0, '2025-10-16 14:28:39'),
(37, 19, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontentttt', 0, '2025-10-20 09:30:14'),
(38, 4, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador de softwaree', 0, '2025-10-20 09:33:53'),
(39, 7, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontentttt', 0, '2025-10-20 21:04:24'),
(40, 16, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontentttt', 0, '2025-10-20 21:13:23'),
(41, 11, 'contratacion', 'Has sido contratado/a para la pasantía: Se busca desarrollador Frontentttt', 0, '2025-10-20 21:37:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `notificaciones_leidas`
--

CREATE TABLE `notificaciones_leidas` (
  `id` int(11) NOT NULL,
  `cv_request_id` int(11) DEFAULT NULL,
  `empresa_id` int(11) DEFAULT NULL,
  `leida_en` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pasantias`
--

CREATE TABLE `pasantias` (
  `id_pasantia` int(11) NOT NULL,
  `id_empresa` int(11) NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `requisitos` text DEFAULT NULL,
  `fecha_publicacion` timestamp NOT NULL DEFAULT current_timestamp(),
  `estado` enum('Activa','Pausada','Cerrada','Archivada') NOT NULL DEFAULT 'Activa',
  `beneficios` text DEFAULT NULL,
  `ubicacion` varchar(255) DEFAULT NULL,
  `modalidad` enum('Remoto','Presencial','Híbrido') NOT NULL DEFAULT 'Presencial',
  `duracion` varchar(100) DEFAULT NULL,
  `salario` decimal(10,2) DEFAULT NULL,
  `categoria` varchar(100) DEFAULT NULL,
  `nivel_experiencia` varchar(50) DEFAULT NULL,
  `fecha_inicio` date DEFAULT NULL,
  `fecha_limite` date DEFAULT NULL,
  `idioma` varchar(20) NOT NULL DEFAULT 'Español'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pasantias`
--

INSERT INTO `pasantias` (`id_pasantia`, `id_empresa`, `titulo`, `descripcion`, `requisitos`, `fecha_publicacion`, `estado`, `beneficios`, `ubicacion`, `modalidad`, `duracion`, `salario`, `categoria`, `nivel_experiencia`, `fecha_inicio`, `fecha_limite`, `idioma`) VALUES
(1, 1, 'Se busca Ingeniero de software', 'nashei', 'ser hombre', '2025-09-26 15:33:08', 'Cerrada', 'no se', 'BUENOS AIRES', 'Remoto', '6', 50000.00, 'Desarrollo Web', 'Sin experiencia', '2025-10-01', '2025-10-09', 'Español'),
(5, 6, 'Se busca desarrollador de software', '---', '---', '2025-10-08 23:12:07', 'Cerrada', '--', 'BUENOS AIRES', 'Remoto', '12 meses', 67.00, 'Desarrollo Web', 'Semi Senior (2-4 años)', '2025-10-08', '2025-10-31', 'Inglés'),
(6, 6, 'Se busca ingeniero', '---', '---', '2025-10-08 23:19:12', 'Activa', '--', 'BUENOS AIRES', 'Remoto', '12 meses', 67.00, 'Desarrollo Web', 'Semi Senior (2-4 años)', '2025-10-08', '2025-10-31', 'Español'),
(8, 1, 'Se busca ingeniera', '---', '---', '2025-10-09 03:40:06', 'Pausada', '--', 'BUENOS AIRES', 'Remoto', '12 meses', 67.00, 'Desarrollo Web', 'Semi Senior (2-4 años)', '2025-10-09', '2025-10-31', 'Inglés'),
(9, 1, 'Se busca desarrollador Frontentttt', 'COPADO', '', '2025-10-14 11:14:35', 'Activa', NULL, 'Catamarca', 'Presencial', '3 meses', 500000.00, 'Desarrollo Web', 'Sin experiencia', '2025-10-14', '2025-10-23', 'Español'),
(10, 6, 'Se busca Pasante para Desarrollo Backend (Java/Python)', 'Buscamos un/a Pasante Semi Senior para unirse a nuestro equipo de Desarrollo Web. El rol implica trabajar en la construcción y mantenimiento de la interfaz de usuario de nuestras plataformas principales. Serás responsable de traducir diseños UI/UX a código funcional y escalable, colaborando estrechamente con el equipo de Backend y diseño. Participarás en todo el ciclo de vida del desarrollo, desde la conceptualización hasta el despliegue.', 'Experiencia comprobable de 2 a 4 años con tecnologías Frontend (HTML5, CSS3, JavaScript/TypeScript).\r\n\r\nDominio de al menos un framework moderno de JavaScript (React, Angular o Vue.js).\r\n\r\nConocimiento en herramientas de control de versiones como Git.\r\n\r\nCapacidad para trabajar de forma remota y autogestionar tareas.\r\n\r\nNivel de inglés intermedio (capacidad de lectura de documentación técnica).\r\n\r\nSe valorará experiencia previa en metodologías ágiles (Scrum/Kanban).', '2025-10-15 01:09:38', 'Cerrada', 'Pasantía remunerada con potencial de efectivización al finalizar los 12 meses.\r\n\r\nModalidad de trabajo 100% Remota y flexible.\r\n\r\nAcceso a plataformas de aprendizaje y certificaciones profesionales pagadas por la empresa.\r\n\r\nMentoría constante por parte de desarrolladores Senior.\r\n\r\nEquipamiento técnico proporcionado (laptop, monitor, etc.).\r\n\r\nDías libres adicionales por estudio o exámenes.\r\n\r\nUn ambiente de trabajo colaborativo y enfocado en la innovación.', 'BUENOS AIRES', 'Remoto', '3 meses', 600000.00, 'Desarrollo Mobile', 'Semi Senior (2-4 años)', '2025-10-15', '2025-10-16', 'Español'),
(12, 6, 'Se busca Pasante para Desarrollo Backend (Java/Python))', 'Buscamos un/a Pasante Semi Senior para unirse a nuestro equipo de Desarrollo Web. El rol implica trabajar en la construcción y mantenimiento de la interfaz de usuario de nuestras plataformas principales. Serás responsable de traducir diseños UI/UX a código funcional y escalable, colaborando estrechamente con el equipo de Backend y diseño. Participarás en todo el ciclo de vida del desarrollo, desde la conceptualización hasta el despliegue.', 'Experiencia comprobable de 2 a 4 años con tecnologías Frontend (HTML5, CSS3, JavaScript/TypeScript).\r\n\r\nDominio de al menos un framework moderno de JavaScript (React, Angular o Vue.js).\r\n\r\nConocimiento en herramientas de control de versiones como Git.\r\n\r\nCapacidad para trabajar de forma remota y autogestionar tareas.\r\n\r\nNivel de inglés intermedio (capacidad de lectura de documentación técnica).\r\n\r\nSe valorará experiencia previa en metodologías ágiles (Scrum/Kanban).', '2025-10-15 01:38:27', 'Activa', 'Pasantía remunerada con potencial de efectivización al finalizar los 12 meses.\r\n\r\nModalidad de trabajo 100% Remota y flexible.\r\n\r\nAcceso a plataformas de aprendizaje y certificaciones profesionales pagadas por la empresa.\r\n\r\nMentoría constante por parte de desarrolladores Senior.\r\n\r\nEquipamiento técnico proporcionado (laptop, monitor, etc.).\r\n\r\nDías libres adicionales por estudio o exámenes.\r\n\r\nUn ambiente de trabajo colaborativo y enfocado en la innovación.', 'BUENOS AIRES', 'Remoto', '3 meses', 600000.00, 'Desarrollo Mobile', 'Semi Senior (2-4 años)', '2025-10-15', '2025-10-23', 'Español'),
(18, 1, 'Se busca desarrollador de softwaree', '--', '', '2025-10-20 12:13:14', 'Activa', NULL, '', 'Presencial', '6 meses', 900876.00, 'QA Testing', 'Sin experiencia', '2025-10-20', '2025-10-21', 'Inglés');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `postulaciones`
--

CREATE TABLE `postulaciones` (
  `id` int(11) NOT NULL,
  `pasantia_id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `mensaje_motivacion` text DEFAULT NULL,
  `cv_archivo` varchar(255) DEFAULT NULL,
  `estado` enum('pendiente','revisada','aceptada','rechazada','contratado') DEFAULT 'pendiente',
  `fecha_postulacion` timestamp NOT NULL DEFAULT current_timestamp(),
  `fecha_actualizacion` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `fecha_contratacion` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `postulaciones`
--

INSERT INTO `postulaciones` (`id`, `pasantia_id`, `usuario_id`, `mensaje_motivacion`, `cv_archivo`, `estado`, `fecha_postulacion`, `fecha_actualizacion`, `fecha_contratacion`) VALUES
(1, 1, 7, NULL, NULL, 'pendiente', '2025-10-01 13:47:40', '2025-10-01 13:47:40', NULL),
(4, 1, 9, NULL, 'uploads/cvs/cv_user_9.pdf', 'pendiente', '2025-10-01 15:14:19', '2025-10-09 00:22:52', NULL),
(6, 6, 9, NULL, 'uploads/cvs/cv_user_9.pdf', 'pendiente', '2025-10-09 00:08:24', '2025-10-09 00:22:50', NULL),
(9, 8, 7, NULL, 'uploads/cvs/cv_user_7.pdf', 'pendiente', '2025-10-09 03:40:24', '2025-10-09 03:40:24', NULL),
(10, 8, 6, NULL, 'uploads/cvs/cv_user_6.pdf', 'pendiente', '2025-10-09 03:48:54', '2025-10-09 03:48:54', NULL),
(11, 8, 4, NULL, 'uploads/cvs/cv_user_4.pdf', 'pendiente', '2025-10-09 03:53:49', '2025-10-09 03:53:49', NULL),
(12, 8, 12, NULL, 'uploads/cvs/cv_user_12.pdf', 'pendiente', '2025-10-09 03:59:26', '2025-10-09 03:59:26', NULL),
(13, 8, 16, NULL, 'uploads/cvs/cv_user_16.pdf', 'pendiente', '2025-10-09 04:02:09', '2025-10-09 04:02:09', NULL),
(14, 8, 17, NULL, 'uploads/cvs/cv_user_17.pdf', 'pendiente', '2025-10-09 05:21:36', '2025-10-09 05:21:36', NULL),
(15, 8, 19, NULL, 'uploads/cvs/cv_user_19.pdf', 'contratado', '2025-10-09 07:31:59', '2025-10-16 14:01:36', '2025-10-16 11:01:36'),
(16, 8, 25, NULL, 'uploads/cvs/cv_user_25.pdf', 'contratado', '2025-10-11 22:43:36', '2025-10-14 14:41:33', '2025-10-14 11:41:33'),
(17, 8, 29, NULL, 'uploads/cvs/cv_user_29.pdf', 'pendiente', '2025-10-11 22:52:02', '2025-10-11 22:52:02', NULL),
(18, 6, 25, NULL, 'uploads/cvs/cv_user_25.pdf', 'pendiente', '2025-10-12 00:04:17', '2025-10-12 00:04:17', NULL),
(19, 9, 19, NULL, 'uploads/cvs/cv_user_19.pdf', 'contratado', '2025-10-14 11:14:55', '2025-10-20 12:30:10', '2025-10-20 09:30:10'),
(20, 9, 4, NULL, 'uploads/cvs/cv_user_4.pdf', 'pendiente', '2025-10-14 11:25:57', '2025-10-14 11:25:57', NULL),
(21, 9, 15, NULL, 'uploads/cvs/cv_user_15.pdf', 'contratado', '2025-10-14 11:31:19', '2025-10-16 13:48:50', '2025-10-16 10:48:50'),
(22, 9, 9, NULL, 'uploads/cvs/cv_user_9.pdf', 'contratado', '2025-10-14 11:34:07', '2025-10-16 17:28:36', '2025-10-16 14:28:36'),
(23, 9, 11, NULL, 'uploads/cvs/cv_user_11.pdf', 'contratado', '2025-10-14 11:42:14', '2025-10-21 00:36:55', '2025-10-20 21:36:55'),
(24, 9, 5, NULL, 'uploads/cvs/cv_user_5.pdf', 'pendiente', '2025-10-14 12:09:37', '2025-10-14 12:09:37', NULL),
(25, 9, 6, NULL, 'uploads/cvs/cv_user_6.pdf', 'pendiente', '2025-10-14 12:15:37', '2025-10-14 12:15:37', NULL),
(26, 9, 12, NULL, 'uploads/cvs/cv_user_12.pdf', 'contratado', '2025-10-14 12:32:54', '2025-10-16 17:28:27', '2025-10-16 14:28:27'),
(27, 9, 14, NULL, 'uploads/cvs/cv_user_14.pdf', 'pendiente', '2025-10-14 13:18:17', '2025-10-14 13:18:17', NULL),
(28, 9, 16, NULL, 'uploads/cvs/cv_user_16.pdf', 'contratado', '2025-10-14 13:49:56', '2025-10-21 00:13:19', '2025-10-20 21:13:19'),
(29, 9, 7, NULL, 'uploads/cvs/cv_user_7.pdf', 'contratado', '2025-10-15 00:23:25', '2025-10-21 00:04:20', '2025-10-20 21:04:20'),
(30, 6, 7, NULL, 'uploads/cvs/cv_user_7.pdf', 'pendiente', '2025-10-15 00:33:20', '2025-10-15 00:33:20', NULL),
(31, 10, 4, NULL, 'uploads/cvs/cv_user_4.pdf', 'pendiente', '2025-10-15 01:10:41', '2025-10-15 01:10:41', NULL),
(32, 12, 4, NULL, 'uploads/cvs/cv_user_4.pdf', 'pendiente', '2025-10-15 01:39:17', '2025-10-15 01:39:17', NULL),
(33, 12, 30, NULL, 'uploads/cvs/cv_user_30.pdf', 'contratado', '2025-10-15 02:08:38', '2025-10-15 02:09:11', '2025-10-14 23:09:11'),
(39, 18, 4, NULL, 'uploads/cvs/cv_user_4.pdf', 'contratado', '2025-10-20 12:32:10', '2025-10-20 12:33:49', '2025-10-20 09:33:49');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `registro_persona`
--

CREATE TABLE `registro_persona` (
  `id_persona` int(11) NOT NULL,
  `nombre_persona` varchar(50) NOT NULL,
  `apellido_persona` varchar(50) NOT NULL,
  `dni_persona` int(8) NOT NULL,
  `fechanac_persona` date NOT NULL,
  `genero_persona` enum('M','F','Otros') NOT NULL,
  `provincia_persona` varchar(50) NOT NULL,
  `departamento_persona` varchar(50) NOT NULL,
  `municipio_persona` varchar(50) DEFAULT NULL,
  `localidad_persona` varchar(50) DEFAULT NULL,
  `barrio_persona` varchar(50) DEFAULT NULL,
  `calle_persona` varchar(100) DEFAULT NULL,
  `altura_persona` int(11) DEFAULT NULL,
  `latitud` varchar(255) DEFAULT NULL,
  `longitud` varchar(255) DEFAULT NULL,
  `imagen_persona` varchar(255) DEFAULT NULL,
  `codigo_postal` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `registro_persona`
--

INSERT INTO `registro_persona` (`id_persona`, `nombre_persona`, `apellido_persona`, `dni_persona`, `fechanac_persona`, `genero_persona`, `provincia_persona`, `departamento_persona`, `municipio_persona`, `localidad_persona`, `barrio_persona`, `calle_persona`, `altura_persona`, `latitud`, `longitud`, `imagen_persona`, `codigo_postal`) VALUES
(1, 'Lucas Rodrigo', 'Moran Cativa', 42991671, '2000-08-27', 'M', 'Provincia de Córdoba', 'Pedanía Capital', 'Municipio de Córdoba', 'Córdoba', 'Villa Revol', 'Pedro Nolasco Barrientos', 1000, '-31.444838269294994', '-64.17285919189455', 'uploads/registro_personas/LucasRodrigo_MoranCativa_2025-08-08_01-53-56.jpeg', ''),
(2, 'Juan Ignacio', 'Ponces', 45874483, '2001-08-27', 'M', 'Provincia de Córdoba', 'Pedanía Capital', 'Municipio de Córdoba', 'Córdoba', 'Alto Alberdi', 'Gobernador Justo Páez Molina', 300, '-31.400306387726097', '-64.22229766845705', 'uploads/img_6854e5fdc75b8.jpeg', ''),
(3, 'Maximiliano', 'Andrada', 37655093, '1994-08-09', 'M', 'Provincia de Córdoba', 'Pedanía Capital', 'Municipio de Córdoba', 'Córdoba', 'Ducasse', 'Intendente Ramón Bautista Mestre Norte', 600, '-31.4058545705102', '-64.18920993804933', 'uploads/img_6854f7a912c04.jpeg', ''),
(4, 'tiago', 'arias', 44765774, '2000-08-27', 'M', 'Catamarca', 'capayan', 'Huillapima', 'Chumbicha', 'Las flores', 'catamarca', 1, NULL, NULL, NULL, ''),
(5, 'Colita Gato', 'Sosa', 29813120, '2020-04-12', 'Otros', 'Catamarca', 'Valle Viejo', 'San Isidro', 'San Isidro', 'La Costanera', 'Padre Larrouy', 150, '-28.463973609581164', '-65.72517961263658', 'uploads/cam_685b118144013.jpeg', ''),
(6, 'CARLOS ', 'Chazarreta', 30987354, '2000-08-27', 'M', 'Provincia de Córdoba', 'Pedanía Capital', 'Municipio de Córdoba', 'Córdoba', 'Centro', 'Rosario de Santa Fe', 50, '-31.416824185038823', '-64.18110172856646', 'uploads/cam_685b30725db98.jpeg', ''),
(7, 'humberto', 'sani', 45654342, '2000-08-27', 'M', 'Provincia de Córdoba', 'Pedanía Capital', 'Municipio de Córdoba', 'Córdoba', 'Nueva Córdoba', 'Obispo Salguero', 620, '-31.425049955741194', '-64.18211793415543', 'uploads/registro_personasimg_6865b22cae24a.png', ''),
(8, 'carlos pedro', 'sosa', 23654657, '2000-08-27', 'M', 'Provincia de Córdoba', 'Pedanía Capital', 'Municipio de Córdoba', 'Córdoba', 'Centro', 'Rincón', 3, '-31.40693318974752', '-64.18002510495103', 'uploads/registro_personasimg_6865b256b123e.png', ''),
(9, 'daniela', 'perea', 56765432, '2000-08-27', 'F', 'Provincia de Córdoba', 'Pedanía Capital', 'Municipio de Córdoba', 'Córdoba', 'Las Flores', 'Luis María Drago', 68, '-31.44955816640121', '-64.19845741272725', 'uploads/registro_personasimg_6865b2827dd41.png', ''),
(10, 'hernan', 'guitierrez', 45674532, '2000-08-27', 'M', 'Provincia de Córdoba', 'Pedanía Capital', 'Municipio de Córdoba', 'Córdoba', 'Villa Revol Anexo', 'Los Araucanos', 23, '-31.43615755497506', '-64.1691152181322', 'uploads/registro_personasimg_6865b516f1096.png', ''),
(11, 'Lucas pedro', 'feliz', 43876423, '2000-08-27', 'M', 'Provincia de Córdoba', 'Pedanía Capital', 'Municipio de Córdoba', 'Córdoba', 'Nueva Córdoba', 'Tunel Plaza España', 23, '-31.428565471971634', '-64.18486507240014', 'uploads/registro_personasimg_6865b6418e1b7.jpeg', ''),
(12, 'franco', 'avila', 34654764, '2000-08-27', 'M', 'Provincia de Córdoba', 'Pedanía Capital', 'Municipio de Córdoba', 'Córdoba', 'Güemes', 'Avenida Vélez Sarsfield', 23, '-31.42026472383391', '-64.18883143053398', 'uploads/registro_personas/franco_avila_2025-07-03_00-49-34.png', ''),
(13, 'Lucas Rodrigo', 'Moran Cativa', 42991679, '2000-08-27', 'M', 'Catamarca', 'Capayan', 'San Fernando del Valle de Catamarca', 'San Fernando del Valle de Catamarca', 'Centro', 'Salta', 964, '0', '0', 'uploads/registro_personas/LucasRodrigo_MoranCativa_2025-08-08_00-48-28.png', '4728'),
(14, 'maxi', 'zyto', 42991676, '2000-08-27', 'M', 'Provincia de Córdoba', 'Pedanía Capital', 'Municipio de Córdoba', 'Córdoba', 'Providencia', 'Bialet Massé', 1000, '0', '0', 'uploads/registro_personas/maxi_zyto_2025-08-08_01-56-58.jpg', '4728'),
(15, 'Juan Gabriel', 'Sanchez', 45078688, '2003-02-10', 'M', 'Catamarca', 'Capital', 'San Fernando del Valle de Catamarca', 'San Fernando del Valle de Catamarca', 'Centro', 'Ayacucho', 911, '-28.472737325116523', '-65.78414448845865', 'uploads/registro_personas/JuanGabriel_Sanchez_2025-08-09_00-21-22.jpeg', '4700'),
(16, 'Juan carlos', 'ajedrez', 65343654, '2001-08-27', 'M', 'Catamarca', 'Capayan', 'huillapima', 'Chumbicha', 'Centro', 'Buenos Aires', 23, '0', '0', 'uploads/registro_personas/Juancarlos_ajedrez_2025-09-10_05-11-08.png', '4728');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `habilidades` text DEFAULT NULL,
  `nivel_experiencia` varchar(50) DEFAULT NULL,
  `anos_experiencia` int(11) DEFAULT NULL,
  `intereses` text DEFAULT NULL,
  `idiomas` varchar(255) DEFAULT NULL,
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp(),
  `cv_archivo` varchar(255) DEFAULT NULL,
  `reset_token` varchar(100) DEFAULT NULL,
  `reset_expira` datetime DEFAULT NULL,
  `foto_perfil` varchar(255) DEFAULT NULL,
  `provincia` varchar(100) DEFAULT NULL,
  `departamento` varchar(100) DEFAULT NULL,
  `localidad` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `nombre`, `email`, `password`, `habilidades`, `nivel_experiencia`, `anos_experiencia`, `intereses`, `idiomas`, `fecha_creacion`, `cv_archivo`, `reset_token`, `reset_expira`, `foto_perfil`, `provincia`, `departamento`, `localidad`) VALUES
(1, 'Juan Pérez', 'juan@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, NULL, NULL, NULL, NULL, '2025-09-16 22:45:27', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2, 'María García', 'maria@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, NULL, NULL, NULL, NULL, '2025-09-16 22:45:27', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(3, 'Carlos López', 'carlos@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, NULL, NULL, NULL, NULL, '2025-09-16 22:45:27', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(4, 'Jorge pedro perez', 'beso@gmail.com', '$2y$10$jI6YArqnM.CgokjPk7Da.uBY7ykTbszuTr4kANAVQ9qIgbIBvgTBK', 'Python, Ruby, Vue.js, Redis, Git', 'Experto', 6, 'Desarrollo Móvil, Data Science', 'Español - Nativo, Inglés - Básico', '2025-09-16 23:26:39', 'uploads/cvs/cv_user_4.pdf', NULL, NULL, 'uploads/fotos_perfil/perfil_1760493664_68ef0060220ae.png', NULL, NULL, NULL),
(5, 'andriuolo maciel', 'nazi@gmail.com', '$2y$10$CELew8d66UJPuCo1KfplJ.sDFo/U/HbzcJ6gD/icAnf9tsTkgrI5S', 'JavaScript, C++, Rust', 'Experto', 5, 'Desarrollo web', NULL, '2025-09-16 23:45:13', 'uploads/cvs/cv_user_5.pdf', NULL, NULL, NULL, NULL, NULL, NULL),
(6, 'lucas rodrigo', 'kabra@gmail.com', '$2y$10$RPAEmsTgB7DMBhrvRgV67eyuJg9mFn8XuglokzOOTomJZN1bSSaJa', 'Python', 'Principiante', 4, 'Desarrollo web', NULL, '2025-09-16 23:50:37', 'uploads/cvs/cv_user_6.pdf', NULL, NULL, NULL, NULL, NULL, NULL),
(7, 'ana lopez', 'ana@gmail.com', '$2y$10$S8fvsfGL2wtyxZvqX3kTTu8Ooh6hr33WXOc6CDS/CPaTVvHNPLa.K', 'Python, C#, C++', 'Intermedio', 4, 'Base de datos', NULL, '2025-09-16 23:55:52', 'uploads/cvs/cv_user_7.pdf', NULL, NULL, NULL, NULL, NULL, NULL),
(8, 'ana lopez', 'anaa@gmail.com', '$2y$10$9TpB6daGFUC/nHANEknsW.l8zOji9ATPFdSvm/x0LEzx1YKKZJV9C', 'Python, C#, C++', 'Intermedio', 4, 'Base de datos', NULL, '2025-09-16 23:58:39', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(9, 'maico arias', 'maico@gmail.com', '$2y$10$X9OUbLRA1vvEz6SU4MKaJeR1UpkL7U8IwAifnp.IdCkg6zGtwl4Cy', 'TypeScript', 'Experto', 4, 'Base de Datos', NULL, '2025-09-17 00:17:47', 'uploads/cvs/cv_user_9.pdf', NULL, NULL, NULL, NULL, NULL, NULL),
(10, 'tiago arias', 'tiago@gmail.com', '$2y$10$EaWz2othYxiJhVkjEDlO..C9h40kf8OyWW0Ump2Baxv9c10TfaEwy', NULL, NULL, NULL, NULL, NULL, '2025-09-17 00:21:05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(11, 'jorge joirge', 'jorge@gmail.com', '$2y$10$W5OBQn3D2NED6HsREv/uruS4/KkoBQXEZLXYRGbKxwHMBkFfB2eRi', 'Python', 'Principiante', 3, 'Desarrollo web', NULL, '2025-09-17 00:26:42', 'uploads/cvs/cv_user_11.pdf', NULL, NULL, NULL, NULL, NULL, NULL),
(12, 'guido kakca', 'guido@gmail.com', '$2y$10$YrJYGgVmH8YiRt.0ieN/oOU2cCzCkZ4tAnh8YkwevPCKoORzhRHdK', 'PHP, SQL, Angular', 'Intermedio', 2, 'Sql manager', NULL, '2025-09-22 20:49:59', 'uploads/cvs/cv_user_12.pdf', NULL, NULL, NULL, NULL, NULL, NULL),
(13, 'Jorge pedro perez', 'besito@gmail.com', '$2y$10$itfgUpcMHCQlzHOIjYSXPOw8STq2QbF.3LZyUk4GDVIk5UMLtsdZ2', 'Python, Ruby, Vue.js, Redis, Git', 'Experto', 6, 'Desarrollo Móvil, Data Science', 'Español - Nativo, Inglés - Básico', '2025-09-23 12:32:36', NULL, NULL, NULL, 'uploads/fotos_perfil/perfil_1760493664_68ef0060220ae.png', NULL, NULL, NULL),
(14, 'maxi', 'maxi@gmail.com', '$2y$10$9EpT.BLrNudNsCtgeBKMQOMpMLQGAV7hZ2oHBLOAf4hDYtcaUDIxO', 'Rust, Spring Boot, MongoDB, Xamarin', 'Principiante', 5, 'Blockchain, Robótica', NULL, '2025-09-23 13:03:18', 'uploads/cvs/cv_user_14.pdf', NULL, NULL, NULL, NULL, NULL, NULL),
(15, 'penelope', 'penelope@gmail.com', '$2y$10$YeN8Me49EZ0cnEzW7RMM3eN7SHKesGaGEScJjfcXnJP47EE5E7prO', 'TypeScript, Java', 'Principiante', 5, 'Desarrollo de Videojuegos, UI/UX Design', NULL, '2025-09-23 14:04:25', 'uploads/cvs/cv_user_15.pdf', NULL, NULL, NULL, NULL, NULL, NULL),
(16, 'cardenal', 'cardenal@gmail.com', '$2y$10$plJi29MzEGY2YHxtOALptOrNqQQEN3j9dRjp9VDribDUxHFiHEBYO', 'Java, C#, C++', 'Principiante', 4, 'Inteligencia Artificial, DevOps', NULL, '2025-09-23 14:43:03', 'uploads/cvs/cv_user_16.pdf', NULL, NULL, NULL, NULL, NULL, NULL),
(17, 'Rodri', 'rodri@gmail.com', '$2y$10$V8jlnVp9zdrPI8/JnilC8u0KEZn7QUKpCBJLLK9lwssxQZajeqfLS', 'JavaScript, PHP', 'Principiante', 4, 'Inteligencia Artificial, DevOps', NULL, '2025-09-23 14:44:02', 'uploads/cvs/cv_user_17.pdf', NULL, NULL, NULL, NULL, NULL, NULL),
(18, 'Carlos', 'carlos@gmail.com', '$2y$10$O7W0PIC37GZ73BfBQxe/1esJI1SOsNqeYrDLp6BaZHaYCdEiuagKK', 'JavaScript, TypeScript', 'Principiante', 3, 'Blockchain, Realidad Virtual y Aumentada', NULL, '2025-09-23 15:05:23', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(19, 'Lucas65', 'lucasrodrigo6523@gmail.com', '$2y$10$7GPNZKzf3NXtyB7EeO4J2OylresSwEuCnu.4EnN2y0zCDG5i/XEHa', 'JavaScript, TypeScript', 'Principiante', 3, 'Inteligencia Artificial, Base de Datos', 'Inglés - Básico', '2025-10-09 05:43:34', 'uploads/cvs/cv_user_19.pdf', NULL, NULL, NULL, NULL, NULL, NULL),
(20, 'Lucas12', 'penegordoasustado@gmail.com', '$2y$10$IKhEqnFWVkXZy9rAcb65Tu.j7Fi8fQbI3Qy1TgPAqOl/f0CNJLEcy', 'JavaScript, TypeScript, C#', 'Experto', 4, 'Desarrollo Web, Base de Datos', NULL, '2025-10-09 06:35:22', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(21, 'Luquitas', 'lucastas21@gmail.com', '$2y$10$GCNL9MPwFBJsKQeRnGtR1uIciOjSHTsoyGeSAtFC.VebzlsRP/TvG', NULL, NULL, NULL, NULL, NULL, '2025-10-09 06:38:40', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(22, 'Lukitasss', 'lucastelamete21@hotmail.com', '$2y$10$GEdv0ht3u9EvGnHIMXomP.8ilJ9qpI/LARThornSPjGFxtN163W1y', NULL, NULL, NULL, NULL, NULL, '2025-10-09 07:09:41', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(23, 'gamer', 'yegir99472@noidos.com', '$2y$10$GAXB/EMeoIM/pTfoCGy0wu1UTWPMaF2WOAqfY.A4U/25o3MbRtL0W', NULL, NULL, NULL, NULL, NULL, '2025-10-09 07:12:21', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(24, 'olando', 'zvx8dg6otc@wyoxafp.com', '$2y$10$v0AVFy30KUyoIT63lh.uOOx2197aZqoLSM8BoLKj3sgZj4vAIfLXe', 'JavaScript', 'Experto', 5, 'Base de Datos', NULL, '2025-10-09 07:17:00', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(25, 'MaicoDa', 'maicoarias56@gmail.com', '$2y$10$Iq7M9YZlmXttWYnCyEsGbO0GzhK/Hfw.jLvK/W1Lx559ifDnqaHFu', 'Python, JavaScript', 'Principiante', 1, 'Desarrollo Web, Inteligencia Artificial', 'Español - Nativo, Inglés - Intermedio', '2025-10-09 22:57:12', 'uploads/cvs/cv_user_25.pdf', NULL, NULL, NULL, NULL, NULL, NULL),
(26, 'karlos', 'carlos1@gmail.com', '$2y$10$3lAJw4zwrhN7iLIH0FgJJOhWVp4cxz2JDNwhkD29EkSmCr76aXERC', 'Python, JavaScript', 'Principiante', 1, 'Inteligencia Artificial', NULL, '2025-10-11 03:42:50', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(27, 'lulupro', 'lulu@gmail.com', '$2y$10$g6wwhI4zf6L0iu.gMM0G2OeKKG3vGRWOktzYPi36BOqBWhd/GXQ/i', NULL, NULL, NULL, NULL, NULL, '2025-10-11 19:14:40', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(28, 'lalala', 'lala@gmail.com', '$2y$10$eYQVUVU7MRMRxmX34OSI/Om/MD7SkOarDjC6ZUNcQRA8W22Rgxcm6', 'Python, JavaScript', 'Principiante', 1, 'Base de Datos, DevOps, Ciberseguridad', NULL, '2025-10-11 20:12:02', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(29, 'mmm', 'mmm@gmail.com', '$2y$10$37Uhe1Q8SG45uInXO4qtvuo0jqMy539RwVoIGngbQ/AMtQK3Gv2Bm', 'Python', 'Principiante', 4, 'Desarrollo Web', NULL, '2025-10-11 22:51:35', 'uploads/cvs/cv_user_29.pdf', NULL, NULL, NULL, NULL, NULL, NULL),
(30, 'Zyto', 'maxi.lion.741@gmail.com', '$2y$10$Cs9cE3SJEOp.oyAaN8tpmOEZRFPxzlVKORz0IeH0vOAW5krT8w9aO', 'Python, JavaScript, Angular', 'Experto', 4, 'Inteligencia Artificial, Base de Datos', 'Español - Nativo', '2025-10-15 02:06:24', 'uploads/cvs/cv_user_30.pdf', NULL, NULL, 'uploads/fotos_perfil/perfil_1760494082_68ef0202bfd6d.png', NULL, NULL, NULL),
(31, 'git', 'githubusado@gmail.com', '$2y$10$zm5Mk30JdRKksvAfKq4QfeE.nYL0dhi4gxt3k/kgcLQsHNi3Y9LDS', 'Java, CSS3, Django', 'Experto', 7, 'Desarrollo Web, Data Science', 'Español - Nativo, Portugués - Intermedio', '2025-10-17 13:09:32', NULL, NULL, NULL, NULL, NULL, NULL, NULL);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cv_access_requests`
--
ALTER TABLE `cv_access_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pasantia_id` (`pasantia_id`),
  ADD KEY `empresa_id` (`empresa_id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Indices de la tabla `empresas`
--
ALTER TABLE `empresas`
  ADD PRIMARY KEY (`id_empresa`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `cuit` (`cuit`);

--
-- Indices de la tabla `mensajes`
--
ALTER TABLE `mensajes`
  ADD PRIMARY KEY (`id_mensaje`),
  ADD KEY `id_empresa` (`id_empresa`),
  ADD KEY `id_usuario` (`id_usuario`);

--
-- Indices de la tabla `notificaciones`
--
ALTER TABLE `notificaciones`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Indices de la tabla `notificaciones_leidas`
--
ALTER TABLE `notificaciones_leidas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `empresa_id` (`empresa_id`);

--
-- Indices de la tabla `pasantias`
--
ALTER TABLE `pasantias`
  ADD PRIMARY KEY (`id_pasantia`),
  ADD KEY `id_empresa` (`id_empresa`);

--
-- Indices de la tabla `postulaciones`
--
ALTER TABLE `postulaciones`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_postulacion` (`pasantia_id`,`usuario_id`),
  ADD KEY `idx_pasantia_estado` (`pasantia_id`,`estado`),
  ADD KEY `idx_usuario` (`usuario_id`);

--
-- Indices de la tabla `registro_persona`
--
ALTER TABLE `registro_persona`
  ADD PRIMARY KEY (`id_persona`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_ubicacion` (`provincia`,`departamento`,`localidad`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `cv_access_requests`
--
ALTER TABLE `cv_access_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT de la tabla `empresas`
--
ALTER TABLE `empresas`
  MODIFY `id_empresa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `mensajes`
--
ALTER TABLE `mensajes`
  MODIFY `id_mensaje` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- AUTO_INCREMENT de la tabla `notificaciones`
--
ALTER TABLE `notificaciones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT de la tabla `notificaciones_leidas`
--
ALTER TABLE `notificaciones_leidas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pasantias`
--
ALTER TABLE `pasantias`
  MODIFY `id_pasantia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT de la tabla `postulaciones`
--
ALTER TABLE `postulaciones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT de la tabla `registro_persona`
--
ALTER TABLE `registro_persona`
  MODIFY `id_persona` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `cv_access_requests`
--
ALTER TABLE `cv_access_requests`
  ADD CONSTRAINT `fk_cvreq_empresa` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id_empresa`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_cvreq_pasantia` FOREIGN KEY (`pasantia_id`) REFERENCES `pasantias` (`id_pasantia`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_cvreq_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `mensajes`
--
ALTER TABLE `mensajes`
  ADD CONSTRAINT `mensajes_ibfk_1` FOREIGN KEY (`id_empresa`) REFERENCES `empresas` (`id_empresa`),
  ADD CONSTRAINT `mensajes_ibfk_2` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id`);

--
-- Filtros para la tabla `notificaciones`
--
ALTER TABLE `notificaciones`
  ADD CONSTRAINT `notificaciones_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`);

--
-- Filtros para la tabla `notificaciones_leidas`
--
ALTER TABLE `notificaciones_leidas`
  ADD CONSTRAINT `notificaciones_leidas_ibfk_1` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id_empresa`);

--
-- Filtros para la tabla `pasantias`
--
ALTER TABLE `pasantias`
  ADD CONSTRAINT `pasantias_ibfk_1` FOREIGN KEY (`id_empresa`) REFERENCES `empresas` (`id_empresa`) ON DELETE CASCADE;

--
-- Filtros para la tabla `postulaciones`
--
ALTER TABLE `postulaciones`
  ADD CONSTRAINT `postulaciones_ibfk_1` FOREIGN KEY (`pasantia_id`) REFERENCES `pasantias` (`id_pasantia`) ON DELETE CASCADE,
  ADD CONSTRAINT `postulaciones_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
