CREATE TABLE carlub_prueba5.aplicaciones_lub (
	id_aplicacion INT (11) NOT NULL AUTO_INCREMENT,
	tipo VARCHAR (10) NOT NULL,
	aplicacion VARCHAR (50) NOT NULL,
	id_colores INT (11) NOT NULL,
	fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	id_usuario INT (11) NOT NULL,
	activo TINYINT (4) NOT NULL DEFAULT '1',
	PRIMARY KEY (id_aplicacion),
	KEY color (id_colores)
) ENGINE = INNODB AUTO_INCREMENT = 32 DEFAULT CHARSET = latin1;

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'1',
		'Aceite',
		'ACEITE DE AVIACION',
		'11',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'2',
		'Aceite',
		'ACEITE DE CORTE, MAQUINARIA Y HERRAMIENTAS',
		'9',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'3',
		'Aceite',
		'ACEITE DE REFRIGERACION',
		'14',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'4',
		'Aceite',
		'ACEITE DE TRANSFERENCIA DE CALOR',
		'4',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'5',
		'Aceite',
		'ACEITE DIELECTRICOS',
		'5',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'6',
		'Aceite',
		'ACEITE HIDRAULICOS',
		'10',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'7',
		'Aceite',
		'ACEITE PARA CADENAS Y RODAMIENTOS',
		'8',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'8',
		'Aceite',
		'ACEITE PARA COMPRESORES',
		'7',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'9',
		'Aceite',
		'ACEITE PARA ENGRANAJES',
		'6',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'10',
		'Aceite',
		'ACEITE PARA SISTEMAS NEUMATICOS',
		'16',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'11',
		'Aceite',
		'ACEITE PARA TURBINAS DE GAS',
		'18',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'12',
		'Aceite',
		'ACEITE PARA TURBINAS DE VAPOR',
		'3',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'13',
		'Aceite',
		'ACEITE PARA TURBINAS HIDRAULICAS',
		'13',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'14',
		'Aceite',
		'ACEITE PARA MAQUINAS TEXTILES',
		'17',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'15',
		'Aceite',
		'ACEITES PARA MOTORES A GAS',
		'19',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'16',
		'Aceite',
		'BOMBAS DE VACIO',
		'12',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'17',
		'Grasa',
		'ARCILLA',
		'20',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'18',
		'Grasa',
		'BARIO',
		'10',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'19',
		'Grasa',
		'BENTONITA',
		'3',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'20',
		'Grasa',
		'CALCIO',
		'4',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'21',
		'Grasa',
		'SULFANATO DE CALCIO',
		'6',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'22',
		'Grasa',
		'CALCIO/LITIO',
		'9',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'23',
		'Grasa',
		'COMPLEJO DE ALUMINIO',
		'17',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'24',
		'Grasa',
		'COMPLEJO DE CALCIO',
		'11',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'25',
		'Grasa',
		'COMPLEJO DE LITIO',
		'14',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'26',
		'Grasa',
		'LITIO',
		'5',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'27',
		'Grasa',
		'LITIO - 12 HIDROXIESTEARICO',
		'18',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'28',
		'Grasa',
		'POLIUREA',
		'13',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'29',
		'Grasa',
		'OLEATO DE CALCIO',
		'8',
		'2017-07-28 15:36:02',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'30',
		'Aceite',
		'ACEITE PARA MOTORES COMBUSTION INTERNA',
		'18',
		'2017-08-24 07:00:00',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.aplicaciones_lub
VALUES
	(
		'31',
		'Aceite',
		'ACEITE DE ENGRANAJES AUTOMOTRICES',
		'6',
		'2017-08-24 07:00:00',
		'2',
		'1'
	);

CREATE TABLE carlub_prueba5.clasificaciones (
	id_clasificaciones INT (11) NOT NULL AUTO_INCREMENT,
	descripcion VARCHAR (100) NOT NULL,
	abreviatura VARCHAR (10) NOT NULL,
	id_colores INT (11) NOT NULL,
	activo TINYINT (4) NOT NULL DEFAULT '1',
	fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	id_usuario INT (11) NOT NULL,
	PRIMARY KEY (id_clasificaciones),
	KEY color (id_colores)
) ENGINE = INNODB AUTO_INCREMENT = 21 DEFAULT CHARSET = latin1;

INSERT INTO carlub_prueba5.clasificaciones
VALUES
	(
		'3',
		'ISO 100',
		'ISO 100',
		'11',
		'1',
		'2017-07-27 22:05:41',
		'2'
	);

INSERT INTO carlub_prueba5.clasificaciones
VALUES
	(
		'4',
		'ISO 100AW',
		'ISO 100AW',
		'11',
		'1',
		'2018-04-14 20:05:11',
		'2'
	);

INSERT INTO carlub_prueba5.clasificaciones
VALUES
	(
		'5',
		'ISO 15',
		'ISO 15',
		'18',
		'1',
		'2017-07-28 16:02:46',
		'2'
	);

INSERT INTO carlub_prueba5.clasificaciones
VALUES
	(
		'6',
		'ISO 150',
		'ISO 150',
		'8',
		'1',
		'2017-07-27 22:06:54',
		'2'
	);

INSERT INTO carlub_prueba5.clasificaciones
VALUES
	(
		'7',
		'ISO 320',
		'ISO 320',
		'19',
		'1',
		'2017-07-28 16:03:34',
		'2'
	);

INSERT INTO carlub_prueba5.clasificaciones
VALUES
	(
		'8',
		'SAE 40',
		'SAE 40',
		'11',
		'1',
		'2017-07-28 16:03:49',
		'2'
	);

INSERT INTO carlub_prueba5.clasificaciones
VALUES
	(
		'9',
		'ISO 46 AW',
		'ISO 46',
		'14',
		'1',
		'2017-07-27 22:09:15',
		'2'
	);

INSERT INTO carlub_prueba5.clasificaciones
VALUES
	(
		'10',
		'ISO 68',
		'ISO 68',
		'6',
		'1',
		'2017-07-28 16:05:31',
		'2'
	);

INSERT INTO carlub_prueba5.clasificaciones
VALUES
	(
		'11',
		'NLGI 2',
		'NLGI 2',
		'11',
		'1',
		'2017-07-27 22:10:33',
		'2'
	);

INSERT INTO carlub_prueba5.clasificaciones
VALUES
	(
		'12',
		'SAE 15W40',
		'SAE 15W40',
		'4',
		'1',
		'2017-07-27 22:11:04',
		'2'
	);

INSERT INTO carlub_prueba5.clasificaciones
VALUES
	(
		'13',
		'N/A',
		'N/A',
		'15',
		'1',
		'2017-07-27 07:00:00',
		'2'
	);

