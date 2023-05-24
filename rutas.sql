/*
Navicat MySQL Data Transfer

Source Server         : AMAZONAWS
Source Server Version : 50560
Source Host           : localhost:3306
Source Database       : cartas_pruebas

Target Server Type    : MYSQL
Target Server Version : 50560
File Encoding         : 65001

Date: 2023-05-23 20:04:20
*/

SET FOREIGN_KEY_CHECKS=0;
-- ----------------------------
-- Table structure for `rutas`
-- ----------------------------
DROP TABLE IF EXISTS `rutas`;
CREATE TABLE `rutas` (
  `id_rutas` int(11) NOT NULL AUTO_INCREMENT,
  `codigo_ruta` varchar(255) NOT NULL,
  `descripcion` varchar(255) NOT NULL,
  `activo` tinyint(4) NOT NULL DEFAULT '1' COMMENT 'Indica si fue eliminado por e usuario',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int(11) NOT NULL,
  PRIMARY KEY (`id_rutas`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of rutas
-- ----------------------------
INSERT INTO `rutas` VALUES ('5', '1234555', 'aceite', '1', '2023-05-24 01:03:28', '4');
INSERT INTO `rutas` VALUES ('6', 'M516', 'MOTOR', '1', '2023-05-24 01:03:43', '4');
