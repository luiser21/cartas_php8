-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 03-02-2025 a las 21:51:31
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
-- Base de datos: `ingenlub_cartas_baxter`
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
(29, 'Grasa', 'OLEATO DE CALCIO', 8, '2017-07-28 20:36:02', 2, 1),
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
(9, 'ISO 46', 'ISO 46', 14, 1, '2017-07-28 03:09:15', 2),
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
(20, 'NLGI 1', 'NLGI 1', 6, 1, '2018-05-04 18:03:25', 2);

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
(10, 'VERDE CLARO', '#00ff80', 1, '2017-07-28 20:06:33', 2),
(11, 'BLANCO', '#ffffff', 1, '2018-04-14 00:59:33', 2),
(12, 'ROSADO', '#ff80c0', 1, '2017-07-28 20:11:13', 2),
(13, 'GRIS CLARO', '#c0c0c0', 1, '2017-07-28 20:07:28', 2),
(14, 'AZUL CLARO', '#b3b3ff', 1, '2018-04-14 01:01:58', 2),
(15, 'SIN COLOR', '', 1, '2017-07-28 03:09:43', 2),
(16, 'MORADO OSCURO', '#800080', 1, '0000-00-00 00:00:00', 2),
(17, 'VERDE OSCURO', '#008000', 1, '0000-00-00 00:00:00', 2),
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
(63, 15, 'SISTEMA DESPLAZAMIENTO', '2071815', 1, NULL, 0, 1, '2024-02-14 19:51:33', 0),
(64, 15, 'UNIDAD DE ACEITE DEL DADO', '2071815', 2, '0', 0, 1, '2024-02-14 19:51:33', 0),
(65, 16, 'EJES EMBOBINADO', '2071815', 1, NULL, 0, 1, '2024-02-14 19:51:33', 0),
(66, 16, 'SISTEMA MOVIMIENTO LATERAL DEL CARRO', '2071815', 2, NULL, 0, 1, '2024-02-14 19:51:33', 0),
(67, 16, 'RODILLOS GUIAS DE TENSION', '2071815', 3, NULL, 0, 1, '2024-02-14 19:51:33', 0),
(68, 16, 'ACUMULADOR PARA CICLOS DE BRAZO CUCHILLA', '2071815', 4, NULL, 0, 1, '2024-02-14 19:51:33', 0),
(69, 16, 'RODILLO LAYON', '2071815', 5, NULL, 0, 1, '2024-02-14 19:51:33', 0),
(70, 16, 'EJE DE TORSION', '2071815', 6, NULL, 0, 1, '2024-02-14 19:51:33', 0),
(71, 16, 'EJE DE DESPLAZAMIENTO', '2071815', 7, NULL, 0, 1, '2024-02-14 19:51:33', 0),
(72, 16, 'RODILLO INTERMEDIO CON DESPLAZAMIENTO', '2071815', 8, NULL, 0, 1, '2024-02-14 19:51:33', 0),
(73, 16, 'RODILLO CROMADO', '2071815', 9, NULL, 0, 1, '2024-02-14 19:51:33', 0),
(74, 16, 'RODILLO DE ARCO', '2071815', 10, NULL, 0, 1, '2024-02-14 19:51:33', 0),
(75, 16, 'SISTEMA DE CORTE', '2071815', 11, NULL, 0, 1, '2024-02-14 19:51:33', 0),
(76, 17, 'TRANSMISION', '2071815', 1, NULL, 0, 1, '2024-02-14 19:51:33', 0),
(77, 18, 'UNIDAD HIDRAULICA', '2071815', 1, NULL, 0, 1, '2024-02-14 19:51:33', 0),
(78, 19, 'TRANSMISION', '2071815', 1, NULL, 0, 1, '2024-02-14 19:51:33', 0),
(79, 19, 'RODILLO SUPERIOR', '2071815', 2, NULL, 0, 1, '2024-02-14 19:51:33', 0),
(80, 19, 'RODILLO INFERIOR', '2071815', 3, NULL, 0, 1, '2024-02-14 19:51:33', 0),
(81, 19, 'SISTEMA DE PROTECCION', '2071815', 4, NULL, 0, 1, '2024-02-14 19:51:33', 0),
(82, 19, 'RODILLO GUIA SALIDA', '2071815', 5, NULL, 0, 1, '2024-02-14 19:51:33', 0),
(83, 19, 'ACOPLAMIENTO UNIDAD', '2071815', 6, NULL, 0, 1, '2024-02-14 19:51:33', 0),
(84, 20, 'ACEITE TERMICO', '2071815', 1, NULL, 0, 1, '2024-02-14 19:51:33', 0),
(85, 20, 'BOMBA', '2071815', 2, NULL, 0, 1, '2024-02-14 19:51:33', 0),
(86, 21, 'RODILLO SUPERIOR', '2071815', 1, NULL, 0, 1, '2024-02-14 19:51:33', 0),
(87, 21, 'SISTEMA DESPLAZAMIENTO VERTICAL RODILLO SUPERIOR', '2071815', 2, NULL, 0, 1, '2024-02-14 19:51:34', 0),
(88, 21, 'RODILLO INTERMEDIO', '2071815', 3, NULL, 0, 1, '2024-02-14 19:51:34', 0),
(89, 21, 'RODILLO INFERIOR', '2071815', 4, NULL, 0, 1, '2024-02-14 19:51:34', 0),
(90, 21, 'SISTEMA DESPLAZAMIENTO VERTICAL RODILLO INFERIOR', '2071815', 5, NULL, 0, 1, '2024-02-14 19:51:34', 0),
(91, 21, 'SISTEMA DESPLAZAMIENTO ESTACION', '2071815', 6, NULL, 0, 1, '2024-02-14 19:51:34', 0),
(92, 21, 'RODILLO GUIA DE SALIDA', '2071815', 7, NULL, 0, 1, '2024-02-14 19:51:34', 0),
(93, 21, 'SISTEMA DE CORTE', '2071815', 8, NULL, 0, 1, '2024-02-14 19:51:34', 0),
(94, 15, 'TORNILLOS DADO', '2071815', 3, '0', 60, 1, '2024-03-15 00:37:40', 2);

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
(1, 'BAXTER', 'Cali, Valle del Cauca', 'FabricaciÃ³n de insumos mÃ©dicos', 'BAXTER/imagenes/LOGOS_SOFTWARE_01.jpg', 'BAXTER/imagenes/LOGOS_SOFTWARE_02.jpg', 1, 1);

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
(15, 3, 'NORDSON', 'CARRO DEL DADO / DIDE CAR', '2071815', 1, '2071815', 1, 0, '2024-02-14 19:51:33', 0, 0),
(16, 3, '0', 'EMBOBINADORA', '2071815', 2, '2071815', 1, 0, '2024-02-14 19:51:33', 0, 0),
(17, 3, '0', 'EXTRUSOR', '2071815', 3, '2071815', 1, 0, '2024-02-14 19:51:33', 0, 0),
(18, 3, 'NORDSON', 'INTERCAMBIADOR DE MALLAS', '2071815', 4, '2071815', 1, 0, '2024-02-14 19:51:33', 0, 0),
(19, 3, '0', 'RODILLOS HALADORES', '2071815', 5, '2071815', 1, 0, '2024-02-14 19:51:33', 0, 0),
(20, 3, '0', 'UNIDAD DE REFRIGERANTE DEL TORNILLO / SCREW COOLING UNIT', '2071815', 6, '2071815', 1, 0, '2024-02-14 19:51:33', 0, 0),
(21, 3, '0', 'RODILLOS TERMOFORMADORES', '2071815', 7, '2071815', 1, 0, '2024-02-14 19:51:33', 0, 0);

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
(156, 'BAXTER/', 'iconos.jpg', 15, 0, 700, 500),
(158, 'BAXTER/', 'iconos.jpg', 16, 0, 700, 500),
(160, 'BAXTER/', 'iconos.jpg', 17, 0, 700, 500),
(162, 'BAXTER/', 'iconos.jpg', 18, 0, 700, 500),
(164, 'BAXTER/', 'iconos.jpg', 19, 0, 700, 500),
(166, 'BAXTER/', 'iconos.jpg', 20, 0, 700, 500),
(168, 'BAXTER/', 'iconos.jpg', 21, 0, 700, 500),
(170, 'BAXTER/', 'dc01.jpg', 15, 0, 700, 500),
(171, 'BAXTER/', 'dc02.jpg', 15, 0, 700, 500),
(172, 'BAXTER/', 'dc03.jpg', 15, 0, 700, 500),
(173, 'BAXTER/', 'dc04.jpg', 15, 0, 700, 500),
(175, 'BAXTER/', 'em01.jpg', 16, 0, 700, 500),
(176, 'BAXTER/', 'em02.jpg', 16, 0, 700, 500),
(177, 'BAXTER/', 'em03.jpg', 16, 0, 700, 500),
(178, 'BAXTER/', 'em04.jpg', 16, 0, 700, 500),
(179, 'BAXTER/', 'em05.jpg', 16, 0, 700, 500),
(180, 'BAXTER/', 'em06.jpg', 16, 0, 700, 500),
(181, 'BAXTER/', 'em07.jpg', 16, 0, 700, 500),
(182, 'BAXTER/', 'em08.jpg', 16, 0, 700, 500),
(183, 'BAXTER/', 'em09.jpg', 16, 0, 700, 500),
(184, 'BAXTER/', 'em10.jpg', 16, 0, 700, 500),
(185, 'BAXTER/', 'em11.jpg', 16, 0, 700, 500),
(186, 'BAXTER/', 'em12.jpg', 16, 0, 700, 500),
(187, 'BAXTER/', 'em13.jpg', 16, 0, 700, 500),
(188, 'BAXTER/', 'em14.jpg', 16, 0, 700, 500),
(189, 'BAXTER/', 'em15.jpg', 16, 0, 700, 500),
(190, 'BAXTER/', 'em16.jpg', 16, 0, 700, 500),
(191, 'BAXTER/', 'em17.jpg', 16, 0, 700, 500),
(192, 'BAXTER/', 'em18.jpg', 16, 0, 700, 500),
(193, 'BAXTER/', 'em19.jpg', 16, 0, 700, 500),
(194, 'BAXTER/', 'em20.jpg', 16, 0, 700, 500),
(196, 'BAXTER/', 'em21.jpg', 16, 0, 700, 500),
(197, 'BAXTER/', 'em22.jpg', 16, 0, 700, 500),
(198, 'BAXTER/', 'em23.jpg', 16, 0, 700, 500),
(200, 'BAXTER/', 'ex01.jpg', 17, 0, 700, 500),
(201, 'BAXTER/', 'ex02.jpg', 17, 0, 700, 500),
(202, 'BAXTER/', 'ex03.jpg', 17, 0, 700, 500),
(204, 'BAXTER/', 'im(01).jpg', 18, 0, 700, 500),
(205, 'BAXTER/', 'im(02).jpg', 18, 0, 700, 500),
(207, 'BAXTER/', 'rh1.jpg', 19, 0, 700, 500),
(208, 'BAXTER/', 'rh2.jpg', 19, 0, 700, 500),
(209, 'BAXTER/', 'rh3.jpg', 19, 0, 700, 500),
(210, 'BAXTER/', 'rh4.jpg', 19, 0, 700, 500),
(211, 'BAXTER/', 'rh5.jpg', 19, 0, 700, 500),
(212, 'BAXTER/', 'rh6.jpg', 19, 0, 700, 500),
(213, 'BAXTER/', 'rh7.jpg', 19, 0, 700, 500),
(215, 'BAXTER/', 'sc01.jpg', 20, 0, 700, 500),
(216, 'BAXTER/', 'sc02.jpg', 20, 0, 700, 500),
(217, 'BAXTER/', 'sc03.jpg', 20, 0, 700, 500),
(219, 'BAXTER/', 'tf01.jpg', 21, 0, 700, 500),
(220, 'BAXTER/', 'tf02.jpg', 21, 0, 700, 500),
(221, 'BAXTER/', 'tf03.jpg', 21, 0, 700, 500),
(222, 'BAXTER/', 'tf04.jpg', 21, 0, 700, 500),
(223, 'BAXTER/', 'tf05.jpg', 21, 0, 700, 500),
(224, 'BAXTER/', 'tf06.jpg', 21, 0, 700, 500),
(225, 'BAXTER/', 'tf07.jpg', 21, 0, 700, 500),
(226, 'BAXTER/', 'tf08.jpg', 21, 0, 700, 500),
(227, 'BAXTER/', 'tf09.jpg', 21, 0, 700, 500),
(228, 'BAXTER/', 'tf10.jpg', 21, 0, 700, 500),
(229, 'BAXTER/', 'tf11.jpg', 21, 0, 700, 500),
(230, 'BAXTER/', 'tf12.jpg', 21, 0, 700, 500),
(231, 'BAXTER/', 'tf13.jpg', 21, 0, 700, 500),
(232, 'BAXTER/', 'tf14.jpg', 21, 0, 700, 500),
(233, 'BAXTER/', 'tf15.jpg', 21, 0, 700, 500),
(234, 'BAXTER/', 'tf16.jpg', 21, 0, 700, 500),
(235, 'BAXTER/', 'tf17.jpg', 21, 0, 700, 500),
(236, 'BAXTER/', 'tf18.jpg', 21, 0, 700, 500),
(237, 'BAXTER/', 'tf19.jpg', 21, 0, 700, 500),
(238, 'BAXTER/', 'tf20.jpg', 21, 0, 700, 500);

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
(42, 'CRC LUBRICANTE PARA CADENA COD - 141065000', '', 'Mineral', 'Pelicula Solida', 'H2', 'CRC', 15, 1, '2024-02-14 18:50:34', 2, NULL, NULL),
(43, 'MOBILTHERM 605', '', 'Mineral', 'Aceite', 'H2', 'MOBIL', 17, 1, '2024-02-14 18:58:47', 2, NULL, NULL),
(44, 'OMEGA 78 - COD 158002000', '', 'Sintetico', 'Grasa', 'H1', 'DIVISION OMEGA', 11, 1, '2024-02-14 19:02:57', 2, NULL, NULL),
(45, 'SHELL OMALA 220 - COD 545031000', '', 'Mineral', 'Aceite', 'H2', 'SHELL', 16, 1, '2024-02-14 19:08:42', 2, NULL, NULL),
(46, 'SHELL OMALA 320 - COD 545025000', '', 'Mineral', 'Aceite', 'H2', 'SHELL', 7, 1, '2024-02-14 19:09:19', 2, NULL, NULL),
(47, 'SHELL TELLUS 46 - COD 545002000', '', 'Mineral', 'Aceite', 'H2', 'SHELL', 9, 1, '2024-02-14 19:10:26', 2, NULL, NULL),
(48, 'SHELL VITREA 220 - COD 545022000', '', 'Mineral', 'Aceite', 'H2', 'SHELL', 16, 1, '2024-02-14 19:19:22', 2, NULL, NULL),
(49, 'LB 8009', '', 'Mineral', 'Grasa', 'H2', 'LOCTITE', 20, 1, '2024-03-15 00:45:06', 2, NULL, NULL);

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
(201, 'DC01', 63, 'Ruedas', NULL, 1, 0, 1, '2024-02-14 19:51:33', 0, 0),
(202, 'DC02', 64, 'Deposito de aceite', NULL, 2, 0, 1, '2024-02-14 19:51:33', 0, 0),
(203, 'EM01', 65, 'Caja angular superior', NULL, 4, 0, 1, '2024-02-14 19:51:33', 0, 0),
(204, 'EM02', 65, 'Caja angular inferior', NULL, 5, 0, 1, '2024-02-14 19:51:33', 0, 0),
(205, 'EM03', 65, 'Chumacera eje lado izquierdo', NULL, 6, 0, 1, '2024-02-14 19:51:33', 0, 0),
(206, 'EM04', 65, 'Chumacera eje lado derecho', NULL, 7, 0, 1, '2024-02-14 19:51:33', 0, 0),
(207, 'EM05', 65, 'Sistema de lubricacion centralizada', NULL, 8, 0, 1, '2024-02-14 19:51:33', 0, 0),
(208, 'EM06', 65, 'Rodamiento lado izquierdo eje A', NULL, 9, 0, 1, '2024-02-14 19:51:33', 0, 0),
(209, 'EM07', 65, 'Rodamiento lado izquierdo eje B', NULL, 10, 0, 1, '2024-02-14 19:51:33', 0, 0),
(210, 'EM08', 65, 'Rodamiento lado derecho eje A', NULL, 11, 0, 1, '2024-02-14 19:51:33', 0, 0),
(211, 'EM09', 65, 'Rodamiento lado derecho eje B', NULL, 12, 0, 1, '2024-02-14 19:51:33', 0, 0),
(212, 'EM10', 66, 'Rodamiento lineal', NULL, 13, 0, 1, '2024-02-14 19:51:33', 0, 0),
(213, 'EM11', 66, 'Sinfin-corona', NULL, 14, 0, 1, '2024-02-14 19:51:33', 0, 0),
(214, 'EM12', 67, 'Chumacera lado derecho', NULL, 15, 0, 1, '2024-02-14 19:51:33', 0, 0),
(215, 'EM13', 67, 'Chumacera lado izquierdo', NULL, 16, 0, 1, '2024-02-14 19:51:33', 0, 0),
(216, 'EM14', 67, 'Rodamiento lado derecho', NULL, 17, 0, 1, '2024-02-14 19:51:33', 0, 0),
(217, 'EM15', 67, 'Rodamiento lado izquierdo', NULL, 18, 0, 1, '2024-02-14 19:51:33', 0, 0),
(218, 'EM16', 67, 'Articulaciones rodillo', NULL, 19, 0, 1, '2024-02-14 19:51:33', 0, 0),
(219, 'EM17', 67, 'Articulaciones brazos', NULL, 20, 0, 1, '2024-02-14 19:51:33', 0, 0),
(220, 'EM18', 67, 'Rodamiento interno lado derecho', NULL, 21, 0, 1, '2024-02-14 19:51:33', 0, 0),
(221, 'EM19', 67, 'Rodamiento interno lado izquierdo', NULL, 22, 0, 1, '2024-02-14 19:51:33', 0, 0),
(222, 'EM20', 67, 'Chumacera eje lado derecho', NULL, 23, 0, 1, '2024-02-14 19:51:33', 0, 0),
(223, 'EM21', 67, 'Chumacera eje lado izquierdo', NULL, 24, 0, 1, '2024-02-14 19:51:33', 0, 0),
(224, 'EM22', 67, 'Articulaciones eje', NULL, 25, 0, 1, '2024-02-14 19:51:33', 0, 0),
(225, 'EM23', 68, 'Chumacera lado derecho', NULL, 26, 0, 1, '2024-02-14 19:51:33', 0, 0),
(226, 'EM24', 68, 'Chumacera lado izquierdo', NULL, 27, 0, 1, '2024-02-14 19:51:33', 0, 0),
(227, 'EM25', 69, 'Rodamientos lineales lado derecho', NULL, 28, 0, 1, '2024-02-14 19:51:33', 0, 0),
(228, 'EM26', 69, 'Rodamientos lineales lado izquierdo', NULL, 29, 0, 1, '2024-02-14 19:51:33', 0, 0),
(229, 'EM27', 69, 'Guias rodamientos lineales', NULL, 30, 0, 1, '2024-02-14 19:51:33', 0, 0),
(230, 'EM28', 70, 'Chumacera derecha', NULL, 31, 0, 1, '2024-02-14 19:51:33', 0, 0),
(231, 'EM29', 70, 'Chumacera izquierda', NULL, 32, 0, 1, '2024-02-14 19:51:33', 0, 0),
(232, 'EM30', 71, 'PiÃƒÂ±on - cremallera lado derecho', NULL, 33, 0, 1, '2024-02-14 19:51:33', 0, 0),
(233, 'EM31', 71, 'PiÃƒÂ±on - cremallera lado izquierdo', NULL, 34, 0, 1, '2024-02-14 19:51:33', 0, 0),
(234, 'EM32', 71, 'Chumacera derecha', NULL, 35, 0, 1, '2024-02-14 19:51:33', 0, 0),
(235, 'EM33', 71, 'Chumacera izquierda', NULL, 36, 0, 1, '2024-02-14 19:51:33', 0, 0),
(236, 'EM34', 71, 'Reductor', NULL, 37, 0, 1, '2024-02-14 19:51:33', 0, 0),
(237, 'EM35', 71, 'Servomotor', NULL, 38, 0, 1, '2024-02-14 19:51:33', 0, 0),
(238, 'EM36', 71, 'Reductor servomotor', NULL, 39, 0, 1, '2024-02-14 19:51:33', 0, 0),
(239, 'EM37', 72, 'Chumacera lado derecho', NULL, 40, 0, 1, '2024-02-14 19:51:33', 0, 0),
(240, 'EM38', 72, 'Chumacera lado izquierdo', NULL, 41, 0, 1, '2024-02-14 19:51:33', 0, 0),
(241, 'EM39', 72, 'Rodamiento lineal lado derecho', NULL, 42, 0, 1, '2024-02-14 19:51:33', 0, 0),
(242, 'EM40', 72, 'Rodamiento lineal lado izquierdo', NULL, 43, 0, 1, '2024-02-14 19:51:33', 0, 0),
(243, 'EM41', 73, 'Chumacera lado derecho', NULL, 44, 0, 1, '2024-02-14 19:51:33', 0, 0),
(244, 'EM42', 73, 'Chumacera lado izquierdo', NULL, 45, 0, 1, '2024-02-14 19:51:33', 0, 0),
(245, 'EM43', 73, 'Motorreductor', NULL, 46, 0, 1, '2024-02-14 19:51:33', 0, 0),
(246, 'EM44', 74, 'Caja de posicionamiento manual', NULL, 47, 0, 1, '2024-02-14 19:51:33', 0, 0),
(247, 'EM45', 74, 'Chumacera lado derecho', NULL, 48, 0, 1, '2024-02-14 19:51:33', 0, 0),
(248, 'EM46', 75, 'Rodamiento lineal lado derecho', NULL, 49, 0, 1, '2024-02-14 19:51:33', 0, 0),
(249, 'EM47', 75, 'Rodamiento lineal lado izquierdo', NULL, 50, 0, 1, '2024-02-14 19:51:33', 0, 0),
(250, 'EX01', 76, 'Rodamiento motor lado libre', NULL, 51, 0, 1, '2024-02-14 19:51:33', 0, 0),
(251, 'EX02', 76, 'Rodamiento motor lado carga', NULL, 52, 0, 1, '2024-02-14 19:51:33', 0, 0),
(252, 'EX03', 76, 'Reductor principal', NULL, 53, 0, 1, '2024-02-14 19:51:33', 0, 0),
(253, 'EX04', 76, 'Acople rotativo', NULL, 55, 0, 1, '2024-02-14 19:51:33', 0, 0),
(254, 'IM01', 77, 'Deposito de aceite', NULL, 56, 0, 1, '2024-02-14 19:51:33', 0, 0),
(255, 'RH01', 78, 'Rodamiento motor lado carga', NULL, 58, 0, 1, '2024-02-14 19:51:33', 0, 0),
(256, 'RH02', 78, 'Reductor', NULL, 59, 0, 1, '2024-02-14 19:51:33', 0, 0),
(257, 'RH03', 79, 'Chumacera lado derecho', NULL, 60, 0, 1, '2024-02-14 19:51:33', 0, 0),
(258, 'RH04', 79, 'Chumacera lado izquierdo', NULL, 61, 0, 1, '2024-02-14 19:51:33', 0, 0),
(259, 'RH05', 80, 'Chumacera lado derecho', NULL, 62, 0, 1, '2024-02-14 19:51:33', 0, 0),
(260, 'RH06', 80, 'Chumacera lado izquierdo', NULL, 63, 0, 1, '2024-02-14 19:51:33', 0, 0),
(261, 'RH07', 81, 'Guias lado derecho', NULL, 64, 0, 1, '2024-02-14 19:51:33', 0, 0),
(262, 'RH08', 81, 'Guias lado izquierdo', NULL, 65, 0, 1, '2024-02-14 19:51:33', 0, 0),
(263, 'RH09', 82, 'Chumacera lado derecho', NULL, 66, 0, 1, '2024-02-14 19:51:33', 0, 0),
(264, 'RH10', 82, 'Chumacera lado izquierdo', NULL, 67, 0, 1, '2024-02-14 19:51:33', 0, 0),
(265, 'RH11', 83, 'Bujes', NULL, 68, 0, 1, '2024-02-14 19:51:33', 0, 0),
(266, 'SC01', 84, 'Deposito de aceite', NULL, 69, 0, 1, '2024-02-14 19:51:33', 0, 0),
(267, 'SC02', 85, 'Rodamiento', NULL, 71, 0, 1, '2024-02-14 19:51:33', 0, 0),
(268, 'TF01', 86, 'Rodamiento motor lado carga', NULL, 72, 0, 1, '2024-02-14 19:51:33', 0, 0),
(269, 'TF02', 86, 'Reductor', NULL, 73, 0, 1, '2024-02-14 19:51:33', 0, 0),
(270, 'TF03', 86, 'Acople rotativo', NULL, 74, 0, 1, '2024-02-14 19:51:34', 0, 0),
(271, 'TF04', 87, 'Rodamientos lineales', NULL, 75, 0, 1, '2024-02-14 19:51:34', 0, 0),
(272, 'TF05', 87, 'Motorreductor lado izquierdo', NULL, 76, 0, 1, '2024-02-14 19:51:34', 0, 0),
(273, 'TF06', 87, 'Cardan lado izquierdo', NULL, 77, 0, 1, '2024-02-14 19:51:34', 0, 0),
(274, 'TF07', 87, 'Motorreductor lado derecho', NULL, 78, 0, 1, '2024-02-14 19:51:34', 0, 0),
(275, 'TF08', 87, 'Cardan lado derecho', NULL, 79, 0, 1, '2024-02-14 19:51:34', 0, 0),
(276, 'TF09', 88, 'Rodamiento motor lado carga', NULL, 80, 0, 1, '2024-02-14 19:51:34', 0, 0),
(277, 'TF10', 88, 'Reductor', NULL, 81, 0, 1, '2024-02-14 19:51:34', 0, 0),
(278, 'TF11', 88, 'Acople rotativo', NULL, 82, 0, 1, '2024-02-14 19:51:34', 0, 0),
(279, 'TF12', 89, 'Rodamiento motor lado carga', NULL, 83, 0, 1, '2024-02-14 19:51:34', 0, 0),
(280, 'TF13', 89, 'Reductor', NULL, 84, 0, 1, '2024-02-14 19:51:34', 0, 0),
(281, 'TF14', 89, 'Acople rotativo', NULL, 85, 0, 1, '2024-02-14 19:51:34', 0, 0),
(282, 'TF15', 90, 'Rodamientos lineales', NULL, 86, 0, 1, '2024-02-14 19:51:34', 0, 0),
(283, 'TF16', 90, 'Motorreductor lado izquierdo', NULL, 87, 0, 1, '2024-02-14 19:51:34', 0, 0),
(284, 'TF17', 90, 'Cardanes lado izquierdo', NULL, 88, 0, 1, '2024-02-14 19:51:34', 0, 0),
(285, 'TF18', 90, 'Motorreductor lado derecho', NULL, 89, 0, 1, '2024-02-14 19:51:34', 0, 0),
(286, 'TF19', 90, 'Cardanes lado derecho', NULL, 90, 0, 1, '2024-02-14 19:51:34', 0, 0),
(287, 'TF20', 91, 'Ruedas', NULL, 91, 0, 1, '2024-02-14 19:51:34', 0, 0),
(288, 'TF21', 91, 'Guia', NULL, 92, 0, 1, '2024-02-14 19:51:34', 0, 0),
(289, 'TF22', 91, 'PiÃƒÂ±on - cremallera', NULL, 93, 0, 1, '2024-02-14 19:51:34', 0, 0),
(290, 'TF23', 91, 'Motorreductor', NULL, 94, 0, 1, '2024-02-14 19:51:34', 0, 0),
(291, 'TF24', 92, 'Chumacera lado izquierdo', NULL, 95, 0, 1, '2024-02-14 19:51:34', 0, 0),
(292, 'TF25', 92, 'Chumacera lado derecho', NULL, 96, 0, 1, '2024-02-14 19:51:34', 0, 0),
(293, 'TF26', 93, 'Caja angular manual', NULL, 97, 0, 1, '2024-02-14 19:51:34', 0, 0),
(294, 'TF27', 93, 'Chumacera eje lado izquierdo', NULL, 98, 0, 1, '2024-02-14 19:51:34', 0, 0),
(295, 'TF28', 93, 'Rodamientos lineales lado derecho', NULL, 99, 0, 1, '2024-02-14 19:51:34', 0, 0),
(296, 'TF29', 93, 'Guias lado derecho', NULL, 100, 0, 1, '2024-02-14 19:51:34', 0, 0),
(297, 'TF30', 93, 'Rodamientos lineales lado izquierdo', NULL, 101, 0, 1, '2024-02-14 19:51:34', 0, 0),
(298, 'TF31', 93, 'Guias lado izquierdo', NULL, 102, 0, 1, '2024-02-14 19:51:34', 0, 0),
(299, 'TF32', 93, 'Chumaceras husillo', NULL, 103, 0, 1, '2024-02-14 19:51:34', 0, 0),
(300, 'TF33', 93, 'Husillo', NULL, 104, 0, 1, '2024-02-14 19:51:34', 0, 0),
(301, 'DC03', 94, 'Tornillos del dado', NULL, 1, 0, 1, '2024-03-15 00:38:34', 2, 0);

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
  `id_tareas_alto_riesgo` int DEFAULT NULL,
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
  `ejecutar_en_parada` varchar(10) DEFAULT 'NO',
  `id_procedimiento` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `mec_met`