INSERT INTO carlub_prueba5.clasificaciones
VALUES
	(
		'14',
		'NLGI 00',
		'NLGI 00',
		'10',
		'1',
		'2018-04-14 07:00:00',
		'2'
	);

INSERT INTO carlub_prueba5.clasificaciones
VALUES
	(
		'15',
		'ISO 10',
		'ISO 10',
		'20',
		'1',
		'2018-04-14 07:00:00',
		'2'
	);

INSERT INTO carlub_prueba5.clasificaciones
VALUES
	(
		'16',
		'ISO 220',
		'ISO 220',
		'18',
		'1',
		'2018-04-14 07:00:00',
		'2'
	);

INSERT INTO carlub_prueba5.clasificaciones
VALUES
	(
		'17',
		'ISO 32',
		'ISO 32',
		'4',
		'1',
		'2018-04-14 07:00:00',
		'2'
	);

INSERT INTO carlub_prueba5.clasificaciones
VALUES
	(
		'18',
		'ISO 460',
		'ISO 460',
		'17',
		'1',
		'2018-04-14 07:00:00',
		'2'
	);

INSERT INTO carlub_prueba5.clasificaciones
VALUES
	(
		'19',
		'ISO 680 EP1',
		'ISO 680',
		'5',
		'1',
		'2018-04-22 13:57:49',
		'2'
	);

INSERT INTO carlub_prueba5.clasificaciones
VALUES
	(
		'20',
		'NLGI 1 EP1',
		'NLGI 1',
		'6',
		'1',
		'2018-05-04 13:03:25',
		'2'
	);

CREATE TABLE carlub_prueba5.colores (
	id_colores INT (11) NOT NULL AUTO_INCREMENT,
	descripcion VARCHAR (100) NOT NULL,
	hexadecimal VARCHAR (50) NOT NULL,
	activo TINYINT (4) NOT NULL DEFAULT '1',
	fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	id_usuario INT (11) NOT NULL,
	PRIMARY KEY (id_colores)
) ENGINE = INNODB AUTO_INCREMENT = 22 DEFAULT CHARSET = latin1;

INSERT INTO carlub_prueba5.colores
VALUES
	(
		'3',
		'AMARILLO',
		'#ffff00',
		'1',
		'2018-02-08 18:55:05',
		'2'
	);

INSERT INTO carlub_prueba5.colores
VALUES
	(
		'4',
		'LILA',
		'#e082ee',
		'1',
		'2018-04-13 19:59:02',
		'2'
	);

INSERT INTO carlub_prueba5.colores
VALUES
	(
		'5',
		'MORADO CLARO',
		'#e100e1',
		'1',
		'2018-04-13 19:59:20',
		'2'
	);

INSERT INTO carlub_prueba5.colores
VALUES
	(
		'6',
		'ROJO',
		'#ff0000',
		'1',
		'2017-07-27 22:01:57',
		'2'
	);

INSERT INTO carlub_prueba5.colores
VALUES
	(
		'7',
		'AZUL REY',
		'#0000ff',
		'1',
		'2017-07-28 15:06:15',
		'2'
	);

INSERT INTO carlub_prueba5.colores
VALUES
	(
		'8',
		'NEGRO',
		'#000000',
		'1',
		'2017-07-27 22:02:10',
		'2'
	);

INSERT INTO carlub_prueba5.colores
VALUES
	(
		'9',
		'NARANJA',
		'#ff8000',
		'1',
		'2017-07-28 15:08:13',
		'2'
	);

INSERT INTO carlub_prueba5.colores
VALUES
	(
		'10',
		'VERDE CLARO',
		'#00ff80',
		'1',
		'2017-07-28 15:06:33',
		'2'
	);

INSERT INTO carlub_prueba5.colores
VALUES
	(
		'11',
		'BLANCO',
		'#ffffff',
		'1',
		'2018-04-13 19:59:33',
		'2'
	);

INSERT INTO carlub_prueba5.colores
VALUES
	(
		'12',
		'ROSADO',
		'#ff80c0',
		'1',
		'2017-07-28 15:11:13',
		'2'
	);

INSERT INTO carlub_prueba5.colores
VALUES
	(
		'13',
		'GRIS CLARO',
		'#c0c0c0',
		'1',
		'2017-07-28 15:07:28',
		'2'
	);

INSERT INTO carlub_prueba5.colores
VALUES
	(
		'14',
		'AZUL CLARO',
		'#b3b3ff',
		'1',
		'2018-04-13 20:01:58',
		'2'
	);

INSERT INTO carlub_prueba5.colores
VALUES
	(
		'15',
		'SIN COLOR',
		'',
		'1',
		'2017-07-27 22:09:43',
		'2'
	);

INSERT INTO carlub_prueba5.colores
VALUES
	(
		'16',
		'MORADO OSCURO',
		'#800080',
		'1',
		'0000-00-00 00:00:00',
		'2'
	);

INSERT INTO carlub_prueba5.colores
VALUES
	(
		'17',
		'VERDE OSCURO',
		'#008000',
		'1',
		'0000-00-00 00:00:00',
		'2'
	);

INSERT INTO carlub_prueba5.colores
VALUES
	(
		'18',
		'AZUL OSCURO',
		'#0054a8',
		'1',
		'2018-04-13 20:02:15',
		'2'
	);

INSERT INTO carlub_prueba5.colores
VALUES
	(
		'19',
		'GRIS OSCURO',
		'#808080',
		'1',
		'2018-04-13 20:02:26',
		'2'
	);

INSERT INTO carlub_prueba5.colores
VALUES
	(
		'20',
		'MARRON',
		'#804000',
		'1',
		'2018-04-13 20:02:37',
		'2'
	);

INSERT INTO carlub_prueba5.colores
VALUES
	(
		'21',
		'PIEL',
		'#ffd7ae',
		'1',
		'2018-06-11 23:51:07',
		'2'
	);

CREATE TABLE carlub_prueba5.componentes (
	id_componentes INT (11) NOT NULL AUTO_INCREMENT,
	id_equipos INT (11) NOT NULL,
	descripcion VARCHAR (100) CHARACTER
SET utf8 COLLATE utf8_spanish_ci NOT NULL,
 codigo_empresa VARCHAR (15) DEFAULT NULL,
 consecutivo INT (11) DEFAULT '0',
 id_fabricante VARCHAR (20) DEFAULT NULL,
 tempmaxima INT (11) NOT NULL DEFAULT '0',
 activo TINYINT (4) NOT NULL DEFAULT '1',
 fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 id_usuario INT (11) NOT NULL,
 PRIMARY KEY (id_componentes),
 KEY equipo (id_equipos)
) ENGINE = INNODB DEFAULT CHARSET = latin1;

