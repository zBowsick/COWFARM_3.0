-- Script de CowFarm adaptado para TiDB Cloud (compatible con MySQL/MariaDB).
-- Se puede ejecutar varias veces: borra y vuelve a crear las tablas.
SET FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `ajustes_inventario`;
DROP TABLE IF EXISTS `categorias`;
DROP TABLE IF EXISTS `detalle_pedido`;
DROP TABLE IF EXISTS `direcciones`;
DROP TABLE IF EXISTS `gastos_operativos`;
DROP TABLE IF EXISTS `impuestos`;
DROP TABLE IF EXISTS `metodos_pago`;
DROP TABLE IF EXISTS `metodos_pago_catalogo`;
DROP TABLE IF EXISTS `pagos`;
DROP TABLE IF EXISTS `pedidos`;
DROP TABLE IF EXISTS `productos`;
DROP TABLE IF EXISTS `producto_imagenes`;
DROP TABLE IF EXISTS `promociones`;
DROP TABLE IF EXISTS `proveedores`;
DROP TABLE IF EXISTS `resenas`;
DROP TABLE IF EXISTS `usuarios`;
DROP TABLE IF EXISTS `ventas`;

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";

START TRANSACTION;

SET time_zone = "+00:00";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;

/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;

/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;

/*!40101 SET NAMES utf8mb4 */;

CREATE TABLE `ajustes_inventario` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `producto_id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `motivo` varchar(255) NOT NULL,
  `stock_resultante` int(11) NOT NULL,
  `fecha` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `producto_id` (`producto_id`),
  KEY `usuario_id` (`usuario_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `categorias` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `slug` varchar(120) DEFAULT NULL,
  `descripcion` varchar(500) DEFAULT NULL,
  `imagen_url` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci AUTO_INCREMENT=14;

INSERT INTO `categorias` (`id`, `nombre`, `slug`, `descripcion`, `imagen_url`) VALUES
(1, 'Ganado', 'ganado', NULL, '/uploads/categorias/7537eb715469422bbdc28ad78e027175.jpg'),
(2, 'Insumo', 'insumo', NULL, '/uploads/categorias/26bc0ff59bea4ffc8b23a0c7c6c01368.jpg'),
(3, 'Cultivos', 'cultivos', NULL, '/uploads/categorias/fa58068765574028bbed6e5dc32cbe89.webp'),
(6, 'maquinaria', 'maquinaria', NULL, '/uploads/categorias/69d532ae81e24685b874605b51fe7092.avif'),
(13, 'fertilizantes', 'fertilizantes', 'fertilizantes', '/uploads/categorias/f36a04bd87ee4c69b0b44e1e652dd8a6.webp');