--

INSERT INTO `mec_met` (`id_mec_met`, `id_mecanismos`, `id_metodos`, `id_tareas`, `id_frecuencias`, `id_aplicacion`, `id_tareas_alto_riesgo`, `minutos_ejecucion`, `puntos`, `id_unidad_cant`, `id_simbologia`, `cod_lubricante`, `observaciones`, `ultima_fecha_ejec`, `proxima_fecha_ejec`, `horas_acum_ult_prog`, `horas_acum_prox_prog`, `indnivel`, `indnivel_Diametro`, `indnivel_Longitud`, `tuboventeo`, `valvuladrenaje`, `rotulolubaceite`, `indtemp`, `valvulatomamuestra`, `valvulafiltracionaceite`, `grasera`, `tipograsera`, `protectorplastico`, `rotulolubgrasa`, `tapondrenaje`, `cantidad`, `fecha_registro`, `id_usuario`, `id_migracion`, `dias_ult`, `dias_prox`, `id_simbologia2`, `rotulo`, `ejecutar_en_parada`, `id_procedimiento`) VALUES
(210, 201, 23, 8, 7, 21, 5, 5, 4, 2, 112, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(211, 202, 12, 9, 3, 4, NULL, 5, 1, 1, 100, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(212, 202, 12, 10, 8, 4, NULL, 15, 1, 4, 113, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(213, 203, 16, 9, 3, 9, NULL, 3, 1, 3, 102, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(214, 204, 16, 9, 3, 9, NULL, 3, 1, 3, 102, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(215, 205, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(216, 206, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(217, 207, 23, 8, 5, 21, NULL, 10, 5, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 60.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(218, 208, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 13.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(219, 209, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 13.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(220, 210, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 13.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(221, 211, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 13.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(222, 212, 23, 8, 5, 21, 5, 5, 4, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(223, 213, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(224, 214, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(225, 215, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(226, 216, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(227, 217, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(228, 218, 21, 11, 7, 7, 5, 5, 2, 4, 109, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(229, 219, 21, 11, 7, 7, 5, 5, 2, 4, 109, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(230, 220, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(231, 221, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(232, 222, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(233, 223, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(234, 224, 21, 11, 7, 7, 5, 5, 2, 4, 109, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(235, 225, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(236, 226, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(237, 227, 23, 8, 5, 21, 5, 5, 4, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(238, 228, 23, 8, 5, 21, 5, 5, 4, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(239, 229, 21, 11, 7, 7, NULL, 5, 4, 4, 109, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(240, 230, 23, 8, 5, 21, 5, 5, 2, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(241, 231, 23, 8, 5, 21, 5, 5, 2, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(242, 232, 21, 11, 5, 7, 5, 5, 2, 4, 104, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(243, 233, 21, 11, 5, 7, 5, 5, 2, 4, 104, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(244, 234, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(245, 235, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(246, 236, 16, 9, 6, 9, 5, 15, 1, 3, 106, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(247, 237, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(248, 238, 16, 9, 6, 9, 5, 15, 1, 3, 106, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(249, 239, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(250, 240, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(251, 241, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(252, 242, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(253, 243, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(254, 244, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(255, 245, 16, 9, 6, 9, 5, 15, 1, 3, 107, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(256, 246, 23, 8, 5, 21, 5, 5, 3, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(257, 247, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(258, 248, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(259, 249, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(260, 250, 23, 8, 11, 21, NULL, 5, 1, 2, 116, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(261, 251, 23, 8, 11, 21, NULL, 5, 1, 2, 116, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(262, 252, 12, 9, 3, 9, NULL, 3, 1, 3, 103, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 23.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(263, 252, 12, 10, 7, 9, NULL, 5, 1, 4, 111, 48, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(264, 253, 23, 8, 5, 21, NULL, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(265, 254, 12, 9, 3, 6, NULL, 5, 1, 1, 101, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(266, 254, 12, 10, 7, 6, NULL, 15, 1, 4, 108, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(267, 255, 23, 8, 8, 21, NULL, 5, 1, 2, 114, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(268, 256, 16, 9, 6, 9, NULL, 5, 1, 3, 106, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(269, 257, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 13.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(270, 258, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 13.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(271, 259, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 13.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(272, 260, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 13.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(273, 261, 21, 11, 7, 7, NULL, 5, 1, 4, 109, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(274, 262, 21, 11, 7, 7, NULL, 5, 1, 4, 109, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(275, 263, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(276, 264, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(277, 265, 21, 11, 7, 7, 5, 5, 4, 4, 109, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(278, 266, 12, 9, 3, 4, NULL, 5, 1, 1, 100, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(279, 266, 12, 10, 8, 4, NULL, 15, 1, 4, 113, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(280, 267, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(281, 268, 23, 8, 8, 21, NULL, 5, 1, 2, 114, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(282, 269, 16, 9, 6, 9, NULL, 5, 1, 3, 106, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(283, 270, 23, 8, 5, 21, NULL, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 18.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(284, 271, 23, 8, 5, 21, 5, 15, 4, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(285, 272, 16, 9, 6, 9, NULL, 5, 1, 3, 106, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(286, 273, 21, 11, 7, 7, 5, 5, 2, 4, 109, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(287, 274, 16, 9, 6, 9, NULL, 5, 1, 3, 106, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(288, 275, 21, 11, 7, 7, 5, 5, 2, 4, 109, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(289, 276, 23, 8, 8, 21, NULL, 5, 1, 2, 114, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(290, 277, 23, 9, 6, 9, NULL, 15, 1, 3, 106, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(291, 278, 23, 8, 5, 21, NULL, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 18.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(292, 279, 23, 8, 8, 21, NULL, 5, 1, 2, 114, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(293, 280, 16, 9, 6, 9, NULL, 5, 1, 3, 106, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(294, 281, 23, 8, 5, 21, NULL, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 18.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(295, 282, 23, 8, 5, 21, 5, 15, 4, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(296, 283, 16, 9, 6, 9, NULL, 5, 1, 3, 106, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(297, 284, 21, 11, 7, 7, 5, 5, 2, 4, 109, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(298, 285, 16, 9, 6, 9, NULL, 5, 1, 3, 106, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(299, 286, 21, 11, 7, 7, 5, 5, 2, 4, 109, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(300, 287, 23, 8, 7, 21, 5, 5, 4, 2, 112, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(301, 288, 21, 11, 7, 7, 5, 5, 2, 4, 109, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(302, 289, 21, 11, 5, 7, 5, 5, 2, 4, 104, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(303, 290, 16, 9, 6, 9, 5, 5, 1, 3, 106, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(304, 291, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(305, 292, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(306, 293, 16, 9, 7, 9, 5, 5, 1, 3, 110, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(307, 294, 23, 8, 5, 21, 5, 5, 1, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(308, 295, 23, 8, 5, 21, 5, 5, 2, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(309, 296, 21, 11, 7, 7, 5, 5, 2, 4, 109, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(310, 297, 23, 8, 5, 21, 5, 5, 2, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(311, 298, 21, 11, 7, 7, 5, 5, 2, 4, 109, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(312, 299, 23, 8, 5, 21, 5, 5, 2, 2, 105, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(313, 300, 21, 11, 5, 7, NULL, 5, 1, 4, 104, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(314, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(315, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(316, 301, 21, 13, 9, 29, 5, 240, 106, 2, 115, 49, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 0),
(317, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(318, 0, 0, 0, 9, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(319, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL);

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
  `rutas_dependencia` tinyint DEFAULT '0',
  `activo` tinyint DEFAULT '0'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `parametros`
--

INSERT INTO `parametros` (`id_parametro`, `empresa`, `ruta`, `lubrimaq`, `rutas_dependencia`, `activo`) VALUES
(1, 'BAXTER', 'cartas_baxter', 0, 0, 1);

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
(3, 'PLÃSTICA-EXTRUSIÃ“N', '0', 0, 1, '2024-02-14 19:51:33', 0, 'CALI');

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
(3, 3, 'EXTRUSOR DE LAMINA 9', NULL, 1, 1, '2024-02-14 19:51:33', 0);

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
(100, 3, 4, 43, 'Semanal_Amarillo_LILA_Circulo_LILA_ISO 32.png', 'BAXTER/imagenes/rotulos/', '', '', '2024-03-15 23:40:43', 2, 1),
(101, 3, 6, 47, 'Semanal_Amarillo_VERDE CLARO_Circulo_AZUL CLARO_ISO 46.png', 'BAXTER/imagenes/rotulos/', '', '', '2024-03-15 23:40:43', 2, 1),
(102, 3, 9, 46, 'Semanal_Amarillo_ROJO_Circulo_GRIS OSCURO_ISO 320.png', 'BAXTER/imagenes/rotulos/', '', '', '2024-03-15 23:40:43', 2, 1),
(103, 3, 9, 48, 'Semanal_Amarillo_ROJO_Circulo_AZUL OSCURO_ISO 220.png', 'BAXTER/imagenes/rotulos/', '', '', '2024-03-15 23:40:43', 2, 1),
(104, 5, 7, 42, 'Mensual_Amarillo_NEGRO_Circulo_MARRON_ISO 10.png', 'BAXTER/imagenes/rotulos/', '', '', '2024-03-15 23:40:43', 2, 1),
(105, 5, 21, 44, 'Mensual_Azul_ROJO_Cuadrado_BLANCO_NLGI 2.png', 'BAXTER/imagenes/rotulos/', '', '', '2024-03-15 23:40:43', 2, 1),
(106, 6, 9, 45, 'Bimestral_Amarillo_ROJO_Circulo_AZUL OSCURO_ISO 220.png', 'BAXTER/imagenes/rotulos/', '', '', '2024-03-15 23:40:43', 2, 1),
(107, 6, 9, 46, 'Bimestral_Amarillo_ROJO_Circulo_GRIS OSCURO_ISO 320.png', 'BAXTER/imagenes/rotulos/', '', '', '2024-03-15 23:40:43', 2, 1),
(108, 7, 6, 47, 'Trimestral_Amarillo_VERDE CLARO_Circulo_AZUL CLARO_ISO 46.png', 'BAXTER/imagenes/rotulos/', '', '', '2024-03-15 23:40:43', 2, 1),
(109, 7, 7, 42, 'Trimestral_Amarillo_NEGRO_Circulo_MARRON_ISO 10.png', 'BAXTER/imagenes/rotulos/', '', '', '2024-03-15 23:40:43', 2, 1),
(110, 7, 9, 46, 'Trimestral_Amarillo_ROJO_Circulo_GRIS OSCURO_ISO 320.png', 'BAXTER/imagenes/rotulos/', '', '', '2024-03-15 23:40:43', 2, 1),
(111, 7, 9, 48, 'Trimestral_Amarillo_ROJO_Circulo_AZUL OSCURO_ISO 220.png', 'BAXTER/imagenes/rotulos/', '', '', '2024-03-15 23:40:43', 2, 1),
(112, 7, 21, 44, 'Trimestral_Azul_ROJO_Cuadrado_BLANCO_NLGI 2.png', 'BAXTER/imagenes/rotulos/', '', '', '2024-03-15 23:40:43', 2, 1),
(113, 8, 4, 43, 'Semestral_Amarillo_LILA_Circulo_LILA_ISO 32.png', 'BAXTER/imagenes/rotulos/', '', '', '2024-03-15 23:40:43', 2, 1),
(114, 8, 21, 44, 'Semestral_Azul_ROJO_Cuadrado_BLANCO_NLGI 2.png', 'BAXTER/imagenes/rotulos/', '', '', '2024-03-15 23:40:43', 2, 1),
(115, 9, 29, 49, 'Anual_Amarillo_NEGRO_Circulo_ROJO_NLGI 1.png', 'BAXTER/imagenes/rotulos/', '', '', '2024-03-15 23:40:43', 2, 1),
(116, 11, 21, 44, 'Predictiva_Azul_ROJO_Cuadrado_BLANCO_NLGI 2.png', 'BAXTER/imagenes/rotulos/', '', '', '2024-03-15 23:40:43', 2, 1);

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
(15, 'Revisar estado del aceite', 1, '2018-02-10 18:56:47', 3);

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
(5, 'EP', 'ENERGIAS PELIGROSAS', 1, '2024-02-14 19:59:41', 2);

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
(152, 'PLANTILLA_CARGUE (1).csv', 104, NULL, 104, 0, 'A', '2024-02-14 19:26:30'),
(153, 'PLANTILLA_CARGUE (1).csv', 104, NULL, 104, 0, 'A', '2024-02-14 19:38:16'),
(154, 'PLANTILLA_CARGUE (2).csv', 104, NULL, 104, 0, 'A', '2024-02-14 19:51:34');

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
(2, NULL, 2, 'confiabilidad1@ingenierosdelubricacion.com', 'Nueva', 'Empresa', 1, '0', '0', 'e10adc3949ba59abbe56e057f20f883e', '0000-00-00', 0, 0, 1, 0, '0000-00-00 00:00:00', '', 1);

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
  MODIFY `id_clasificaciones` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `colores`
--
ALTER TABLE `colores`
  MODIFY `id_colores` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT de la tabla `componentes`
--
ALTER TABLE `componentes`
  MODIFY `id_componentes` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=95;

--
-- AUTO_INCREMENT de la tabla `empresas`
--
ALTER TABLE `empresas`
  MODIFY `id_empresa` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `equipos`
--
ALTER TABLE `equipos`
  MODIFY `id_equipos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT de la tabla `equipos_imagen`
--
ALTER TABLE `equipos_imagen`
  MODIFY `id_equipo_imagen` int NOT NULL AUTO_INCREMENT COMMENT 'codigo imagen', AUTO_INCREMENT=239;

--
-- AUTO_INCREMENT de la tabla `frecuencias`
--
ALTER TABLE `frecuencias`
  MODIFY `id_frecuencias` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `lubricantes`
--
ALTER TABLE `lubricantes`
  MODIFY `id_lubricantes` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT de la tabla `mecanismos`
--
ALTER TABLE `mecanismos`
  MODIFY `id_mecanismos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=302;

--
-- AUTO_INCREMENT de la tabla `mec_met`
--
ALTER TABLE `mec_met`
  MODIFY `id_mec_met` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=320;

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
  MODIFY `id_planta` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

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
  MODIFY `id_rutas` int NOT NULL AUTO_INCREMENT;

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
  MODIFY `id_simbologia` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=117;

--
-- AUTO_INCREMENT de la tabla `tareas`
--
ALTER TABLE `tareas`
  MODIFY `id_tareas` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `tareas_alto_riesgo`
--
ALTER TABLE `tareas_alto_riesgo`
  MODIFY `id_tareas_alto_riesgo` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `unidades`
--
ALTER TABLE `unidades`
  MODIFY `id_unidades` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `upload_file`
--
ALTER TABLE `upload_file`
  MODIFY `id_upload_file` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=155;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