CREATE TABLE carlub_prueba5.empresas (
	id_empresa INT (11) NOT NULL AUTO_INCREMENT,
	NOMBRE VARCHAR (200) CHARACTER
SET utf8 DEFAULT NULL,
 TIPOACTIVIDAD VARCHAR (200) CHARACTER
SET utf8 DEFAULT NULL,
 LOGO VARCHAR (255) CHARACTER
SET utf8 DEFAULT NULL,
 LOGO2 VARCHAR (255) CHARACTER
SET utf8 NOT NULL,
 activo SMALLINT (4) NOT NULL DEFAULT '1',
 ubicacion VARCHAR (100) DEFAULT NULL,
 PRIMARY KEY (id_empresa)
) ENGINE = INNODB DEFAULT CHARSET = latin1;

CREATE TABLE carlub_prueba5.equipos (
	id_equipos INT (11) NOT NULL AUTO_INCREMENT,
	id_secciones INT (11) NOT NULL,
	id_fabricante VARCHAR (20) DEFAULT NULL,
	descripcion VARCHAR (100) CHARACTER
SET utf8 COLLATE utf8_spanish_ci NOT NULL,
 codigo_empresa VARCHAR (15) DEFAULT NULL,
 consecutivo INT (11) DEFAULT '0',
 codigo_carta VARCHAR (15) DEFAULT NULL,
 activo TINYINT (4) NOT NULL DEFAULT '1',
 horas_acum INT (11) NOT NULL DEFAULT '0',
 fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 id_usuario INT (11) NOT NULL,
 temp_pagina INT (4) DEFAULT '0',
 PRIMARY KEY (id_equipos),
 KEY seccion (id_secciones)
) ENGINE = INNODB DEFAULT CHARSET = latin1;

CREATE TABLE carlub_prueba5.equipos_imagen (
	id_equipo_imagen INT (11) NOT NULL AUTO_INCREMENT COMMENT 'codigo imagen',
	description VARCHAR (100) NOT NULL COMMENT 'descripcion',
	file VARCHAR (100) NOT NULL COMMENT 'ruta archivo',
	id_equipos INT (11) NOT NULL,
	orden SMALLINT (4) NOT NULL DEFAULT '0',
	PRIMARY KEY (id_equipo_imagen),
	KEY equipo (id_equipos)
) ENGINE = INNODB DEFAULT CHARSET = latin1;

CREATE TABLE carlub_prueba5.frecuencias (
	id_frecuencias INT (11) NOT NULL AUTO_INCREMENT,
	descripcion VARCHAR (100) NOT NULL COMMENT 'Contiene el nombre de la frecuencia',
	id_unidad INT (11) DEFAULT '0',
	abreviatura VARCHAR (10) DEFAULT NULL,
	tipo VARCHAR (5) NOT NULL,
	dias_horas INT (11) NOT NULL DEFAULT '0',
	activo TINYINT (4) NOT NULL DEFAULT '1',
	fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	id_usuario INT (11) NOT NULL,
	PRIMARY KEY (id_frecuencias),
	KEY unidad (id_unidad)
) ENGINE = INNODB AUTO_INCREMENT = 15 DEFAULT CHARSET = latin1;

INSERT INTO carlub_prueba5.frecuencias
VALUES
	(
		'3',
		'Semanal',
		'5',
		'Sem',
		'Dias',
		'7',
		'1',
		'2017-10-02 21:04:05',
		'2'
	);

INSERT INTO carlub_prueba5.frecuencias
VALUES
	(
		'4',
		'Quincenal',
		'5',
		'Qui',
		'Dias',
		'15',
		'1',
		'2017-10-02 21:04:05',
		'2'
	);

INSERT INTO carlub_prueba5.frecuencias
VALUES
	(
		'5',
		'Mensual',
		'5',
		'Men',
		'Dias',
		'30',
		'1',
		'2017-10-02 21:04:05',
		'2'
	);

INSERT INTO carlub_prueba5.frecuencias
VALUES
	(
		'6',
		'Bimestral',
		'5',
		'Bim',
		'Dias',
		'60',
		'1',
		'2017-10-02 21:04:05',
		'2'
	);

INSERT INTO carlub_prueba5.frecuencias
VALUES
	(
		'7',
		'Trimestral',
		'5',
		'Trim',
		'Dias',
		'90',
		'1',
		'2017-10-02 21:04:05',
		'2'
	);

INSERT INTO carlub_prueba5.frecuencias
VALUES
	(
		'8',
		'Semestral',
		'5',
		'Semes',
		'Dias',
		'180',
		'1',
		'2017-10-02 21:04:05',
		'2'
	);

INSERT INTO carlub_prueba5.frecuencias
VALUES
	(
		'9',
		'Anual',
		'5',
		'Anual',
		'Dias',
		'365',
		'1',
		'2017-10-02 21:04:05',
		'2'
	);

INSERT INTO carlub_prueba5.frecuencias
VALUES
	(
		'10',
		'Bi-anual',
		'5',
		'Bian',
		'Dias',
		'730',
		'1',
		'2017-10-02 21:04:05',
		'2'
	);

INSERT INTO carlub_prueba5.frecuencias
VALUES
	(
		'11',
		'Predictiva',
		'7',
		'Predic',
		'Dias',
		'0',
		'1',
		'2017-10-02 21:04:05',
		'2'
	);

INSERT INTO carlub_prueba5.frecuencias
VALUES
	(
		'12',
		'Diario',
		'5',
		'Diario',
		'Dias',
		'1',
		'1',
		'2017-10-02 21:04:05',
		'3'
	);

INSERT INTO carlub_prueba5.frecuencias
VALUES
	(
		'13',
		'Anual-Predic',
		'5',
		'Anual-Pred',
		'Dias',
		'365',
		'1',
		'2017-11-26 16:15:55',
		'3'
	);

INSERT INTO carlub_prueba5.frecuencias
VALUES
	(
		'14',
		'Tri-anual',
		'5',
		'Trianual',
		'Dias',
		'1095',
		'1',
		'2018-06-12 00:26:49',
		'2'
	);

