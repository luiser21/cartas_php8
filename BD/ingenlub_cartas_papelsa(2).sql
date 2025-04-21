-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 03-02-2025 a las 21:52:52
-- Versión del servidor: 8.0.37
-- Versión de PHP: 8.3.15

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `ingenlub_cartas_papelsa`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `aplicaciones_lub`
--

CREATE TABLE `aplicaciones_lub` (
  `id_aplicacion` int NOT NULL,
  `tipo` varchar(10) NOT NULL,
  `aplicacion` varchar(50) NOT NULL,
  `id_colores` int NOT NULL,
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL,
  `activo` tinyint NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `aplicaciones_lub`
--

INSERT INTO `aplicaciones_lub` (`id_aplicacion`, `tipo`, `aplicacion`, `id_colores`, `fecha_registro`, `id_usuario`, `activo`) VALUES
(1, 'Aceite', 'ACEITE DE AVIACION', 11, '2017-07-28 20:36:02', 2, 1),
(2, 'Aceite', 'ACEITE DE CORTE, MAQUINARIA Y HERRAMIENTAS', 9, '2017-07-28 20:36:02', 2, 1),
(3, 'Aceite', 'ACEITE DE REFRIGERACION', 14, '2017-07-28 20:36:02', 2, 1),
(4, 'Aceite', 'ACEITE DE TRANSFERENCIA DE CALOR', 4, '2017-07-28 20:36:02', 2, 1),
(5, 'Aceite', 'ACEITE DIELECTRICOS', 5, '2017-07-28 20:36:02', 2, 1),
(6, 'Aceite', 'ACEITE HIDRAULICOS', 10, '2017-07-28 20:36:02', 2, 1),
(7, 'Aceite', 'ACEITE PARA CADENAS Y RODAMIENTOS', 8, '2017-07-28 20:36:02', 2, 1),
(8, 'Aceite', 'ACEITE PARA COMPRESORES', 7, '2017-07-28 20:36:02', 2, 1),
(9, 'Aceite', 'ACEITE PARA ENGRANAJES', 6, '2017-07-28 20:36:02', 2, 1),
(10, 'Aceite', 'ACEITE PARA SISTEMAS NEUMATICOS', 16, '2017-07-28 20:36:02', 2, 1),
(11, 'Aceite', 'ACEITE PARA TURBINAS DE GAS', 18, '2017-07-28 20:36:02', 2, 1),
(12, 'Aceite', 'ACEITE PARA TURBINAS DE VAPOR', 3, '2017-07-28 20:36:02', 2, 1),
(13, 'Aceite', 'ACEITE PARA TURBINAS HIDRAULICAS', 13, '2017-07-28 20:36:02', 2, 1),
(14, 'Aceite', 'ACEITE PARA MAQUINAS TEXTILES', 17, '2017-07-28 20:36:02', 2, 1),
(15, 'Aceite', 'ACEITES PARA MOTORES A GAS', 19, '2017-07-28 20:36:02', 2, 1),
(16, 'Aceite', 'BOMBAS DE VACIO', 12, '2017-07-28 20:36:02', 2, 1),
(17, 'Grasa', 'ARCILLA', 20, '2017-07-28 20:36:02', 2, 1),
(18, 'Grasa', 'BARIO', 10, '2017-07-28 20:36:02', 2, 1),
(19, 'Grasa', 'BENTONITA', 3, '2017-07-28 20:36:02', 2, 1),
(20, 'Grasa', 'CALCIO', 4, '2017-07-28 20:36:02', 2, 1),
(21, 'Grasa', 'SULFANATO DE CALCIO', 6, '2017-07-28 20:36:02', 2, 1),
(22, 'Grasa', 'CALCIO/LITIO', 9, '2017-07-28 20:36:02', 2, 1),
(23, 'Grasa', 'COMPLEJO DE ALUMINIO', 17, '2017-07-28 20:36:02', 2, 1),
(24, 'Grasa', 'COMPLEJO DE CALCIO', 11, '2017-07-28 20:36:02', 2, 1),
(25, 'Grasa', 'COMPLEJO DE LITIO', 14, '2017-07-28 20:36:02', 2, 1),
(26, 'Grasa', 'LITIO', 5, '2017-07-28 20:36:02', 2, 1),
(27, 'Grasa', 'LITIO - 12 HIDROXIESTEARICO', 18, '2017-07-28 20:36:02', 2, 1),
(28, 'Grasa', 'POLIUREA', 13, '2017-07-28 20:36:02', 2, 1),
(29, 'Grasa', 'PTFE', 8, '2017-07-28 20:36:02', 2, 1),
(30, 'Aceite', 'ACEITE PARA MOTORES COMBUSTION INTERNA', 18, '2017-08-24 12:00:00', 2, 1),
(31, 'Aceite', 'ACEITE DE ENGRANAJES AUTOMOTRICES', 6, '2017-08-24 12:00:00', 2, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clasificaciones`
--

CREATE TABLE `clasificaciones` (
  `id_clasificaciones` int NOT NULL,
  `descripcion` varchar(100) NOT NULL,
  `abreviatura` varchar(10) NOT NULL,
  `id_colores` int NOT NULL,
  `activo` tinyint NOT NULL DEFAULT '1',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `clasificaciones`
--

INSERT INTO `clasificaciones` (`id_clasificaciones`, `descripcion`, `abreviatura`, `id_colores`, `activo`, `fecha_registro`, `id_usuario`) VALUES
(3, 'ISO 100', 'ISO 100', 11, 1, '2017-07-28 03:05:41', 2),
(4, 'ISO 100AW', 'ISO 100AW', 11, 1, '2018-04-15 01:05:11', 2),
(5, 'ISO 15', 'ISO 15', 18, 1, '2017-07-28 21:02:46', 2),
(6, 'ISO 150', 'ISO 150', 8, 1, '2017-07-28 03:06:54', 2),
(7, 'ISO 320', 'ISO 320', 19, 1, '2017-07-28 21:03:34', 2),
(8, 'SAE 40', 'SAE 40', 11, 1, '2017-07-28 21:03:49', 2),
(9, 'ISO 46', 'ISO 46', 10, 1, '2017-07-28 03:09:15', 2),
(10, 'ISO 68', 'ISO 68', 6, 1, '2017-07-28 21:05:31', 2),
(11, 'NLGI 2', 'NLGI 2', 11, 1, '2017-07-28 03:10:33', 2),
(12, 'SAE 15W40', 'SAE 15W40', 4, 1, '2017-07-28 03:11:04', 2),
(13, 'N/A', 'N/A', 15, 1, '2017-07-27 12:00:00', 2),
(14, 'NLGI 00', 'NLGI 00', 10, 1, '2018-04-14 12:00:00', 2),
(15, 'ISO 10', 'ISO 10', 20, 1, '2018-04-14 12:00:00', 2),
(16, 'ISO 220', 'ISO 220', 18, 1, '2018-04-14 12:00:00', 2),
(17, 'ISO 32', 'ISO 32', 4, 1, '2018-04-14 12:00:00', 2),
(18, 'ISO 460', 'ISO 460', 17, 1, '2018-04-14 12:00:00', 2),
(19, 'ISO 680 EP1', 'ISO 680', 5, 1, '2018-04-22 18:57:49', 2),
(20, 'NLGI 1 EP1', 'NLGI 1', 6, 1, '2018-05-04 18:03:25', 2),
(21, 'SAE 80W-90', 'SAE 80W-90', 13, 1, '2023-07-14 04:50:35', 2),
(22, 'ISO 22', 'ISO 22', 20, 1, '2023-07-26 23:53:11', 2),
(23, 'ISO 10000', 'ISO 10000', 3, 1, '2025-01-23 20:04:17', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `colores`
--

CREATE TABLE `colores` (
  `id_colores` int NOT NULL,
  `descripcion` varchar(100) NOT NULL,
  `hexadecimal` varchar(50) NOT NULL,
  `activo` tinyint NOT NULL DEFAULT '1',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `colores`
--

INSERT INTO `colores` (`id_colores`, `descripcion`, `hexadecimal`, `activo`, `fecha_registro`, `id_usuario`) VALUES
(3, 'AMARILLO', '#ffff00', 1, '2018-02-08 23:55:05', 2),
(4, 'LILA', '#e082ee', 1, '2018-04-14 00:59:02', 2),
(5, 'MORADO CLARO', '#e100e1', 1, '2018-04-14 00:59:20', 2),
(6, 'ROJO', '#ff0000', 1, '2017-07-28 03:01:57', 2),
(7, 'AZUL REY', '#0000ff', 1, '2017-07-28 20:06:15', 2),
(8, 'NEGRO', '#000000', 1, '2017-07-28 03:02:10', 2),
(9, 'NARANJA', '#ff8000', 1, '2017-07-28 20:08:13', 2),
(10, 'VERDE CLARO', '#11d41e', 1, '2017-07-28 20:06:33', 2),
(11, 'BLANCO', '#ffffff', 1, '2018-04-14 00:59:33', 2),
(12, 'ROSADO', '#ff80c0', 1, '2017-07-28 20:11:13', 2),
(13, 'GRIS CLARO', '#c0c0c0', 1, '2017-07-28 20:07:28', 2),
(14, 'AZUL CLARO', '#00ffff', 1, '2018-04-14 01:01:58', 2),
(15, 'SIN COLOR', '', 1, '2017-07-28 03:09:43', 2),
(16, 'MORADO OSCURO', '#800080', 1, '0000-00-00 00:00:00', 2),
(17, 'VERDE OSCURO', '#00994c', 1, '0000-00-00 00:00:00', 2),
(18, 'AZUL OSCURO', '#0054a8', 1, '2018-04-14 01:02:15', 2),
(19, 'GRIS OSCURO', '#808080', 1, '2018-04-14 01:02:26', 2),
(20, 'MARRON', '#804000', 1, '2018-04-14 01:02:37', 2),
(21, 'PIEL', '#ffd7ae', 1, '2018-06-12 04:51:07', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `componentes`
--

CREATE TABLE `componentes` (
  `id_componentes` int NOT NULL,
  `id_equipos` int NOT NULL,
  `descripcion` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_spanish_ci NOT NULL,
  `codigo_empresa` varchar(15) DEFAULT NULL,
  `consecutivo` int DEFAULT '0',
  `id_fabricante` varchar(20) DEFAULT NULL,
  `tempmaxima` int NOT NULL DEFAULT '0',
  `activo` tinyint NOT NULL DEFAULT '1',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `componentes`
--

INSERT INTO `componentes` (`id_componentes`, `id_equipos`, `descripcion`, `codigo_empresa`, `consecutivo`, `id_fabricante`, `tempmaxima`, `activo`, `fecha_registro`, `id_usuario`) VALUES
(1, 1, 'ALIMENTACIÃ“N DE PLATAFORMAS', '0', 1, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(2, 1, 'CONVEYER', '0', 2, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(3, 1, 'CARRO DE TRANSFERENCIA', '0', 3, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(4, 1, 'MESA ELEVADORA', '0', 4, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(5, 2, 'TRANSMISION PRINCIPAL', '0', 1, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(6, 2, 'MESA', '0', 2, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(7, 2, 'GUIAS LATERALES', '0', 3, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(8, 2, 'RODILLO HALADOR SUPERIOR', '0', 4, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(9, 2, 'RODILLO HALADOR INFERIOR', '0', 5, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(10, 2, 'DESPLAZAMIENTO', '0', 6, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(11, 3, 'TRANSMISION PRINCIPAL', '0', 1, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(12, 3, 'RODILLO ANILOX', '0', 2, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(13, 3, 'RODILLO PORTACLICHE', '0', 3, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(14, 3, 'DESPLAZAMIENTO', '0', 4, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(15, 3, 'RODILLO CONTRAIMPRESOR', '0', 5, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(16, 3, 'RODILLO ANILOX TRASERO', '0', 6, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(17, 3, 'EJE SUPERIOR TRASERO', '0', 7, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(18, 3, 'EJE INFERIOR DELANTERO', '0', 8, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(19, 3, 'RODILLOS TRANSPORTADORES', '0', 9, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(20, 3, 'EJE INFERIOR TRASERO', '0', 10, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(21, 3, 'EMBRAGUE', '0', 11, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(22, 4, 'TRANSMISION PRINCIPAL', '0', 1, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(23, 4, 'RODILLO ANILOX', '0', 2, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(24, 4, 'RODILLO PORTACLICHE', '0', 3, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(25, 4, 'DESPLAZAMIENTO', '0', 4, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(26, 4, 'RODILLO CONTRAIMPRESOR', '0', 5, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(27, 4, 'RODILLO ANILOX TRASERO', '0', 6, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(28, 4, 'EJE SUPERIOR TRASERO', '0', 7, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(29, 4, 'EJE INFERIOR DELANTERO', '0', 8, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(30, 4, 'RODILLOS TRANSPORTADORES', '0', 9, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(31, 4, 'EJE INFERIOR TRASERO', '0', 10, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(32, 4, 'EMBRAGUE', '0', 11, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(33, 5, 'EJES DE ESCORES', '0', 1, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(34, 5, 'DESPLAZAMIENTO', '0', 2, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(35, 5, 'VENTILADOR', '0', 3, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(36, 5, 'TRANSMISION PRINCIPAL', '0', 4, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(37, 5, 'ANCHO', '0', 5, NULL, 0, 1, '2023-07-14 05:13:52', 0),
(38, 6, 'DESPLAZAMIENTO', '0', 1, NULL, 0, 1, '2023-07-14 05:13:53', 0),
(39, 6, 'EJES DE ESCORES', '0', 2, NULL, 0, 1, '2023-07-14 05:13:53', 0),
(40, 6, 'RODILLO TROQUELADOR', '0', 3, NULL, 0, 1, '2023-07-14 05:13:53', 0),
(41, 6, 'RODILLO PORTACOLCHA', '0', 4, NULL, 0, 1, '2023-07-14 05:13:53', 0),
(42, 6, 'TRANSMISION PRINCIPAL', '0', 5, NULL, 0, 1, '2023-07-14 05:13:53', 0),
(43, 7, 'ANCHO', '0', 1, NULL, 0, 1, '2023-07-14 05:13:53', 0),
(44, 7, 'SISTEMA NEUMATICO', '0', 2, NULL, 0, 1, '2023-07-14 05:13:53', 0),
(45, 7, 'GOMERA', '0', 3, NULL, 0, 1, '2023-07-14 05:13:53', 0),
(46, 7, 'TRANSMISION PRINCIPAL', '0', 4, NULL, 0, 1, '2023-07-14 05:13:53', 0),
(47, 7, 'TORNILLO SIN FIN', '0', 5, NULL, 0, 1, '2023-07-14 05:13:53', 0),
(48, 8, 'VENTILADOR', '0', 1, NULL, 0, 1, '2023-07-14 05:13:53', 0),
(49, 8, 'ENTRADA', '0', 2, NULL, 0, 1, '2023-07-14 05:13:53', 0),
(50, 8, 'SISTEMA NEUMATICO', '0', 3, NULL, 0, 1, '2023-07-14 05:13:53', 0),
(51, 8, 'SISTEMA HIDRAULICO', '0', 4, NULL, 0, 1, '2023-07-14 05:13:53', 0),
(52, 8, 'DESPLAZAMIENTO', '0', 5, NULL, 0, 1, '2023-07-14 05:13:53', 0),
(53, 8, 'POSICIONAMIENTO', '0', 6, NULL, 0, 1, '2023-07-14 05:13:53', 0),
(54, 8, 'TRANSMISION PRINCIPAL', '0', 7, NULL, 0, 1, '2023-07-14 05:13:53', 0),
(55, 8, 'SUPERIOR', '0', 8, NULL, 0, 1, '2023-07-14 05:13:53', 0),
(56, 8, 'BANDA SUPERIOR', '0', 9, NULL, 0, 1, '2023-07-14 05:13:53', 0),
(57, 8, 'BANDA INFERIOR', '0', 10, NULL, 0, 1, '2023-07-14 05:13:53', 0),
(58, 8, 'ALTURA MESA', '0', 11, NULL, 0, 1, '2023-07-14 05:13:53', 0),
(59, 9, 'CONVEYER DE ENTRADA', '0', 1, NULL, 0, 1, '2023-07-14 05:13:53', 0),
(60, 9, 'TRANSMISION', '0', 2, NULL, 0, 1, '2023-07-14 05:13:53', 0),
(61, 9, 'SISTEMA DE AMARRE', '0', 3, NULL, 0, 1, '2023-07-14 05:13:53', 0),
(62, 9, 'CONVEYER SALIDA', '0', 4, NULL, 0, 1, '2023-07-14 05:13:53', 0),
(63, 10, 'SISTEMA NEUMATICO', '0', 1, NULL, 0, 1, '2023-07-14 05:13:53', 0),
(64, 10, 'TRANSMISION', '0', 2, NULL, 0, 1, '2023-07-14 05:13:53', 0),
(206, 24, 'SISTEMA HIDRAULICO', '0', 1, NULL, 0, 1, '2025-01-23 20:38:16', 0),
(207, 24, 'EJE PORTARROLLOS LADO A', '0', 2, NULL, 0, 1, '2025-01-23 20:38:16', 0),
(208, 24, 'BRAZO DE LEVANTE LADO A', '0', 3, NULL, 0, 1, '2025-01-23 20:38:16', 0),
(209, 24, 'DESPLAZAMIENTO LADO A', '0', 4, NULL, 0, 1, '2025-01-23 20:38:16', 0),
(210, 24, 'EJE DESPLAZAMIENTO LADO A', '0', 5, NULL, 0, 1, '2025-01-23 20:38:16', 0),
(211, 24, 'EJE PORTARROLLOS LADO B', '0', 6, NULL, 0, 1, '2025-01-23 20:38:16', 0),
(212, 24, 'BRAZO DE LEVANTE LADO B', '0', 7, NULL, 0, 1, '2025-01-23 20:38:16', 0),
(213, 24, 'DESPLAZAMIENTO LADO B', '0', 8, NULL, 0, 1, '2025-01-23 20:38:16', 0),
(214, 24, 'EJE DESPLAZAMIENTO LADO B', '0', 9, NULL, 0, 1, '2025-01-23 20:38:16', 0),
(215, 25, 'RODILLO ENCOLADOR DEL CARRO LADO A', '0', 1, NULL, 0, 1, '2025-01-23 20:38:16', 0),
(216, 25, 'RODILLO ENCOLADOR DEL CARRO LADO B', '0', 2, NULL, 0, 1, '2025-01-23 20:38:16', 0),
(217, 25, 'RODILLO LOCO Y BAILARIN', '0', 4, NULL, 0, 1, '2025-01-23 20:38:16', 0),
(218, 25, 'SEPARADOR', '0', 6, NULL, 0, 1, '2025-01-23 20:38:16', 0),
(219, 25, 'COMPENSADOR', '0', 5, NULL, 0, 1, '2025-01-23 20:38:16', 0),
(220, 26, 'PUENTE INCLINADO', '0', 1, NULL, 0, 1, '2025-01-23 20:38:16', 0),
(221, 26, 'RODILLOS DE TRAMADO', '0', 2, NULL, 0, 1, '2025-01-23 20:38:16', 0),
(222, 27, 'GRUPO ENGOMADO INFERIOR', '0', 1, NULL, 0, 1, '2025-01-23 20:38:16', 0),
(223, 27, 'GRUPO ENGOMADO SUPERIOR', '0', 2, NULL, 0, 1, '2025-01-23 20:38:16', 0),
(224, 27, 'RODILLO ALIMENTADOR INFERIOR ENTRADA', '0', 3, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(225, 27, 'RODILLO ALIMENTADOR MEDIO ENTRADA', '0', 4, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(226, 27, 'SISTEMA NEUMATICO', '0', 5, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(227, 27, 'ANCHO', '0', 6, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(228, 28, 'RODILLO GUIA SUPERIOR LINER', '0', 1, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(229, 28, 'RODILLO GUIA INFERIOR LINER', '0', 2, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(230, 28, 'SISTEMA NEUMATICO RODILLOS GUIAS LINER', '0', 3, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(231, 28, 'RODILLO ENTRADA LONA', '0', 4, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(232, 28, 'RODILLOS GUIA ENTRADA LONA', '0', 5, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(233, 28, 'ZAPATAS', '0', 6, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(234, 28, 'TENSOR', '0', 7, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(235, 28, 'ALINEADOR', '0', 8, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(236, 28, 'RODILLOS GUIADORES', '0', 9, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(237, 28, 'SISTEMA HIDRAULICO', '0', 10, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(238, 28, 'TRANSMISION LONA', '0', 11, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(239, 28, 'TAMBOR SALIDA INFERIOR', '0', 12, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(240, 28, 'TAMBOR SALIDA SUPERIOR', '0', 13, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(241, 28, 'RODILLO GUIA SALIDA SUPERIOR', '0', 14, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(242, 28, 'RODILLO GUIA SALIDA INFERIOR', '0', 15, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(243, 29, 'BIELA - EJE 1', '0', 1, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(244, 29, 'BIELA - EJE 2', '0', 2, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(245, 29, 'RODILLO CORDON SUPERIOR EJE 1', '0', 3, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(246, 29, 'RODILLO CORDON SUPERIOR EJE 2', '0', 4, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(247, 29, 'RODILLO CORDON INFERIOR EJE 1', '0', 5, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(248, 29, 'RODILLO CORDON INFERIOR EJE 2', '0', 6, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(249, 29, 'ANCHO', '0', 7, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(250, 29, 'CARRO ROBOT CORDONES SUPERIORES', '0', 8, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(251, 29, 'CARRO ROBOT CORDONES SUPERIORES EJE 1', '0', 9, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(252, 29, 'CARRO ROBOT CORDONES SUPERIORES EJE 2', '0', 10, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(253, 29, 'CARRO ROBOT CORDONES INFERIORES', '0', 11, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(254, 29, 'CARRO ROBOT CORDONES INFERIORES EJE 1', '0', 12, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(255, 29, 'CARRO ROBOT CORDONES INFERIORES EJE 2', '0', 13, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(256, 29, 'BARRA PORTACUCHILLAS', '0', 14, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(257, 29, 'BARRA ACANALADA EJE 1', '0', 15, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(258, 29, 'BARRA ACANALADA EJE 2', '0', 16, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(259, 29, 'CARRO ROBOT CUCHILLAS', '0', 17, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(260, 29, 'BOCAS', '0', 19, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(261, 29, 'FLAP CORDONES - CUCHILLAS', '0', 20, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(262, 30, 'TRANSMISIÓN', '0', 1, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(263, 31, 'RODILLOS PRINCIPALES', '0', 1, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(264, 31, 'GUIA ENTRADA', '0', 2, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(265, 31, 'RODILLO GUIA ENTRADA SUPERIOR', '0', 3, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(266, 31, 'RODILLO GUIA ENTRADA INFERIOR', '0', 4, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(267, 31, 'MESA DE CIERRE SUPERIOR', '0', 5, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(268, 31, 'MESA DE CIERRE INFERIOR', '0', 6, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(269, 32, 'SISTEMA HIDRAULICO', '0', 1, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(270, 32, 'RODILLO GUIA SUPERIOR', '0', 2, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(271, 32, 'RODILLO GUIA INFERIOR', '0', 3, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(272, 32, 'RODILLO GUIA SALIDA SUPERIOR', '0', 4, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(273, 32, 'RODILLO GUIA SALIDA INFERIOR', '0', 5, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(274, 33, 'RODILLO TENSOR ENTRADA STACKER INFERIOR', '0', 6, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(275, 33, 'RODILLO TENSOR TRAMO 1 STACKER INFERIOR', '0', 7, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(276, 33, 'RODILLO TENSOR TRAMO 2 STACKER INFERIOR', '0', 8, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(277, 33, 'RODILLO TENSOR TRAMO 3 STACKER INFERIOR', '0', 9, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(278, 33, 'RODILLO TENSOR SALIDA STACKER INFERIOR', '0', 10, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(279, 33, 'BACK STOP INFERIOR', '0', 11, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(280, 33, 'SISTEMA HIDRAULICO STACKER INFERIOR', '0', 12, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(281, 33, 'RODILLO TENSOR ENTRADA STACKER SUPERIOR', '0', 13, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(282, 33, 'RODILLO TENSOR TRAMO 1 STACKER SUPERIOR', '0', 14, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(283, 33, 'RODILLO TENSOR TRAMO 2 STACKER SUPERIOR', '0', 15, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(284, 33, 'RODILLO TENSOR TRAMO 3 STACKER SUPERIOR', '0', 16, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(285, 33, 'RODILLO TENSOR TRAMO 4 STACKER SUPERIOR', '0', 17, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(286, 33, 'RODILLO TENSOR TRAMO 5 STACKER SUPERIOR', '0', 18, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(287, 33, 'RODILLO TENSOR SALIDA STACKER SUPERIOR', '0', 19, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(288, 33, 'CADENA DE ELEVACION STACKER SUPERIOR', '0', 21, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(289, 33, 'BACK STOP SUPERIOR', '0', 22, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(290, 33, 'ELEVACION BANDAS STACKER SUPERIOR', '0', 23, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(291, 33, 'SISTEMA HIDRAULICO STACKER SUPERIOR', '0', 24, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(292, 34, 'STACKER SUPERIOR', '0', 1, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(293, 34, 'TRANSPORTADOR SUPERIOR 1', '0', 2, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(294, 34, 'BANDA DE RODILLOS STACKER SUPERIOR', '0', 3, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(295, 34, 'TRANSPORTADOR SUPERIOR 2', '0', 4, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(296, 34, 'STACKER INFERIOR', '0', 5, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(297, 34, 'TRANSPORTADOR INFERIOR 1', '0', 6, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(298, 34, 'TRANSPORTADOR INFERIOR 2', '0', 7, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(299, 34, 'BANDA DE RODILLOS STACKER INFERIOR', '0', 8, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(300, 34, 'TRANSPORTADOR 8', '0', 9, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(301, 34, 'TRANSPORTADOR 9', '0', 10, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(302, 34, 'TRANSPORTADOR 10', '0', 11, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(303, 34, 'TRANSPORTADOR 11', '0', 12, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(304, 34, 'TRANSPORTADOR 12', '0', 13, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(305, 34, 'BANDA DE RODILLOS SALIDA 1', '0', 14, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(306, 34, 'TRANSPORTADOR 13', '0', 15, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(307, 34, 'TRANSPORTADOR 14', '0', 16, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(308, 34, 'TRANSPORTADOR 15', '0', 17, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(309, 34, 'TRANSPORTADOR SALIDA 1', '0', 18, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(310, 34, 'TRANSPORTADOR 16', '0', 19, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(311, 34, 'BANDA DE RODILLOS SALIDA 2', '0', 20, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(312, 34, 'BANDA SALIDA 2', '0', 21, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(313, 35, 'RODILLO GUÍA DE ENTRADA No.1', '0', 1, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(314, 35, 'RODILLO GUÍA DE ENTRADA No.2', '0', 2, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(315, 35, 'RODILLO ARROPADOR PRECALENTADOR MF', '0', 3, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(316, 35, 'SISTEMA CALIBRACIÓN ROD. ENGOMADOR VS. MASA', '0', 4, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(317, 35, 'CARRO ENGOMADOR', '0', 5, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(318, 35, 'RODILLO MEDIDOR', '0', 6, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(319, 35, 'RODILLO ENGOMADOR', '0', 7, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(320, 35, 'RODILLO PRENSA', '0', 8, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(321, 35, 'TRANSMISIÓN PRINCIPAL', '0', 9, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(322, 35, 'MODULO E', '0', 10, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(323, 35, 'MODULO C', '0', 11, NULL, 0, 1, '2025-01-23 20:38:17', 0),
(324, 35, 'UNIDAD HIDRÁULICA', '0', 12, NULL, 0, 1, '2025-01-23 20:38:18', 0),
(325, 35, 'RODILLO PRECALENTADOR', '0', 13, NULL, 0, 1, '2025-01-23 20:38:18', 0),
(326, 35, 'ARROPADOR RODILLO PRENSA', '0', 14, NULL, 0, 1, '2025-01-23 20:38:18', 0),
(327, 35, 'SEGUROS MODULO', '0', 15, NULL, 0, 1, '2025-01-23 20:38:18', 0),
(328, 35, 'RODILLO GUÍA CORRUGADO MEDIO POSTERIOR A LA DUCHA', '0', 16, NULL, 0, 1, '2025-01-23 20:38:18', 0),
(329, 35, 'RODILLO GUÍA CORRUGADO MEDIO ANTERIOR A LA DUCHA', '0', 17, NULL, 0, 1, '2025-01-23 20:38:18', 0),
(330, 35, 'RODILLO GUÍA SINGLE FACER', '0', 18, NULL, 0, 1, '2025-01-23 20:38:18', 0),
(331, 35, 'PREACONDICIONADOR', '0', 19, NULL, 0, 1, '2025-01-23 20:38:18', 0),
(332, 35, 'RODILLO ARROPADOR PREACONDICIONADOR', '0', 20, NULL, 0, 1, '2025-01-23 20:38:18', 0),
(333, 36, 'PRECALENTADOR LINER INTERIOR', '0', 1, NULL, 0, 1, '2025-01-23 20:38:18', 0),
(334, 36, 'PRECALENTADORES LINER EXTERIOR', '0', 2, NULL, 0, 1, '2025-01-23 20:38:18', 0),
(335, 36, 'TRANSMISIÓN PRINCIPAL', '0', 3, NULL, 0, 1, '2025-01-23 20:38:18', 0),
(336, 36, 'RODILLO PRENSA', '0', 4, NULL, 0, 1, '2025-01-23 20:38:18', 0),
(337, 36, 'CASET B', '0', 5, NULL, 0, 1, '2025-01-23 20:38:18', 0),
(338, 36, 'CASET C', '0', 6, NULL, 0, 1, '2025-01-23 20:38:18', 0),
(339, 36, 'SISTEMA CAMBIO DE CASET', '0', 7, NULL, 0, 1, '2025-01-23 20:38:18', 0),
(340, 36, 'SISTEMA DE ARRANQUE EN VACÍO', '0', 8, NULL, 0, 1, '2025-01-23 20:38:18', 0),
(341, 36, 'SISTEMA NEUMÁTICO', '0', 9, NULL, 0, 1, '2025-01-23 20:38:18', 0),
(342, 36, 'UNIDAD HIDRÁULICA', '0', 10, NULL, 0, 1, '2025-01-23 20:38:18', 0),
(343, 36, 'RODILLO PREACONDICIONADOR DE ENTRADA', '0', 11, NULL, 0, 1, '2025-01-23 20:38:18', 0),
(344, 36, 'RODILLO ARROPADOR PREACONDICIONADOR DE ENTRADA', '0', 12, NULL, 0, 1, '2025-01-23 20:38:18', 0),
(345, 36, 'CARRO ENGOMADOR', '0', 13, NULL, 0, 1, '2025-01-23 20:38:18', 0),
(346, 36, 'PUENTE INCLINADO', '0', 14, NULL, 0, 1, '2025-01-23 20:38:18', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empresas`
--

CREATE TABLE `empresas` (
  `id_empresa` int NOT NULL,
  `NOMBRE` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `ubicacion` varchar(100) DEFAULT NULL,
  `TIPOACTIVIDAD` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `LOGO` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `LOGO2` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `activo` smallint NOT NULL DEFAULT '1',
  `tipo_rotulo` int NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `empresas`
--

INSERT INTO `empresas` (`id_empresa`, `NOMBRE`, `ubicacion`, `TIPOACTIVIDAD`, `LOGO`, `LOGO2`, `activo`, `tipo_rotulo`) VALUES
(1, 'PAPELSA', 'Barbosa - Antioquia', 'ProducciÃ³n de papel y cartÃ³n', 'PAPELSA/imagenes/LOGOS_SOFTWARE_01.jpg', 'PAPELSA/imagenes/LOGOS_SOFTWARE_02.jpg', 1, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `equipos`
--

CREATE TABLE `equipos` (
  `id_equipos` int NOT NULL,
  `id_secciones` int NOT NULL,
  `id_fabricante` varchar(20) DEFAULT NULL,
  `descripcion` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_spanish_ci NOT NULL,
  `codigo_empresa` varchar(15) DEFAULT NULL,
  `consecutivo` int DEFAULT '0',
  `codigo_carta` varchar(15) DEFAULT NULL,
  `activo` tinyint NOT NULL DEFAULT '1',
  `horas_acum` int NOT NULL DEFAULT '0',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL,
  `temp_pagina` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `equipos`
--

INSERT INTO `equipos` (`id_equipos`, `id_secciones`, `id_fabricante`, `descripcion`, `codigo_empresa`, `consecutivo`, `codigo_carta`, `activo`, `horas_acum`, `fecha_registro`, `id_usuario`, `temp_pagina`) VALUES
(1, 1, '0', 'CONVEYER DE ENTRADA', '0', 1, '0', 1, 0, '2023-07-14 05:13:52', 0, 0),
(2, 1, '0', 'CUERPO ALIMENTADOR', '0', 2, '0', 1, 0, '2023-07-14 05:13:52', 0, 0),
(3, 1, '0', 'CUERPO IMPRESOR 1', '0', 3, '0', 1, 0, '2023-07-14 05:13:52', 0, 0),
(4, 1, '0', 'CUERPO IMPRESOR 2', '0', 4, '0', 1, 0, '2023-07-14 05:13:52', 0, 0),
(5, 1, '0', 'CUERPO RANURADOR', '0', 5, '0', 1, 0, '2023-07-14 05:13:52', 0, 0),
(6, 1, '0', 'CUERPO TROQUELADOR', '0', 6, '0', 1, 0, '2023-07-14 05:13:53', 0, 0),
(7, 1, '0', 'DOBLADORA', '0', 7, '0', 1, 0, '2023-07-14 05:13:53', 0, 0),
(8, 1, '0', 'APILADOR', '0', 8, '0', 1, 0, '2023-07-14 05:13:53', 0, 0),
(9, 1, '0', 'AMARRADORA', '0', 9, '0', 1, 0, '2023-07-14 05:13:53', 0, 0),
(10, 1, '0', 'CONVEYER DE SALIDA', '0', 10, '0', 1, 0, '2023-07-14 05:13:53', 0, 0),
(24, 3, 'MARQUIO WARD UNITE', 'MONTARROLLOS', '0', 1, '0', 1, 0, '2025-01-23 20:38:16', 0, 0),
(25, 3, 'MARQUIO WARD UNITE', 'EMPALMADOR', '0', 2, '0', 1, 0, '2025-01-23 20:38:16', 0, 0),
(26, 3, '0', 'PUENTE INCLINADO', '0', 3, '0', 1, 0, '2025-01-23 20:38:16', 0, 0),
(27, 3, 'AGNATI', 'AGNATI IM-90', '0', 4, '0', 1, 0, '2025-01-23 20:38:16', 0, 0),
(28, 3, 'LANGSTON', 'TREN DE SECADO', '0', 5, '0', 1, 0, '2025-01-23 20:38:17', 0, 0),
(29, 3, 'FOSBER', 'TWIN', '0', 6, '0', 1, 0, '2025-01-23 20:38:17', 0, 0),
(30, 3, '0', 'EXTRACTOR SLITTER TWIN', '0', 7, '0', 1, 0, '2025-01-23 20:38:17', 0, 0),
(31, 3, 'FOSBER', 'ROTARY SHEAR', '0', 8, '0', 1, 0, '2025-01-23 20:38:17', 0, 0),
(32, 3, 'FOSBER', 'CUT-OFF', '0', 9, '0', 1, 0, '2025-01-23 20:38:17', 0, 0),
(33, 3, '0', 'STACKER', '0', 10, '0', 1, 0, '2025-01-23 20:38:17', 0, 0),
(34, 3, '0', 'BANDAS MODULARES SALIDA', '0', 11, '0', 1, 0, '2025-01-23 20:38:17', 0, 0),
(35, 3, 'BHS', 'MODUL FACER', '0', 12, '0', 1, 0, '2025-01-23 20:38:17', 0, 0),
(36, 3, 'PETERS', 'VONDER', '0', 13, '0', 1, 0, '2025-01-23 20:38:18', 0, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `equipos_imagen`
--

CREATE TABLE `equipos_imagen` (
  `id_equipo_imagen` int NOT NULL COMMENT 'codigo imagen',
  `description` varchar(100) NOT NULL COMMENT 'descripcion',
  `file` varchar(100) NOT NULL COMMENT 'ruta archivo',
  `id_equipos` int NOT NULL,
  `orden` smallint NOT NULL DEFAULT '0',
  `width` int NOT NULL DEFAULT '700',
  `height` int NOT NULL DEFAULT '500'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `equipos_imagen`
--

INSERT INTO `equipos_imagen` (`id_equipo_imagen`, `description`, `file`, `id_equipos`, `orden`, `width`, `height`) VALUES
(3, 'PAPELSA/', 'conveyerdeentrada(1).jpg', 1, 0, 700, 500),
(4, 'PAPELSA/', 'conveyerdeentrada(2).jpg', 1, 0, 700, 500),
(5, 'PAPELSA/', 'conveyerdeentrada(3).jpg', 1, 0, 700, 500),
(6, 'PAPELSA/', 'conveyerdeentrada(4).jpg', 1, 0, 700, 500),
(7, 'PAPELSA/', 'conveyerdeentrada(5).jpg', 1, 0, 700, 500),
(8, 'PAPELSA/', 'conveyerdeentrada(6).jpg', 1, 0, 700, 500),
(9, 'PAPELSA/', 'conveyerdeentrada(7).jpg', 1, 0, 700, 500),
(10, 'PAPELSA/', 'conveyerdeentrada(8).jpg', 1, 0, 700, 500),
(11, 'PAPELSA/', 'conveyerdeentrada(9).jpg', 1, 0, 700, 500),
(13, 'PAPELSA/', 'cuerpoalimentador(1).jpg', 2, 0, 700, 500),
(14, 'PAPELSA/', 'cuerpoalimentador(2).jpg', 2, 0, 700, 500),
(15, 'PAPELSA/', 'cuerpoalimentador(3).jpg', 2, 0, 700, 500),
(16, 'PAPELSA/', 'cuerpoalimentador(4).jpg', 2, 0, 700, 500),
(17, 'PAPELSA/', 'cuerpoalimentador(5).jpg', 2, 0, 700, 500),
(18, 'PAPELSA/', 'cuerpoalimentador(6).jpg', 2, 0, 700, 500),
(19, 'PAPELSA/', 'cuerpoalimentador(7).jpg', 2, 0, 700, 500),
(20, 'PAPELSA/', 'cuerpoalimentador(8).jpg', 2, 0, 700, 500),
(21, 'PAPELSA/', 'cuerpoalimentador(9).jpg', 2, 0, 700, 500),
(22, 'PAPELSA/', 'cuerpoalimentador(10).jpg', 2, 0, 700, 500),
(23, 'PAPELSA/', 'cuerpoalimentador(11).jpg', 2, 0, 700, 500),
(24, 'PAPELSA/', 'cuerpoalimentador(12).jpg', 2, 0, 700, 500),
(25, 'PAPELSA/', 'cuerpoalimentador(13).jpg', 2, 0, 700, 500),
(26, 'PAPELSA/', 'cuerpoalimentador(14).jpg', 2, 0, 700, 500),
(27, 'PAPELSA/', 'cuerpoalimentador(15).jpg', 2, 0, 700, 500),
(28, 'PAPELSA/', 'cuerpoalimentador(16).jpg', 2, 0, 700, 500),
(29, 'PAPELSA/', 'cuerpoalimentador(17).jpg', 2, 0, 700, 500),
(30, 'PAPELSA/', 'cuerpoalimentador(18).jpg', 2, 0, 700, 500),
(32, 'PAPELSA/', 'cuerpoimpresor1(1).jpg', 3, 0, 700, 500),
(33, 'PAPELSA/', 'cuerpoimpresor1(2).jpg', 3, 0, 700, 500),
(34, 'PAPELSA/', 'cuerpoimpresor1(3).jpg', 3, 0, 700, 500),
(35, 'PAPELSA/', 'cuerpoimpresor1(4).jpg', 3, 0, 700, 500),
(36, 'PAPELSA/', 'cuerpoimpresor1(5).jpg', 3, 0, 700, 500),
(37, 'PAPELSA/', 'cuerpoimpresor1(6).jpg', 3, 0, 700, 500),
(38, 'PAPELSA/', 'cuerpoimpresor1(7).jpg', 3, 0, 700, 500),
(39, 'PAPELSA/', 'cuerpoimpresor1(8).jpg', 3, 0, 700, 500),
(40, 'PAPELSA/', 'cuerpoimpresor1(9).jpg', 3, 0, 700, 500),
(41, 'PAPELSA/', 'cuerpoimpresor1(10).jpg', 3, 0, 700, 500),
(42, 'PAPELSA/', 'cuerpoimpresor1(11).jpg', 3, 0, 700, 500),
(43, 'PAPELSA/', 'cuerpoimpresor1(12).jpg', 3, 0, 700, 500),
(44, 'PAPELSA/', 'cuerpoimpresor1(13).jpg', 3, 0, 700, 500),
(45, 'PAPELSA/', 'cuerpoimpresor1(14).jpg', 3, 0, 700, 500),
(46, 'PAPELSA/', 'cuerpoimpresor1(15).jpg', 3, 0, 700, 500),
(47, 'PAPELSA/', 'cuerpoimpresor1(16).jpg', 3, 0, 700, 500),
(48, 'PAPELSA/', 'cuerpoimpresor1(17).jpg', 3, 0, 700, 500),
(49, 'PAPELSA/', 'cuerpoimpresor1(18).jpg', 3, 0, 700, 500),
(50, 'PAPELSA/', 'cuerpoimpresor1(19).jpg', 3, 0, 700, 500),
(51, 'PAPELSA/', 'cuerpoimpresor1(20).jpg', 3, 0, 700, 500),
(53, 'PAPELSA/', 'cuerpoimpresor2(1).jpg', 4, 0, 700, 500),
(54, 'PAPELSA/', 'cuerpoimpresor2(2).jpg', 4, 0, 700, 500),
(55, 'PAPELSA/', 'cuerpoimpresor2(3).jpg', 4, 0, 700, 500),
(56, 'PAPELSA/', 'cuerpoimpresor2(4).jpg', 4, 0, 700, 500),
(57, 'PAPELSA/', 'cuerpoimpresor2(5).jpg', 4, 0, 700, 500),
(58, 'PAPELSA/', 'cuerpoimpresor2(6).jpg', 4, 0, 700, 500),
(59, 'PAPELSA/', 'cuerpoimpresor2(7).jpg', 4, 0, 700, 500),
(60, 'PAPELSA/', 'cuerpoimpresor2(8).jpg', 4, 0, 700, 500),
(61, 'PAPELSA/', 'cuerpoimpresor2(9).jpg', 4, 0, 700, 500),
(62, 'PAPELSA/', 'cuerpoimpresor2(10).jpg', 4, 0, 700, 500),
(74, 'PAPELSA/', 'cuerporanurador(1).jpg', 5, 0, 700, 500),
(75, 'PAPELSA/', 'cuerporanurador(2).jpg', 5, 0, 700, 500),
(76, 'PAPELSA/', 'cuerporanurador(3).jpg', 5, 0, 700, 500),
(77, 'PAPELSA/', 'cuerporanurador(4).jpg', 5, 0, 700, 500),
(78, 'PAPELSA/', 'cuerporanurador(5).jpg', 5, 0, 700, 500),
(79, 'PAPELSA/', 'cuerporanurador(6).jpg', 5, 0, 700, 500),
(80, 'PAPELSA/', 'cuerporanurador(7).jpg', 5, 0, 700, 500),
(81, 'PAPELSA/', 'cuerporanurador(8).jpg', 5, 0, 700, 500),
(82, 'PAPELSA/', 'cuerporanurador(9).jpg', 5, 0, 700, 500),
(83, 'PAPELSA/', 'cuerporanurador(10).jpg', 5, 0, 700, 500),
(84, 'PAPELSA/', 'cuerporanurador(11).jpg', 5, 0, 700, 500),
(85, 'PAPELSA/', 'cuerporanurador(12).jpg', 5, 0, 700, 500),
(86, 'PAPELSA/', 'cuerporanurador(13).jpg', 5, 0, 700, 500),
(87, 'PAPELSA/', 'cuerporanurador(14).jpg', 5, 0, 700, 500),
(89, 'PAPELSA/', 'cuerpotroquelador(1).jpg', 6, 0, 700, 500),
(90, 'PAPELSA/', 'cuerpotroquelador(2).jpg', 6, 0, 700, 500),
(91, 'PAPELSA/', 'cuerpotroquelador(3).jpg', 6, 0, 700, 500),
(92, 'PAPELSA/', 'cuerpotroquelador(4).jpg', 6, 0, 700, 500),
(93, 'PAPELSA/', 'cuerpotroquelador(5).jpg', 6, 0, 700, 500),
(94, 'PAPELSA/', 'cuerpotroquelador(6).jpg', 6, 0, 700, 500),
(95, 'PAPELSA/', 'cuerpotroquelador(7).jpg', 6, 0, 700, 500),
(96, 'PAPELSA/', 'cuerpotroquelador(8).jpg', 6, 0, 700, 500),
(97, 'PAPELSA/', 'cuerpotroquelador(9).jpg', 6, 0, 700, 500),
(139, 'PAPELSA/', 'amarradora(1).jpg', 9, 0, 700, 500),
(140, 'PAPELSA/', 'amarradora(2).jpg', 9, 0, 700, 500),
(141, 'PAPELSA/', 'amarradora(3).jpg', 9, 0, 700, 500),
(142, 'PAPELSA/', 'amarradora(4).jpg', 9, 0, 700, 500),
(143, 'PAPELSA/', 'amarradora(5).jpg', 9, 0, 700, 500),
(144, 'PAPELSA/', 'amarradora(6).jpg', 9, 0, 700, 500),
(145, 'PAPELSA/', 'amarradora(7).jpg', 9, 0, 700, 500),
(146, 'PAPELSA/', 'amarradora(8).jpg', 9, 0, 700, 500),
(147, 'PAPELSA/', 'amarradora(9).jpg', 9, 0, 700, 500),
(148, 'PAPELSA/', 'amarradora(10).jpg', 9, 0, 700, 500),
(149, 'PAPELSA/', 'amarradora(11).jpg', 9, 0, 700, 500),
(150, 'PAPELSA/', 'amarradora(12).jpg', 9, 0, 700, 500),
(151, 'PAPELSA/', 'amarradora(13).jpg', 9, 0, 700, 500),
(152, 'PAPELSA/', 'amarradora(14).jpg', 9, 0, 700, 500),
(154, 'PAPELSA/', 'conveyerdesalida(1).jpg', 10, 0, 700, 500),
(155, 'PAPELSA/', 'conveyerdesalida(2).jpg', 10, 0, 700, 500),
(156, 'PAPELSA/', 'conveyerdesalida(3).jpg', 10, 0, 700, 500),
(157, 'PAPELSA/', 'conveyerdesalida(4).jpg', 10, 0, 700, 500),
(159, 'PAPELSA/', 'cuerpoimpresor2(11).jpg', 4, 1, 700, 500),
(160, 'PAPELSA/', 'cuerpoimpresor2(12).jpg', 4, 1, 700, 500),
(161, 'PAPELSA/', 'cuerpoimpresor2(13).jpg', 4, 1, 700, 500),
(162, 'PAPELSA/', 'cuerpoimpresor2(14).jpg', 4, 1, 700, 500),
(163, 'PAPELSA/', 'cuerpoimpresor2(15).jpg', 4, 1, 700, 500),
(164, 'PAPELSA/', 'cuerpoimpresor2(16).jpg', 4, 1, 700, 500),
(165, 'PAPELSA/', 'cuerpoimpresor2(17).jpg', 4, 1, 700, 500),
(166, 'PAPELSA/', 'cuerpoimpresor2(18).jpg', 4, 1, 700, 500),
(167, 'PAPELSA/', 'cuerpoimpresor2(19).jpg', 4, 1, 700, 500),
(168, 'PAPELSA/', 'cuerpoimpresor2(20).jpg', 4, 1, 700, 500),
(170, 'PAPELSA/', 'apilador(1).jpg', 8, 0, 700, 500),
(171, 'PAPELSA/', 'apilador(2).jpg', 8, 0, 700, 500),
(172, 'PAPELSA/', 'apilador(3).jpg', 8, 0, 700, 500),
(173, 'PAPELSA/', 'apilador(4).jpg', 8, 0, 700, 500),
(174, 'PAPELSA/', 'apilador(5).jpg', 8, 0, 700, 500),
(175, 'PAPELSA/', 'apilador(6).jpg', 8, 0, 700, 500),
(176, 'PAPELSA/', 'apilador(7).jpg', 8, 0, 700, 500),
(177, 'PAPELSA/', 'apilador(8).jpg', 8, 0, 700, 500),
(178, 'PAPELSA/', 'apilador(9).jpg', 8, 0, 700, 500),
(179, 'PAPELSA/', 'apilador(10).jpg', 8, 0, 700, 500),
(180, 'PAPELSA/', 'apilador(11).jpg', 8, 0, 700, 500),
(181, 'PAPELSA/', 'apilador(12).jpg', 8, 0, 700, 500),
(182, 'PAPELSA/', 'apilador(13).jpg', 8, 0, 700, 500),
(183, 'PAPELSA/', 'apilador(14).jpg', 8, 0, 700, 500),
(184, 'PAPELSA/', 'apilador(15).jpg', 8, 0, 700, 500),
(185, 'PAPELSA/', 'apilador(16).jpg', 8, 0, 700, 500),
(186, 'PAPELSA/', 'apilador(17).jpg', 8, 0, 700, 500),
(187, 'PAPELSA/', 'apilador(18).jpg', 8, 0, 700, 500),
(188, 'PAPELSA/', 'apilador(19).jpg', 8, 0, 700, 500),
(189, 'PAPELSA/', 'apilador(20).jpg', 8, 0, 700, 500),
(191, 'PAPELSA/', 'dobladora(1).jpg', 7, 0, 700, 500),
(192, 'PAPELSA/', 'dobladora(2).jpg', 7, 0, 700, 500),
(193, 'PAPELSA/', 'dobladora(3).jpg', 7, 0, 700, 500),
(194, 'PAPELSA/', 'dobladora(4).jpg', 7, 0, 700, 500),
(195, 'PAPELSA/', 'dobladora(5).jpg', 7, 0, 700, 500),
(196, 'PAPELSA/', 'dobladora(6).jpg', 7, 0, 700, 500),
(197, 'PAPELSA/', 'dobladora(7).jpg', 7, 0, 700, 500),
(198, 'PAPELSA/', 'dobladora(8).jpg', 7, 0, 700, 500),
(199, 'PAPELSA/', 'dobladora(9).jpg', 7, 0, 700, 500),
(200, 'PAPELSA/', 'dobladora(10).jpg', 7, 0, 700, 500),
(201, 'PAPELSA/', 'dobladora(11).jpg', 7, 0, 700, 500),
(202, 'PAPELSA/', 'dobladora(12).jpg', 7, 0, 700, 500),
(203, 'PAPELSA/', 'dobladora(13).jpg', 7, 0, 700, 500),
(204, 'PAPELSA/', 'dobladora(14).jpg', 7, 0, 700, 500),
(205, 'PAPELSA/', 'dobladora(15).jpg', 7, 0, 700, 500),
(206, 'PAPELSA/', 'dobladora(16).jpg', 7, 0, 700, 500),
(207, 'PAPELSA/', 'dobladora(17).jpg', 7, 0, 700, 500),
(208, 'PAPELSA/', 'dobladora(18).jpg', 7, 0, 700, 500),
(213, 'PAPELSA/', 'montarrollos(1).jpg', 24, 0, 700, 500),
(214, 'PAPELSA/', 'montarrollos(2).jpg', 24, 0, 700, 500),
(215, 'PAPELSA/', 'montarrollos(3).jpg', 24, 0, 700, 500),
(216, 'PAPELSA/', 'montarrollos(4).jpg', 24, 0, 700, 500),
(217, 'PAPELSA/', 'montarrollos(5).jpg', 24, 0, 700, 500),
(218, 'PAPELSA/', 'montarrollos(6).jpg', 24, 0, 700, 500),
(219, 'PAPELSA/', 'montarrollos(7).jpg', 24, 0, 700, 500),
(220, 'PAPELSA/', 'montarrollos(8).jpg', 24, 0, 700, 500),
(221, 'PAPELSA/', 'montarrollos(9).jpg', 24, 0, 700, 500),
(222, 'PAPELSA/', 'montarrollos(10).jpg', 24, 0, 700, 500),
(223, 'PAPELSA/', 'montarrollos(11).jpg', 24, 0, 700, 500),
(225, 'PAPELSA/', 'empalmadores(1).jpg', 25, 0, 700, 500),
(226, 'PAPELSA/', 'empalmadores(2).jpg', 25, 0, 700, 500),
(227, 'PAPELSA/', 'empalmadores(3).jpg', 25, 0, 700, 500),
(228, 'PAPELSA/', 'empalmadores(4).jpg', 25, 0, 700, 500),
(229, 'PAPELSA/', 'empalmadores(5).jpg', 25, 0, 700, 500),
(230, 'PAPELSA/', 'empalmadores(6).jpg', 25, 0, 700, 500),
(231, 'PAPELSA/', 'empalmadores(7).jpg', 25, 0, 700, 500),
(232, 'PAPELSA/', 'empalmadores(8).jpg', 25, 0, 700, 500),
(233, 'PAPELSA/', 'empalmadores(9).jpg', 25, 0, 700, 500),
(234, 'PAPELSA/', 'empalmadores(10).jpg', 25, 0, 700, 500),
(235, 'PAPELSA/', 'empalmadores(11).jpg', 25, 0, 700, 500),
(236, 'PAPELSA/', 'empalmadores(12).jpg', 25, 0, 700, 500),
(238, 'PAPELSA/', 'puenteinclinado(1).jpg', 26, 0, 700, 500),
(239, 'PAPELSA/', 'puenteinclinado(2).jpg', 26, 0, 700, 500),
(240, 'PAPELSA/', 'puenteinclinado(3).jpg', 26, 0, 700, 500),
(241, 'PAPELSA/', 'puenteinclinado(4).jpg', 26, 0, 700, 500),
(242, 'PAPELSA/', 'puenteinclinado(5).jpg', 26, 0, 700, 500),
(243, 'PAPELSA/', 'puenteinclinado(6).jpg', 26, 0, 700, 500),
(245, 'PAPELSA/', 'agnati(1).jpg', 27, 0, 700, 500),
(246, 'PAPELSA/', 'agnati(2).jpg', 27, 0, 700, 500),
(247, 'PAPELSA/', 'agnati(3).jpg', 27, 0, 700, 500),
(248, 'PAPELSA/', 'agnati(4).jpg', 27, 0, 700, 500),
(249, 'PAPELSA/', 'agnati(5).jpg', 27, 0, 700, 500),
(250, 'PAPELSA/', 'agnati(6).jpg', 27, 0, 700, 500),
(251, 'PAPELSA/', 'agnati(7).jpg', 27, 0, 700, 500),
(252, 'PAPELSA/', 'agnati(8).jpg', 27, 0, 700, 500),
(253, 'PAPELSA/', 'agnati(9).jpg', 27, 0, 700, 500),
(254, 'PAPELSA/', 'agnati(10).jpg', 27, 0, 700, 500),
(255, 'PAPELSA/', 'agnati(11).jpg', 27, 0, 700, 500),
(256, 'PAPELSA/', 'agnati(12).jpg', 27, 0, 700, 500),
(257, 'PAPELSA/', 'agnati(13).jpg', 27, 0, 700, 500),
(258, 'PAPELSA/', 'agnati(14).jpg', 27, 0, 700, 500),
(259, 'PAPELSA/', 'agnati(15).jpg', 27, 0, 700, 500),
(260, 'PAPELSA/', 'agnati(16).jpg', 27, 0, 700, 500),
(261, 'PAPELSA/', 'agnati(17).jpg', 27, 0, 700, 500),
(262, 'PAPELSA/', 'agnati(18).jpg', 27, 0, 700, 500),
(263, 'PAPELSA/', 'agnati(19).jpg', 27, 0, 700, 500),
(264, 'PAPELSA/', 'agnati(20).jpg', 27, 0, 700, 500),
(266, 'PAPELSA/', 'agnati(21).jpg', 27, 0, 700, 500),
(267, 'PAPELSA/', 'agnati(22).jpg', 27, 0, 700, 500),
(268, 'PAPELSA/', 'agnati(23).jpg', 27, 0, 700, 500),
(269, 'PAPELSA/', 'agnati(24).jpg', 27, 0, 700, 500),
(270, 'PAPELSA/', 'agnati(25).jpg', 27, 0, 700, 500),
(271, 'PAPELSA/', 'agnati(26).jpg', 27, 0, 700, 500),
(273, 'PAPELSA/', 'trendesecado(1).jpg', 28, 0, 700, 500),
(274, 'PAPELSA/', 'trendesecado(2).jpg', 28, 0, 700, 500),
(275, 'PAPELSA/', 'trendesecado(3).jpg', 28, 0, 700, 500),
(276, 'PAPELSA/', 'trendesecado(4).jpg', 28, 0, 700, 500),
(277, 'PAPELSA/', 'trendesecado(5).jpg', 28, 0, 700, 500),
(278, 'PAPELSA/', 'trendesecado(6).jpg', 28, 0, 700, 500),
(279, 'PAPELSA/', 'trendesecado(7).jpg', 28, 0, 700, 500),
(280, 'PAPELSA/', 'trendesecado(8).jpg', 28, 0, 700, 500),
(281, 'PAPELSA/', 'trendesecado(9).jpg', 28, 0, 700, 500),
(282, 'PAPELSA/', 'trendesecado(10).jpg', 28, 0, 700, 500),
(283, 'PAPELSA/', 'trendesecado(11).jpg', 28, 0, 700, 500),
(284, 'PAPELSA/', 'trendesecado(12).jpg', 28, 0, 700, 500),
(285, 'PAPELSA/', 'trendesecado(13).jpg', 28, 0, 700, 500),
(286, 'PAPELSA/', 'trendesecado(14).jpg', 28, 0, 700, 500),
(287, 'PAPELSA/', 'trendesecado(15).jpg', 28, 0, 700, 500),
(288, 'PAPELSA/', 'trendesecado(16).jpg', 28, 0, 700, 500),
(289, 'PAPELSA/', 'trendesecado(17).jpg', 28, 0, 700, 500),
(290, 'PAPELSA/', 'trendesecado(18).jpg', 28, 0, 700, 500),
(291, 'PAPELSA/', 'trendesecado(19).jpg', 28, 0, 700, 500),
(292, 'PAPELSA/', 'trendesecado(20).jpg', 28, 0, 700, 500),
(294, 'PAPELSA/', 'trendesecado(21).jpg', 28, 0, 700, 500),
(295, 'PAPELSA/', 'trendesecado(22).jpg', 28, 0, 700, 500),
(296, 'PAPELSA/', 'trendesecado(23).jpg', 28, 0, 700, 500),
(297, 'PAPELSA/', 'trendesecado(24).jpg', 28, 0, 700, 500),
(298, 'PAPELSA/', 'trendesecado(25).jpg', 28, 0, 700, 500),
(299, 'PAPELSA/', 'trendesecado(26).jpg', 28, 0, 700, 500),
(300, 'PAPELSA/', 'trendesecado(27).jpg', 28, 0, 700, 500),
(301, 'PAPELSA/', 'trendesecado(28).jpg', 28, 0, 700, 500),
(302, 'PAPELSA/', 'trendesecado(29).jpg', 28, 0, 700, 500),
(303, 'PAPELSA/', 'trendesecado(30).jpg', 28, 0, 700, 500),
(304, 'PAPELSA/', 'trendesecado(31).jpg', 28, 0, 700, 500),
(305, 'PAPELSA/', 'trendesecado(32).jpg', 28, 0, 700, 500),
(306, 'PAPELSA/', 'trendesecado(33).jpg', 28, 0, 700, 500),
(307, 'PAPELSA/', 'trendesecado(34).jpg', 28, 0, 700, 500),
(308, 'PAPELSA/', 'trendesecado(35).jpg', 28, 0, 700, 500),
(310, 'PAPELSA/', 'twin(1).jpg', 29, 0, 700, 500),
(311, 'PAPELSA/', 'twin(2).jpg', 29, 0, 700, 500),
(312, 'PAPELSA/', 'twin(3).jpg', 29, 0, 700, 500),
(313, 'PAPELSA/', 'twin(4).jpg', 29, 0, 700, 500),
(314, 'PAPELSA/', 'twin(5).jpg', 29, 0, 700, 500),
(315, 'PAPELSA/', 'twin(6).jpg', 29, 0, 700, 500),
(316, 'PAPELSA/', 'twin(7).jpg', 29, 0, 700, 500),
(317, 'PAPELSA/', 'twin(8).jpg', 29, 0, 700, 500),
(318, 'PAPELSA/', 'twin(9).jpg', 29, 0, 700, 500),
(319, 'PAPELSA/', 'twin(10).jpg', 29, 0, 700, 500),
(320, 'PAPELSA/', 'twin(11).jpg', 29, 0, 700, 500),
(321, 'PAPELSA/', 'twin(12).jpg', 29, 0, 700, 500),
(322, 'PAPELSA/', 'twin(13).jpg', 29, 0, 700, 500),
(323, 'PAPELSA/', 'twin(14).jpg', 29, 0, 700, 500),
(324, 'PAPELSA/', 'twin(15).jpg', 29, 0, 700, 500),
(325, 'PAPELSA/', 'twin(16).jpg', 29, 0, 700, 500),
(326, 'PAPELSA/', 'twin(17).jpg', 29, 0, 700, 500),
(327, 'PAPELSA/', 'twin(18).jpg', 29, 0, 700, 500),
(328, 'PAPELSA/', 'twin(19).jpg', 29, 0, 700, 500),
(329, 'PAPELSA/', 'twin(20).jpg', 29, 0, 700, 500),
(331, 'PAPELSA/', 'twin(21).jpg', 29, 0, 700, 500),
(332, 'PAPELSA/', 'twin(22).jpg', 29, 0, 700, 500),
(333, 'PAPELSA/', 'twin(23).jpg', 29, 0, 700, 500),
(334, 'PAPELSA/', 'twin(24).jpg', 29, 0, 700, 500),
(335, 'PAPELSA/', 'twin(25).jpg', 29, 0, 700, 500),
(336, 'PAPELSA/', 'twin(26).jpg', 29, 0, 700, 500),
(337, 'PAPELSA/', 'twin(27).jpg', 29, 0, 700, 500),
(338, 'PAPELSA/', 'twin(28).jpg', 29, 0, 700, 500),
(339, 'PAPELSA/', 'twin(29).jpg', 29, 0, 700, 500),
(340, 'PAPELSA/', 'twin(30).jpg', 29, 0, 700, 500),
(341, 'PAPELSA/', 'twin(31).jpg', 29, 0, 700, 500),
(342, 'PAPELSA/', 'twin(32).jpg', 29, 0, 700, 500),
(343, 'PAPELSA/', 'twin(33).jpg', 29, 0, 700, 500),
(344, 'PAPELSA/', 'twin(34).jpg', 29, 0, 700, 500),
(345, 'PAPELSA/', 'twin(35).jpg', 29, 0, 700, 500),
(346, 'PAPELSA/', 'twin(36).jpg', 29, 0, 700, 500),
(347, 'PAPELSA/', 'twin(37).jpg', 29, 0, 700, 500),
(348, 'PAPELSA/', 'twin(38).jpg', 29, 0, 700, 500),
(349, 'PAPELSA/', 'twin(39).jpg', 29, 0, 700, 500),
(350, 'PAPELSA/', 'twin(40).jpg', 29, 0, 700, 500),
(352, 'PAPELSA/', 'twin(41).jpg', 29, 0, 700, 500),
(354, 'PAPELSA/', 'extractorslitter(1).jpg', 30, 0, 700, 500),
(355, 'PAPELSA/', 'extractorslitter(2).jpg', 30, 0, 700, 500),
(357, 'PAPELSA/', 'rotaryshear(1).jpg', 31, 0, 700, 500),
(358, 'PAPELSA/', 'rotaryshear(2).jpg', 31, 0, 700, 500),
(359, 'PAPELSA/', 'rotaryshear(3).jpg', 31, 0, 700, 500),
(360, 'PAPELSA/', 'rotaryshear(4).jpg', 31, 0, 700, 500),
(361, 'PAPELSA/', 'rotaryshear(5).jpg', 31, 0, 700, 500),
(362, 'PAPELSA/', 'rotaryshear(6).jpg', 31, 0, 700, 500),
(363, 'PAPELSA/', 'rotaryshear(7).jpg', 31, 0, 700, 500),
(364, 'PAPELSA/', 'rotaryshear(8).jpg', 31, 0, 700, 500),
(365, 'PAPELSA/', 'rotaryshear(9).jpg', 31, 0, 700, 500),
(366, 'PAPELSA/', 'rotaryshear(10).jpg', 31, 0, 700, 500),
(367, 'PAPELSA/', 'rotaryshear(11).jpg', 31, 0, 700, 500),
(368, 'PAPELSA/', 'rotaryshear(12).jpg', 31, 0, 700, 500),
(369, 'PAPELSA/', 'rotaryshear(13).jpg', 31, 0, 700, 500),
(370, 'PAPELSA/', 'rotaryshear(14).jpg', 31, 0, 700, 500),
(371, 'PAPELSA/', 'rotaryshear(15).jpg', 31, 0, 700, 500),
(372, 'PAPELSA/', 'rotaryshear(16).jpg', 31, 0, 700, 500),
(373, 'PAPELSA/', 'rotaryshear(17).jpg', 31, 0, 700, 500),
(375, 'PAPELSA/', 'cutoff(1).jpg', 32, 0, 700, 500),
(376, 'PAPELSA/', 'cutoff(2).jpg', 32, 0, 700, 500),
(377, 'PAPELSA/', 'cutoff(3).jpg', 32, 0, 700, 500),
(378, 'PAPELSA/', 'cutoff(4).jpg', 32, 0, 700, 500),
(379, 'PAPELSA/', 'cutoff(5).jpg', 32, 0, 700, 500),
(380, 'PAPELSA/', 'cutoff(6).jpg', 32, 0, 700, 500),
(381, 'PAPELSA/', 'cutoff(7).jpg', 32, 0, 700, 500),
(382, 'PAPELSA/', 'cutoff(8).jpg', 32, 0, 700, 500),
(383, 'PAPELSA/', 'cutoff(9).jpg', 32, 0, 700, 500),
(384, 'PAPELSA/', 'cutoff(10).jpg', 32, 0, 700, 500),
(385, 'PAPELSA/', 'cutoff(11).jpg', 32, 0, 700, 500),
(387, 'PAPELSA/', 'stacker(1).jpg', 33, 0, 700, 500),
(388, 'PAPELSA/', 'stacker(2).jpg', 33, 0, 700, 500),
(389, 'PAPELSA/', 'stacker(3).jpg', 33, 0, 700, 500),
(390, 'PAPELSA/', 'stacker(4).jpg', 33, 0, 700, 500),
(391, 'PAPELSA/', 'stacker(5).jpg', 33, 0, 700, 500),
(392, 'PAPELSA/', 'stacker(6).jpg', 33, 0, 700, 500),
(393, 'PAPELSA/', 'stacker(7).jpg', 33, 0, 700, 500),
(394, 'PAPELSA/', 'stacker(8).jpg', 33, 0, 700, 500),
(395, 'PAPELSA/', 'stacker(9).jpg', 33, 0, 700, 500),
(396, 'PAPELSA/', 'stacker(10).jpg', 33, 0, 700, 500),
(397, 'PAPELSA/', 'stacker(11).jpg', 33, 0, 700, 500),
(398, 'PAPELSA/', 'stacker(12).jpg', 33, 0, 700, 500),
(399, 'PAPELSA/', 'stacker(13).jpg', 33, 0, 700, 500),
(400, 'PAPELSA/', 'stacker(14).jpg', 33, 0, 700, 500),
(401, 'PAPELSA/', 'stacker(15).jpg', 33, 0, 700, 500),
(402, 'PAPELSA/', 'stacker(16).jpg', 33, 0, 700, 500),
(403, 'PAPELSA/', 'stacker(17).jpg', 33, 0, 700, 500),
(404, 'PAPELSA/', 'stacker(18).jpg', 33, 0, 700, 500),
(405, 'PAPELSA/', 'stacker(19).jpg', 33, 0, 700, 500),
(406, 'PAPELSA/', 'stacker(20).jpg', 33, 0, 700, 500),
(408, 'PAPELSA/', 'stacker(21).jpg', 33, 0, 700, 500),
(409, 'PAPELSA/', 'stacker(22).jpg', 33, 0, 700, 500),
(410, 'PAPELSA/', 'stacker(23).jpg', 33, 0, 700, 500),
(411, 'PAPELSA/', 'stacker(24).jpg', 33, 0, 700, 500),
(412, 'PAPELSA/', 'stacker(25).jpg', 33, 0, 700, 500),
(413, 'PAPELSA/', 'stacker(26).jpg', 33, 0, 700, 500),
(414, 'PAPELSA/', 'stacker(27).jpg', 33, 0, 700, 500),
(415, 'PAPELSA/', 'stacker(28).jpg', 33, 0, 700, 500),
(416, 'PAPELSA/', 'stacker(29).jpg', 33, 0, 700, 500),
(418, 'PAPELSA/', 'bandasmodulares(1).jpg', 34, 0, 700, 500),
(419, 'PAPELSA/', 'bandasmodulares(2).jpg', 34, 0, 700, 500),
(420, 'PAPELSA/', 'bandasmodulares(3).jpg', 34, 0, 700, 500),
(421, 'PAPELSA/', 'bandasmodulares(4).jpg', 34, 0, 700, 500),
(422, 'PAPELSA/', 'bandasmodulares(5).jpg', 34, 0, 700, 500),
(423, 'PAPELSA/', 'bandasmodulares(6).jpg', 34, 0, 700, 500),
(424, 'PAPELSA/', 'bandasmodulares(7).jpg', 34, 0, 700, 500),
(425, 'PAPELSA/', 'bandasmodulares(8).jpg', 34, 0, 700, 500),
(426, 'PAPELSA/', 'bandasmodulares(9).jpg', 34, 0, 700, 500),
(427, 'PAPELSA/', 'bandasmodulares(10).jpg', 34, 0, 700, 500),
(428, 'PAPELSA/', 'bandasmodulares(11).jpg', 34, 0, 700, 500),
(429, 'PAPELSA/', 'bandasmodulares(12).jpg', 34, 0, 700, 500),
(430, 'PAPELSA/', 'bandasmodulares(13).jpg', 34, 0, 700, 500),
(431, 'PAPELSA/', 'bandasmodulares(14).jpg', 34, 0, 700, 500),
(432, 'PAPELSA/', 'bandasmodulares(15).jpg', 34, 0, 700, 500),
(433, 'PAPELSA/', 'bandasmodulares(16).jpg', 34, 0, 700, 500),
(434, 'PAPELSA/', 'bandasmodulares(17).jpg', 34, 0, 700, 500),
(435, 'PAPELSA/', 'bandasmodulares(18).jpg', 34, 0, 700, 500),
(436, 'PAPELSA/', 'bandasmodulares(19).jpg', 34, 0, 700, 500),
(438, 'PAPELSA/', 'bandasmodulares(20).jpg', 34, 0, 700, 500),
(440, 'PAPELSA/', 'bandasmodulares(21).jpg', 34, 0, 700, 500),
(441, 'PAPELSA/', 'bandasmodulares(22).jpg', 34, 0, 700, 500),
(442, 'PAPELSA/', 'bandasmodulares(23).jpg', 34, 0, 700, 500),
(443, 'PAPELSA/', 'bandasmodulares(24).jpg', 34, 0, 700, 500),
(444, 'PAPELSA/', 'bandasmodulares(25).jpg', 34, 0, 700, 500),
(445, 'PAPELSA/', 'bandasmodulares(26).jpg', 34, 0, 700, 500),
(446, 'PAPELSA/', 'bandasmodulares(27).jpg', 34, 0, 700, 500),
(447, 'PAPELSA/', 'bandasmodulares(28).jpg', 34, 0, 700, 500),
(448, 'PAPELSA/', 'bandasmodulares(29).jpg', 34, 0, 700, 500),
(449, 'PAPELSA/', 'bandasmodulares(30).jpg', 34, 0, 700, 500),
(450, 'PAPELSA/', 'bandasmodulares(31).jpg', 34, 0, 700, 500),
(451, 'PAPELSA/', 'bandasmodulares(32).jpg', 34, 0, 700, 500),
(452, 'PAPELSA/', 'bandasmodulares(33).jpg', 34, 0, 700, 500),
(454, 'PAPELSA/', 'modulfacer(1).jpg', 35, 0, 700, 500),
(455, 'PAPELSA/', 'modulfacer(2).jpg', 35, 0, 700, 500),
(456, 'PAPELSA/', 'modulfacer(3).jpg', 35, 0, 700, 500),
(457, 'PAPELSA/', 'modulfacer(4).jpg', 35, 0, 700, 500),
(458, 'PAPELSA/', 'modulfacer(5).jpg', 35, 0, 700, 500),
(459, 'PAPELSA/', 'modulfacer(6).jpg', 35, 0, 700, 500),
(460, 'PAPELSA/', 'modulfacer(7).jpg', 35, 0, 700, 500),
(461, 'PAPELSA/', 'modulfacer(8).jpg', 35, 0, 700, 500),
(462, 'PAPELSA/', 'modulfacer(9).jpg', 35, 0, 700, 500),
(463, 'PAPELSA/', 'modulfacer(10).jpg', 35, 0, 700, 500),
(464, 'PAPELSA/', 'modulfacer(11).jpg', 35, 0, 700, 500),
(465, 'PAPELSA/', 'modulfacer(12).jpg', 35, 0, 700, 500),
(466, 'PAPELSA/', 'modulfacer(13).jpg', 35, 0, 700, 500),
(467, 'PAPELSA/', 'modulfacer(14).jpg', 35, 0, 700, 500),
(468, 'PAPELSA/', 'modulfacer(15).jpg', 35, 0, 700, 500),
(469, 'PAPELSA/', 'modulfacer(16).jpg', 35, 0, 700, 500),
(470, 'PAPELSA/', 'modulfacer(17).jpg', 35, 0, 700, 500),
(471, 'PAPELSA/', 'modulfacer(18).jpg', 35, 0, 700, 500),
(472, 'PAPELSA/', 'modulfacer(19).jpg', 35, 0, 700, 500),
(473, 'PAPELSA/', 'modulfacer(20).jpg', 35, 0, 700, 500),
(475, 'PAPELSA/', 'modulfacer(21).jpg', 35, 0, 700, 500),
(476, 'PAPELSA/', 'modulfacer(22).jpg', 35, 0, 700, 500),
(477, 'PAPELSA/', 'modulfacer(23).jpg', 35, 0, 700, 500),
(478, 'PAPELSA/', 'modulfacer(24).jpg', 35, 0, 700, 500),
(479, 'PAPELSA/', 'modulfacer(25).jpg', 35, 0, 700, 500),
(480, 'PAPELSA/', 'modulfacer(26).jpg', 35, 0, 700, 500),
(481, 'PAPELSA/', 'modulfacer(27).jpg', 35, 0, 700, 500),
(482, 'PAPELSA/', 'modulfacer(28).jpg', 35, 0, 700, 500),
(483, 'PAPELSA/', 'modulfacer(29).jpg', 35, 0, 700, 500),
(484, 'PAPELSA/', 'modulfacer(30).jpg', 35, 0, 700, 500),
(485, 'PAPELSA/', 'modulfacer(31).jpg', 35, 0, 700, 500),
(486, 'PAPELSA/', 'modulfacer(32).jpg', 35, 0, 700, 500),
(487, 'PAPELSA/', 'modulfacer(33).jpg', 35, 0, 700, 500),
(488, 'PAPELSA/', 'modulfacer(34).jpg', 35, 0, 700, 500),
(489, 'PAPELSA/', 'modulfacer(35).jpg', 35, 0, 700, 500),
(490, 'PAPELSA/', 'modulfacer(36).jpg', 35, 0, 700, 500),
(491, 'PAPELSA/', 'modulfacer(37).jpg', 35, 0, 700, 500),
(492, 'PAPELSA/', 'modulfacer(38).jpg', 35, 0, 700, 500),
(493, 'PAPELSA/', 'modulfacer(39).jpg', 35, 0, 700, 500),
(494, 'PAPELSA/', 'modulfacer(40).jpg', 35, 0, 700, 500),
(496, 'PAPELSA/', 'modulfacer(41).jpg', 35, 0, 700, 500),
(497, 'PAPELSA/', 'modulfacer(42).jpg', 35, 0, 700, 500),
(499, 'PAPELSA/', 'vonderheater(1).jpg', 36, 0, 700, 500),
(500, 'PAPELSA/', 'vonderheater(2).jpg', 36, 0, 700, 500),
(501, 'PAPELSA/', 'vonderheater(3).jpg', 36, 0, 700, 500),
(502, 'PAPELSA/', 'vonderheater(4).jpg', 36, 0, 700, 500),
(503, 'PAPELSA/', 'vonderheater(5).jpg', 36, 0, 700, 500),
(504, 'PAPELSA/', 'vonderheater(6).jpg', 36, 0, 700, 500),
(505, 'PAPELSA/', 'vonderheater(7).jpg', 36, 0, 700, 500),
(506, 'PAPELSA/', 'vonderheater(8).jpg', 36, 0, 700, 500),
(507, 'PAPELSA/', 'vonderheater(9).jpg', 36, 0, 700, 500),
(508, 'PAPELSA/', 'vonderheater(10).jpg', 36, 0, 700, 500),
(509, 'PAPELSA/', 'vonderheater(11).jpg', 36, 0, 700, 500),
(510, 'PAPELSA/', 'vonderheater(12).jpg', 36, 0, 700, 500),
(511, 'PAPELSA/', 'vonderheater(13).jpg', 36, 0, 700, 500),
(512, 'PAPELSA/', 'vonderheater(14).jpg', 36, 0, 700, 500),
(513, 'PAPELSA/', 'vonderheater(15).jpg', 36, 0, 700, 500),
(514, 'PAPELSA/', 'vonderheater(16).jpg', 36, 0, 700, 500),
(515, 'PAPELSA/', 'vonderheater(17).jpg', 36, 0, 700, 500),
(516, 'PAPELSA/', 'vonderheater(18).jpg', 36, 0, 700, 500),
(517, 'PAPELSA/', 'vonderheater(19).jpg', 36, 0, 700, 500),
(518, 'PAPELSA/', 'vonderheater(20).jpg', 36, 0, 700, 500),
(520, 'PAPELSA/', 'vonderheater(21).jpg', 36, 0, 700, 500),
(521, 'PAPELSA/', 'vonderheater(22).jpg', 36, 0, 700, 500),
(522, 'PAPELSA/', 'vonderheater(23).jpg', 36, 0, 700, 500),
(523, 'PAPELSA/', 'vonderheater(24).jpg', 36, 0, 700, 500),
(524, 'PAPELSA/', 'vonderheater(25).jpg', 36, 0, 700, 500),
(525, 'PAPELSA/', 'vonderheater(26).jpg', 36, 0, 700, 500),
(526, 'PAPELSA/', 'vonderheater(27).jpg', 36, 0, 700, 500),
(527, 'PAPELSA/', 'vonderheater(28).jpg', 36, 0, 700, 500),
(528, 'PAPELSA/', 'vonderheater(29).jpg', 36, 0, 700, 500),
(529, 'PAPELSA/', 'vonderheater(30).jpg', 36, 0, 700, 500),
(530, 'PAPELSA/', 'vonderheater(31).jpg', 36, 0, 700, 500),
(531, 'PAPELSA/', 'vonderheater(32).jpg', 36, 0, 700, 500),
(532, 'PAPELSA/', 'vonderheater(33).jpg', 36, 0, 700, 500),
(533, 'PAPELSA/', 'vonderheater(34).jpg', 36, 0, 700, 500),
(534, 'PAPELSA/', 'vonderheater(35).jpg', 36, 0, 700, 500),
(535, 'PAPELSA/', 'vonderheater(36).jpg', 36, 0, 700, 500),
(536, 'PAPELSA/', 'vonderheater(37).jpg', 36, 0, 700, 500),
(537, 'PAPELSA/', 'vonderheater(38).jpg', 36, 0, 700, 500),
(538, 'PAPELSA/', 'vonderheater(39).jpg', 36, 0, 700, 500),
(539, 'PAPELSA/', 'vonderheater(40).jpg', 36, 0, 700, 500),
(541, 'PAPELSA/', 'vonderheater(41).jpg', 36, 0, 700, 500),
(542, 'PAPELSA/', 'vonderheater(42).jpg', 36, 0, 700, 500),
(543, 'PAPELSA/', 'vonderheater(43).jpg', 36, 0, 700, 500),
(544, 'PAPELSA/', 'vonderheater(44).jpg', 36, 0, 700, 500),
(545, 'PAPELSA/', 'vonderheater(45).jpg', 36, 0, 700, 500),
(546, 'PAPELSA/', 'vonderheater(46).jpg', 36, 0, 700, 500),
(547, 'PAPELSA/', 'vonderheater(47).jpg', 36, 0, 700, 500),
(548, 'PAPELSA/', 'vonderheater(48).jpg', 36, 0, 700, 500),
(549, 'PAPELSA/', 'vonderheater(49).jpg', 36, 0, 700, 500),
(550, 'PAPELSA/', 'vonderheater(50).jpg', 36, 0, 700, 500),
(551, 'PAPELSA/', 'vonderheater(51).jpg', 36, 0, 700, 500),
(552, 'PAPELSA/', 'vonderheater(52).jpg', 36, 0, 700, 500),
(553, 'PAPELSA/', 'vonderheater(53).jpg', 36, 0, 700, 500),
(554, 'PAPELSA/', 'vonderheater(54).jpg', 36, 0, 700, 500),
(555, 'PAPELSA/', 'vonderheater(55).jpg', 36, 0, 700, 500),
(556, 'PAPELSA/', 'vonderheater(56).jpg', 36, 0, 700, 500),
(557, 'PAPELSA/', 'vonderheater(57).jpg', 36, 0, 700, 500),
(558, 'PAPELSA/', 'vonderheater(58).jpg', 36, 0, 700, 500),
(559, 'PAPELSA/', 'vonderheater(59).jpg', 36, 0, 700, 500),
(560, 'PAPELSA/', 'vonderheater(60).jpg', 36, 0, 700, 500),
(562, 'PAPELSA/', 'vonderheater(61).jpg', 36, 0, 700, 500),
(563, 'PAPELSA/', 'vonderheater(62).jpg', 36, 0, 700, 500),
(564, 'PAPELSA/', 'vonderheater(63).jpg', 36, 0, 700, 500),
(565, 'PAPELSA/', 'vonderheater(64).jpg', 36, 0, 700, 500),
(566, 'PAPELSA/', 'vonderheater(65).jpg', 36, 0, 700, 500),
(567, 'PAPELSA/', 'vonderheater(66).jpg', 36, 0, 700, 500),
(569, 'PAPELSA/', 'vonderheater(67).jpg', 36, 0, 700, 500),
(570, 'PAPELSA/', 'vonderheater(68).jpg', 36, 0, 700, 500),
(571, 'PAPELSA/', 'vonderheater(69).jpg', 36, 0, 700, 500),
(572, 'PAPELSA/', 'vonderheater(70).jpg', 36, 0, 700, 500);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `frecuencias`
--

CREATE TABLE `frecuencias` (
  `id_frecuencias` int NOT NULL,
  `descripcion` varchar(100) NOT NULL COMMENT 'Contiene el nombre de la frecuencia',
  `id_unidad` int DEFAULT '0',
  `abreviatura` varchar(10) DEFAULT NULL,
  `tipo` varchar(5) NOT NULL,
  `dias_horas` int NOT NULL DEFAULT '0',
  `activo` tinyint NOT NULL DEFAULT '1',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `frecuencias`
--

INSERT INTO `frecuencias` (`id_frecuencias`, `descripcion`, `id_unidad`, `abreviatura`, `tipo`, `dias_horas`, `activo`, `fecha_registro`, `id_usuario`) VALUES
(3, 'Semanal', 5, 'Sem', 'Dias', 7, 1, '2017-10-03 02:04:05', 2),
(4, 'Quincenal', 5, 'Qui', 'Dias', 15, 1, '2017-10-03 02:04:05', 2),
(5, 'Mensual', 5, 'Men', 'Dias', 30, 1, '2017-10-03 02:04:05', 2),
(6, 'Bimestral', 5, 'Bim', 'Dias', 60, 1, '2017-10-03 02:04:05', 2),
(7, 'Trimestral', 5, 'Trim', 'Dias', 90, 1, '2017-10-03 02:04:05', 2),
(8, 'Semestral', 5, 'Semes', 'Dias', 180, 1, '2017-10-03 02:04:05', 2),
(9, 'Anual', 5, 'Anual', 'Dias', 365, 1, '2017-10-03 02:04:05', 2),
(10, 'Bi-anual', 5, 'Bian', 'Dias', 730, 1, '2017-10-03 02:04:05', 2),
(11, 'Predictiva', 7, 'Predic', 'Dias', 0, 1, '2017-10-03 02:04:05', 2),
(12, 'Diario', 5, 'Diario', 'Dias', 1, 1, '2017-10-03 02:04:05', 3),
(13, 'Anual-Predic', 5, 'Anual-Pred', 'Dias', 365, 1, '2017-11-26 21:15:55', 3),
(14, 'Tri-anual', 5, 'Trianual', 'Dias', 1095, 1, '2018-06-12 05:26:49', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `lubricantes`
--

CREATE TABLE `lubricantes` (
  `id_lubricantes` int NOT NULL,
  `descripcion` varchar(100) NOT NULL,
  `codigo_empresa` varchar(10) NOT NULL,
  `clase` varchar(10) NOT NULL,
  `tipo` varchar(15) NOT NULL,
  `categoria` varchar(4) NOT NULL,
  `marca` varchar(20) NOT NULL,
  `cod_clasificacion` int NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL,
  `figura` varchar(100) DEFAULT NULL,
  `color` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `lubricantes`
--

INSERT INTO `lubricantes` (`id_lubricantes`, `descripcion`, `codigo_empresa`, `clase`, `tipo`, `categoria`, `marca`, `cod_clasificacion`, `activo`, `fecha_registro`, `id_usuario`, `figura`, `color`) VALUES
(42, 'MOBIL DTE 25', '', 'Mineral', 'Aceite', 'H2', 'MOBIL', 9, 1, '2023-07-14 04:28:15', 2, 'Hexagono', 14),
(43, 'MOBIL DTE 26', '', 'Mineral', 'Aceite', 'H2', 'MOBIL', 10, 1, '2023-07-14 04:28:55', 2, 'Estrella', 14),
(44, 'MOBILGEAR 600 XP 320', '', 'Mineral', 'Aceite', 'H2', 'MOBIL', 7, 1, '2023-07-14 04:38:11', 2, 'Hexagono', 17),
(45, 'TERPEL GRASA MULTIPROPOSITO NO. 2', '', 'Mineral', 'Grasa', 'H2', 'TERPEL', 11, 1, '2023-07-14 04:43:01', 2, NULL, NULL),
(46, 'MOBILUBE HD 80W-90', '', 'Mineral', 'Aceite', 'H2', 'MOBIL', 21, 1, '2023-07-14 04:53:53', 2, NULL, NULL),
(47, 'CHESTERTON 601', '', 'Mineral', 'Aceite', 'H2', 'CHESTERTON', 22, 1, '2023-07-14 04:55:46', 2, 'Hexagono', 17),
(48, 'OPTILEB GR 823 RANGE', '', 'Mineral', 'Grasa', 'H1', 'CASTROL', 11, 1, '2023-08-15 02:10:51', 2, NULL, NULL),
(49, 'MOBILUX EP2', '', 'Mineral', 'Grasa', 'H2', 'MOBIL', 11, 1, '2025-01-20 16:02:29', 2, NULL, NULL),
(50, 'CHESTERTON 715', '', 'Sintetico', 'Pelicula Solida', 'H2', 'CHESTERTON', 23, 1, '2025-01-23 20:04:47', 2, NULL, NULL),
(51, 'KRYTOX 226FG', '', 'Sintetico', 'Grasa', 'H1', 'CHEMOURS', 16, 1, '2025-01-23 20:06:28', 2, NULL, NULL),
(52, 'MOBILGEAR 600 XP 460', '', 'Mineral', 'Aceite', 'H2', 'MOBIL', 18, 1, '2025-01-23 20:08:04', 2, NULL, NULL),
(53, 'MOBILGEAR 629', '', 'Mineral', 'Aceite', 'H2', 'MOBIL', 6, 1, '2025-01-23 20:09:04', 2, NULL, NULL),
(54, 'MOBILGEAR 630', '', 'Mineral', 'Aceite', 'H2', 'MOBIL', 16, 1, '2025-01-23 20:09:31', 2, NULL, NULL),
(55, 'MOBILGEAR 632', '', 'Mineral', 'Aceite', 'H2', 'MOBIL', 7, 1, '2025-01-23 20:09:57', 2, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mecanismos`
--

CREATE TABLE `mecanismos` (
  `id_mecanismos` int NOT NULL,
  `codigoempresa` varchar(20) DEFAULT NULL,
  `id_componente` int NOT NULL,
  `descripcion` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_spanish_ci NOT NULL,
  `tipos_lub` varchar(4) DEFAULT NULL COMMENT 'AG / A / G donde A es aceite y G es grasa',
  `consecutivo` int DEFAULT '0',
  `tempoperacion` int NOT NULL DEFAULT '0',
  `activo` tinyint NOT NULL DEFAULT '1',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL DEFAULT '0',
  `qr` int NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `mecanismos`
--

INSERT INTO `mecanismos` (`id_mecanismos`, `codigoempresa`, `id_componente`, `descripcion`, `tipos_lub`, `consecutivo`, `tempoperacion`, `activo`, `fecha_registro`, `id_usuario`, `qr`) VALUES
(1, 'FF - 001', 1, 'CADENA DE TRANSMISION', NULL, 1, 0, 1, '2023-07-14 05:13:52', 0, 0),
(2, 'FF - 002', 1, 'CHUMACERAS', NULL, 2, 0, 1, '2023-07-14 05:13:52', 0, 0),
(3, 'FF - 003', 2, 'CHUMACERAS', NULL, 3, 0, 1, '2023-07-14 05:13:52', 0, 0),
(4, 'FF - 004', 3, 'CADENA DE TRANSMISION', NULL, 4, 0, 1, '2023-07-14 05:13:52', 0, 0),
(5, 'FF - 005', 4, 'CHUMACERAS', NULL, 5, 0, 1, '2023-07-14 05:13:52', 0, 0),
(6, 'FF - 006', 4, 'UNIDAD HIDRAULICA', NULL, 6, 0, 1, '2023-07-14 05:13:52', 0, 0),
(7, 'FF - 007', 5, 'RODAMIENTOS MOTOR', NULL, 7, 0, 1, '2023-07-14 05:13:52', 0, 0),
(8, 'FF - 008', 5, 'CARTER', NULL, 8, 0, 1, '2023-07-14 05:13:52', 0, 0),
(9, 'FF - 009', 5, 'RODAMIENTOS Y COJINETES', NULL, 9, 0, 1, '2023-07-14 05:13:52', 0, 0),
(10, 'FF - 010', 6, 'COJINETES', NULL, 10, 0, 1, '2023-07-14 05:13:52', 0, 0),
(11, 'FF - 011', 7, 'COJINETE', NULL, 11, 0, 1, '2023-07-14 05:13:52', 0, 0),
(12, 'FF - 012', 7, 'HUSILLOS', NULL, 12, 0, 1, '2023-07-14 05:13:52', 0, 0),
(13, 'FF - 013', 7, 'RODAMIENTO', NULL, 13, 0, 1, '2023-07-14 05:13:52', 0, 0),
(14, 'FF - 014', 7, 'CADENA DE TRANSMISION', NULL, 14, 0, 1, '2023-07-14 05:13:52', 0, 0),
(15, 'FF - 015', 7, 'COJINETES', NULL, 15, 0, 1, '2023-07-14 05:13:52', 0, 0),
(16, 'FF - 016', 8, 'RODAMIENTOS', NULL, 16, 0, 1, '2023-07-14 05:13:52', 0, 0),
(17, 'FF - 017', 9, 'RODAMIENTOS', NULL, 17, 0, 1, '2023-07-14 05:13:52', 0, 0),
(18, 'FF - 018', 10, 'MOTORREDUCTOR', NULL, 18, 0, 1, '2023-07-14 05:13:52', 0, 0),
(19, 'FF - 019', 10, 'CADENA DE TRANSMISION', NULL, 19, 0, 1, '2023-07-14 05:13:52', 0, 0),
(20, 'FF - 020', 10, 'ACOPLE DE CADENA', NULL, 20, 0, 1, '2023-07-14 05:13:52', 0, 0),
(21, 'FF - 021', 10, 'RODAMIENTOS', NULL, 21, 0, 1, '2023-07-14 05:13:52', 0, 0),
(22, 'FF - 022', 10, 'PIÃƒÂ‘ON - CREMALLERA', NULL, 22, 0, 1, '2023-07-14 05:13:52', 0, 0),
(23, 'FF - 023', 10, 'CHUMACERAS', NULL, 23, 0, 1, '2023-07-14 05:13:52', 0, 0),
(24, 'FF - 024', 10, 'PATINES', NULL, 24, 0, 1, '2023-07-14 05:13:52', 0, 0),
(25, 'FF - 025', 11, 'CARTER', NULL, 25, 0, 1, '2023-07-14 05:13:52', 0, 0),
(26, 'FF - 026', 11, 'EXCENTRICAS', NULL, 26, 0, 1, '2023-07-14 05:13:52', 0, 0),
(27, 'FF - 027', 12, 'MOTORREDUCTOR', NULL, 27, 0, 1, '2023-07-14 05:13:52', 0, 0),
(28, 'FF - 028', 12, 'RODAMIENTOS', NULL, 28, 0, 1, '2023-07-14 05:13:52', 0, 0),
(29, 'FF - 029', 13, 'HUSILLO', NULL, 29, 0, 1, '2023-07-14 05:13:52', 0, 0),
(30, 'FF - 030', 13, 'ENGRANAJE', NULL, 30, 0, 1, '2023-07-14 05:13:52', 0, 0),
(31, 'FF - 031', 13, 'COJINETE', NULL, 31, 0, 1, '2023-07-14 05:13:52', 0, 0),
(32, 'FF - 032', 13, 'RODAMIENTO', NULL, 32, 0, 1, '2023-07-14 05:13:52', 0, 0),
(33, 'FF - 033', 14, 'PATINES', NULL, 33, 0, 1, '2023-07-14 05:13:52', 0, 0),
(34, 'FF - 034', 15, 'RODAMIENTOS', NULL, 34, 0, 1, '2023-07-14 05:13:52', 0, 0),
(35, 'FF - 035', 16, 'RODAMIENTOS', NULL, 35, 0, 1, '2023-07-14 05:13:52', 0, 0),
(36, 'FF - 036', 16, 'COJINETE', NULL, 36, 0, 1, '2023-07-14 05:13:52', 0, 0),
(37, 'FF - 037', 17, 'RODAMIENTOS', NULL, 37, 0, 1, '2023-07-14 05:13:52', 0, 0),
(38, 'FF - 038', 18, 'COJINETES', NULL, 38, 0, 1, '2023-07-14 05:13:52', 0, 0),
(39, 'FF - 039', 19, 'RODAMIENTOS', NULL, 39, 0, 1, '2023-07-14 05:13:52', 0, 0),
(40, 'FF - 040', 20, 'RODAMIENTOS', NULL, 40, 0, 1, '2023-07-14 05:13:52', 0, 0),
(41, 'FF - 041', 21, 'CARTER', NULL, 41, 0, 1, '2023-07-14 05:13:52', 0, 0),
(42, 'FF - 042', 22, 'CARTER', NULL, 42, 0, 1, '2023-07-14 05:13:52', 0, 0),
(43, 'FF - 043', 22, 'EXCENTRICAS', NULL, 43, 0, 1, '2023-07-14 05:13:52', 0, 0),
(44, 'FF - 044', 23, 'MOTORREDUCTOR', NULL, 44, 0, 1, '2023-07-14 05:13:52', 0, 0),
(45, 'FF - 045', 23, 'RODAMIENTOS', NULL, 45, 0, 1, '2023-07-14 05:13:52', 0, 0),
(46, 'FF - 046', 24, 'HUSILLO', NULL, 46, 0, 1, '2023-07-14 05:13:52', 0, 0),
(47, 'FF - 047', 24, 'ENGRANAJE', NULL, 47, 0, 1, '2023-07-14 05:13:52', 0, 0),
(48, 'FF - 048', 24, 'COJINETE', NULL, 48, 0, 1, '2023-07-14 05:13:52', 0, 0),
(49, 'FF - 049', 24, 'RODAMIENTO', NULL, 49, 0, 1, '2023-07-14 05:13:52', 0, 0),
(50, 'FF - 050', 25, 'PATINES', NULL, 50, 0, 1, '2023-07-14 05:13:52', 0, 0),
(51, 'FF - 051', 26, 'RODAMIENTOS', NULL, 51, 0, 1, '2023-07-14 05:13:52', 0, 0),
(52, 'FF - 052', 27, 'RODAMIENTOS', NULL, 52, 0, 1, '2023-07-14 05:13:52', 0, 0),
(53, 'FF - 053', 27, 'COJINETE', NULL, 53, 0, 1, '2023-07-14 05:13:52', 0, 0),
(54, 'FF - 054', 28, 'RODAMIENTOS', NULL, 54, 0, 1, '2023-07-14 05:13:52', 0, 0),
(55, 'FF - 055', 29, 'COJINETES', NULL, 55, 0, 1, '2023-07-14 05:13:52', 0, 0),
(56, 'FF - 056', 30, 'RODAMIENTOS', NULL, 56, 0, 1, '2023-07-14 05:13:52', 0, 0),
(57, 'FF - 057', 31, 'RODAMIENTOS', NULL, 57, 0, 1, '2023-07-14 05:13:52', 0, 0),
(58, 'FF - 058', 32, 'CARTER', NULL, 58, 0, 1, '2023-07-14 05:13:52', 0, 0),
(59, 'FF - 059', 33, 'EXCENTRICAS', NULL, 59, 0, 1, '2023-07-14 05:13:52', 0, 0),
(60, 'FF - 060', 33, 'CHUMACERA', NULL, 60, 0, 1, '2023-07-14 05:13:52', 0, 0),
(61, 'FF - 061', 34, 'PATINES DE PISO', NULL, 61, 0, 1, '2023-07-14 05:13:52', 0, 0),
(62, 'FF - 062', 35, 'RODAMIENTOS MOTOR', NULL, 62, 0, 1, '2023-07-14 05:13:52', 0, 0),
(63, 'FF - 063', 36, 'CARTER', NULL, 63, 0, 1, '2023-07-14 05:13:52', 0, 0),
(64, 'FF - 064', 36, 'CADENAS DE TRANSMISION', NULL, 64, 0, 1, '2023-07-14 05:13:52', 0, 0),
(65, 'FF - 065', 36, 'RODAMIENTOS', NULL, 65, 0, 1, '2023-07-14 05:13:52', 0, 0),
(66, 'FF - 066', 36, 'CHUMACERAS', NULL, 66, 0, 1, '2023-07-14 05:13:52', 0, 0),
(67, 'FF - 067', 37, 'COJINETE', NULL, 67, 0, 1, '2023-07-14 05:13:52', 0, 0),
(68, 'FF - 068', 38, 'PATINES DE PISO', NULL, 68, 0, 1, '2023-07-14 05:13:53', 0, 0),
(69, 'FF - 069', 39, 'RODAMIENTOS', NULL, 69, 0, 1, '2023-07-14 05:13:53', 0, 0),
(70, 'FF - 070', 39, 'COJINETE', NULL, 70, 0, 1, '2023-07-14 05:13:53', 0, 0),
(71, 'FF - 071', 40, 'RODAMIENTOS', NULL, 71, 0, 1, '2023-07-14 05:13:53', 0, 0),
(72, 'FF - 072', 40, 'DEPOSITO', NULL, 72, 0, 1, '2023-07-14 05:13:53', 0, 0),
(73, 'FF - 073', 41, 'RODAMIENTOS', NULL, 73, 0, 1, '2023-07-14 05:13:53', 0, 0),
(74, 'FF - 074', 42, 'EXCENTRICAS', NULL, 74, 0, 1, '2023-07-14 05:13:53', 0, 0),
(75, 'FF - 075', 43, 'RODAMIENTOS', NULL, 75, 0, 1, '2023-07-14 05:13:53', 0, 0),
(76, 'FF - 076', 43, 'CAJA DE TRANSMISION ENTRADA', NULL, 76, 0, 1, '2023-07-14 05:13:53', 0, 0),
(77, 'FF - 077', 43, 'RODAMIENTO', NULL, 77, 0, 1, '2023-07-14 05:13:53', 0, 0),
(78, 'FF - 078', 43, 'ENGRANAJES', NULL, 78, 0, 1, '2023-07-14 05:13:53', 0, 0),
(79, 'FF - 079', 43, 'ACOPLE', NULL, 79, 0, 1, '2023-07-14 05:13:53', 0, 0),
(80, 'FF - 081', 43, 'CHUMACERAS', NULL, 81, 0, 1, '2023-07-14 05:13:53', 0, 0),
(81, 'FF - 082', 43, 'PINON-CREMALLERA ENTRADA', NULL, 82, 0, 1, '2023-07-14 05:13:53', 0, 0),
(82, 'FF - 083', 44, 'UNIDAD DE MANTENIMIENTO', NULL, 83, 0, 1, '2023-07-14 05:13:53', 0, 0),
(83, 'FF - 084', 45, 'CHUMACERAS', NULL, 84, 0, 1, '2023-07-14 05:13:53', 0, 0),
(84, 'FF - 085', 45, 'MOTORREDUCTOR', NULL, 85, 0, 1, '2023-07-14 05:13:53', 0, 0),
(85, 'FF - 086', 46, 'CAJA DE TRANSMISION ENTRADA', NULL, 86, 0, 1, '2023-07-14 05:13:53', 0, 0),
(86, 'FF - 087', 46, 'CHUMACERA', NULL, 87, 0, 1, '2023-07-14 05:13:53', 0, 0),
(87, 'FF - 088', 46, 'PINON-CREMALLERA SALIDA', NULL, 88, 0, 1, '2023-07-14 05:13:53', 0, 0),
(88, 'FF - 089', 46, 'CADENA DE TRANSMISION', NULL, 89, 0, 1, '2023-07-14 05:13:53', 0, 0),
(89, 'FF - 091', 47, 'CAJA DE TRANSMISION', NULL, 91, 0, 1, '2023-07-14 05:13:53', 0, 0),
(90, 'FF - 092', 48, 'RODAMIENTOS MOTOR', NULL, 92, 0, 1, '2023-07-14 05:13:53', 0, 0),
(91, 'FF - 093', 49, 'CHUMACERAS', NULL, 93, 0, 1, '2023-07-14 05:13:53', 0, 0),
(92, 'FF - 094', 50, 'UNIDAD DE MANTENIMIENTO', NULL, 94, 0, 1, '2023-07-14 05:13:53', 0, 0),
(93, 'FF - 095', 51, 'UNIDAD HIDRAULICA', NULL, 95, 0, 1, '2023-07-14 05:13:53', 0, 0),
(94, 'FF - 096', 52, 'PINON-CREMALLERA', NULL, 96, 0, 1, '2023-07-14 05:13:53', 0, 0),
(95, 'FF - 097', 52, 'REDUCTOR', NULL, 97, 0, 1, '2023-07-14 05:13:53', 0, 0),
(96, 'FF - 098', 53, 'COJINETE', NULL, 98, 0, 1, '2023-07-14 05:13:53', 0, 0),
(97, 'FF - 099', 54, 'COJINETES', NULL, 99, 0, 1, '2023-07-14 05:13:53', 0, 0),
(98, 'FF - 100', 55, 'COJINETES', NULL, 100, 0, 1, '2023-07-14 05:13:53', 0, 0),
(99, 'FF - 101', 55, 'CADENAS DE TRANSMISION', NULL, 101, 0, 1, '2023-07-14 05:13:53', 0, 0),
(100, 'FF - 102', 55, 'CADENAS DE ELEVACION', NULL, 102, 0, 1, '2023-07-14 05:13:53', 0, 0),
(101, 'FF - 103', 56, 'CADENAS DE TRANSMISION', NULL, 103, 0, 1, '2023-07-14 05:13:53', 0, 0),
(102, 'FF - 104', 56, 'CHUMACERAS', NULL, 104, 0, 1, '2023-07-14 05:13:53', 0, 0),
(103, 'FF - 105', 57, 'CADENA DE TRANSMISION', NULL, 105, 0, 1, '2023-07-14 05:13:53', 0, 0),
(104, 'FF - 106', 57, 'CHUMACERAS', NULL, 106, 0, 1, '2023-07-14 05:13:53', 0, 0),
(105, 'FF - 107', 58, 'REDUCTOR', NULL, 107, 0, 1, '2023-07-14 05:13:53', 0, 0),
(106, 'FF - 108', 58, 'CADENA DE TRANSMISION', NULL, 108, 0, 1, '2023-07-14 05:13:53', 0, 0),
(107, 'FF - 109', 59, 'CHUMACERAS', NULL, 109, 0, 1, '2023-07-14 05:13:53', 0, 0),
(108, 'FF - 110', 60, 'CADENA DE TRANSMISION', NULL, 110, 0, 1, '2023-07-14 05:13:53', 0, 0),
(109, 'FF - 111', 61, 'BUJES', NULL, 111, 0, 1, '2023-07-14 05:13:53', 0, 0),
(110, 'FF - 112', 61, 'COJINETES', NULL, 112, 0, 1, '2023-07-14 05:13:53', 0, 0),
(111, 'FF - 113', 61, 'CADENA DE TRANSMISION', NULL, 113, 0, 1, '2023-07-14 05:13:53', 0, 0),
(112, 'FF - 114', 61, 'CHUMACERA', NULL, 114, 0, 1, '2023-07-14 05:13:53', 0, 0),
(113, 'FF - 115', 62, 'ACOPLE DE CADENA', NULL, 115, 0, 1, '2023-07-14 05:13:53', 0, 0),
(114, 'FF - 116', 62, 'CARDAN', NULL, 116, 0, 1, '2023-07-14 05:13:53', 0, 0),
(115, 'FF - 117', 62, 'CADENA DE TRANSMISION', NULL, 117, 0, 1, '2023-07-14 05:13:53', 0, 0),
(116, 'FF - 118', 62, 'CHUMACERAS', NULL, 118, 0, 1, '2023-07-14 05:13:53', 0, 0),
(117, 'FF - 119', 63, 'UNIDAD DE MANTENIMIENTO', NULL, 119, 0, 1, '2023-07-14 05:13:53', 0, 0),
(118, 'FF - 120', 64, 'CHUMACERAS', NULL, 120, 0, 1, '2023-07-14 05:13:53', 0, 0),
(119, 'FF - 080', 43, 'CAJA DE TRANSMISION SALIDA', NULL, 80, 0, 1, '2023-07-18 17:26:12', 0, 0),
(120, 'FF - 090', 46, 'CAJA DE TRANSMISION', NULL, 90, 0, 1, '2023-07-18 17:26:12', 0, 0),
(449, 'CO-001', 206, 'UNIDAD HIDRAULICA', NULL, 1, 0, 1, '2025-01-23 20:38:16', 0, 0),
(450, 'CO-002', 207, 'RODAMIENTO LO Y LM', NULL, 2, 0, 1, '2025-01-23 20:38:16', 0, 0),
(451, 'CO-003', 208, 'GUIAS LO Y LM', NULL, 3, 0, 1, '2025-01-23 20:38:16', 0, 0),
(452, 'CO-004', 209, 'ARTICULACION', NULL, 4, 0, 1, '2025-01-23 20:38:16', 0, 0),
(453, 'CO-005', 210, 'COJINETE', NULL, 5, 0, 1, '2025-01-23 20:38:16', 0, 0),
(454, 'CO-006', 211, 'RODAMIENTO LO Y LM', NULL, 6, 0, 1, '2025-01-23 20:38:16', 0, 0),
(455, 'CO-007', 212, 'GUIAS LO Y LM', NULL, 7, 0, 1, '2025-01-23 20:38:16', 0, 0),
(456, 'CO-008', 213, 'ARTICULACION', NULL, 8, 0, 1, '2025-01-23 20:38:16', 0, 0),
(457, 'CO-009', 214, 'COJINETE', NULL, 9, 0, 1, '2025-01-23 20:38:16', 0, 0),
(458, 'CO-010', 215, 'RODAMIENTOS MOTOR', NULL, 10, 0, 1, '2025-01-23 20:38:16', 0, 0),
(459, 'CO-011', 215, 'CADENA DE TRANSMISION LO Y LM', NULL, 11, 0, 1, '2025-01-23 20:38:16', 0, 0),
(460, 'CO-012', 216, 'RODAMIENTOS MOTOR', NULL, 12, 0, 1, '2025-01-23 20:38:16', 0, 0),
(461, 'CO-321', 216, 'CADENA DE TRANSMISION LO', NULL, 321, 0, 1, '2025-01-23 20:38:16', 0, 0),
(462, 'CO-322', 216, 'CADENA DE TRANSMISION LM', NULL, 322, 0, 1, '2025-01-23 20:38:16', 0, 0),
(463, 'CO-323', 215, 'TORNILLO DE POTENCIA LO Y LM', NULL, 323, 0, 1, '2025-01-23 20:38:16', 0, 0),
(464, 'CO-324', 215, 'GUIA LO Y LM', NULL, 324, 0, 1, '2025-01-23 20:38:16', 0, 0),
(465, 'CO-013', 217, 'PINON-CREMALLERA LO Y LM', NULL, 13, 0, 1, '2025-01-23 20:38:16', 0, 0),
(466, 'CO-014', 218, 'CHUMACERA LM', NULL, 14, 0, 1, '2025-01-23 20:38:16', 0, 0),
(467, 'CO-015', 218, 'CHUMACERA LO', NULL, 15, 0, 1, '2025-01-23 20:38:16', 0, 0),
(468, 'CO-016', 219, 'CHUMACERA LM', NULL, 16, 0, 1, '2025-01-23 20:38:16', 0, 0),
(469, 'CO-017', 219, 'CHUMACERA LO', NULL, 17, 0, 1, '2025-01-23 20:38:16', 0, 0),
(470, 'CO-018', 220, 'CHUMACERAS ESCUALIZABLES INFERIORES LO Y LM', NULL, 18, 0, 1, '2025-01-23 20:38:16', 0, 0),
(471, 'CO-325', 220, 'CHUMACERAS ESCUALIZABLES SUPERIORES LO Y LM', NULL, 325, 0, 1, '2025-01-23 20:38:16', 0, 0),
(472, 'CO-326', 220, 'CHUMACERAS LO Y LM', NULL, 326, 0, 1, '2025-01-23 20:38:16', 0, 0),
(473, 'CO-327', 221, 'CHUMACERAS LO Y LM', NULL, 327, 0, 1, '2025-01-23 20:38:16', 0, 0),
(474, 'CO-019', 222, 'REDUCTOR', NULL, 19, 0, 1, '2025-01-23 20:38:16', 0, 0),
(475, 'CO-020', 222, 'CARDAN SUPERIOR', NULL, 20, 0, 1, '2025-01-23 20:38:16', 0, 0),
(476, 'CO-021', 222, 'CARDAN INFERIOR', NULL, 21, 0, 1, '2025-01-23 20:38:16', 0, 0),
(477, 'CO-022', 222, 'RODAMIENTO ROD DOSIFICADOR (PTO DE VERIFICACIÃN)', NULL, 22, 0, 1, '2025-01-23 20:38:16', 0, 0),
(478, 'CO-023', 222, 'RODAMIENTOS ROD ENCOLADOR LO Y LM', NULL, 23, 0, 1, '2025-01-23 20:38:16', 0, 0),
(479, 'CO-024', 222, 'RODAMIENTOS ROD DOSIFICADOR LO Y LM', NULL, 24, 0, 1, '2025-01-23 20:38:16', 0, 0),
(480, 'CO-025', 222, 'RODAMIENTOS RODILLO DE PRESIÃN LO Y LM', NULL, 25, 0, 1, '2025-01-23 20:38:16', 0, 0),
(481, 'CO-026', 222, 'CAJA DE ENGRANAJES LO Y LM', NULL, 26, 0, 1, '2025-01-23 20:38:16', 0, 0),
(482, 'CO-027', 222, 'BUJE LO Y LM', NULL, 27, 0, 1, '2025-01-23 20:38:16', 0, 0),
(483, 'CO-028', 222, 'GUIAS LO Y LM', NULL, 28, 0, 1, '2025-01-23 20:38:16', 0, 0),
(484, 'CO-029', 222, 'CHUMACERAS ROD DE REENVÃO LO Y LM', NULL, 29, 0, 1, '2025-01-23 20:38:16', 0, 0),
(485, 'CO-030', 223, 'REDUCTOR', NULL, 30, 0, 1, '2025-01-23 20:38:16', 0, 0),
(486, 'CO-031', 223, 'CARDAN SUPERIOR', NULL, 31, 0, 1, '2025-01-23 20:38:16', 0, 0),
(487, 'CO-032', 223, 'CARDAN INFERIOR', NULL, 32, 0, 1, '2025-01-23 20:38:16', 0, 0),
(488, 'CO-033', 223, 'RODAMIENTOS ROD DOSIFICADOR (PTO DE VERIFICACIÃN)', NULL, 33, 0, 1, '2025-01-23 20:38:16', 0, 0),
(489, 'CO-034', 223, 'RODAMIENTOS ROD ENCOLADOR LO Y LM', NULL, 34, 0, 1, '2025-01-23 20:38:16', 0, 0),
(490, 'CO-035', 223, 'RODAMIENTOS ROD DOSIFICADOR LO Y LM', NULL, 35, 0, 1, '2025-01-23 20:38:16', 0, 0),
(491, 'CO-036', 223, 'RODAMIENTOS ROD DE PRESIÃN LO Y LM', NULL, 36, 0, 1, '2025-01-23 20:38:16', 0, 0),
(492, 'CO-037', 223, 'CAJA DE ENGRANAJES LO Y LM', NULL, 37, 0, 1, '2025-01-23 20:38:16', 0, 0),
(493, 'CO-038', 223, 'BUJE LO Y LM', NULL, 38, 0, 1, '2025-01-23 20:38:16', 0, 0),
(494, 'CO-039', 223, 'GUIAS LO Y LM', NULL, 39, 0, 1, '2025-01-23 20:38:16', 0, 0),
(495, 'CO-040', 223, 'CHUMACERAS ROD DE REENVÃO LO Y LM', NULL, 40, 0, 1, '2025-01-23 20:38:16', 0, 0),
(496, 'CO-041', 224, 'CHUMACERAS LO Y LM', NULL, 41, 0, 1, '2025-01-23 20:38:17', 0, 0),
(497, 'CO-042', 225, 'CHUMACERAS LO Y LM', NULL, 42, 0, 1, '2025-01-23 20:38:17', 0, 0),
(498, 'CO-043', 226, 'UNIDAD DE MANTENIMIENTO', NULL, 43, 0, 1, '2025-01-23 20:38:17', 0, 0),
(499, 'CO-044', 227, 'HUSILLO LO Y LM', NULL, 44, 0, 1, '2025-01-23 20:38:17', 0, 0),
(500, 'CO-045', 228, 'CHUMACERA LO', NULL, 45, 0, 1, '2025-01-23 20:38:17', 0, 0),
(501, 'CO-046', 228, 'CHUMACERA LM', NULL, 46, 0, 1, '2025-01-23 20:38:17', 0, 0),
(502, 'CO-047', 229, 'CHUMACERA LO', NULL, 47, 0, 1, '2025-01-23 20:38:17', 0, 0),
(503, 'CO-048', 229, 'CHUMACERA LM', NULL, 48, 0, 1, '2025-01-23 20:38:17', 0, 0),
(504, 'CO-049', 230, 'UNIDAD DE MANTENIMIENTO SUPERIOR', NULL, 49, 0, 1, '2025-01-23 20:38:17', 0, 0),
(505, 'CO-050', 230, 'UNIDAD DE MANTENIMIENTO INFERIOR', NULL, 50, 0, 1, '2025-01-23 20:38:17', 0, 0),
(506, 'CO-051', 231, 'CHUMACERA LM', NULL, 51, 0, 1, '2025-01-23 20:38:17', 0, 0),
(507, 'CO-052', 231, 'CHUMACERA LO', NULL, 52, 0, 1, '2025-01-23 20:38:17', 0, 0),
(508, 'CO-053', 232, 'CHUMACERAS LO', NULL, 53, 0, 1, '2025-01-23 20:38:17', 0, 0),
(509, 'CO-054', 232, 'CHUMACERAS LM', NULL, 54, 0, 1, '2025-01-23 20:38:17', 0, 0),
(510, 'CO-055', 233, 'CILINDRO 1 LM', NULL, 55, 0, 1, '2025-01-23 20:38:17', 0, 0),
(511, 'CO-056', 233, 'CILINDRO 1 LO', NULL, 56, 0, 1, '2025-01-23 20:38:17', 0, 0),
(512, 'CO-057', 233, 'CILINDRO 2 LM', NULL, 57, 0, 1, '2025-01-23 20:38:17', 0, 0),
(513, 'CO-058', 233, 'CILINDRO 2 LO', NULL, 58, 0, 1, '2025-01-23 20:38:17', 0, 0),
(514, 'CO-059', 233, 'CILINDRO 3 LM', NULL, 59, 0, 1, '2025-01-23 20:38:17', 0, 0),
(515, 'CO-060', 233, 'CILINDRO 3 LO', NULL, 60, 0, 1, '2025-01-23 20:38:17', 0, 0),
(516, 'CO-061', 233, 'CILINDRO 4 LM', NULL, 61, 0, 1, '2025-01-23 20:38:17', 0, 0),
(517, 'CO-062', 233, 'CILINDRO 4 LO', NULL, 62, 0, 1, '2025-01-23 20:38:17', 0, 0),
(518, 'CO-063', 234, 'BUJE LO Y LM', NULL, 63, 0, 1, '2025-01-23 20:38:17', 0, 0),
(519, 'CO-064', 234, 'CHUMACERAS LO Y LM', NULL, 64, 0, 1, '2025-01-23 20:38:17', 0, 0),
(520, 'CO-065', 235, 'CHUMACERAS LO Y LM', NULL, 65, 0, 1, '2025-01-23 20:38:17', 0, 0),
(521, 'CO-066', 235, 'UNIDAD DE MANTENIMIENTO', NULL, 66, 0, 1, '2025-01-23 20:38:17', 0, 0),
(522, 'CO-067', 236, 'RODAMIENTO CENTRAL LO', NULL, 67, 0, 1, '2025-01-23 20:38:17', 0, 0),
(523, 'CO-068', 236, 'RODAMIENTO CENTRAL LM', NULL, 68, 0, 1, '2025-01-23 20:38:17', 0, 0),
(524, 'CO-069', 236, 'CHUMACERA RODILLO SUPERIOR LO Y LM', NULL, 69, 0, 1, '2025-01-23 20:38:17', 0, 0),
(525, 'CO-070', 236, 'CHUMACERA RODILLO INFERIOR LO Y LM', NULL, 70, 0, 1, '2025-01-23 20:38:17', 0, 0),
(526, 'CO-071', 237, 'UNIDAD HIDRAULICA', NULL, 71, 0, 1, '2025-01-23 20:38:17', 0, 0),
(527, 'CO-072', 238, 'RODAMIENTOS MOTOR', NULL, 72, 0, 1, '2025-01-23 20:38:17', 0, 0),
(528, 'CO-073', 238, 'CHUMACERA LM', NULL, 73, 0, 1, '2025-01-23 20:38:17', 0, 0),
(529, 'CO-074', 238, 'CARTER CATALINAS', NULL, 74, 0, 1, '2025-01-23 20:38:17', 0, 0),
(530, 'CO-075', 239, 'RODAMIENTO LM', NULL, 75, 0, 1, '2025-01-23 20:38:17', 0, 0),
(531, 'CO-076', 239, 'RODAMIENTO LO', NULL, 76, 0, 1, '2025-01-23 20:38:17', 0, 0),
(532, 'CO-077', 240, 'RODAMIENTO LM', NULL, 77, 0, 1, '2025-01-23 20:38:17', 0, 0),
(533, 'CO-078', 240, 'RODAMIENTO LO', NULL, 78, 0, 1, '2025-01-23 20:38:17', 0, 0),
(534, 'CO-079', 241, 'RODAMIENTO LM', NULL, 79, 0, 1, '2025-01-23 20:38:17', 0, 0),
(535, 'CO-080', 241, 'RODAMIENTO LO', NULL, 80, 0, 1, '2025-01-23 20:38:17', 0, 0),
(536, 'CO-081', 242, 'RODAMIENTO0 LM', NULL, 81, 0, 1, '2025-01-23 20:38:17', 0, 0),
(537, 'CO-082', 242, 'RODAMIENTO LO', NULL, 82, 0, 1, '2025-01-23 20:38:17', 0, 0),
(538, 'CO-083', 243, 'MOTORREDUCTOR', NULL, 83, 0, 1, '2025-01-23 20:38:17', 0, 0),
(539, 'CO-084', 243, 'CHUMACERA LO', NULL, 84, 0, 1, '2025-01-23 20:38:17', 0, 0),
(540, 'CO-085', 243, 'CHUMACERA LM', NULL, 85, 0, 1, '2025-01-23 20:38:17', 0, 0),
(541, 'CO-086', 244, 'MOTORREDUCTOR', NULL, 86, 0, 1, '2025-01-23 20:38:17', 0, 0),
(542, 'CO-087', 244, 'CHUMACERA LO', NULL, 87, 0, 1, '2025-01-23 20:38:17', 0, 0),
(543, 'CO-088', 244, 'CHUMACERA LM', NULL, 88, 0, 1, '2025-01-23 20:38:17', 0, 0),
(544, 'CO-089', 245, 'RODAMIENTO LO', NULL, 89, 0, 1, '2025-01-23 20:38:17', 0, 0),
(545, 'CO-090', 245, 'RODAMIENTO LM', NULL, 90, 0, 1, '2025-01-23 20:38:17', 0, 0),
(546, 'CO-091', 246, 'RODAMIENTO LO', NULL, 91, 0, 1, '2025-01-23 20:38:17', 0, 0),
(547, 'CO-092', 246, 'RODAMIENTO LM', NULL, 92, 0, 1, '2025-01-23 20:38:17', 0, 0),
(548, 'CO-093', 247, 'RODAMIENTO LO', NULL, 93, 0, 1, '2025-01-23 20:38:17', 0, 0),
(549, 'CO-094', 247, 'RODAMIENTO LM', NULL, 94, 0, 1, '2025-01-23 20:38:17', 0, 0),
(550, 'CO-095', 248, 'RODAMIENTO LO', NULL, 95, 0, 1, '2025-01-23 20:38:17', 0, 0),
(551, 'CO-096', 248, 'RODAMIENTO LM', NULL, 96, 0, 1, '2025-01-23 20:38:17', 0, 0),
(552, 'CO-097', 249, 'REDUCTOR', NULL, 97, 0, 1, '2025-01-23 20:38:17', 0, 0),
(553, 'CO-098', 250, 'MOTORREDUCTOR', NULL, 98, 0, 1, '2025-01-23 20:38:17', 0, 0),
(554, 'CO-099', 250, 'PINON-CREMALLERA', NULL, 99, 0, 1, '2025-01-23 20:38:17', 0, 0),
(555, 'CO-100', 250, 'RODAMIENTOS LINEALES', NULL, 100, 0, 1, '2025-01-23 20:38:17', 0, 0),
(556, 'CO-101', 251, 'GUIAS', NULL, 101, 0, 1, '2025-01-23 20:38:17', 0, 0),
(557, 'CO-102', 252, 'GUIAS', NULL, 102, 0, 1, '2025-01-23 20:38:17', 0, 0),
(558, 'CO-103', 253, 'MOTORREDUCTOR', NULL, 103, 0, 1, '2025-01-23 20:38:17', 0, 0),
(559, 'CO-104', 253, 'PINON-CREMALLERA', NULL, 104, 0, 1, '2025-01-23 20:38:17', 0, 0),
(560, 'CO-105', 253, 'RODAMIENTOS LINEALES', NULL, 105, 0, 1, '2025-01-23 20:38:17', 0, 0),
(561, 'CO-106', 254, 'GUIAS', NULL, 106, 0, 1, '2025-01-23 20:38:17', 0, 0),
(562, 'CO-107', 255, 'GUIAS', NULL, 107, 0, 1, '2025-01-23 20:38:17', 0, 0),
(563, 'CO-108', 256, 'CHUMACERA LO Y LM', NULL, 108, 0, 1, '2025-01-23 20:38:17', 0, 0),
(564, 'CO-109', 257, 'CHUMACERA', NULL, 109, 0, 1, '2025-01-23 20:38:17', 0, 0),
(565, 'CO-110', 258, 'CHUMACERA', NULL, 110, 0, 1, '2025-01-23 20:38:17', 0, 0),
(566, 'CO-111', 259, 'MOTORREDUCTOR', NULL, 111, 0, 1, '2025-01-23 20:38:17', 0, 0),
(567, 'CO-112', 259, 'PINON-CREMALLERA', NULL, 112, 0, 1, '2025-01-23 20:38:17', 0, 0),
(568, 'CO-113', 259, 'RODAMIENTO LINEAL', NULL, 113, 0, 1, '2025-01-23 20:38:17', 0, 0),
(569, 'CO-114', 256, 'ARRASTRADOR', NULL, 114, 0, 1, '2025-01-23 20:38:17', 0, 0),
(570, 'CO-115', 260, 'REDUCTOR', NULL, 115, 0, 1, '2025-01-23 20:38:17', 0, 0),
(571, 'CO-116', 260, 'PINON-CREMALLERA', NULL, 116, 0, 1, '2025-01-23 20:38:17', 0, 0),
(572, 'CO-117', 260, 'PATINES DE DESLIZAMIENTO LO', NULL, 117, 0, 1, '2025-01-23 20:38:17', 0, 0),
(573, 'CO-118', 260, 'PATINES DE DESLIZAMIENTO LM', NULL, 118, 0, 1, '2025-01-23 20:38:17', 0, 0),
(574, 'CO-119', 261, 'GUIAS', NULL, 119, 0, 1, '2025-01-23 20:38:17', 0, 0),
(575, 'CO-120', 262, 'CHUMACERAS', NULL, 120, 0, 1, '2025-01-23 20:38:17', 0, 0),
(576, 'CO-121', 263, 'ENGRANAJES', NULL, 121, 0, 1, '2025-01-23 20:38:17', 0, 0),
(577, 'CO-122', 263, 'RODAMIENTO SUPERIOR LM', NULL, 122, 0, 1, '2025-01-23 20:38:17', 0, 0),
(578, 'CO-123', 263, 'RODAMIENTO INFERIOR LM', NULL, 123, 0, 1, '2025-01-23 20:38:17', 0, 0),
(579, 'CO-124', 263, 'RODAMIENTO SUPERIOR LO', NULL, 124, 0, 1, '2025-01-23 20:38:17', 0, 0),
(580, 'CO-125', 263, 'RODAMIENTO INFERIOR LO', NULL, 125, 0, 1, '2025-01-23 20:38:17', 0, 0),
(581, 'CO-126', 264, 'RODAMIENTO LO Y LM', NULL, 126, 0, 1, '2025-01-23 20:38:17', 0, 0),
(582, 'CO-127', 264, 'CHUMACERA LO Y LM', NULL, 127, 0, 1, '2025-01-23 20:38:17', 0, 0),
(583, 'CO-128', 265, 'CHUMACERA LO Y LM', NULL, 128, 0, 1, '2025-01-23 20:38:17', 0, 0),
(584, 'CO-129', 266, 'CHUMACERA LO Y LM', NULL, 129, 0, 1, '2025-01-23 20:38:17', 0, 0),
(585, 'CO-130', 267, 'CHUMACERAS RODILLO LO Y LM', NULL, 130, 0, 1, '2025-01-23 20:38:17', 0, 0),
(586, 'CO-131', 267, 'CHUMACERAS EJE SUPERIOR LO Y LM', NULL, 131, 0, 1, '2025-01-23 20:38:17', 0, 0),
(587, 'CO-132', 267, 'CHUMACERAS EJES INFERIORES LO', NULL, 132, 0, 1, '2025-01-23 20:38:17', 0, 0),
(588, 'CO-133', 267, 'CHUMACERAS EJES INFERIORES LM', NULL, 133, 0, 1, '2025-01-23 20:38:17', 0, 0),
(589, 'CO-134', 268, 'CHUMACERAS RODILLO LO Y LM', NULL, 134, 0, 1, '2025-01-23 20:38:17', 0, 0),
(590, 'CO-135', 268, 'CHUMACERAS EJE SUPERIOR LO Y LM', NULL, 135, 0, 1, '2025-01-23 20:38:17', 0, 0),
(591, 'CO-136', 268, 'CHUMACERAS EJES INFERIORES LO', NULL, 136, 0, 1, '2025-01-23 20:38:17', 0, 0),
(592, 'CO-137', 268, 'CHUMACERAS EJES INFERIORES LM', NULL, 137, 0, 1, '2025-01-23 20:38:17', 0, 0),
(593, 'CO-138', 269, 'UNIDAD HIDRAULICA', NULL, 138, 0, 1, '2025-01-23 20:38:17', 0, 0),
(594, 'CO-139', 270, 'CHUMACERA LM', NULL, 139, 0, 1, '2025-01-23 20:38:17', 0, 0),
(595, 'CO-140', 270, 'CHUMACERA LO', NULL, 140, 0, 1, '2025-01-23 20:38:17', 0, 0),
(596, 'CO-141', 271, 'CHUMACERA LM', NULL, 141, 0, 1, '2025-01-23 20:38:17', 0, 0),
(597, 'CO-142', 271, 'CHUMACERA LO', NULL, 142, 0, 1, '2025-01-23 20:38:17', 0, 0),
(598, 'CO-143', 272, 'CHUMACERA LO Y LM', NULL, 143, 0, 1, '2025-01-23 20:38:17', 0, 0),
(599, 'CO-144', 272, 'RODAMIENTO LM', NULL, 144, 0, 1, '2025-01-23 20:38:17', 0, 0),
(600, 'CO-145', 273, 'CHUMACERA LO Y LM', NULL, 145, 0, 1, '2025-01-23 20:38:17', 0, 0),
(601, 'CO-146', 273, 'RODAMIENTO LM', NULL, 146, 0, 1, '2025-01-23 20:38:17', 0, 0),
(602, 'CO-147', 274, 'CHUMACERA LO Y LM', NULL, 147, 0, 1, '2025-01-23 20:38:17', 0, 0),
(603, 'CO-148', 275, 'CHUMACERA LO Y LM', NULL, 148, 0, 1, '2025-01-23 20:38:17', 0, 0),
(604, 'CO-149', 276, 'CHUMACERA LO Y LM', NULL, 149, 0, 1, '2025-01-23 20:38:17', 0, 0),
(605, 'CO-150', 277, 'CHUMACERA LO Y LM', NULL, 150, 0, 1, '2025-01-23 20:38:17', 0, 0),
(606, 'CO-151', 278, 'CHUMACERA LO', NULL, 151, 0, 1, '2025-01-23 20:38:17', 0, 0),
(607, 'CO-152', 278, 'CHUMACERA LM', NULL, 152, 0, 1, '2025-01-23 20:38:17', 0, 0),
(608, 'CO-153', 278, 'CADENA DE TRANSMISION', NULL, 153, 0, 1, '2025-01-23 20:38:17', 0, 0),
(609, 'CO-154', 278, 'CADENA DE ELEVACION LM', NULL, 154, 0, 1, '2025-01-23 20:38:17', 0, 0),
(610, 'CO-155', 278, 'CADENA DE ELEVACION LO', NULL, 155, 0, 1, '2025-01-23 20:38:17', 0, 0),
(611, 'CO-156', 279, 'MOTORREDUCTOR', NULL, 156, 0, 1, '2025-01-23 20:38:17', 0, 0),
(612, 'CO-157', 279, 'CADENA DE TRANSMISION LO', NULL, 157, 0, 1, '2025-01-23 20:38:17', 0, 0),
(613, 'CO-158', 279, 'CARDAN LO', NULL, 158, 0, 1, '2025-01-23 20:38:17', 0, 0),
(614, 'CO-159', 279, 'CADENA DE TRANSMISION LM', NULL, 159, 0, 1, '2025-01-23 20:38:17', 0, 0),
(615, 'CO-160', 279, 'CARDAN LM', NULL, 160, 0, 1, '2025-01-23 20:38:17', 0, 0),
(616, 'CO-161', 280, 'UNIDAD HIDRAULICA', NULL, 161, 0, 1, '2025-01-23 20:38:17', 0, 0),
(617, 'CO-162', 281, 'CHUMACERA LO Y LM', NULL, 162, 0, 1, '2025-01-23 20:38:17', 0, 0),
(618, 'CO-163', 282, 'CHUMACERA LO Y LM', NULL, 163, 0, 1, '2025-01-23 20:38:17', 0, 0),
(619, 'CO-164', 283, 'CHUMACERA LO Y LM', NULL, 164, 0, 1, '2025-01-23 20:38:17', 0, 0),
(620, 'CO-165', 284, 'CHUMACERA LO Y LM', NULL, 165, 0, 1, '2025-01-23 20:38:17', 0, 0),
(621, 'CO-166', 285, 'CHUMACERA LO Y LM', NULL, 166, 0, 1, '2025-01-23 20:38:17', 0, 0),
(622, 'CO-167', 286, 'CHUMACERA LO Y LM', NULL, 167, 0, 1, '2025-01-23 20:38:17', 0, 0),
(623, 'CO-168', 287, 'CHUMACERA LO Y LM', NULL, 168, 0, 1, '2025-01-23 20:38:17', 0, 0),
(624, 'CO-169', 287, 'CADENA DE TRANSMISION', NULL, 169, 0, 1, '2025-01-23 20:38:17', 0, 0),
(625, 'CO-170', 288, 'CADENA DE ELEVACION LO Y LM', NULL, 170, 0, 1, '2025-01-23 20:38:17', 0, 0),
(626, 'CO-171', 289, 'CADENA DE TRANSMISION LM', NULL, 171, 0, 1, '2025-01-23 20:38:17', 0, 0),
(627, 'CO-172', 289, 'CARDAN LM', NULL, 172, 0, 1, '2025-01-23 20:38:17', 0, 0),
(628, 'CO-173', 289, 'CADENA DE TRANSMISION LO', NULL, 173, 0, 1, '2025-01-23 20:38:17', 0, 0),
(629, 'CO-174', 289, 'CARDAN LO', NULL, 174, 0, 1, '2025-01-23 20:38:17', 0, 0),
(630, 'CO-175', 290, 'CHUMACERA', NULL, 175, 0, 1, '2025-01-23 20:38:17', 0, 0),
(631, 'CO-176', 290, 'GUAYA', NULL, 176, 0, 1, '2025-01-23 20:38:17', 0, 0),
(632, 'CO-177', 290, 'CARDAN', NULL, 177, 0, 1, '2025-01-23 20:38:17', 0, 0),
(633, 'CO-178', 291, 'UNIDAD HIDRAULICA', NULL, 178, 0, 1, '2025-01-23 20:38:17', 0, 0),
(634, 'CO-179', 292, 'MOTORREDUCTOR', NULL, 179, 0, 1, '2025-01-23 20:38:17', 0, 0),
(635, 'CO-180', 293, 'MOTORREDUCTOR', NULL, 180, 0, 1, '2025-01-23 20:38:17', 0, 0),
(636, 'CO-181', 294, 'MOTORREDUCTOR', NULL, 181, 0, 1, '2025-01-23 20:38:17', 0, 0),
(637, 'CO-182', 295, 'MOTORREDUCTOR', NULL, 182, 0, 1, '2025-01-23 20:38:17', 0, 0),
(638, 'CO-183', 295, 'CHUMACERA', NULL, 183, 0, 1, '2025-01-23 20:38:17', 0, 0),
(639, 'CO-184', 296, 'MOTORREDUCTOR', NULL, 184, 0, 1, '2025-01-23 20:38:17', 0, 0),
(640, 'CO-185', 297, 'MOTORREDUCTOR', NULL, 185, 0, 1, '2025-01-23 20:38:17', 0, 0),
(641, 'CO-186', 298, 'MOTORREDUCTOR', NULL, 186, 0, 1, '2025-01-23 20:38:17', 0, 0),
(642, 'CO-187', 299, 'MOTORREDUCTOR', NULL, 187, 0, 1, '2025-01-23 20:38:17', 0, 0),
(643, 'CO-188', 300, 'MOTORREDUCTOR', NULL, 188, 0, 1, '2025-01-23 20:38:17', 0, 0),
(644, 'CO-189', 300, 'CHUMACERA', NULL, 189, 0, 1, '2025-01-23 20:38:17', 0, 0),
(645, 'CO-190', 301, 'MOTORREDUCTOR', NULL, 190, 0, 1, '2025-01-23 20:38:17', 0, 0),
(646, 'CO-191', 301, 'CHUMACERA', NULL, 191, 0, 1, '2025-01-23 20:38:17', 0, 0),
(647, 'CO-192', 302, 'MOTORREDUCTOR', NULL, 192, 0, 1, '2025-01-23 20:38:17', 0, 0),
(648, 'CO-193', 302, 'CHUMACERA', NULL, 193, 0, 1, '2025-01-23 20:38:17', 0, 0),
(649, 'CO-194', 303, 'MOTORREDUCTOR', NULL, 194, 0, 1, '2025-01-23 20:38:17', 0, 0),
(650, 'CO-195', 303, 'CHUMACERA', NULL, 195, 0, 1, '2025-01-23 20:38:17', 0, 0),
(651, 'CO-196', 304, 'MOTORREDUCTOR', NULL, 196, 0, 1, '2025-01-23 20:38:17', 0, 0),
(652, 'CO-197', 304, 'CHUMACERA', NULL, 197, 0, 1, '2025-01-23 20:38:17', 0, 0),
(653, 'CO-198', 305, 'MOTORREDUCTOR', NULL, 198, 0, 1, '2025-01-23 20:38:17', 0, 0),
(654, 'CO-199', 306, 'MOTORREDUCTOR', NULL, 199, 0, 1, '2025-01-23 20:38:17', 0, 0),
(655, 'CO-200', 306, 'CHUMACERA', NULL, 200, 0, 1, '2025-01-23 20:38:17', 0, 0),
(656, 'CO-201', 307, 'MOTORREDUCTOR', NULL, 201, 0, 1, '2025-01-23 20:38:17', 0, 0),
(657, 'CO-202', 307, 'CHUMACERA', NULL, 202, 0, 1, '2025-01-23 20:38:17', 0, 0),
(658, 'CO-203', 308, 'MOTORREDUCTOR', NULL, 203, 0, 1, '2025-01-23 20:38:17', 0, 0),
(659, 'CO-204', 308, 'CHUMACERA', NULL, 204, 0, 1, '2025-01-23 20:38:17', 0, 0),
(660, 'CO-205', 309, 'MOTORREDUCTOR', NULL, 205, 0, 1, '2025-01-23 20:38:17', 0, 0),
(661, 'CO-206', 310, 'MOTORREDUCTOR', NULL, 206, 0, 1, '2025-01-23 20:38:17', 0, 0),
(662, 'CO-207', 310, 'CHUMACERA', NULL, 207, 0, 1, '2025-01-23 20:38:17', 0, 0),
(663, 'CO-208', 311, 'MOTORREDUCTOR', NULL, 208, 0, 1, '2025-01-23 20:38:17', 0, 0),
(664, 'CO-209', 312, 'CHUMACERA', NULL, 209, 0, 1, '2025-01-23 20:38:17', 0, 0),
(665, 'CO-210', 313, 'RODAMIENTOS LO Y LM', NULL, 210, 0, 1, '2025-01-23 20:38:17', 0, 0),
(666, 'CO-328', 314, 'RODAMIENTOS LO Y LM', NULL, 328, 0, 1, '2025-01-23 20:38:17', 0, 0),
(667, 'CO-211', 315, 'RODAMIENTOS LO Y LM', NULL, 211, 0, 1, '2025-01-23 20:38:17', 0, 0),
(668, 'CO-212', 316, 'REDUCTOR LO', NULL, 212, 0, 1, '2025-01-23 20:38:17', 0, 0),
(669, 'CO-213', 316, 'REDUCTOR LM', NULL, 213, 0, 1, '2025-01-23 20:38:17', 0, 0),
(670, 'CO-214', 317, 'RODAMIENTOS RUEDAS LM', NULL, 214, 0, 1, '2025-01-23 20:38:17', 0, 0),
(671, 'CO-215', 317, 'RODAMIENTOS RUEDAS LO', NULL, 215, 0, 1, '2025-01-23 20:38:17', 0, 0),
(672, 'CO-216', 317, 'RIELES DE PISO RUEDAS LO Y LM', NULL, 216, 0, 1, '2025-01-23 20:38:17', 0, 0),
(673, 'CO-217', 318, 'CENTRALIZADO EXCENTRICA Y RODAMIENTO LO Y LM', NULL, 217, 0, 1, '2025-01-23 20:38:17', 0, 0),
(674, 'CO-218', 318, 'RODAMIENTO RODILLO MEDIDOR LO', NULL, 218, 0, 1, '2025-01-23 20:38:17', 0, 0),
(675, 'CO-219', 318, 'PIVOTE ACTUADOR EXCÃNTRICA ROD MEDIDOR', NULL, 219, 0, 1, '2025-01-23 20:38:17', 0, 0),
(676, 'CO-220', 318, 'RODAMIENTO RODILLO MEDIDOR LM', NULL, 220, 0, 1, '2025-01-23 20:38:17', 0, 0),
(677, 'CO-221', 319, 'CENTRALIZADO RODAMIENTO LO Y LM', NULL, 221, 0, 1, '2025-01-23 20:38:17', 0, 0),
(678, 'CO-222', 319, 'MOTORREDUCTOR', NULL, 222, 0, 1, '2025-01-23 20:38:17', 0, 0),
(679, 'CO-223', 319, 'CARDAN', NULL, 223, 0, 1, '2025-01-23 20:38:17', 0, 0),
(680, 'CO-224', 320, 'CARDAN', NULL, 224, 0, 1, '2025-01-23 20:38:17', 0, 0),
(681, 'CO-225', 320, 'RODAMIENTO LM', NULL, 225, 0, 1, '2025-01-23 20:38:17', 0, 0),
(682, 'CO-226', 320, 'RODAMIENTO LO', NULL, 226, 0, 1, '2025-01-23 20:38:17', 0, 0),
(683, 'CO-227', 320, 'BUJE RASPADOR LO Y LM', NULL, 227, 0, 1, '2025-01-23 20:38:17', 0, 0),
(684, 'CO-228', 320, 'ARTICULACIÃN CILINDRO HIDRÃULICO LO Y LM', NULL, 228, 0, 1, '2025-01-23 20:38:17', 0, 0),
(685, 'CO-229', 321, 'REDUCTOR PRINCIPAL', NULL, 229, 0, 1, '2025-01-23 20:38:17', 0, 0),
(686, 'CO-230', 322, 'BUJE EJE PIVOTE LM', NULL, 230, 0, 1, '2025-01-23 20:38:17', 0, 0),
(687, 'CO-231', 323, 'RODAMIENTO MASA SUPERIOR LO', NULL, 231, 0, 1, '2025-01-23 20:38:17', 0, 0),
(688, 'CO-232', 323, 'RODAMIENTO MASA INFERIOR LO', NULL, 232, 0, 1, '2025-01-23 20:38:17', 0, 0),
(689, 'CO-233', 323, 'BUJE PIVOTE MASA INFERIOR LO', NULL, 233, 0, 1, '2025-01-23 20:38:18', 0, 0),
(690, 'CO-234', 323, 'ARTICULACIÃN CILINDRO HIDRÃULICO LO Y LM', NULL, 234, 0, 1, '2025-01-23 20:38:18', 0, 0),
(691, 'CO-235', 324, 'DEPÃSITO DE ACEITE', NULL, 235, 0, 1, '2025-01-23 20:38:18', 0, 0),
(692, 'CO-236', 325, 'MOTORREDUCTOR', NULL, 236, 0, 1, '2025-01-23 20:38:18', 0, 0),
(693, 'CO-237', 325, 'RODAMIENTO LM', NULL, 237, 0, 1, '2025-01-23 20:38:18', 0, 0),
(694, 'CO-238', 325, 'RODAMIENTO LO', NULL, 238, 0, 1, '2025-01-23 20:38:18', 0, 0),
(695, 'CO-239', 325, 'PIÃÃN CREMALLERA LO Y LM', NULL, 239, 0, 1, '2025-01-23 20:38:18', 0, 0),
(696, 'CO-240', 326, 'MOTORREDUCTOR', NULL, 240, 0, 1, '2025-01-23 20:38:18', 0, 0),
(697, 'CO-241', 326, 'PIÃÃN CREMALLERA LO Y LM', NULL, 241, 0, 1, '2025-01-23 20:38:18', 0, 0),
(698, 'CO-242', 327, 'BUJE LO Y LM', NULL, 242, 0, 1, '2025-01-23 20:38:18', 0, 0),
(699, 'CO-243', 328, 'RODAMIENTOS LO Y LM', NULL, 243, 0, 1, '2025-01-23 20:38:18', 0, 0),
(700, 'CO-244', 329, 'RODAMIENTOS LO Y LM', NULL, 244, 0, 1, '2025-01-23 20:38:18', 0, 0),
(701, 'CO-245', 330, 'RODAMIENTOS LO Y LM', NULL, 245, 0, 1, '2025-01-23 20:38:18', 0, 0),
(702, 'CO-246', 331, 'MOTORREDUCTOR', NULL, 246, 0, 1, '2025-01-23 20:38:18', 0, 0),
(703, 'CO-247', 331, 'RODAMIENTO LM', NULL, 247, 0, 1, '2025-01-23 20:38:18', 0, 0),
(704, 'CO-248', 331, 'RODAMIENTO LO', NULL, 248, 0, 1, '2025-01-23 20:38:18', 0, 0),
(705, 'CO-249', 332, 'RODAMIENTOS LO Y LM', NULL, 249, 0, 1, '2025-01-23 20:38:18', 0, 0),
(706, 'CO-250', 333, 'CADENA', NULL, 250, 0, 1, '2025-01-23 20:38:18', 0, 0),
(707, 'CO-251', 333, 'REDUCTOR SINFÃN CORONA', NULL, 251, 0, 1, '2025-01-23 20:38:18', 0, 0),
(708, 'CO-252', 333, 'RODAMIENTOS LO', NULL, 252, 0, 1, '2025-01-23 20:38:18', 0, 0),
(709, 'CO-253', 333, 'ENGRANAJES', NULL, 253, 0, 1, '2025-01-23 20:38:18', 0, 0),
(710, 'CO-254', 333, 'REDUCTOR', NULL, 254, 0, 1, '2025-01-23 20:38:18', 0, 0),
(711, 'CO-255', 333, 'RODAMIENTOS LM', NULL, 255, 0, 1, '2025-01-23 20:38:18', 0, 0),
(712, 'CO-256', 334, 'CHUMACERAS RODILLO GUIA LO Y LM', NULL, 256, 0, 1, '2025-01-23 20:38:18', 0, 0),
(713, 'CO-257', 334, 'RODAMIENTOS LO', NULL, 257, 0, 1, '2025-01-23 20:38:18', 0, 0),
(714, 'CO-258', 334, 'RODAMIENTOS LM', NULL, 258, 0, 1, '2025-01-23 20:38:18', 0, 0),
(715, 'CO-259', 335, 'REDUCTOR', NULL, 259, 0, 1, '2025-01-23 20:38:18', 0, 0),
(716, 'CO-260', 335, 'ACOPLE', NULL, 260, 0, 1, '2025-01-23 20:38:18', 0, 0),
(717, 'CO-261', 335, 'EMBRAGUE', NULL, 261, 0, 1, '2025-01-23 20:38:18', 0, 0),
(718, 'CO-262', 335, 'BUJE', NULL, 262, 0, 1, '2025-01-23 20:38:18', 0, 0),
(719, 'CO-263', 335, 'APOYO ACOPLE', NULL, 263, 0, 1, '2025-01-23 20:38:18', 0, 0),
(720, 'CO-264', 335, 'SEGUIDOR', NULL, 264, 0, 1, '2025-01-23 20:38:18', 0, 0),
(721, 'CO-265', 335, 'CARDAN RODILLO PRENSA', NULL, 265, 0, 1, '2025-01-23 20:38:18', 0, 0),
(722, 'CO-266', 336, 'RODAMIENTO LM', NULL, 266, 0, 1, '2025-01-23 20:38:18', 0, 0),
(723, 'CO-267', 336, 'RODAMIENTO LO', NULL, 267, 0, 1, '2025-01-23 20:38:18', 0, 0),
(724, 'CO-268', 336, 'BUJE PASADOR PIVOTE LM', NULL, 268, 0, 1, '2025-01-23 20:38:18', 0, 0),
(725, 'CO-269', 336, 'BUJE PASADOR PIVOTE LO', NULL, 269, 0, 1, '2025-01-23 20:38:18', 0, 0),
(726, 'CO-270', 336, 'ARTICULACION LO Y LM', NULL, 270, 0, 1, '2025-01-23 20:38:18', 0, 0),
(727, 'CO-271', 337, 'GUIAS LM', NULL, 271, 0, 1, '2025-01-23 20:38:18', 0, 0),
(728, 'CO-272', 337, 'GUIAS LO', NULL, 272, 0, 1, '2025-01-23 20:38:18', 0, 0),
(729, 'CO-273', 337, 'RODAMIENTO MASA INFERIOR LM', NULL, 273, 0, 1, '2025-01-23 20:38:18', 0, 0),
(730, 'CO-274', 337, 'RODAMIENTO MASA SUPERIOR LM', NULL, 274, 0, 1, '2025-01-23 20:38:18', 0, 0),
(731, 'CO-275', 337, 'RODAMIENTO MASA INFERIOR LO', NULL, 275, 0, 1, '2025-01-23 20:38:18', 0, 0),
(732, 'CO-276', 337, 'RODAMIENTO MASA SUPERIOR LO', NULL, 276, 0, 1, '2025-01-23 20:38:18', 0, 0),
(733, 'CO-277', 337, 'GUÃA CREMALLERA LM', NULL, 277, 0, 1, '2025-01-23 20:38:18', 0, 0),
(734, 'CO-278', 337, 'GUÃA CREMALLERA LO', NULL, 278, 0, 1, '2025-01-23 20:38:18', 0, 0),
(735, 'CO-279', 338, 'RODAMIENTO MASA INFERIOR LM', NULL, 279, 0, 1, '2025-01-23 20:38:18', 0, 0),
(736, 'CO-280', 338, 'RODAMIENTO MASA SUPERIOR LM', NULL, 280, 0, 1, '2025-01-23 20:38:18', 0, 0),
(737, 'CO-281', 338, 'RODAMIENTO MASA INFERIOR LO', NULL, 281, 0, 1, '2025-01-23 20:38:18', 0, 0),
(738, 'CO-282', 338, 'RODAMIENTO MASA SUPERIOR LO', NULL, 282, 0, 1, '2025-01-23 20:38:18', 0, 0),
(739, 'CO-283', 339, 'MOTORREDUCTOR CASET C LM', NULL, 283, 0, 1, '2025-01-23 20:38:18', 0, 0),
(740, 'CO-284', 339, 'MOTORREDUCTOR CASET C LO', NULL, 284, 0, 1, '2025-01-23 20:38:18', 0, 0),
(741, 'CO-285', 339, 'MOTORREDUCTOR CASET B LM', NULL, 285, 0, 1, '2025-01-23 20:38:18', 0, 0),
(742, 'CO-286', 339, 'MOTORREDUCTOR CASET B LO', NULL, 286, 0, 1, '2025-01-23 20:38:18', 0, 0),
(743, 'CO-287', 339, 'PIÃON CREMALLERA CASET B LO', NULL, 287, 0, 1, '2025-01-23 20:38:18', 0, 0),
(744, 'CO-288', 339, 'PIÃON CREMALLERA CASET C LO Y LM', NULL, 288, 0, 1, '2025-01-23 20:38:18', 0, 0),
(745, 'CO-289', 339, 'BUJES CASET C LO Y LM', NULL, 289, 0, 1, '2025-01-23 20:38:18', 0, 0),
(746, 'CO-290', 340, 'MOTORREDUCTOR', NULL, 290, 0, 1, '2025-01-23 20:38:18', 0, 0),
(747, 'CO-291', 340, 'ENGRANAJE LM', NULL, 291, 0, 1, '2025-01-23 20:38:18', 0, 0),
(748, 'CO-292', 340, 'BUJE LM', NULL, 292, 0, 1, '2025-01-23 20:38:18', 0, 0),
(749, 'CO-293', 340, 'ARTICULACIÃN LM', NULL, 293, 0, 1, '2025-01-23 20:38:18', 0, 0),
(750, 'CO-294', 340, 'RODAMIENTO LM', NULL, 294, 0, 1, '2025-01-23 20:38:18', 0, 0),
(751, 'CO-295', 341, 'UNIDAD DE MANTENIMIENTO', NULL, 295, 0, 1, '2025-01-23 20:38:18', 0, 0),
(752, 'CO-296', 342, 'DEPÃSITO DE ACEITE', NULL, 296, 0, 1, '2025-01-23 20:38:18', 0, 0),
(753, 'CO-297', 343, 'MOTORREDUCTOR LM', NULL, 297, 0, 1, '2025-01-23 20:38:18', 0, 0),
(754, 'CO-298', 343, 'RODAMIENTO LM', NULL, 298, 0, 1, '2025-01-23 20:38:18', 0, 0),
(755, 'CO-299', 343, 'RODAMIENTO LO', NULL, 299, 0, 1, '2025-01-23 20:38:18', 0, 0),
(756, 'CO-300', 344, 'CHUMACERA LM', NULL, 300, 0, 1, '2025-01-23 20:38:18', 0, 0),
(757, 'CO-301', 344, 'CHUMACERA LO', NULL, 301, 0, 1, '2025-01-23 20:38:18', 0, 0),
(758, 'CO-302', 344, 'MOTORREDUCTOR', NULL, 302, 0, 1, '2025-01-23 20:38:18', 0, 0),
(759, 'CO-303', 345, 'TORNILLO SINFÃN AJUSTE DE GOMA', NULL, 303, 0, 1, '2025-01-23 20:38:18', 0, 0),
(760, 'CO-304', 345, 'RODAMIENTOS ROD ENGOMADOR LO Y LM', NULL, 304, 0, 1, '2025-01-23 20:38:18', 0, 0),
(761, 'CO-305', 345, 'RODAMIENTOS ROD DOSIFICADOR LO Y LM', NULL, 305, 0, 1, '2025-01-23 20:38:18', 0, 0),
(762, 'CO-306', 345, 'MOTORREDUCTOR CORREA MOTRIZ', NULL, 306, 0, 1, '2025-01-23 20:38:18', 0, 0),
(763, 'CO-307', 345, 'RUEDAS CARRO ENGOMADOR LO Y LM', NULL, 307, 0, 1, '2025-01-23 20:38:18', 0, 0),
(764, 'CO-308', 346, 'CHUMACERAS BANDAS SUPERIORES ENTRADA', NULL, 308, 0, 1, '2025-01-23 20:38:18', 0, 0),
(765, 'CO-309', 346, 'CHUMACERAS BANDAS INFERIORES ENTRADA', NULL, 309, 0, 1, '2025-01-23 20:38:18', 0, 0),
(766, 'CO-310', 346, 'MOTORREDUCTOR TRANSMISIÃN BANDAS', NULL, 310, 0, 1, '2025-01-23 20:38:18', 0, 0),
(767, 'CO-311', 346, 'MOTORREDUCTOR PUENTE HORIZONTAL', NULL, 311, 0, 1, '2025-01-23 20:38:18', 0, 0),
(768, 'CO-312', 346, 'CHUMACERA EJE BANDA INFERIOR LM', NULL, 312, 0, 1, '2025-01-23 20:38:18', 0, 0),
(769, 'CO-313', 346, 'CHUMACERA EJE BANDA INFERIOR LO', NULL, 313, 0, 1, '2025-01-23 20:38:18', 0, 0),
(770, 'CO-314', 346, 'CHUMACERA EJE SUPERIOR LM', NULL, 314, 0, 1, '2025-01-23 20:38:18', 0, 0),
(771, 'CO-315', 346, 'CHUMACERA EJE INFERIOR LM', NULL, 315, 0, 1, '2025-01-23 20:38:18', 0, 0),
(772, 'CO-316', 346, 'CHUMACERA EJE SUPERIOR LO', NULL, 316, 0, 1, '2025-01-23 20:38:18', 0, 0),
(773, 'CO-317', 346, 'CHUMACERA EJE INFERIOR LO', NULL, 317, 0, 1, '2025-01-23 20:38:18', 0, 0),
(774, 'CO-318', 346, 'CHUMACERA PIVOTE LO', NULL, 318, 0, 1, '2025-01-23 20:38:18', 0, 0),
(775, 'CO-319', 346, 'CHUMACERAS BANDAS SUPERIORES SALIDA', NULL, 319, 0, 1, '2025-01-23 20:38:18', 0, 0),
(776, 'CO-320', 346, 'CHUMACERAS BANDAS INFERIORES SALIDA', NULL, 320, 0, 1, '2025-01-23 20:38:18', 0, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mec_met`
--

CREATE TABLE `mec_met` (
  `id_mec_met` int NOT NULL,
  `id_mecanismos` int NOT NULL,
  `id_metodos` int NOT NULL,
  `id_tareas` int NOT NULL,
  `id_frecuencias` int NOT NULL,
  `id_aplicacion` int NOT NULL DEFAULT '0',
  `minutos_ejecucion` int NOT NULL DEFAULT '0',
  `puntos` int NOT NULL DEFAULT '0',
  `id_unidad_cant` int NOT NULL DEFAULT '0',
  `id_simbologia` int NOT NULL DEFAULT '0',
  `cod_lubricante` int NOT NULL,
  `observaciones` varchar(150) DEFAULT NULL,
  `ultima_fecha_ejec` date DEFAULT NULL,
  `proxima_fecha_ejec` date DEFAULT NULL,
  `horas_acum_ult_prog` int NOT NULL DEFAULT '0',
  `horas_acum_prox_prog` int NOT NULL DEFAULT '0',
  `indnivel` varchar(2) DEFAULT NULL,
  `indnivel_Diametro` int NOT NULL DEFAULT '0',
  `indnivel_Longitud` int NOT NULL DEFAULT '0',
  `tuboventeo` varchar(2) DEFAULT NULL,
  `valvuladrenaje` varchar(2) DEFAULT NULL,
  `rotulolubaceite` varchar(2) DEFAULT NULL,
  `indtemp` varchar(2) DEFAULT NULL,
  `valvulatomamuestra` varchar(2) DEFAULT NULL,
  `valvulafiltracionaceite` varchar(2) DEFAULT NULL,
  `grasera` varchar(2) DEFAULT NULL,
  `tipograsera` varchar(10) DEFAULT NULL,
  `protectorplastico` varchar(2) DEFAULT NULL,
  `rotulolubgrasa` varchar(2) DEFAULT NULL,
  `tapondrenaje` varchar(2) DEFAULT NULL,
  `cantidad` float(10,1) NOT NULL DEFAULT '0.0',
  `fecha_registro` datetime DEFAULT NULL,
  `id_usuario` int NOT NULL DEFAULT '0',
  `id_migracion` int DEFAULT '0',
  `dias_ult` int NOT NULL DEFAULT '0',
  `dias_prox` int NOT NULL DEFAULT '0',
  `id_simbologia2` int NOT NULL DEFAULT '0',
  `rotulo` varchar(200) DEFAULT NULL,
  `id_tareas_alto_riesgo` int DEFAULT NULL,
  `ejecutar_en_parada` varchar(10) DEFAULT 'NO',
  `id_procedimiento` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `mec_met`
--

INSERT INTO `mec_met` (`id_mec_met`, `id_mecanismos`, `id_metodos`, `id_tareas`, `id_frecuencias`, `id_aplicacion`, `minutos_ejecucion`, `puntos`, `id_unidad_cant`, `id_simbologia`, `cod_lubricante`, `observaciones`, `ultima_fecha_ejec`, `proxima_fecha_ejec`, `horas_acum_ult_prog`, `horas_acum_prox_prog`, `indnivel`, `indnivel_Diametro`, `indnivel_Longitud`, `tuboventeo`, `valvuladrenaje`, `rotulolubaceite`, `indtemp`, `valvulatomamuestra`, `valvulafiltracionaceite`, `grasera`, `tipograsera`, `protectorplastico`, `rotulolubgrasa`, `tapondrenaje`, `cantidad`, `fecha_registro`, `id_usuario`, `id_migracion`, `dias_ult`, `dias_prox`, `id_simbologia2`, `rotulo`, `id_tareas_alto_riesgo`, `ejecutar_en_parada`, `id_procedimiento`) VALUES
(1, 1, 21, 11, 4, 7, 15, 1, 4, 405, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(2, 2, 23, 8, 5, 26, 15, 3, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(3, 3, 23, 8, 5, 26, 50, 6, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 24.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(4, 4, 21, 11, 4, 7, 15, 1, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(5, 5, 23, 8, 5, 26, 75, 8, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 32.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(6, 6, 12, 9, 4, 6, 5, 1, 1, 404, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(7, 7, 23, 8, 11, 26, 15, 2, 2, 427, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(8, 8, 16, 9, 3, 9, 5, 1, 1, 398, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(9, 9, 23, 8, 5, 26, 10, 3, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', 7),
(10, 10, 23, 8, 5, 26, 10, 4, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', 7),
(11, 11, 23, 8, 5, 26, 5, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(12, 12, 21, 11, 4, 7, 10, 2, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(13, 13, 23, 8, 5, 26, 5, 1, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 13.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', 7),
(14, 14, 21, 11, 4, 7, 15, 1, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(15, 15, 23, 8, 5, 26, 10, 4, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 52.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(16, 16, 23, 8, 5, 26, 10, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(17, 17, 23, 8, 5, 26, 10, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(18, 18, 16, 9, 7, 9, 15, 1, 3, 422, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(19, 19, 21, 11, 4, 7, 15, 1, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(20, 20, 21, 11, 4, 7, 15, 1, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(21, 21, 23, 8, 5, 26, 10, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 13.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(22, 22, 21, 11, 4, 7, 10, 1, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(23, 23, 23, 8, 5, 26, 5, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(24, 24, 23, 8, 5, 26, 10, 10, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', 7),
(25, 25, 16, 9, 3, 9, 5, 1, 1, 398, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(26, 26, 21, 11, 4, 7, 5, 2, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(27, 27, 16, 9, 7, 9, 15, 1, 3, 422, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(28, 28, 23, 8, 5, 26, 15, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(29, 29, 23, 8, 5, 26, 5, 1, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', 7),
(30, 30, 23, 8, 5, 26, 5, 1, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', 7),
(31, 31, 23, 8, 5, 26, 5, 1, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(32, 32, 23, 8, 5, 26, 10, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(33, 33, 23, 8, 5, 26, 10, 8, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', 7),
(34, 34, 23, 8, 5, 26, 10, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(35, 35, 23, 8, 5, 26, 10, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(36, 36, 23, 8, 5, 26, 10, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(37, 37, 23, 8, 5, 26, 5, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(38, 38, 23, 8, 5, 26, 5, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(39, 39, 23, 8, 5, 26, 10, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(40, 40, 23, 8, 5, 26, 5, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(41, 41, 16, 9, 3, 31, 5, 1, 1, 403, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(42, 42, 16, 9, 3, 9, 5, 1, 1, 398, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(43, 43, 21, 11, 4, 7, 5, 2, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(44, 44, 16, 9, 7, 9, 15, 1, 3, 422, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(45, 45, 23, 8, 5, 26, 15, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(46, 46, 23, 8, 5, 26, 5, 1, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', 7),
(47, 47, 23, 8, 5, 26, 5, 1, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', 7),
(48, 48, 23, 8, 5, 26, 5, 1, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(49, 49, 23, 8, 5, 26, 10, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(50, 50, 23, 8, 5, 26, 10, 8, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', 7),
(51, 51, 23, 8, 5, 26, 10, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(52, 52, 23, 8, 5, 26, 10, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(53, 53, 23, 8, 5, 26, 10, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(54, 54, 23, 8, 5, 26, 5, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(55, 55, 23, 8, 5, 26, 5, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(56, 56, 23, 8, 5, 26, 10, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(57, 57, 23, 8, 5, 26, 5, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(58, 58, 23, 8, 5, 26, 5, 1, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(59, 59, 23, 8, 5, 26, 10, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', 7),
(60, 60, 23, 8, 5, 26, 10, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(61, 61, 23, 8, 5, 26, 10, 12, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 24.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', 7),
(62, 62, 23, 8, 5, 26, 5, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', 7),
(63, 63, 16, 9, 3, 9, 5, 1, 1, 398, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(64, 64, 21, 11, 4, 7, 20, 4, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 80.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(65, 65, 23, 8, 5, 26, 50, 11, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 143.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(66, 66, 23, 8, 5, 26, 20, 4, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(67, 67, 23, 8, 5, 26, 5, 1, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(68, 68, 23, 8, 5, 26, 15, 10, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', 7),
(69, 69, 23, 8, 5, 26, 15, 4, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(70, 70, 23, 8, 5, 26, 5, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(71, 71, 23, 8, 5, 26, 10, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(72, 72, 12, 9, 4, 6, 5, 1, 3, 404, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(73, 73, 23, 8, 5, 26, 10, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(74, 74, 21, 11, 4, 7, 10, 3, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 60.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(75, 75, 23, 8, 5, 23, 10, 2, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(76, 76, 22, 12, 9, 23, 15, 1, 2, 426, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(77, 77, 23, 8, 5, 23, 5, 1, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(78, 78, 23, 8, 5, 23, 5, 1, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(79, 79, 23, 8, 5, 23, 10, 2, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(80, 80, 23, 8, 5, 23, 10, 3, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(81, 81, 21, 11, 4, 7, 5, 1, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(82, 82, 21, 9, 3, 10, 5, 1, 4, 401, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(83, 83, 23, 8, 5, 23, 5, 2, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(84, 84, 16, 9, 7, 9, 15, 1, 3, 422, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(85, 85, 23, 8, 5, 23, 30, 2, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 30.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(86, 86, 23, 8, 5, 23, 20, 8, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 32.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(87, 87, 21, 11, 4, 7, 5, 2, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(88, 88, 21, 11, 4, 7, 30, 2, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(90, 89, 22, 12, 9, 23, 30, 2, 2, 426, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 30.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(91, 90, 23, 8, 5, 23, 5, 2, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(92, 91, 23, 8, 5, 23, 5, 3, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(93, 92, 21, 9, 3, 10, 5, 1, 4, 401, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(94, 93, 12, 9, 3, 6, 5, 1, 3, 397, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(95, 94, 21, 11, 4, 7, 5, 2, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(96, 95, 16, 9, 7, 9, 15, 1, 3, 422, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(97, 96, 23, 8, 5, 23, 10, 4, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(98, 97, 23, 8, 5, 23, 15, 2, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(99, 98, 23, 8, 5, 23, 10, 2, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(100, 99, 21, 11, 4, 7, 10, 2, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(101, 100, 21, 11, 4, 7, 10, 4, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(102, 101, 21, 11, 4, 7, 15, 1, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(103, 102, 23, 8, 5, 23, 10, 4, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(104, 103, 21, 11, 4, 7, 5, 1, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(105, 104, 23, 8, 5, 23, 10, 2, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(106, 105, 16, 9, 7, 9, 15, 1, 3, 422, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(107, 106, 21, 11, 4, 7, 15, 1, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(108, 107, 23, 8, 5, 26, 15, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(109, 108, 21, 11, 4, 7, 5, 1, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(110, 109, 21, 11, 4, 7, 10, 16, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(111, 110, 23, 8, 5, 26, 5, 4, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(112, 111, 21, 11, 4, 7, 5, 2, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(113, 112, 23, 8, 5, 26, 5, 2, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(114, 113, 21, 11, 4, 7, 5, 1, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(115, 114, 23, 8, 5, 26, 10, 4, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(116, 115, 21, 11, 4, 7, 30, 2, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(117, 116, 23, 8, 5, 26, 10, 4, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', 7),
(118, 117, 21, 9, 3, 10, 5, 1, 4, 401, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', 7),
(119, 118, 23, 8, 5, 26, 10, 4, 2, 418, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', 7),
(120, 119, 22, 12, 9, 23, 15, 1, 2, 426, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(121, 120, 22, 12, 9, 23, 30, 2, 2, 426, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 30.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', 7),
(122, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(123, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(124, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(125, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(126, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(127, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(128, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(129, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(130, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(131, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(132, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(133, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(134, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(135, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(136, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(137, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(138, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(139, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(470, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(471, 0, 0, 0, 6, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(472, 449, 12, 9, 4, 6, 3, 1, 1, 404, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(473, 450, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(474, 451, 21, 11, 4, 7, 5, 4, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 80.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(475, 452, 23, 8, 6, 26, 3, 1, 2, 421, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(476, 453, 23, 8, 5, 26, 3, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(477, 454, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(478, 455, 21, 11, 4, 7, 5, 4, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 80.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(479, 456, 23, 8, 6, 26, 3, 1, 2, 421, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(480, 457, 23, 8, 5, 26, 3, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(481, 458, 23, 8, 8, 26, 3, 2, 2, 425, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(482, 459, 21, 11, 4, 7, 30, 2, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(483, 460, 23, 8, 8, 26, 3, 2, 2, 425, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(484, 461, 21, 11, 4, 7, 30, 2, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(485, 462, 21, 11, 4, 7, 30, 2, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(486, 463, 21, 11, 4, 7, 10, 2, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(487, 464, 21, 11, 5, 7, 5, 2, 4, 411, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(488, 465, 21, 11, 5, 7, 10, 4, 4, 411, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(489, 466, 23, 8, 5, 26, 3, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(490, 467, 23, 8, 5, 26, 3, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(491, 468, 23, 8, 5, 26, 3, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(492, 469, 23, 8, 5, 26, 3, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(493, 470, 23, 8, 6, 26, 40, 4, 2, 421, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(494, 471, 23, 8, 5, 26, 5, 4, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(495, 472, 23, 8, 6, 26, 40, 6, 2, 421, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 24.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(496, 473, 23, 8, 6, 26, 40, 6, 2, 421, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 24.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(497, 474, 16, 9, 3, 9, 5, 1, 3, 399, 53, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 11.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(498, 475, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(499, 476, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(500, 477, 23, 16, 3, 26, 3, 1, 2, 402, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(501, 478, 23, 8, 3, 26, 5, 4, 2, 402, 49, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 45.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(502, 479, 23, 8, 3, 26, 5, 4, 2, 402, 49, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 45.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(503, 480, 23, 8, 3, 26, 10, 2, 2, 402, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(504, 481, 23, 8, 3, 26, 5, 3, 2, 402, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(505, 482, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(506, 483, 21, 11, 5, 7, 5, 2, 4, 411, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(507, 484, 23, 8, 3, 26, 5, 2, 2, 402, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(508, 485, 16, 9, 3, 9, 5, 1, 3, 399, 53, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 11.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(509, 486, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(510, 487, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(511, 488, 23, 16, 3, 26, 3, 1, 2, 402, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(512, 489, 23, 8, 3, 26, 5, 4, 2, 402, 49, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 45.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(513, 490, 23, 8, 3, 26, 5, 4, 2, 402, 49, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 45.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(514, 491, 23, 8, 3, 26, 10, 2, 2, 402, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(515, 492, 23, 8, 5, 26, 5, 3, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(516, 493, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(517, 494, 21, 11, 5, 7, 5, 2, 4, 411, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(518, 495, 23, 8, 3, 26, 5, 2, 2, 402, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(519, 496, 23, 8, 6, 26, 5, 2, 2, 421, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(520, 497, 23, 8, 6, 26, 5, 2, 2, 421, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(521, 498, 21, 9, 4, 10, 3, 1, 4, 408, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 150.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(522, 499, 21, 11, 5, 7, 5, 2, 4, 411, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(523, 500, 23, 8, 5, 26, 3, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(524, 501, 23, 8, 5, 26, 3, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(525, 502, 23, 8, 5, 26, 3, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(526, 503, 23, 8, 5, 26, 3, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(527, 504, 21, 9, 4, 10, 3, 1, 4, 408, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(528, 505, 21, 9, 4, 10, 3, 1, 4, 408, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(529, 506, 23, 8, 5, 26, 3, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(530, 507, 23, 8, 5, 26, 3, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(531, 508, 23, 8, 5, 26, 10, 3, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(532, 509, 23, 8, 5, 26, 10, 3, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(533, 510, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(534, 511, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(535, 512, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(536, 513, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(537, 514, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(538, 515, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(539, 516, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(540, 517, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(541, 518, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(542, 519, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(543, 520, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(544, 521, 21, 9, 4, 10, 3, 1, 4, 408, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(545, 522, 23, 8, 5, 26, 3, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(546, 523, 23, 8, 5, 26, 3, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(547, 524, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(548, 525, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(549, 526, 12, 9, 4, 6, 3, 1, 1, 404, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(550, 527, 23, 8, 11, 26, 5, 2, 2, 428, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(551, 528, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(552, 529, 16, 9, 12, 9, 3, 1, 1, 429, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(553, 530, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(554, 531, 23, 8, 5, 26, 3, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(555, 532, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(556, 533, 23, 8, 5, 26, 3, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(557, 534, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(558, 535, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(559, 536, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 6, 'SI', NULL),
(560, 537, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'NO', NULL),
(561, 538, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, '', NULL),
(562, 539, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(563, 540, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(564, 541, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, '', NULL),
(565, 542, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(566, 543, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(567, 544, 23, 8, 5, 26, 3, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(568, 545, 23, 8, 5, 26, 3, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(569, 546, 23, 8, 5, 26, 3, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(570, 547, 23, 8, 5, 26, 3, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(571, 548, 23, 8, 5, 26, 3, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(572, 549, 23, 8, 5, 26, 3, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL);
INSERT INTO `mec_met` (`id_mec_met`, `id_mecanismos`, `id_metodos`, `id_tareas`, `id_frecuencias`, `id_aplicacion`, `minutos_ejecucion`, `puntos`, `id_unidad_cant`, `id_simbologia`, `cod_lubricante`, `observaciones`, `ultima_fecha_ejec`, `proxima_fecha_ejec`, `horas_acum_ult_prog`, `horas_acum_prox_prog`, `indnivel`, `indnivel_Diametro`, `indnivel_Longitud`, `tuboventeo`, `valvuladrenaje`, `rotulolubaceite`, `indtemp`, `valvulatomamuestra`, `valvulafiltracionaceite`, `grasera`, `tipograsera`, `protectorplastico`, `rotulolubgrasa`, `tapondrenaje`, `cantidad`, `fecha_registro`, `id_usuario`, `id_migracion`, `dias_ult`, `dias_prox`, `id_simbologia2`, `rotulo`, `id_tareas_alto_riesgo`, `ejecutar_en_parada`, `id_procedimiento`) VALUES
(573, 550, 23, 8, 5, 26, 3, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(574, 551, 23, 8, 5, 26, 3, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(575, 552, 16, 9, 7, 9, 15, 1, 3, 423, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(576, 553, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, '', NULL),
(577, 554, 21, 11, 4, 7, 5, 2, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(578, 555, 23, 8, 5, 26, 5, 4, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(579, 556, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(580, 557, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(581, 558, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, '', NULL),
(582, 559, 21, 11, 4, 7, 5, 2, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(583, 560, 23, 8, 5, 26, 5, 4, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(584, 561, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(585, 562, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(586, 563, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(587, 564, 23, 8, 5, 26, 3, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(588, 565, 23, 8, 5, 26, 3, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(589, 566, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, '', NULL),
(590, 567, 21, 11, 4, 7, 5, 2, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(591, 568, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(592, 569, 23, 8, 5, 26, 3, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(593, 570, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, '', NULL),
(594, 571, 21, 11, 4, 7, 5, 3, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(595, 572, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(596, 573, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(597, 574, 23, 8, 5, 26, 5, 4, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(598, 575, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(599, 576, 21, 11, 4, 9, 5, 3, 4, 406, 50, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(600, 577, 23, 8, 5, 23, 3, 1, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(601, 578, 23, 8, 5, 23, 3, 1, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(602, 579, 23, 8, 5, 23, 3, 1, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(603, 580, 23, 8, 5, 23, 3, 1, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(604, 581, 23, 8, 5, 23, 5, 2, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(605, 582, 23, 8, 5, 23, 5, 2, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(606, 583, 23, 8, 5, 23, 5, 2, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(607, 584, 23, 8, 5, 23, 5, 2, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(608, 585, 23, 8, 5, 23, 10, 4, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(609, 586, 23, 8, 5, 23, 5, 2, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(610, 587, 23, 8, 5, 23, 5, 2, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(611, 588, 23, 8, 5, 23, 5, 2, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(612, 589, 23, 8, 5, 23, 10, 4, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(613, 590, 23, 8, 5, 23, 5, 2, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(614, 591, 23, 8, 5, 23, 5, 2, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(615, 592, 23, 8, 5, 23, 5, 2, 2, 417, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(616, 593, 12, 9, 4, 6, 5, 1, 1, 404, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(617, 594, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(618, 595, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(619, 596, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(620, 597, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(621, 598, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(622, 599, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(623, 600, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(624, 601, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(625, 602, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(626, 603, 23, 8, 5, 26, 5, 4, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(627, 604, 23, 8, 5, 26, 5, 4, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(628, 605, 23, 8, 5, 26, 5, 4, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(629, 606, 23, 8, 5, 26, 3, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(630, 607, 23, 8, 5, 26, 3, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(631, 608, 21, 11, 4, 7, 5, 1, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(632, 609, 21, 11, 4, 7, 5, 1, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(633, 610, 21, 11, 4, 7, 5, 1, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(634, 611, 16, 9, 3, 9, 3, 1, 3, 400, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(635, 612, 21, 11, 4, 7, 5, 1, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(636, 613, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(637, 614, 21, 11, 4, 7, 5, 1, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(638, 615, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(639, 616, 12, 9, 4, 6, 3, 1, 1, 404, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(640, 617, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(641, 618, 23, 8, 5, 26, 5, 4, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(642, 619, 23, 8, 5, 26, 5, 4, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(643, 620, 23, 8, 5, 26, 5, 4, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(644, 621, 23, 8, 5, 26, 5, 4, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(645, 622, 23, 8, 5, 26, 5, 4, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(646, 623, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(647, 624, 21, 11, 4, 7, 5, 1, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(648, 625, 21, 11, 4, 7, 5, 1, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(649, 626, 21, 11, 5, 7, 20, 1, 4, 411, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, 7, 'SI', NULL),
(650, 627, 23, 8, 7, 26, 20, 1, 2, 424, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 7, 'SI', NULL),
(651, 628, 21, 11, 4, 7, 5, 1, 4, 405, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(652, 629, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(653, 630, 23, 8, 7, 26, 20, 1, 2, 424, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 7, 'SI', NULL),
(654, 631, 21, 11, 5, 7, 5, 1, 4, 411, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(655, 632, 23, 8, 7, 26, 20, 2, 2, 424, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 7, 'SI', NULL),
(656, 633, 12, 9, 4, 6, 3, 1, 1, 404, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(657, 634, 16, 9, 7, 9, 15, 1, 3, 423, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(658, 635, 16, 9, 7, 9, 15, 1, 3, 423, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(659, 636, 16, 9, 7, 9, 15, 1, 3, 423, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(660, 637, 16, 9, 7, 9, 15, 1, 3, 423, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(661, 638, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(662, 639, 16, 9, 7, 9, 15, 1, 3, 423, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(663, 640, 16, 9, 7, 9, 15, 1, 3, 423, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(664, 641, 16, 9, 7, 9, 15, 1, 3, 423, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(665, 642, 16, 9, 7, 9, 15, 1, 3, 423, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(666, 643, 16, 9, 7, 9, 15, 1, 3, 423, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(667, 644, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(668, 645, 16, 9, 7, 9, 15, 1, 3, 423, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(669, 646, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(670, 647, 16, 9, 7, 9, 15, 1, 3, 423, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(671, 648, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(672, 649, 16, 9, 7, 9, 15, 1, 3, 423, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(673, 650, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(674, 651, 16, 9, 7, 9, 15, 1, 3, 423, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(675, 652, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(676, 653, 16, 9, 7, 9, 15, 1, 3, 423, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(677, 654, 16, 9, 7, 9, 15, 1, 3, 423, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(678, 655, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(679, 656, 16, 9, 7, 9, 15, 1, 3, 423, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(680, 657, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(681, 658, 16, 9, 7, 9, 15, 1, 3, 423, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(682, 659, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(683, 660, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, '', NULL),
(684, 661, 16, 9, 7, 9, 15, 1, 3, 423, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(685, 662, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(686, 663, 16, 9, 7, 9, 15, 1, 3, 423, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(687, 664, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(688, 665, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(689, 666, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(690, 667, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(691, 668, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(692, 669, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(693, 670, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(694, 671, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(695, 672, 21, 11, 5, 7, 5, 2, 4, 411, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(696, 673, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(697, 673, 23, 16, 5, 26, 20, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(698, 674, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(699, 675, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(700, 676, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(701, 677, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(702, 677, 23, 16, 5, 26, 20, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(703, 678, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, '', NULL),
(704, 679, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(705, 680, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(706, 681, 23, 8, 4, 29, 5, 1, 2, 409, 51, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 32.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(707, 682, 23, 8, 4, 29, 5, 1, 2, 409, 51, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 32.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(708, 683, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(709, 684, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(710, 685, 16, 9, 4, 9, 10, 2, 1, 407, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(711, 686, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(712, 687, 23, 8, 4, 29, 5, 1, 2, 409, 51, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 32.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(713, 688, 23, 8, 4, 29, 5, 1, 2, 409, 51, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 32.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(714, 689, 23, 8, 5, 29, 5, 1, 2, 420, 51, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(715, 690, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(716, 691, 12, 9, 5, 6, 5, 1, 1, 410, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(717, 692, 16, 9, 5, 9, 5, 1, 3, 415, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(718, 693, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(719, 694, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(720, 695, 21, 11, 5, 7, 5, 2, 4, 411, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(721, 696, 16, 9, 5, 9, 5, 1, 1, 415, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(722, 697, 21, 11, 5, 7, 5, 2, 4, 411, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(723, 698, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(724, 699, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(725, 700, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(726, 701, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(727, 702, 16, 9, 5, 9, 5, 1, 3, 415, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(728, 703, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(729, 704, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(730, 705, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(731, 706, 21, 11, 5, 7, 5, 1, 4, 411, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(732, 707, 16, 9, 5, 9, 5, 1, 3, 413, 52, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(733, 708, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 18.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(734, 709, 21, 11, 5, 9, 5, 2, 4, 412, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(735, 710, 16, 9, 5, 9, 5, 1, 1, 415, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(736, 711, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 18.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(737, 712, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(738, 713, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 30.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(739, 714, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 30.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(740, 715, 16, 9, 5, 9, 10, 1, 1, 414, 54, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(741, 716, 21, 11, 8, 26, 45, 1, 2, 425, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 250.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(742, 717, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(743, 718, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(744, 719, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(745, 720, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(746, 721, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(747, 722, 23, 8, 4, 29, 5, 1, 2, 409, 51, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 38.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(748, 723, 23, 8, 4, 29, 5, 1, 2, 409, 51, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 38.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(749, 724, 23, 8, 5, 29, 5, 1, 2, 420, 51, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(750, 725, 23, 8, 5, 29, 5, 1, 2, 420, 51, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(751, 726, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(752, 727, 21, 11, 5, 7, 5, 2, 4, 411, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(753, 728, 21, 11, 5, 7, 5, 2, 4, 411, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(754, 729, 23, 8, 4, 29, 5, 1, 2, 409, 51, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 48.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(755, 730, 23, 8, 4, 29, 5, 1, 2, 409, 51, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 48.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(756, 731, 23, 8, 4, 29, 5, 1, 2, 409, 51, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 38.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(757, 732, 23, 8, 4, 29, 5, 1, 2, 409, 51, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 38.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(758, 733, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(759, 734, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(760, 735, 23, 8, 4, 29, 5, 1, 2, 409, 51, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 48.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(761, 736, 23, 8, 4, 29, 5, 1, 2, 409, 51, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 48.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(762, 737, 23, 8, 4, 29, 5, 1, 2, 409, 51, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 38.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(763, 738, 23, 8, 4, 29, 5, 1, 2, 409, 51, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 38.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(764, 739, 16, 9, 5, 9, 5, 1, 3, 415, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(765, 740, 16, 9, 5, 9, 5, 1, 3, 415, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(766, 741, 16, 9, 5, 9, 5, 1, 3, 415, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(767, 742, 16, 9, 5, 9, 5, 1, 3, 415, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(768, 743, 21, 11, 5, 7, 5, 1, 4, 411, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(769, 744, 21, 11, 5, 7, 5, 1, 4, 411, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(770, 745, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(771, 746, 16, 9, 5, 9, 5, 1, 3, 415, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(772, 747, 21, 11, 5, 7, 5, 1, 4, 411, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(773, 748, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(774, 749, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(775, 750, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(776, 751, 21, 9, 5, 10, 5, 1, 4, 416, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(777, 752, 12, 9, 5, 6, 5, 1, 1, 410, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(778, 753, 16, 9, 5, 9, 5, 1, 3, 415, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(779, 754, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 30.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(780, 755, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 30.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(781, 756, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(782, 757, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(783, 758, 16, 9, 5, 9, 5, 1, 3, 415, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(784, 759, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(785, 760, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 60.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(786, 761, 23, 8, 5, 26, 5, 2, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(787, 762, 16, 9, 5, 9, 5, 1, 3, 415, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(788, 763, 23, 8, 5, 26, 5, 4, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(789, 764, 23, 8, 5, 26, 15, 14, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 56.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(790, 765, 23, 8, 5, 26, 15, 14, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 56.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(791, 766, 16, 9, 5, 9, 5, 1, 3, 415, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(792, 767, 16, 9, 5, 9, 5, 1, 3, 415, 55, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(793, 768, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(794, 769, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(795, 770, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(796, 771, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(797, 772, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(798, 773, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(799, 774, 23, 8, 5, 26, 5, 1, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(800, 775, 23, 8, 5, 26, 15, 12, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 48.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(801, 776, 23, 8, 5, 26, 15, 12, 2, 419, 49, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 48.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'SI', NULL),
(802, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(803, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(804, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(805, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(806, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL);
INSERT INTO `mec_met` (`id_mec_met`, `id_mecanismos`, `id_metodos`, `id_tareas`, `id_frecuencias`, `id_aplicacion`, `minutos_ejecucion`, `puntos`, `id_unidad_cant`, `id_simbologia`, `cod_lubricante`, `observaciones`, `ultima_fecha_ejec`, `proxima_fecha_ejec`, `horas_acum_ult_prog`, `horas_acum_prox_prog`, `indnivel`, `indnivel_Diametro`, `indnivel_Longitud`, `tuboventeo`, `valvuladrenaje`, `rotulolubaceite`, `indtemp`, `valvulatomamuestra`, `valvulafiltracionaceite`, `grasera`, `tipograsera`, `protectorplastico`, `rotulolubgrasa`, `tapondrenaje`, `cantidad`, `fecha_registro`, `id_usuario`, `id_migracion`, `dias_ult`, `dias_prox`, `id_simbologia2`, `rotulo`, `id_tareas_alto_riesgo`, `ejecutar_en_parada`, `id_procedimiento`) VALUES
(807, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(808, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(809, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(810, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(811, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(812, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(813, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(814, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(815, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(816, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(817, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(818, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(819, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(820, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(821, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(822, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(823, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(824, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(825, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(826, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(827, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(828, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(829, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(830, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(831, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(832, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(833, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(834, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(835, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(836, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(837, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `metodos`
--

CREATE TABLE `metodos` (
  `id_metodos` int NOT NULL,
  `tipo` varchar(11) NOT NULL,
  `mostrarencarta` tinyint NOT NULL COMMENT 'Define si muestra o no una carta',
  `descripcion` varchar(100) NOT NULL,
  `activo` tinyint NOT NULL DEFAULT '1',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `metodos`
--

INSERT INTO `metodos` (`id_metodos`, `tipo`, `mostrarencarta`, `descripcion`, `activo`, `fecha_registro`, `id_usuario`) VALUES
(12, 'Preventivo', 1, 'Circulacion', 1, '2017-07-28 17:09:38', 2),
(13, 'Preventivo', 1, 'Gota a gota', 1, '2017-07-28 17:09:38', 2),
(15, 'Preventivo', 1, 'Inmersion', 1, '2017-07-28 17:09:38', 2),
(16, 'Preventivo', 1, 'Salpique', 1, '2017-07-28 17:09:38', 2),
(17, 'Preventivo', 1, 'Salpique y circulacion', 1, '2017-07-28 17:09:38', 2),
(18, 'Preventivo', 1, 'Sellado', 1, '2017-07-01 12:00:00', 2),
(20, 'Preventivo', 1, 'Spray', 1, '2017-08-04 12:00:00', 2),
(21, 'Preventivo', 1, 'A perdida', 1, '2017-08-04 12:00:00', 2),
(22, 'Preventivo', 1, 'Grasa empacada', 1, '2017-08-04 12:00:00', 2),
(23, 'Preventivo', 1, 'Grasera', 1, '2017-08-04 12:00:00', 2),
(24, 'Preventivo', 1, 'Vaso de lubricacion', 1, '2018-04-22 19:19:51', 2),
(25, 'Predictivo', 1, 'Sin lubricacion', 1, '2018-04-22 19:45:56', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ot`
--

CREATE TABLE `ot` (
  `id_ot` int NOT NULL,
  `id_planta` int NOT NULL,
  `fecha_inicial` date DEFAULT NULL,
  `fecha_final` date DEFAULT NULL,
  `fecha_cierre` date NOT NULL,
  `observacion_inicial` varchar(255) DEFAULT NULL,
  `observacion_final` varchar(255) DEFAULT NULL,
  `id_usuario_incial` int DEFAULT NULL,
  `id_usuario_final` int NOT NULL,
  `fecha_registro_inical` date DEFAULT NULL,
  `fecha_registro_final` date DEFAULT NULL,
  `estado` tinyint DEFAULT NULL,
  `tipo` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ot_detalle`
--

CREATE TABLE `ot_detalle` (
  `id_detalle` int NOT NULL,
  `id_ot` int DEFAULT NULL,
  `id_mecanismos` int DEFAULT NULL,
  `id_metodos` int DEFAULT NULL,
  `id_tareas` int DEFAULT NULL,
  `id_lubricante` int DEFAULT NULL,
  `id_frecuencias` int DEFAULT NULL,
  `codunidad_frec` int NOT NULL,
  `puntos` int DEFAULT NULL,
  `cantidad` int DEFAULT NULL,
  `codunidad_cant` int DEFAULT NULL,
  `cantidad_real` int DEFAULT NULL,
  `codunidad_cant_real` int DEFAULT NULL,
  `fecha_prog` date DEFAULT NULL,
  `fecha_real` date DEFAULT NULL,
  `ejecutado` tinyint DEFAULT NULL,
  `observaciones_prog` varchar(255) DEFAULT NULL,
  `observaciones_ejec` varchar(255) DEFAULT NULL,
  `minutos_ejec_prog` int NOT NULL,
  `minutos_ejec_real` int NOT NULL,
  `editado` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COMMENT='Guarda  el detalle de cada orden de trabajo ot';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `parametros`
--

CREATE TABLE `parametros` (
  `id_parametro` int NOT NULL,
  `empresa` varchar(255) DEFAULT NULL,
  `ruta` varchar(255) NOT NULL,
  `lubrimaq` tinyint DEFAULT '0',
  `activo` tinyint DEFAULT '0',
  `rutas_dependencia` tinyint DEFAULT '0'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `parametros`
--

INSERT INTO `parametros` (`id_parametro`, `empresa`, `ruta`, `lubrimaq`, `activo`, `rutas_dependencia`) VALUES
(1, 'PAPELSA', 'ingenlub_cartas_papelsa', 0, 1, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `plantas`
--

CREATE TABLE `plantas` (
  `id_planta` int NOT NULL,
  `descripcion` varchar(100) NOT NULL,
  `codigo_empresa` varchar(4) DEFAULT NULL,
  `consecutivo` int DEFAULT '0',
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL,
  `ubicacion` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `plantas`
--

INSERT INTO `plantas` (`id_planta`, `descripcion`, `codigo_empresa`, `consecutivo`, `activo`, `fecha_registro`, `id_usuario`, `ubicacion`) VALUES
(1, 'BARBOSA', '0', 0, 1, '2023-07-14 05:13:52', 0, 'BARBOSA');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `procedimientos`
--

CREATE TABLE `procedimientos` (
  `id_procedimiento` int NOT NULL,
  `descripcion` varchar(255) NOT NULL,
  `codigo_procedimiento` varchar(255) DEFAULT NULL,
  `archivo` varchar(255) DEFAULT NULL,
  `activo` tinyint NOT NULL DEFAULT '1' COMMENT 'Indica si fue eliminado por e usuario',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `procedimientos_tareas`
--

CREATE TABLE `procedimientos_tareas` (
  `id_procedimientos_tareas` int NOT NULL,
  `id_tareas` int NOT NULL,
  `descripcion` varchar(100) NOT NULL,
  `orden` int NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rutas`
--

CREATE TABLE `rutas` (
  `id_rutas` int NOT NULL,
  `codigo_ruta` varchar(255) NOT NULL,
  `descripcion` varchar(255) NOT NULL,
  `activo` tinyint NOT NULL DEFAULT '1' COMMENT 'Indica si fue eliminado por e usuario',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `rutas`
--

INSERT INTO `rutas` (`id_rutas`, `codigo_ruta`, `descripcion`, `activo`, `fecha_registro`, `id_usuario`) VALUES
(7, 'NA', 'NA', 1, '2023-07-31 23:30:44', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rutas_componentes`
--

CREATE TABLE `rutas_componentes` (
  `id_rc` int NOT NULL,
  `id_rutas` int NOT NULL,
  `id_componentes` int NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `secciones`
--

CREATE TABLE `secciones` (
  `id_secciones` int NOT NULL,
  `id_planta` int NOT NULL,
  `descripcion` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_spanish_ci NOT NULL,
  `codigo_empresa` varchar(10) DEFAULT NULL,
  `consecutivo` int DEFAULT '0',
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `secciones`
--

INSERT INTO `secciones` (`id_secciones`, `id_planta`, `descripcion`, `codigo_empresa`, `consecutivo`, `activo`, `fecha_registro`, `id_usuario`) VALUES
(1, 1, 'IMPRESORA FLEXO FOLDER GLUER', NULL, 1, 1, '2023-07-14 05:13:52', 0),
(3, 1, 'CORRUGADOR', NULL, 1, 1, '2025-01-23 20:38:16', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `simbologia`
--

CREATE TABLE `simbologia` (
  `id_simbologia` int NOT NULL,
  `id_frecuencia` int NOT NULL,
  `id_aplicacion` int NOT NULL,
  `id_lubricante` int NOT NULL,
  `descripcion` varchar(100) NOT NULL,
  `ruta` varchar(100) NOT NULL,
  `categoria` varchar(4) NOT NULL,
  `clase` varchar(10) NOT NULL,
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COMMENT='tabla que contiene datos para el manejo de la simbología';

--
-- Volcado de datos para la tabla `simbologia`
--

INSERT INTO `simbologia` (`id_simbologia`, `id_frecuencia`, `id_aplicacion`, `id_lubricante`, `descripcion`, `ruta`, `categoria`, `clase`, `fecha_registro`, `id_usuario`, `activo`) VALUES
(397, 3, 6, 43, 'Semanal_Amarillo_VERDE CLARO_Circulo_ROJO_ISO 68.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(398, 3, 9, 44, 'Semanal_Amarillo_ROJO_Circulo_GRIS OSCURO_ISO 320.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(399, 3, 9, 53, 'Semanal_Amarillo_ROJO_Circulo_NEGRO_ISO 150.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(400, 3, 9, 55, 'Semanal_Amarillo_ROJO_Circulo_GRIS OSCURO_ISO 320.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(401, 3, 10, 42, 'Semanal_Amarillo_MORADO OSCURO_Circulo_VERDE CLARO_ISO 46.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(402, 3, 26, 49, 'Semanal_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(403, 3, 31, 46, 'Semanal_Amarillo_ROJO_Circulo_GRIS CLARO_SAE 80W-90.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(404, 4, 6, 43, 'Quincenal_Amarillo_VERDE CLARO_Circulo_ROJO_ISO 68.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(405, 4, 7, 47, 'Quincenal_Amarillo_NEGRO_Circulo_MARRON_ISO 22.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(406, 4, 9, 50, 'Quincenal_Azul_ROJO_Circulo_AMARILLO_ISO 10000.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(407, 4, 9, 55, 'Quincenal_Amarillo_ROJO_Circulo_GRIS OSCURO_ISO 320.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(408, 4, 10, 43, 'Quincenal_Amarillo_MORADO OSCURO_Circulo_ROJO_ISO 68.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(409, 4, 29, 51, 'Quincenal_Azul_NEGRO_Cuadrado_AZUL OSCURO_ISO 220.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(410, 5, 6, 43, 'Mensual_Amarillo_VERDE CLARO_Circulo_ROJO_ISO 68.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(411, 5, 7, 47, 'Mensual_Amarillo_NEGRO_Circulo_MARRON_ISO 22.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(412, 5, 9, 47, 'Mensual_Amarillo_ROJO_Circulo_MARRON_ISO 22.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(413, 5, 9, 52, 'Mensual_Amarillo_ROJO_Circulo_VERDE OSCURO_ISO 460.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(414, 5, 9, 54, 'Mensual_Amarillo_ROJO_Circulo_AZUL OSCURO_ISO 220.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(415, 5, 9, 55, 'Mensual_Amarillo_ROJO_Circulo_GRIS OSCURO_ISO 320.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(416, 5, 10, 43, 'Mensual_Amarillo_MORADO OSCURO_Circulo_ROJO_ISO 68.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(417, 5, 23, 48, 'Mensual_Amarillo_VERDE OSCURO_Cuadrado_BLANCO_NLGI 2.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(418, 5, 26, 45, 'Mensual_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(419, 5, 26, 49, 'Mensual_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(420, 5, 29, 51, 'Mensual_Azul_NEGRO_Cuadrado_AZUL OSCURO_ISO 220.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(421, 6, 26, 49, 'Bimestral_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(422, 7, 9, 44, 'Trimestral_Amarillo_ROJO_Circulo_GRIS OSCURO_ISO 320.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(423, 7, 9, 55, 'Trimestral_Amarillo_ROJO_Circulo_GRIS OSCURO_ISO 320.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(424, 7, 26, 49, 'Trimestral_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(425, 8, 26, 49, 'Semestral_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(426, 9, 23, 48, 'Anual_Amarillo_VERDE OSCURO_Cuadrado_BLANCO_NLGI 2.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(427, 11, 26, 45, 'Predictiva_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(428, 11, 26, 49, 'Predictiva_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1),
(429, 12, 9, 55, 'Diario_Amarillo_ROJO_Circulo_GRIS OSCURO_ISO 320.png', 'PAPELSA/imagenes/rotulos/', '', '', '2025-01-27 20:02:03', 2, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tareas`
--

CREATE TABLE `tareas` (
  `id_tareas` int NOT NULL,
  `descripcion` varchar(30) NOT NULL,
  `activo` tinyint NOT NULL DEFAULT '1' COMMENT 'Indica si fue eliminado por e usuario',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `tareas`
--

INSERT INTO `tareas` (`id_tareas`, `descripcion`, `activo`, `fecha_registro`, `id_usuario`) VALUES
(4, 'Aplicar aceite', 1, '2017-07-28 00:52:26', 2),
(5, 'Cambiar aceite', 1, '2017-07-28 00:52:39', 2),
(8, 'Reengrasar', 1, '2017-08-04 20:07:17', 2),
(9, 'Revisar nivel', 1, '2017-07-28 00:53:53', 2),
(10, 'Tomar muestra', 1, '2017-07-28 00:54:26', 2),
(11, 'Aplicar lubricante', 1, '2017-08-04 20:08:06', 2),
(12, 'Cambiar grasa', 1, '2017-08-14 12:00:00', 2),
(13, 'Aplicar grasa', 1, '2017-08-14 12:00:00', 2),
(14, 'Chequear Nivel (Operacion)', 1, '2017-09-01 23:33:33', 3),
(15, 'Revisar estado del aceite', 1, '2018-02-10 18:56:47', 3),
(16, 'Inspeccionar punto aplicacion', 1, '2025-01-22 14:58:59', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tareas_alto_riesgo`
--

CREATE TABLE `tareas_alto_riesgo` (
  `id_tareas_alto_riesgo` int NOT NULL,
  `codigo_tarea` varchar(255) NOT NULL,
  `descripcion` varchar(255) NOT NULL,
  `activo` tinyint NOT NULL DEFAULT '1' COMMENT 'Indica si fue eliminado por e usuario',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `tareas_alto_riesgo`
--

INSERT INTO `tareas_alto_riesgo` (`id_tareas_alto_riesgo`, `codigo_tarea`, `descripcion`, `activo`, `fecha_registro`, `id_usuario`) VALUES
(5, 'NA', 'NA', 1, '2023-07-31 23:30:00', 2),
(6, 'EP', 'ENERGIAS PELIGROSAS', 1, '2023-08-01 01:02:37', 2),
(7, '7', 'ALTURAS Y ENERGIAS PELIGROSAS', 1, '2025-01-27 19:57:24', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipo_usuario`
--

CREATE TABLE `tipo_usuario` (
  `id_tipo_usuario` int NOT NULL,
  `descripcion` varchar(120) NOT NULL,
  `activo` int NOT NULL DEFAULT '1',
  `fecharegistro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `tipo_usuario`
--

INSERT INTO `tipo_usuario` (`id_tipo_usuario`, `descripcion`, `activo`, `fecharegistro`, `id_usuario`) VALUES
(0, 'Usuario Final', 1, '2018-06-06 00:55:01', 0),
(1, 'Propietario', 1, '2018-06-06 00:55:01', 0),
(2, 'Administrador', 1, '2018-06-06 00:55:01', 0),
(3, 'Consulta', 1, '2018-06-06 00:55:01', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tpm_paginacion_carta`
--

CREATE TABLE `tpm_paginacion_carta` (
  `id_usuario` int NOT NULL DEFAULT '0',
  `id_equipos` int NOT NULL DEFAULT '0',
  `pagina` int NOT NULL DEFAULT '0'
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `unidades`
--

CREATE TABLE `unidades` (
  `id_unidades` int NOT NULL,
  `descripcion` varchar(15) NOT NULL,
  `abreviatura` varchar(10) NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `unidades`
--

INSERT INTO `unidades` (`id_unidades`, `descripcion`, `abreviatura`, `activo`, `fecha_registro`, `id_usuario`) VALUES
(1, 'Galones', 'Gal', 1, '2017-07-28 02:04:57', 2),
(2, 'Gramos', 'Gr', 1, '2017-07-28 02:05:13', 2),
(3, 'Litros', 'Lt', 1, '2017-08-05 19:19:14', 2),
(4, 'Mililitro', 'Ml', 1, '2017-08-05 12:00:00', 2),
(5, 'Dias', 'Dias', 1, '2017-08-05 12:00:00', 2),
(6, 'Horas', 'Horas', 1, '2017-08-05 12:00:00', 2),
(7, 'Predictiva', 'Predic.', 1, '2017-08-23 12:00:00', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `upload_file`
--

CREATE TABLE `upload_file` (
  `id_upload_file` int NOT NULL,
  `FILE` varchar(250) DEFAULT NULL,
  `TRANSFERIR` int DEFAULT '0',
  `INVALIDAR` int DEFAULT NULL,
  `DATOSVALIDOOS` int DEFAULT '0',
  `DATOSINVALIDOS` int DEFAULT '0',
  `ESTADO` varchar(250) DEFAULT 'A' COMMENT 'A',
  `CREADO` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `upload_file`
--

INSERT INTO `upload_file` (`id_upload_file`, `FILE`, `TRANSFERIR`, `INVALIDAR`, `DATOSVALIDOOS`, `DATOSINVALIDOS`, `ESTADO`, `CREADO`) VALUES
(2, 'PLANTILLA_CARGUE (16).csv', 120, NULL, 120, 0, 'A', '2023-07-18 04:56:14'),
(3, 'PLANTILLA_CARGUE (16).csv', 2, NULL, 2, 0, 'A', '2023-07-18 17:26:12'),
(4, 'Plantilla cargue.csv', 330, NULL, 330, 0, 'A', '2025-01-23 20:34:23'),
(5, 'Plantilla cargue.csv', 330, NULL, 330, 0, 'A', '2025-01-23 20:38:18');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int NOT NULL,
  `id_facebook` varchar(100) CHARACTER SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
  `tipo_usuario` int NOT NULL DEFAULT '1',
  `email` varchar(200) CHARACTER SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
  `nombres` varchar(200) CHARACTER SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
  `apellidos` varchar(200) CHARACTER SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
  `tipo_documento` int DEFAULT NULL,
  `numero_documento` varchar(20) CHARACTER SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
  `telefono` varchar(20) CHARACTER SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
  `pass` varchar(100) CHARACTER SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
  `fecha_registro` date DEFAULT NULL,
  `pais` int DEFAULT NULL,
  `ciudad` int DEFAULT NULL,
  `activo` int DEFAULT '1',
  `foto` int DEFAULT '0' COMMENT '1: Foto Local, 2: Foto Face, 0: Sin Foto',
  `fecha_recordar` datetime NOT NULL COMMENT 'fecha en la que solicito reseteo de contraseña',
  `codigo_reseteo` varchar(100) CHARACTER SET latin1 COLLATE latin1_spanish_ci NOT NULL COMMENT 'Código único generado para el reseteo de la contraseña.',
  `duenocliente` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `id_facebook`, `tipo_usuario`, `email`, `nombres`, `apellidos`, `tipo_documento`, `numero_documento`, `telefono`, `pass`, `fecha_registro`, `pais`, `ciudad`, `activo`, `foto`, `fecha_recordar`, `codigo_reseteo`, `duenocliente`) VALUES
(1, NULL, 1, 'amartinezgomez@hotmail.com', 'Agustin', 'Martinez Gomez', 1, '91257236', '0', 'e10adc3949ba59abbe56e057f20f883e', '0000-00-00', 0, 0, 1, 0, '0000-00-00 00:00:00', '', 1),
(2, NULL, 2, 'confiabilidad1@ingenierosdelubricacion.com', 'Nueva', 'Empresa', 1, '0', '0', 'e10adc3949ba59abbe56e057f20f883e', '0000-00-00', 0, 0, 1, 0, '0000-00-00 00:00:00', '', 1),
(3, NULL, 3, 'roger.beltran@papelsa.com', 'Roger', 'Beltran', NULL, '11111', NULL, 'e10adc3949ba59abbe56e057f20f883e', NULL, NULL, NULL, 1, 0, '0000-00-00 00:00:00', '', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios_parametros`
--

CREATE TABLE `usuarios_parametros` (
  `id_parametro` int DEFAULT NULL,
  `id_usuario` int DEFAULT NULL,
  `lubrimaq` int DEFAULT NULL,
  `duenocliente` int DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `usuarios_parametros`
--

INSERT INTO `usuarios_parametros` (`id_parametro`, `id_usuario`, `lubrimaq`, `duenocliente`) VALUES
(1, 3, 1, 0);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `aplicaciones_lub`
--
ALTER TABLE `aplicaciones_lub`
  ADD PRIMARY KEY (`id_aplicacion`),
  ADD KEY `color` (`id_colores`);

--
-- Indices de la tabla `clasificaciones`
--
ALTER TABLE `clasificaciones`
  ADD PRIMARY KEY (`id_clasificaciones`),
  ADD KEY `color` (`id_colores`);

--
-- Indices de la tabla `colores`
--
ALTER TABLE `colores`
  ADD PRIMARY KEY (`id_colores`);

--
-- Indices de la tabla `componentes`
--
ALTER TABLE `componentes`
  ADD PRIMARY KEY (`id_componentes`),
  ADD KEY `equipo` (`id_equipos`);

--
-- Indices de la tabla `empresas`
--
ALTER TABLE `empresas`
  ADD PRIMARY KEY (`id_empresa`);

--
-- Indices de la tabla `equipos`
--
ALTER TABLE `equipos`
  ADD PRIMARY KEY (`id_equipos`),
  ADD KEY `seccion` (`id_secciones`);

--
-- Indices de la tabla `equipos_imagen`
--
ALTER TABLE `equipos_imagen`
  ADD PRIMARY KEY (`id_equipo_imagen`),
  ADD KEY `equipo` (`id_equipos`);

--
-- Indices de la tabla `frecuencias`
--
ALTER TABLE `frecuencias`
  ADD PRIMARY KEY (`id_frecuencias`),
  ADD KEY `unidad` (`id_unidad`);

--
-- Indices de la tabla `lubricantes`
--
ALTER TABLE `lubricantes`
  ADD PRIMARY KEY (`id_lubricantes`),
  ADD KEY `clasificacion` (`cod_clasificacion`);

--
-- Indices de la tabla `mecanismos`
--
ALTER TABLE `mecanismos`
  ADD PRIMARY KEY (`id_mecanismos`),
  ADD KEY `Componente` (`id_componente`);

--
-- Indices de la tabla `mec_met`
--
ALTER TABLE `mec_met`
  ADD PRIMARY KEY (`id_mec_met`),
  ADD KEY `mec_met_ibfk_1` (`id_mecanismos`),
  ADD KEY `metodo` (`id_metodos`),
  ADD KEY `tarea` (`id_tareas`),
  ADD KEY `frecuencia` (`id_frecuencias`),
  ADD KEY `aplicacion` (`id_aplicacion`),
  ADD KEY `unidad` (`id_unidad_cant`),
  ADD KEY `lubricante` (`cod_lubricante`),
  ADD KEY `simbologia` (`id_simbologia`);

--
-- Indices de la tabla `metodos`
--
ALTER TABLE `metodos`
  ADD UNIQUE KEY `id_metodos` (`id_metodos`);

--
-- Indices de la tabla `ot`
--
ALTER TABLE `ot`
  ADD PRIMARY KEY (`id_ot`);

--
-- Indices de la tabla `ot_detalle`
--
ALTER TABLE `ot_detalle`
  ADD PRIMARY KEY (`id_detalle`),
  ADD KEY `ot` (`id_ot`),
  ADD KEY `mecanismo` (`id_mecanismos`),
  ADD KEY `metodo` (`id_metodos`),
  ADD KEY `tarea` (`id_tareas`),
  ADD KEY `lubricante` (`id_lubricante`),
  ADD KEY `frecuencia` (`id_frecuencias`),
  ADD KEY `unidad_frec` (`codunidad_frec`),
  ADD KEY `unidad_cant` (`codunidad_cant`),
  ADD KEY `unidad_cant_real` (`codunidad_cant_real`);

--
-- Indices de la tabla `parametros`
--
ALTER TABLE `parametros`
  ADD PRIMARY KEY (`id_parametro`);

--
-- Indices de la tabla `plantas`
--
ALTER TABLE `plantas`
  ADD PRIMARY KEY (`id_planta`);

--
-- Indices de la tabla `procedimientos`
--
ALTER TABLE `procedimientos`
  ADD PRIMARY KEY (`id_procedimiento`);

--
-- Indices de la tabla `procedimientos_tareas`
--
ALTER TABLE `procedimientos_tareas`
  ADD PRIMARY KEY (`id_procedimientos_tareas`),
  ADD KEY `tarea` (`id_tareas`);

--
-- Indices de la tabla `rutas`
--
ALTER TABLE `rutas`
  ADD PRIMARY KEY (`id_rutas`);

--
-- Indices de la tabla `rutas_componentes`
--
ALTER TABLE `rutas_componentes`
  ADD PRIMARY KEY (`id_rc`);

--
-- Indices de la tabla `secciones`
--
ALTER TABLE `secciones`
  ADD PRIMARY KEY (`id_secciones`),
  ADD KEY `planta` (`id_planta`);

--
-- Indices de la tabla `simbologia`
--
ALTER TABLE `simbologia`
  ADD PRIMARY KEY (`id_simbologia`),
  ADD KEY `frecuencia` (`id_frecuencia`),
  ADD KEY `aplicacion` (`id_aplicacion`),
  ADD KEY `clasificacion` (`id_lubricante`);

--
-- Indices de la tabla `tareas`
--
ALTER TABLE `tareas`
  ADD PRIMARY KEY (`id_tareas`);

--
-- Indices de la tabla `tareas_alto_riesgo`
--
ALTER TABLE `tareas_alto_riesgo`
  ADD PRIMARY KEY (`id_tareas_alto_riesgo`);

--
-- Indices de la tabla `tipo_usuario`
--
ALTER TABLE `tipo_usuario`
  ADD PRIMARY KEY (`id_tipo_usuario`);

--
-- Indices de la tabla `unidades`
--
ALTER TABLE `unidades`
  ADD PRIMARY KEY (`id_unidades`);

--
-- Indices de la tabla `upload_file`
--
ALTER TABLE `upload_file`
  ADD PRIMARY KEY (`id_upload_file`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `aplicaciones_lub`
--
ALTER TABLE `aplicaciones_lub`
  MODIFY `id_aplicacion` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT de la tabla `clasificaciones`
--
ALTER TABLE `clasificaciones`
  MODIFY `id_clasificaciones` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT de la tabla `colores`
--
ALTER TABLE `colores`
  MODIFY `id_colores` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT de la tabla `componentes`
--
ALTER TABLE `componentes`
  MODIFY `id_componentes` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=347;

--
-- AUTO_INCREMENT de la tabla `empresas`
--
ALTER TABLE `empresas`
  MODIFY `id_empresa` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `equipos`
--
ALTER TABLE `equipos`
  MODIFY `id_equipos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT de la tabla `equipos_imagen`
--
ALTER TABLE `equipos_imagen`
  MODIFY `id_equipo_imagen` int NOT NULL AUTO_INCREMENT COMMENT 'codigo imagen', AUTO_INCREMENT=573;

--
-- AUTO_INCREMENT de la tabla `frecuencias`
--
ALTER TABLE `frecuencias`
  MODIFY `id_frecuencias` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `lubricantes`
--
ALTER TABLE `lubricantes`
  MODIFY `id_lubricantes` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=56;

--
-- AUTO_INCREMENT de la tabla `mecanismos`
--
ALTER TABLE `mecanismos`
  MODIFY `id_mecanismos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=777;

--
-- AUTO_INCREMENT de la tabla `mec_met`
--
ALTER TABLE `mec_met`
  MODIFY `id_mec_met` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=838;

--
-- AUTO_INCREMENT de la tabla `metodos`
--
ALTER TABLE `metodos`
  MODIFY `id_metodos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT de la tabla `ot`
--
ALTER TABLE `ot`
  MODIFY `id_ot` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `ot_detalle`
--
ALTER TABLE `ot_detalle`
  MODIFY `id_detalle` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `parametros`
--
ALTER TABLE `parametros`
  MODIFY `id_parametro` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `plantas`
--
ALTER TABLE `plantas`
  MODIFY `id_planta` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `procedimientos`
--
ALTER TABLE `procedimientos`
  MODIFY `id_procedimiento` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `procedimientos_tareas`
--
ALTER TABLE `procedimientos_tareas`
  MODIFY `id_procedimientos_tareas` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `rutas`
--
ALTER TABLE `rutas`
  MODIFY `id_rutas` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `rutas_componentes`
--
ALTER TABLE `rutas_componentes`
  MODIFY `id_rc` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `secciones`
--
ALTER TABLE `secciones`
  MODIFY `id_secciones` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `simbologia`
--
ALTER TABLE `simbologia`
  MODIFY `id_simbologia` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=430;

--
-- AUTO_INCREMENT de la tabla `tareas`
--
ALTER TABLE `tareas`
  MODIFY `id_tareas` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `tareas_alto_riesgo`
--
ALTER TABLE `tareas_alto_riesgo`
  MODIFY `id_tareas_alto_riesgo` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `unidades`
--
ALTER TABLE `unidades`
  MODIFY `id_unidades` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `upload_file`
--
ALTER TABLE `upload_file`
  MODIFY `id_upload_file` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