CREATE TABLE `detalle_pedido` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `pedido_id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_unitario` decimal(12,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `pedido_id` (`pedido_id`),
  KEY `producto_id` (`producto_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci AUTO_INCREMENT=29;

INSERT INTO `detalle_pedido` (`id`, `pedido_id`, `producto_id`, `cantidad`, `precio_unitario`, `subtotal`) VALUES
(5, 6, 5, 3, 200000.00, 600000.00),
(6, 8, 7, 1, 10000000.00, 10000000.00),
(7, 9, 1, 1, 150000.00, 150000.00),
(8, 10, 6, 1, 1000.00, 1000.00),
(9, 11, 4, 1, 150000.00, 150000.00),
(10, 12, 5, 1, 200000.00, 200000.00),
(11, 13, 1, 1, 150000.00, 150000.00),
(12, 14, 4, 1, 150000.00, 150000.00),
(13, 16, 6, 2, 1000.00, 2000.00),
(14, 17, 9, 1, 1000000.00, 1000000.00),
(15, 18, 9, 1, 1000000.00, 1000000.00),
(16, 19, 9, 1, 1000000.00, 1000000.00),
(17, 20, 9, 1, 1000000.00, 1000000.00),
(18, 21, 9, 1, 1000000.00, 1000000.00),
(19, 22, 9, 1, 1000000.00, 1000000.00),
(20, 23, 9, 1, 1000000.00, 1000000.00),
(21, 24, 9, 1, 1000000.00, 1000000.00),
(22, 25, 9, 1, 1000000.00, 1000000.00),
(23, 26, 9, 21, 1000000.00, 21000000.00),
(24, 27, 9, 1, 1000000.00, 1000000.00),
(25, 28, 3, 1, 20000.00, 20000.00),
(26, 29, 12, 1, 100000000.00, 100000000.00),
(27, 30, 5, 1, 200000.00, 200000.00),
(28, 31, 3, 1, 20000.00, 20000.00);

CREATE TABLE `direcciones` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `usuario_id` int(11) NOT NULL,
  `departamento` varchar(100) NOT NULL,
  `municipio` varchar(100) NOT NULL,
  `vereda` varchar(100) DEFAULT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `usuario_id` (`usuario_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci AUTO_INCREMENT=2;

INSERT INTO `direcciones` (`id`, `usuario_id`, `departamento`, `municipio`, `vereda`, `direccion`) VALUES
(1, 11, 'Caquetá', 'Florencia', 'el rosal', 'cra 43 #75 este');

CREATE TABLE `gastos_operativos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `venta_id` int(11) NOT NULL,
  `vendedor_id` int(11) NOT NULL,
  `tipo` enum('TRANSPORTE','EMPAQUE','LOGISTICA','OTRO') NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `monto` decimal(12,2) NOT NULL,
  `fecha` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `venta_id` (`venta_id`),
  KEY `vendedor_id` (`vendedor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `impuestos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `porcentaje` decimal(5,2) NOT NULL,
  `activo` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `metodos_pago` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci AUTO_INCREMENT=2;

INSERT INTO `metodos_pago` (`id`, `nombre`, `descripcion`, `activo`) VALUES
(1, 'nequi', 'billetera Digitital', 1);

CREATE TABLE `metodos_pago_catalogo` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `activo` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `pagos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `pedido_id` int(11) NOT NULL,
  `metodo_pago` enum('EFECTIVO','NEQUI','DAVIPLATA','TRANSFERENCIA','TARJETA') NOT NULL,
  `monto` decimal(12,2) NOT NULL,
  `estado` enum('PENDIENTE','PAGADO','RECHAZADO') NOT NULL,
  `fecha_pago` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `pedido_id` (`pedido_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci AUTO_INCREMENT=20;

INSERT INTO `pagos` (`id`, `pedido_id`, `metodo_pago`, `monto`, `estado`, `fecha_pago`) VALUES
(1, 12, 'NEQUI', 200000.00, 'PENDIENTE', '2026-09-02 20:42:00'),
(2, 13, 'NEQUI', 150000.00, 'PENDIENTE', '2026-09-02 20:48:43'),
(3, 14, 'NEQUI', 150000.00, 'PENDIENTE', '2026-09-02 21:44:32'),
(4, 16, 'NEQUI', 2000.00, 'PENDIENTE', '2026-09-02 21:45:42'),
(5, 17, 'NEQUI', 1000000.00, 'PENDIENTE', '2026-09-14 14:39:16'),
(6, 18, 'NEQUI', 1000000.00, 'PENDIENTE', '2026-09-14 14:53:49'),
(7, 19, 'NEQUI', 1000000.00, 'PENDIENTE', '2026-09-14 15:05:36'),
(8, 20, 'NEQUI', 1000000.00, 'PENDIENTE', '2026-09-14 15:08:33'),
(9, 21, 'NEQUI', 1000000.00, 'PENDIENTE', '2026-09-14 15:16:22'),
(10, 22, 'NEQUI', 1000000.00, 'PENDIENTE', '2026-09-15 17:45:43'),
(11, 23, 'NEQUI', 1000000.00, 'PENDIENTE', '2026-09-15 17:48:29'),
(12, 24, 'NEQUI', 1000000.00, 'PENDIENTE', '2026-09-15 17:48:40'),
(13, 25, 'NEQUI', 1000000.00, 'PENDIENTE', '2026-09-15 19:11:05'),
(14, 26, 'NEQUI', 21000000.00, 'PENDIENTE', '2026-09-15 19:35:54'),
(15, 27, 'NEQUI', 1000000.00, 'PENDIENTE', '2026-09-15 21:50:42'),
(16, 28, 'NEQUI', 20000.00, 'PENDIENTE', '2026-10-16 15:58:04'),
(17, 29, 'NEQUI', 100000000.00, 'PENDIENTE', '2026-11-13 14:17:06'),
(18, 30, 'NEQUI', 200000.00, 'PENDIENTE', '2026-11-13 15:06:31'),
(19, 31, 'NEQUI', 20000.00, 'PENDIENTE', '2026-11-13 15:23:23');

CREATE TABLE `pedidos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `comprador_id` int(11) NOT NULL,
  `fecha_pedido` timestamp NULL DEFAULT current_timestamp(),
  `estado` enum('PENDIENTE','ACEPTADO','EN_PREPARACION','EN_CAMINO','ENTREGADO','CANCELADO') NOT NULL,
  `total` decimal(12,2) NOT NULL,
  `distribuidor_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `comprador_id` (`comprador_id`),
  KEY `fk_pedidos_distribuidor` (`distribuidor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci AUTO_INCREMENT=32;

INSERT INTO `pedidos` (`id`, `comprador_id`, `fecha_pedido`, `estado`, `total`, `distribuidor_id`) VALUES
(5, 11, '2026-09-02 17:24:25', 'EN_PREPARACION', 0.00, 9),
(6, 11, '2026-09-02 17:24:29', 'PENDIENTE', 600000.00, NULL),
(7, 11, '2026-09-02 17:27:10', 'PENDIENTE', 0.00, NULL),
(8, 11, '2026-09-02 17:46:07', 'PENDIENTE', 10000000.00, NULL),
(9, 11, '2026-09-02 18:25:23', 'PENDIENTE', 150000.00, NULL),
(10, 11, '2026-09-02 19:55:12', 'PENDIENTE', 1000.00, NULL),
(11, 11, '2026-09-02 20:10:23', 'ACEPTADO', 150000.00, 9),
(12, 11, '2026-09-02 20:42:00', 'PENDIENTE', 200000.00, NULL),
(13, 16, '2026-09-02 20:48:43', 'ENTREGADO', 150000.00, 9),
(14, 17, '2026-09-02 21:44:32', 'ENTREGADO', 150000.00, 9),
(15, 17, '2026-09-02 21:45:06', 'PENDIENTE', 0.00, NULL),
(16, 17, '2026-09-02 21:45:42', 'EN_PREPARACION', 2000.00, 9),
(17, 11, '2026-09-14 14:39:15', 'ENTREGADO', 1000000.00, 9),
(18, 11, '2026-09-14 14:53:49', 'PENDIENTE', 1000000.00, NULL),
(19, 11, '2026-09-14 15:05:36', 'PENDIENTE', 1000000.00, NULL),
(20, 11, '2026-09-14 15:08:33', 'PENDIENTE', 1000000.00, NULL),
(21, 11, '2026-09-14 15:16:22', 'PENDIENTE', 1000000.00, NULL),
(22, 11, '2026-09-15 17:45:43', 'ENTREGADO', 1000000.00, 9),
(23, 11, '2026-09-15 17:48:29', 'PENDIENTE', 1000000.00, NULL),
(24, 11, '2026-09-15 17:48:40', 'PENDIENTE', 1000000.00, NULL),
(25, 11, '2026-09-15 19:11:05', 'PENDIENTE', 1000000.00, NULL),
(26, 1, '2026-09-15 19:35:54', 'PENDIENTE', 21000000.00, NULL),
(27, 11, '2026-09-15 21:50:42', 'CANCELADO', 1000000.00, NULL),
(28, 11, '2026-10-16 15:58:04', 'PENDIENTE', 20000.00, 9),
(29, 11, '2026-11-13 14:17:06', 'PENDIENTE', 100000000.00, 9),
(30, 11, '2026-11-13 15:06:31', 'PENDIENTE', 200000.00, 9),
(31, 11, '2026-11-13 15:23:23', 'PENDIENTE', 20000.00, 9);

CREATE TABLE `productos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `productor_id` int(11) NOT NULL,
  `categoria_id` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `precio` decimal(12,2) NOT NULL,
  `stock` int(11) NOT NULL,
  `unidad_medida` varchar(50) DEFAULT NULL,
  `fecha_creacion` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `productor_id` (`productor_id`),
  KEY `categoria_id` (`categoria_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci AUTO_INCREMENT=15;

INSERT INTO `productos` (`id`, `productor_id`, `categoria_id`, `nombre`, `descripcion`, `precio`, `stock`, `unidad_medida`, `fecha_creacion`) VALUES
(1, 3, 1, 'ANGUS', '18 meses 36kg', 150000.00, 0, NULL, '2026-08-11 19:29:30'),
(2, 3, 2, 'composte', 'producto para el crecimiento de plantas', 5000.00, 20, NULL, '2026-08-11 19:31:32'),
(3, 3, 3, 'papa', 'semillas de papa pastusa', 20000.00, 1, NULL, '2026-08-11 19:47:25'),
(4, 3, 1, 'BRANGUS', 'NEGRO 500KG', 150000.00, 182, '', '2026-08-11 20:13:33'),
(5, 3, 1, 'BOSMARA 17 MESES', 'VACUNAS AL DIA', 200000.00, 0, NULL, '2026-08-31 12:25:15'),
(6, 12, 1, 'angus', 'gfhkjlñ{', 1000.00, 997, '', '2026-09-02 17:26:32'),
(7, 12, 1, 'angus', '<sdzfgh', 1000.00, 50000, '', '2026-09-02 17:45:14'),
(8, 12, 2, 'composta', 'organica', 50000.00, 500, NULL, '2026-09-02 17:47:14'),
(9, 12, 1, 'charolaise', 'blanca 20 meses', 1000000.00, 40, '', '2026-09-02 20:54:06'),
(10, 12, 1, 'jersey', 'cafe', 1800000.00, 10, NULL, '2026-09-02 20:56:33'),
(11, 19, 6, 'caterpila', 'maquina para recoger cultivo', 2000000.00, 3, NULL, '2026-09-02 21:54:32'),
(12, 12, 6, 'Tuneladora', 'Una tuneladora o minador a sección completa es una máquina capaz de excavar túneles a sección completa, a la vez que colabora en la colocación de la entibación para la sustentación del túnel si ésta es necesaria, ya sea de forma provisional o definitiva.', 100000000.00, 1, '500 tnl', '2026-09-15 19:14:58');

CREATE TABLE `producto_imagenes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `producto_id` int(11) NOT NULL,
  `url_imagen` varchar(500) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `producto_id` (`producto_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci AUTO_INCREMENT=7;

INSERT INTO `producto_imagenes` (`id`, `producto_id`, `url_imagen`) VALUES
(1, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQQeSSvqzzmJV0sQNqwuAnCDT4Ke8TGf6XJP_Z1KbF4n4hXHH7mOIdVIlBa&s=10'),
(2, 9, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRnRAVQbQ75bHXPwCMSRr_wzI7644-nRNL19FCONNoe_CEx7kex2JEw2xFdaeHfToMubWvImp8LxxUvfy5yryqP0g1g44A-MWLOWdzmoQ&s=10'),
(3, 10, 'https://upload.wikimedia.org/wikipedia/commons/c/cb/Jersey_cattle_in_Jersey.jpg?utm_source=es.wikipedia.org&utm_campaign=index&utm_content=original'),
(4, 11, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSOGnWtFhdWDKouKJ3euU93r1N2c4xz9xknOZD3Z3oqig&s=10'),
(5, 12, '/uploads/productos/5e6c68b965c64cb29bf91ecaf9ae35f9.webp');

CREATE TABLE `promociones` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `producto_id` int(11) NOT NULL,
  `porcentaje_descuento` decimal(5,2) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `activo` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `producto_id` (`producto_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `proveedores` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(150) NOT NULL,
  `tipo_insumo` varchar(100) DEFAULT NULL,
  `contacto_nombre` varchar(150) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `fecha_registro` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `resenas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `producto_id` int(11) NOT NULL,
  `comprador_id` int(11) NOT NULL,
  `calificacion` int(11) NOT NULL,
  `comentario` varchar(500) DEFAULT NULL,
  `fecha` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `producto_id` (`producto_id`),
  KEY `comprador_id` (`comprador_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `rol` enum('comprador','vendedor','administrador','distribuidor') NOT NULL,
  `fecha_registro` timestamp NULL DEFAULT current_timestamp(),
  `proveedor_auth` varchar(20) DEFAULT 'local',
  `proveedor_id` varchar(255) DEFAULT NULL,
  `avatar_url` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci AUTO_INCREMENT=21;

INSERT INTO `usuarios` (`id`, `nombre`, `apellido`, `email`, `telefono`, `password`, `rol`, `fecha_registro`, `proveedor_auth`, `proveedor_id`, `avatar_url`) VALUES
(1, 'danna', 'muñoz', 'dannamunri@gmail.com', '3195847722', '995ac82c7bbdcb4fb446bafb7d2921c3$20f04a83507b9e5eaa90742cba5234f96f784fe557edf7520def1f712f63acf4', 'administrador', '2026-08-11 17:59:17', 'google', '112306962108145479117', 'https://lh3.googleusercontent.com/a/ACg8ocJzXahXwKgKZKo52OaqI0QlbcUM6x2YfRdGD7ksfGd6I5cext4Ocg=s96-c'),
(3, 'jenny', 'bautista', 'jennybautista@gmail.com', '3024414403', '64c0b10cec319462e7104644757d625a$7873bbf97f6ee87ca248622aade48cbe11e7193d10c3a7e8d96bd649b5969deb', 'vendedor', '2026-08-11 19:07:36', 'local', NULL, NULL),
(4, 'camilo', 'cuervo', 'camilocuervo@gmail.com', '3114808989', '8e3a931d54bf11542f12619a07284169$5af5877a7cb426be11bbc8a1cb0211c11414e14e6764066846cb69a4fd8837e8', 'comprador', '2026-08-11 19:53:06', 'local', NULL, NULL),
(5, 'ULDARICO', 'ANDRADE', 'uldaricoandrade@gmail.com', '3114808989', 'e88aaed9edd5e51fbd74ea8a94545d4f$e7a1ebc7f1fac85e6df3eab8aee4671f652634c57188e424abecaa0cac8135f5', 'comprador', '2026-08-11 20:15:35', 'local', NULL, NULL),
(7, 'valeria', 'tique', 'valetique@gmail.com', NULL, 'c3e00ae574b8b2b49c87015db1b775d0$15905bcd67d4a06e1e6c9ab2ce3ad03bd3b9862a165b7b6564ac0a12810067f9', 'comprador', '2026-08-18 22:12:17', 'local', NULL, NULL),
(8, 'bladimir', 'murcia', 'bladimirmurcia@gmail.com', '3115874466', '581ce49f4471eb8e204a65b5bc46d538$4ac8f06f7b5e78565d926a4b9ffdd698c6d725c88450c7fb18830a6a47110a85', 'comprador', '2026-08-25 20:32:04', 'local', NULL, NULL),
(9, 'daniel', 'rozo', 'danielrozo@gmail.com', '3146572361', '62eed93c119915b8e248cfef6ffef197$415a19aa2f8f1798e1d71a8cfc79215d3be55fef3619b055e3b336e6d75bbbf6', 'distribuidor', '2026-08-25 21:01:36', 'local', NULL, NULL),
(11, 'David', 'Herrera', 'feliboster@gmail.com', NULL, '7f0dc3dfb80b08a3b480fc0ba9835e2e$8cc94453c53e6b0643784d94a58d3303f6c5ff90d815274a7c6e260ab84e8758', 'comprador', '2026-09-02 17:23:40', 'google', '117255760753558750566', 'https://lh3.googleusercontent.com/a/ACg8ocIaknfuRTNAvrGuhco7y4qUMirRIG_X1-Gr48MqkODwiBpaTpWa=s96-c'),
(12, 'David', 'Herrera', 'feliboster@gmail.co', 'feliboster@gmail.com', 'f73878e44acfc93bd7b131d9b9beaf02$3dbd286adee32f9f19d7328ebeda56e469229438ed1eb41ad99c24a89f83a2ef', 'vendedor', '2026-09-02 17:25:43', 'local', NULL, NULL),
(13, 'David', 'Herrera', 'feliboster@gmail.c', NULL, 'ab101124feb8f0f21bb2560cf2de9f1c$df4a3cc89afda57f5a58b7f55d78e68435035cefdeb4e7c896904d4ed843bfb1', 'administrador', '2026-09-02 17:43:32', 'local', NULL, NULL),
(14, 'camilo', 'cuervo', 'camilo@gmail.com', NULL, '66f550319612cde7886f0f6fd5dd9803$3b25b4f67f8023a2c97ba2892749dd1fdd19b9231c2267a332f3694aede0bf98', 'comprador', '2026-09-02 17:44:29', 'local', NULL, NULL),
(16, 'miguel', 'parra', 'parra@gmail.com', NULL, 'b95e2c00a8f673836d60025d427c88e9$c5fc81b7cf65e29416d779dc0b7fe8f6e822e3cfa10b4ce3f0664917c48963f1', 'administrador', '2026-09-02 20:46:01', 'local', NULL, NULL),
(17, 'sandra', 'rueda', 'sandra@gmail.com', NULL, '1ffa60cb8ceb2680a5c0c4cefdfe9b0a$337763c81011a67282443960cb049af36c6dff1e21052c3fb05da16adf0a4a18', 'comprador', '2026-09-02 21:43:37', 'local', NULL, NULL),
(18, 'uldarico', 'andrade', 'uldarico@gmail.com', NULL, 'f76ee777f95d1eeaa99a3612f88b212a$86de78288046af846fbeccd37d19f6632f0f11886310ba9e12ef4fbddb30093e', 'administrador', '2026-09-02 21:49:08', 'local', NULL, NULL),
(19, 'juan', 'mendez', 'juan@gmail.com', NULL, '3f160c74623ce779fc6e638180b7ddee$ec4e1bfc33ddcc96d30a2340729b89499900f0d6a03c993ef965a35d3246e078', 'vendedor', '2026-09-02 21:53:08', 'local', NULL, NULL),
(20, 'Valeria', 'Espinosa', 'espinosavaleria726@gmail.com', NULL, '8b7db52fb9d117b4aa39bea43e149a05$52d6664b47cde36b9f490aaaa40e0618fbad399061aed2d812bf617221ce4f1c', 'comprador', '2026-09-22 20:25:20', 'google', '112767981924333166201', 'https://lh3.googleusercontent.com/a/ACg8ocIhZ5kGEVbAaRxlbuDy2hpMdi3qONB58JiUppbqgNRkNTgIscW3=s96-c');

CREATE TABLE `ventas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `pedido_id` int(11) NOT NULL,
  `fecha_venta` timestamp NULL DEFAULT current_timestamp(),
  `valor_total` decimal(12,2) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pedido_id` (`pedido_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci AUTO_INCREMENT=4;

INSERT INTO `ventas` (`id`, `pedido_id`, `fecha_venta`, `valor_total`) VALUES
(1, 17, '2026-09-14 14:39:44', 1000000.00),
(2, 14, '2026-09-14 14:40:17', 150000.00),
(3, 22, '2026-09-15 21:49:06', 1000000.00);

ALTER TABLE `ajustes_inventario`
  ADD CONSTRAINT `ajustes_inventario_ibfk_1` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`),
  ADD CONSTRAINT `ajustes_inventario_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`);

ALTER TABLE `detalle_pedido`
  ADD CONSTRAINT `detalle_pedido_ibfk_1` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`),
  ADD CONSTRAINT `detalle_pedido_ibfk_2` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`);

ALTER TABLE `direcciones`
  ADD CONSTRAINT `direcciones_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`);

ALTER TABLE `gastos_operativos`
  ADD CONSTRAINT `gastos_operativos_ibfk_1` FOREIGN KEY (`venta_id`) REFERENCES `ventas` (`id`),
  ADD CONSTRAINT `gastos_operativos_ibfk_2` FOREIGN KEY (`vendedor_id`) REFERENCES `usuarios` (`id`);

ALTER TABLE `pagos`
  ADD CONSTRAINT `pagos_ibfk_1` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`);

ALTER TABLE `pedidos`
  ADD CONSTRAINT `fk_pedidos_distribuidor` FOREIGN KEY (`distribuidor_id`) REFERENCES `usuarios` (`id`),
  ADD CONSTRAINT `pedidos_ibfk_1` FOREIGN KEY (`comprador_id`) REFERENCES `usuarios` (`id`);

ALTER TABLE `productos`
  ADD CONSTRAINT `productos_ibfk_1` FOREIGN KEY (`productor_id`) REFERENCES `usuarios` (`id`),
  ADD CONSTRAINT `productos_ibfk_2` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`);

ALTER TABLE `producto_imagenes`
  ADD CONSTRAINT `producto_imagenes_ibfk_1` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`);

ALTER TABLE `promociones`
  ADD CONSTRAINT `promociones_ibfk_1` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`);

ALTER TABLE `resenas`
  ADD CONSTRAINT `resenas_ibfk_1` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`),
  ADD CONSTRAINT `resenas_ibfk_2` FOREIGN KEY (`comprador_id`) REFERENCES `usuarios` (`id`);

ALTER TABLE `ventas`
  ADD CONSTRAINT `ventas_ibfk_1` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`);

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;

/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;

/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

SET FOREIGN_KEY_CHECKS=1;