CREATE TABLE carlub_prueba5.lubricantes (
	id_lubricantes INT (11) NOT NULL AUTO_INCREMENT,
	descripcion VARCHAR (100) NOT NULL,
	codigo_empresa VARCHAR (10) NOT NULL,
	clase VARCHAR (10) NOT NULL,
	tipo VARCHAR (15) NOT NULL,
	categoria VARCHAR (4) NOT NULL,
	marca VARCHAR (20) NOT NULL,
	cod_clasificacion INT (11) NOT NULL,
	activo TINYINT (1) NOT NULL DEFAULT '1',
	fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	id_usuario INT (11) NOT NULL,
	PRIMARY KEY (id_lubricantes),
	KEY clasificacion (cod_clasificacion)
) ENGINE = INNODB AUTO_INCREMENT = 42 DEFAULT CHARSET = latin1;

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'2',
		'CHAINGUARD HI-LOAD SPRAY',
		'',
		'Mineral',
		'Aceite',
		'H2',
		'ROCOL',
		'7',
		'1',
		'2017-08-05 14:08:36',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'3',
		'OMALA S2 G',
		'',
		'Mineral',
		'Aceite',
		'H2',
		'SHELL',
		'9',
		'1',
		'2017-08-05 14:08:36',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'4',
		'OMALA S4 GX',
		'',
		'Sintetico',
		'Aceite',
		'H2',
		'SHELL',
		'9',
		'1',
		'2017-08-08 20:49:49',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'5',
		'TELLUS OIL',
		'',
		'Mineral',
		'Aceite',
		'H2',
		'SHELL',
		'10',
		'1',
		'2017-08-05 14:08:36',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'6',
		'ULTRA COOLANT',
		'',
		'Sintetico',
		'Aceite',
		'H2',
		'INGERSOLL RAND',
		'9',
		'1',
		'2017-08-08 20:49:58',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'7',
		'GADUS S2 V220',
		'',
		'Mineral',
		'Grasa',
		'H2',
		'SHELL',
		'11',
		'1',
		'2017-08-08 20:48:15',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'8',
		'MOBILUX EP',
		'',
		'Mineral',
		'Grasa',
		'H2',
		'MOBIL',
		'11',
		'1',
		'2017-08-08 20:48:47',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'9',
		'SAPPHIRE PREMIER',
		'',
		'Sintetico',
		'Grasa',
		'H2',
		'RADCO',
		'11',
		'1',
		'2017-08-08 20:48:51',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'10',
		'WIRE ROPE DRESSING',
		'',
		'Mineral',
		'Grasa',
		'H2',
		'ROCOL',
		'14',
		'1',
		'2017-08-08 20:49:00',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'11',
		'LUBRICANTE GRAFITO MOLIBDENO',
		'',
		'Mineral',
		'Pelicula solida',
		'H2',
		'ABG',
		'9',
		'1',
		'2017-08-08 20:59:25',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'12',
		'Aero HF',
		'',
		'Sintetico',
		'Aceite',
		'H2',
		'Mobil',
		'5',
		'1',
		'2017-08-14 20:57:08',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'13',
		'Delvac 15W40',
		'',
		'Mineral',
		'Aceite',
		'H2',
		'Mobil',
		'12',
		'1',
		'2017-08-14 20:57:08',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'14',
		'DTE 25',
		'',
		'Mineral',
		'Aceite',
		'H2',
		'Mobil',
		'9',
		'1',
		'2017-08-14 20:57:08',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'15',
		'GRAFITO',
		'',
		'Mineral',
		'Pelicula solida',
		'H2',
		'Mobil',
		'0',
		'1',
		'2017-08-14 20:57:08',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'16',
		'DTE Heavy medium',
		'',
		'Mineral',
		'Aceite',
		'H2',
		'Mobil',
		'10',
		'1',
		'2017-08-29 18:26:14',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'17',
		'Mobilith SHC 220',
		'',
		'Sintetico',
		'Grasa',
		'H2',
		'Mobil',
		'11',
		'1',
		'2017-08-14 20:57:08',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'18',
		'NanoLub EP PLUS 2',
		'',
		'Mineral',
		'Grasa',
		'H2',
		'Nanotech',
		'11',
		'1',
		'2017-08-29 19:44:45',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'19',
		'NanoLub Synthetic HT 2',
		'',
		'Mineral',
		'Grasa',
		'H2',
		'Nanotech',
		'11',
		'1',
		'2017-08-29 19:45:24',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'20',
		'RARUS 427',
		'',
		'Mineral',
		'Aceite',
		'H2',
		'Mobil',
		'3',
		'1',
		'2017-09-06 14:49:27',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'21',
		'RARUS 428',
		'',
		'Mineral',
		'Aceite',
		'H2',
		'Mobil',
		'3',
		'0',
		'2017-09-06 15:14:58',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'22',
		'RARUS 429',
		'',
		'Mineral',
		'Aceite',
		'H2',
		'Mobil',
		'3',
		'0',
		'2017-09-06 15:15:11',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'23',
		'RARUS 430',
		'',
		'Mineral',
		'Aceite',
		'H2',
		'Mobil',
		'3',
		'0',
		'2017-09-06 15:15:18',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'24',
		'SAE 40',
		'',
		'Mineral',
		'Aceite',
		'H2',
		'Mobil',
		'8',
		'1',
		'2017-08-14 20:57:08',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'25',
		'SHC 629',
		'',
		'Sintetico',
		'Aceite',
		'H2',
		'Mobil',
		'6',
		'1',
		'2017-08-14 20:57:08',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'26',
		'SHC 632',
		'',
		'Sintetico',
		'Aceite',
		'H2',
		'Mobil',
		'7',
		'1',
		'2017-08-14 20:57:08',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'27',
		'SHC Rarus 1025',
		'',
		'Sintetico',
		'Aceite',
		'H2',
		'Mobil',
		'9',
		'1',
		'2017-08-14 20:57:08',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'28',
		'SHC Rarus 1025',
		'Cod',
		'Mineral',
		'Aceite',
		'H2',
		'Mobil',
		'3',
		'0',
		'2017-09-06 15:16:01',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'31',
		'Mobilgrease XHP 222',
		'',
		'Mineral',
		'Grasa',
		'H2',
		'Mobil',
		'11',
		'1',
		'2017-08-30 16:56:19',
		'3'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'32',
		'Gulf Bio Cables',
		'',
		'Vegetal',
		'Grasa',
		'H2',
		'Gulf',
		'11',
		'1',
		'2017-08-30 16:57:18',
		'3'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'33',
		'DTE Medium',
		'',
		'Mineral',
		'Aceite',
		'H2',
		'Mobil',
		'9',
		'1',
		'2017-09-01 14:41:19',
		'3'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'34',
		'DTE Heavy',
		'',
		'Mineral',
		'Aceite',
		'H2',
		'Mobil',
		'3',
		'1',
		'2017-09-01 20:25:47',
		'3'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'35',
		'DTE 15 EXCEL',
		'',
		'Sintetico',
		'Aceite',
		'H2',
		'Mobil',
		'5',
		'1',
		'2017-12-14 15:34:16',
		'3'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'36',
		'Cilynder 600W',
		'',
		'Mineral',
		'Aceite',
		'H2',
		'Mobil',
		'19',
		'1',
		'2018-04-22 13:58:23',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'37',
		'SHC 625',
		'',
		'Sintetico',
		'Aceite',
		'H2',
		'Mobil',
		'9',
		'1',
		'2018-04-22 13:59:01',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'38',
		'Mobiltemp SHC 100',
		'',
		'Sintetico',
		'Grasa',
		'H2',
		'Mobil',
		'11',
		'1',
		'2018-04-22 13:59:28',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'39',
		'Mobiltemp SHC 460 Special',
		'',
		'Sintetico',
		'Grasa',
		'H2',
		'Mobil',
		'20',
		'1',
		'2018-04-22 13:59:52',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'40',
		'Polyrex EM 2',
		'',
		'Mineral',
		'Grasa',
		'H2',
		'Mobil',
		'11',
		'1',
		'2018-04-22 14:01:35',
		'2'
	);

INSERT INTO carlub_prueba5.lubricantes
VALUES
	(
		'41',
		'Kaiser',
		'',
		'Sintetico',
		'Aceite',
		'H2',
		'Kaiser',
		'9',
		'1',
		'2018-04-23 18:47:35',
		'2'
	);

CREATE TABLE carlub_prueba5.mec_met (
	id_mec_met INT (11) NOT NULL AUTO_INCREMENT,
	id_mecanismos INT (11) NOT NULL,
	id_metodos INT (11) NOT NULL,
	id_tareas INT (11) NOT NULL,
	id_frecuencias INT (11) NOT NULL,
	id_aplicacion INT (11) NOT NULL DEFAULT '0',
	minutos_ejecucion INT (11) NOT NULL DEFAULT '0',
	puntos INT (11) NOT NULL DEFAULT '0',
	id_unidad_cant INT (11) NOT NULL DEFAULT '0',
	id_simbologia INT (11) NOT NULL DEFAULT '0',
	cod_lubricante INT (11) NOT NULL,
	observaciones VARCHAR (150) DEFAULT NULL,
	ultima_fecha_ejec date DEFAULT NULL,
	proxima_fecha_ejec date DEFAULT NULL,
	horas_acum_ult_prog INT (11) NOT NULL DEFAULT '0',
	horas_acum_prox_prog INT (11) NOT NULL DEFAULT '0',
	indnivel VARCHAR (2) DEFAULT NULL,
	indnivel_Diametro INT (11) NOT NULL DEFAULT '0',
	indnivel_Longitud INT (11) NOT NULL DEFAULT '0',
	tuboventeo VARCHAR (2) DEFAULT NULL,
	valvuladrenaje VARCHAR (2) DEFAULT NULL,
	rotulolubaceite VARCHAR (2) DEFAULT NULL,
	indtemp VARCHAR (2) DEFAULT NULL,
	valvulatomamuestra VARCHAR (2) DEFAULT NULL,
	valvulafiltracionaceite VARCHAR (2) DEFAULT NULL,
	grasera VARCHAR (2) DEFAULT NULL,
	tipograsera VARCHAR (10) DEFAULT NULL,
	protectorplastico VARCHAR (2) DEFAULT NULL,
	rotulolubgrasa VARCHAR (2) DEFAULT NULL,
	tapondrenaje VARCHAR (2) DEFAULT NULL,
	cantidad DECIMAL (10, 1) NOT NULL DEFAULT '0.0',
	fecha_registro datetime DEFAULT NULL,
	id_usuario INT (11) NOT NULL DEFAULT '0',
	id_migracion INT (11) DEFAULT '0',
	dias_ult INT (11) NOT NULL DEFAULT '0',
	dias_prox INT (11) NOT NULL DEFAULT '0',
	id_simbologia2 INT (4) NOT NULL DEFAULT '0',
	rotulo VARCHAR (200) DEFAULT NULL,
	PRIMARY KEY (id_mec_met),
	KEY mec_met_ibfk_1 (id_mecanismos),
	KEY metodo (id_metodos),
	KEY tarea (id_tareas),
	KEY frecuencia (id_frecuencias),
	KEY aplicacion (id_aplicacion),
	KEY unidad (id_unidad_cant),
	KEY lubricante (cod_lubricante),
	KEY simbologia (id_simbologia)
) ENGINE = INNODB DEFAULT CHARSET = latin1;

CREATE TABLE carlub_prueba5.mecanismos (
	id_mecanismos INT (11) NOT NULL AUTO_INCREMENT,
	codigoempresa VARCHAR (20) DEFAULT NULL,
	id_componente INT (11) NOT NULL,
	descripcion VARCHAR (100) CHARACTER
SET utf8 COLLATE utf8_spanish_ci NOT NULL,
 tipos_lub VARCHAR (4) DEFAULT NULL COMMENT 'AG / A / G donde A es aceite y G es grasa',
 consecutivo INT (11) DEFAULT '0',
 tempoperacion INT (11) NOT NULL DEFAULT '0',
 activo TINYINT (4) NOT NULL DEFAULT '1',
 fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 id_usuario INT (11) NOT NULL DEFAULT '0',
 PRIMARY KEY (id_mecanismos),
 KEY Componente (id_componente)
) ENGINE = INNODB DEFAULT CHARSET = latin1;

CREATE TABLE carlub_prueba5.metodos (
	id_metodos INT (11) NOT NULL AUTO_INCREMENT,
	tipo VARCHAR (11) NOT NULL,
	mostrarencarta TINYINT (4) NOT NULL COMMENT 'Define si muestra o no una carta',
	descripcion VARCHAR (100) NOT NULL,
	activo TINYINT (4) NOT NULL DEFAULT '1',
	fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	id_usuario INT (11) NOT NULL,
	UNIQUE KEY id_metodos (id_metodos)
) ENGINE = INNODB AUTO_INCREMENT = 26 DEFAULT CHARSET = latin1;

INSERT INTO carlub_prueba5.metodos
VALUES
	(
		'12',
		'Preventivo',
		'1',
		'CirculaciÃ³n',
		'1',
		'2017-07-28 12:09:38',
		'2'
	);

INSERT INTO carlub_prueba5.metodos
VALUES
	(
		'13',
		'Preventivo',
		'1',
		'Gota a gota',
		'1',
		'2017-07-28 12:09:38',
		'2'
	);

INSERT INTO carlub_prueba5.metodos
VALUES
	(
		'15',
		'Preventivo',
		'1',
		'InmersiÃ³n',
		'1',
		'2017-07-28 12:09:38',
		'2'
	);

INSERT INTO carlub_prueba5.metodos
VALUES
	(
		'16',
		'Preventivo',
		'1',
		'Salpique',
		'1',
		'2017-07-28 12:09:38',
		'2'
	);

INSERT INTO carlub_prueba5.metodos
VALUES
	(
		'17',
		'Preventivo',
		'1',
		'Salpique y circulaciÃ³n',
		'1',
		'2017-07-28 12:09:38',
		'2'
	);

INSERT INTO carlub_prueba5.metodos
VALUES
	(
		'18',
		'Preventivo',
		'1',
		'Sellado',
		'1',
		'2017-07-01 07:00:00',
		'2'
	);

INSERT INTO carlub_prueba5.metodos
VALUES
	(
		'20',
		'Preventivo',
		'1',
		'Spray',
		'1',
		'2017-08-04 07:00:00',
		'2'
	);

INSERT INTO carlub_prueba5.metodos
VALUES
	(
		'21',
		'Preventivo',
		'1',
		'A perdida',
		'1',
		'2017-08-04 07:00:00',
		'2'
	);

INSERT INTO carlub_prueba5.metodos
VALUES
	(
		'22',
		'Preventivo',
		'1',
		'Grasa empacada',
		'1',
		'2017-08-04 07:00:00',
		'2'
	);

INSERT INTO carlub_prueba5.metodos
VALUES
	(
		'23',
		'Preventivo',
		'1',
		'Grasera',
		'1',
		'2017-08-04 07:00:00',
		'2'
	);

INSERT INTO carlub_prueba5.metodos
VALUES
	(
		'24',
		'Preventivo',
		'1',
		'Vaso de lubricaciÃ³n',
		'1',
		'2018-04-22 14:19:51',
		'2'
	);

INSERT INTO carlub_prueba5.metodos
VALUES
	(
		'25',
		'Predictivo',
		'1',
		'Sin lubricaciÃ³n',
		'1',
		'2018-04-22 14:45:56',
		'2'
	);

CREATE TABLE carlub_prueba5.ot (
	id_ot INT (11) NOT NULL AUTO_INCREMENT,
	id_planta INT (11) NOT NULL,
	fecha_inicial date DEFAULT NULL,
	fecha_final date DEFAULT NULL,
	fecha_cierre date NOT NULL,
	observacion_inicial VARCHAR (255) DEFAULT NULL,
	observacion_final VARCHAR (255) DEFAULT NULL,
	id_usuario_incial INT (11) DEFAULT NULL,
	id_usuario_final INT (11) NOT NULL,
	fecha_registro_inical date DEFAULT NULL,
	fecha_registro_final date DEFAULT NULL,
	estado TINYINT (4) DEFAULT NULL,
	tipo VARCHAR (5) NOT NULL,
	PRIMARY KEY (id_ot)
) ENGINE = INNODB DEFAULT CHARSET = latin1;

CREATE TABLE carlub_prueba5.ot_detalle (
	id_detalle INT (11) NOT NULL AUTO_INCREMENT,
	id_ot INT (11) DEFAULT NULL,
	id_mecanismos INT (11) DEFAULT NULL,
	id_metodos INT (11) DEFAULT NULL,
	id_tareas INT (11) DEFAULT NULL,
	id_lubricante INT (11) DEFAULT NULL,
	id_frecuencias INT (11) DEFAULT NULL,
	codunidad_frec INT (11) NOT NULL,
	puntos INT (11) DEFAULT NULL,
	cantidad INT (11) DEFAULT NULL,
	codunidad_cant INT (11) DEFAULT NULL,
	cantidad_real INT (11) DEFAULT NULL,
	codunidad_cant_real INT (11) DEFAULT NULL,
	fecha_prog date DEFAULT NULL,
	fecha_real date DEFAULT NULL,
	ejecutado TINYINT (4) DEFAULT NULL,
	observaciones_prog VARCHAR (255) DEFAULT NULL,
	observaciones_ejec VARCHAR (255) DEFAULT NULL,
	minutos_ejec_prog INT (11) NOT NULL,
	minutos_ejec_real INT (11) NOT NULL,
	PRIMARY KEY (id_detalle),
	KEY ot (id_ot),
	KEY mecanismo (id_mecanismos),
	KEY metodo (id_metodos),
	KEY tarea (id_tareas),
	KEY lubricante (id_lubricante),
	KEY frecuencia (id_frecuencias),
	KEY unidad_frec (codunidad_frec),
	KEY unidad_cant (codunidad_cant),
	KEY unidad_cant_real (codunidad_cant_real)
) ENGINE = INNODB DEFAULT CHARSET = latin1 COMMENT = 'Guarda el detalle de cada orden de trabajo ot';

CREATE TABLE carlub_prueba5.parametros (
	id_parametro INT (11) NOT NULL AUTO_INCREMENT,
	empresa VARCHAR (255) DEFAULT NULL,
	ruta VARCHAR (255) NOT NULL,
	PRIMARY KEY (id_parametro)
) ENGINE = MyISAM DEFAULT CHARSET = utf8;

CREATE TABLE carlub_prueba5.plantas (
	id_planta INT (11) NOT NULL AUTO_INCREMENT,
	descripcion VARCHAR (100) NOT NULL,
	codigo_empresa VARCHAR (4) DEFAULT NULL,
	consecutivo INT (11) DEFAULT '0',
	activo TINYINT (1) NOT NULL DEFAULT '1',
	fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	id_usuario INT (11) NOT NULL,
	PRIMARY KEY (id_planta)
) ENGINE = INNODB DEFAULT CHARSET = latin1;

CREATE TABLE carlub_prueba5.procedimientos_tareas (
	id_procedimientos_tareas INT (11) NOT NULL AUTO_INCREMENT,
	id_tareas INT (11) NOT NULL,
	descripcion VARCHAR (100) NOT NULL,
	orden INT (11) NOT NULL,
	activo TINYINT (1) NOT NULL DEFAULT '1',
	fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	id_usuario INT (11) NOT NULL,
	PRIMARY KEY (id_procedimientos_tareas),
	KEY tarea (id_tareas)
) ENGINE = INNODB DEFAULT CHARSET = latin1;

CREATE TABLE carlub_prueba5.secciones (
	id_secciones INT (11) NOT NULL AUTO_INCREMENT,
	id_planta INT (11) NOT NULL,
	descripcion VARCHAR (100) CHARACTER
SET utf8 COLLATE utf8_spanish_ci NOT NULL,
 codigo_empresa VARCHAR (10) DEFAULT NULL,
 consecutivo INT (11) DEFAULT '0',
 activo TINYINT (1) NOT NULL DEFAULT '1',
 fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 id_usuario INT (11) NOT NULL,
 PRIMARY KEY (id_secciones),
 KEY planta (id_planta)
) ENGINE = INNODB DEFAULT CHARSET = latin1;

CREATE TABLE carlub_prueba5.simbologia (
	id_simbologia INT (11) NOT NULL AUTO_INCREMENT,
	id_frecuencia INT (11) NOT NULL,
	id_aplicacion INT (11) NOT NULL,
	id_lubricante INT (11) NOT NULL,
	descripcion VARCHAR (100) NOT NULL,
	ruta VARCHAR (100) NOT NULL,
	categoria VARCHAR (4) NOT NULL,
	clase VARCHAR (10) NOT NULL,
	fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	id_usuario INT (11) NOT NULL,
	activo TINYINT (1) NOT NULL DEFAULT '1',
	PRIMARY KEY (id_simbologia),
	KEY frecuencia (id_frecuencia),
	KEY aplicacion (id_aplicacion),
	KEY clasificacion (id_lubricante)
) ENGINE = INNODB AUTO_INCREMENT = 50 DEFAULT CHARSET = latin1 COMMENT = 'tabla que contiene datos para el manejo de la simbología';

INSERT INTO carlub_prueba5.simbologia
VALUES
	(
		'25',
		'6',
		'17',
		'11',
		'Bimestral_MARRON_Azul_H2_BLANCO_NLGI 2.jpg',
		'ECOPETROL/imagenes/rotulos/',
		'H2',
		'Sintetico',
		'2018-04-25 16:10:45',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.simbologia
VALUES
	(
		'26',
		'5',
		'17',
		'11',
		'Mensual_MARRON_Azul_H2_BLANCO_NLGI 2.jpg',
		'ECOPETROL/imagenes/rotulos/',
		'H2',
		'Sintetico',
		'2018-04-25 16:10:45',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.simbologia
VALUES
	(
		'27',
		'3',
		'30',
		'12',
		'Semanal_AZUL OSCURO_Amarillo_H2_LILA_SAE 15W40.jpg',
		'ECOPETROL/imagenes/rotulos/',
		'H2',
		'Mineral',
		'2018-04-25 16:10:45',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.simbologia
VALUES
	(
		'28',
		'3',
		'8',
		'9',
		'Semanal_AZUL REY_Azul_H2_AZUL CLARO_ISO 46.jpg',
		'ECOPETROL/imagenes/rotulos/',
		'H2',
		'Sintetico',
		'2018-04-25 16:10:45',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.simbologia
VALUES
	(
		'29',
		'3',
		'8',
		'3',
		'Semanal_AZUL REY_Amarillo_H2_BLANCO_ISO 100.jpg',
		'ECOPETROL/imagenes/rotulos/',
		'H2',
		'Mineral',
		'2018-04-25 16:10:45',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.simbologia
VALUES
	(
		'31',
		'3',
		'7',
		'9',
		'Semanal_NEGRO_Azul_H2_AZUL CLARO_ISO 46.jpg',
		'ECOPETROL/imagenes/rotulos/',
		'H2',
		'Sintetico',
		'2018-04-25 16:10:45',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.simbologia
VALUES
	(
		'34',
		'3',
		'9',
		'19',
		'Semanal_ROJO_Amarillo_H2_MORADO CLARO_ISO 680.jpg',
		'ECOPETROL/imagenes/rotulos/',
		'H2',
		'Mineral',
		'2018-04-25 16:10:45',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.simbologia
VALUES
	(
		'35',
		'3',
		'9',
		'6',
		'Semanal_ROJO_Azul_H2_NEGRO_ISO 150.jpg',
		'ECOPETROL/imagenes/rotulos/',
		'H2',
		'Sintetico',
		'2018-04-25 16:10:45',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.simbologia
VALUES
	(
		'36',
		'8',
		'9',
		'19',
		'Semestral_ROJO_Amarillo_H2_MORADO CLARO_ISO 680.jpg',
		'ECOPETROL/imagenes/rotulos/',
		'H2',
		'Mineral',
		'2018-04-25 16:10:45',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.simbologia
VALUES
	(
		'37',
		'7',
		'30',
		'12',
		'Trimestral_AZUL OSCURO_Amarillo_H2_LILA_SAE 15W40.jpg',
		'ECOPETROL/imagenes/rotulos/',
		'H2',
		'Mineral',
		'2018-04-25 16:10:45',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.simbologia
VALUES
	(
		'38',
		'7',
		'8',
		'9',
		'Trimestral_AZUL REY_Azul_H2_AZUL CLARO_ISO 46.jpg',
		'ECOPETROL/imagenes/rotulos/',
		'H2',
		'Sintetico',
		'2018-04-25 16:10:45',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.simbologia
VALUES
	(
		'39',
		'7',
		'8',
		'3',
		'Trimestral_AZUL REY_Amarillo_H2_BLANCO_ISO 100.jpg',
		'ECOPETROL/imagenes/rotulos/',
		'H2',
		'Mineral',
		'2018-04-25 16:10:45',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.simbologia
VALUES
	(
		'41',
		'7',
		'28',
		'11',
		'Trimestral_GRIS CLARO_Amarillo_H2_BLANCO_NLGI 2.jpg',
		'ECOPETROL/imagenes/rotulos/',
		'H2',
		'Mineral',
		'2018-04-25 16:10:45',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.simbologia
VALUES
	(
		'42',
		'7',
		'17',
		'11',
		'Trimestral_MARRON_Azul_H2_BLANCO_NLGI 2.jpg',
		'ECOPETROL/imagenes/rotulos/',
		'H2',
		'Sintetico',
		'2018-04-25 16:10:45',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.simbologia
VALUES
	(
		'44',
		'7',
		'7',
		'9',
		'Trimestral_NEGRO_Azul_H2_AZUL CLARO_ISO 46.jpg',
		'ECOPETROL/imagenes/rotulos/',
		'H2',
		'Sintetico',
		'2018-04-25 16:10:45',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.simbologia
VALUES
	(
		'48',
		'7',
		'9',
		'6',
		'Trimestral_ROJO_Azul_H2_NEGRO_ISO 150.jpg',
		'ECOPETROL/imagenes/rotulos/',
		'H2',
		'Sintetico',
		'2018-04-25 16:10:45',
		'2',
		'1'
	);

INSERT INTO carlub_prueba5.simbologia
VALUES
	(
		'49',
		'7',
		'17',
		'20',
		'Trimestral_MARRON_Azul_H2_ROJO_NLGI 1.jpg',
		'ECOPETROL/imagenes/rotulos/',
		'H2',
		'Sintetico',
		'2018-05-04 13:20:13',
		'2',
		'1'
	);

CREATE TABLE carlub_prueba5.tareas (
	id_tareas INT (11) NOT NULL AUTO_INCREMENT,
	descripcion VARCHAR (30) NOT NULL,
	activo TINYINT (4) NOT NULL DEFAULT '1' COMMENT 'Indica si fue eliminado por e usuario',
	fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	id_usuario INT (11) NOT NULL,
	PRIMARY KEY (id_tareas)
) ENGINE = INNODB AUTO_INCREMENT = 16 DEFAULT CHARSET = latin1;

INSERT INTO carlub_prueba5.tareas
VALUES
	(
		'4',
		'Aplicar aceite',
		'1',
		'2017-07-27 19:52:26',
		'2'
	);

INSERT INTO carlub_prueba5.tareas
VALUES
	(
		'5',
		'Cambiar aceite',
		'1',
		'2017-07-27 19:52:39',
		'2'
	);

INSERT INTO carlub_prueba5.tareas
VALUES
	(
		'8',
		'Reengrasar',
		'1',
		'2017-08-04 15:07:17',
		'2'
	);

INSERT INTO carlub_prueba5.tareas
VALUES
	(
		'9',
		'Revisar nivel',
		'1',
		'2017-07-27 19:53:53',
		'2'
	);

INSERT INTO carlub_prueba5.tareas
VALUES
	(
		'10',
		'Tomar muestra',
		'1',
		'2017-07-27 19:54:26',
		'2'
	);

INSERT INTO carlub_prueba5.tareas
VALUES
	(
		'11',
		'Aplicar lubricante',
		'1',
		'2017-08-04 15:08:06',
		'2'
	);

INSERT INTO carlub_prueba5.tareas
VALUES
	(
		'12',
		'Cambiar grasa',
		'1',
		'2017-08-14 07:00:00',
		'2'
	);

INSERT INTO carlub_prueba5.tareas
VALUES
	(
		'13',
		'Aplicar grasa',
		'1',
		'2017-08-14 07:00:00',
		'2'
	);

INSERT INTO carlub_prueba5.tareas
VALUES
	(
		'14',
		'Chequear Nivel (OperaciÃ³n)',
		'1',
		'2017-09-01 18:33:33',
		'3'
	);

INSERT INTO carlub_prueba5.tareas
VALUES
	(
		'15',
		'Revisar estado del aceite',
		'1',
		'2018-02-10 13:56:47',
		'3'
	);

CREATE TABLE carlub_prueba5.tipo_usuario (
	id_tipo_usuario INT (11) NOT NULL,
	descripcion VARCHAR (120) NOT NULL,
	activo INT (11) NOT NULL DEFAULT '1',
	fecharegistro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	id_usuario INT (11) NOT NULL,
	PRIMARY KEY (id_tipo_usuario)
) ENGINE = INNODB DEFAULT CHARSET = latin1;

INSERT INTO carlub_prueba5.tipo_usuario
VALUES
	(
		'1',
		'Administrador',
		'1',
		'2018-06-05 19:55:01',
		'2'
	);

CREATE TABLE carlub_prueba5.tpm_paginacion_carta (
	id_usuario INT (20) NOT NULL DEFAULT '0',
	id_equipos INT (11) NOT NULL DEFAULT '0',
	pagina INT (11) NOT NULL DEFAULT '0'
) ENGINE = MyISAM DEFAULT CHARSET = latin1;

CREATE TABLE carlub_prueba5.unidades (
	id_unidades INT (11) NOT NULL AUTO_INCREMENT,
	descripcion VARCHAR (15) NOT NULL,
	abreviatura VARCHAR (10) NOT NULL,
	activo TINYINT (1) NOT NULL DEFAULT '1',
	fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	id_usuario INT (11) NOT NULL,
	PRIMARY KEY (id_unidades)
) ENGINE = INNODB AUTO_INCREMENT = 8 DEFAULT CHARSET = latin1;

INSERT INTO carlub_prueba5.unidades
VALUES
	(
		'1',
		'Galones',
		'Gal',
		'1',
		'2017-07-27 21:04:57',
		'2'
	);

INSERT INTO carlub_prueba5.unidades
VALUES
	(
		'2',
		'Gramos',
		'Gr',
		'1',
		'2017-07-27 21:05:13',
		'2'
	);

INSERT INTO carlub_prueba5.unidades
VALUES
	(
		'3',
		'Litros',
		'Lt',
		'1',
		'2017-08-05 14:19:14',
		'2'
	);

INSERT INTO carlub_prueba5.unidades
VALUES
	(
		'4',
		'Mililitro',
		'Ml',
		'1',
		'2017-08-05 07:00:00',
		'2'
	);

INSERT INTO carlub_prueba5.unidades
VALUES
	(
		'5',
		'Dias',
		'Dias',
		'1',
		'2017-08-05 07:00:00',
		'2'
	);

INSERT INTO carlub_prueba5.unidades
VALUES
	(
		'6',
		'Horas',
		'Horas',
		'1',
		'2017-08-05 07:00:00',
		'2'
	);

INSERT INTO carlub_prueba5.unidades
VALUES
	(
		'7',
		'Predictiva',
		'Predic.',
		'1',
		'2017-08-23 07:00:00',
		'2'
	);

CREATE TABLE carlub_prueba5.usuarios (
	id_usuario INT (20) NOT NULL AUTO_INCREMENT,
	id_facebook VARCHAR (100) CHARACTER
SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
 tipo_usuario INT (11) NOT NULL DEFAULT '1',
 email VARCHAR (200) CHARACTER
SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
 nombres VARCHAR (200) CHARACTER
SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
 apellidos VARCHAR (200) CHARACTER
SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
 tipo_documento INT (2) DEFAULT NULL,
 numero_documento VARCHAR (20) CHARACTER
SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
 telefono VARCHAR (20) CHARACTER
SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
 pass VARCHAR (100) CHARACTER
SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
 fecha_registro date DEFAULT NULL,
 pais INT (11) DEFAULT NULL,
 ciudad INT (11) DEFAULT NULL,
 activo INT (1) DEFAULT '1',
 foto INT (1) DEFAULT '0' COMMENT '1: Foto Local, 2: Foto Face, 0: Sin Foto',
 fecha_recordar datetime NOT NULL COMMENT 'fecha en la que solicito reseteo de contraseña',
 codigo_reseteo VARCHAR (100) CHARACTER
SET latin1 COLLATE latin1_spanish_ci NOT NULL COMMENT 'Código único generado para el reseteo de la contraseña.',
 duenocliente INT (11) DEFAULT NULL,
 PRIMARY KEY (id_usuario)
) ENGINE = INNODB AUTO_INCREMENT = 3 DEFAULT CHARSET = latin1;

INSERT INTO carlub_prueba5.usuarios
VALUES
	(
		'2',
		NULL,
		'1',
		'asdf',
		'Nueva',
		'Empresa',
		'1',
		'0',
		'0',
		'e10adc3949ba59abbe56e057f20f883e',
		0000 - 00 - 00,
		'0',
		'0',
		'1',
		'0',
		'0000-00-00 00:00:00',
		'',
		NULL
	);

CREATE TABLE carlub_prueba5.usuarios_parametros (
	id_parametro INT (11) DEFAULT NULL,
	id_usuario INT (11) DEFAULT NULL,
	lubrimaq INT (11) DEFAULT NULL,
	duenocliente INT (11) DEFAULT NULL
) ENGINE = MyISAM DEFAULT CHARSET = utf8;

