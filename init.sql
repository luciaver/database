/*
SQLyog Community v13.3.0 (64 bit)
MySQL - 10.4.32-MariaDB : Database - practicalmgsi
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`practicalmgsi` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `practicalmgsi`;

/*Table structure for table `alergenos` */

DROP TABLE IF EXISTS `alergenos`;

CREATE TABLE `alergenos` (
  `id` int(11) NOT NULL,
  `icono` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `descripcion` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `alergenos` */

insert  into `alergenos`(`id`,`icono`,`nombre`,`descripcion`) values 
(1,'?','Gluten','Presente en el pan'),
(2,'?','Lactosa','Presente en queso y mayonesa'),
(3,'?','Frutos secos','Puede contener trazas');

/*Table structure for table `alumno` */

DROP TABLE IF EXISTS `alumno`;

CREATE TABLE `alumno` (
  `email` varchar(100) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `alta` enum('true','false') DEFAULT NULL,
  `alergenos` varchar(350) DEFAULT NULL,
  `curso` enum('1ºESO','2ºESO','3ºESO','4ºESO','Grado Medio 1º año','Grado Medio 2º año') DEFAULT NULL,
  PRIMARY KEY (`email`),
  CONSTRAINT `alumno_ibfk_1` FOREIGN KEY (`email`) REFERENCES `usuario` (`email`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `alumno` */

insert  into `alumno`(`email`,`nombre`,`alta`,`alergenos`,`curso`) values 
('','dan','true',NULL,'1ºESO'),
('faes@gmail.com','Rafa Martinez Soles','true',NULL,'Grado Medio 1º año'),
('juan@alumno.com','Juan López','false','Frutos secos','Grado Medio 1º año'),
('luciavera@gmail.com','Lucia Vera Lopez','true',NULL,'2ºESO'),
('maria@alumno.com','María Gómez','true','Gluten,Lactosa','4ºESO'),
('sara@gmail.com','Sara Martienz Esquer','true',NULL,'1ºESO');

/*Table structure for table `bocadillos` */

DROP TABLE IF EXISTS `bocadillos`;

CREATE TABLE `bocadillos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(250) DEFAULT NULL,
  `coste` decimal(5,2) DEFAULT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `estado` enum('CALIENTE','FRIO') DEFAULT NULL,
  `alergenos` varchar(50) DEFAULT NULL,
  `ingredientes` varchar(50) DEFAULT NULL,
  `Dia_semana` varchar(10) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `bocadillos` */

insert  into `bocadillos`(`id`,`descripcion`,`coste`,`nombre`,`estado`,`alergenos`,`ingredientes`,`Dia_semana`) values 
(8,NULL,2.00,'Tomatito','CALIENTE','null','tomate,panns','Lunes'),
(9,NULL,3.00,'Tortilla','CALIENTE','huevo','huevo,patatas,pan','Martes'),
(10,NULL,3.00,'Salmon','CALIENTE','Pescado','Pesc,pan','Miercoles'),
(11,NULL,3.00,'Salmon','FRIO','Pescado','Pesc,pan','Jueves'),
(12,NULL,3.00,'Salmon','CALIENTE','Pescado','Pescado','Viernes'),
(13,'Bocadillo de jamón y queso',3.50,'Jamón Queso','CALIENTE','Lactosa','Pan, Jamón, Queso','Lunes'),
(14,'Bocadillo vegetal',4.00,'Vegetal','FRIO','Ninguno','Pan, Lechuga, Tomate, Zanahoria','Martes'),
(15,'Bocadillo de pollo',4.50,'Pollo','CALIENTE','Ninguno','Pan, Pollo, Mayonesa','Miercoles'),
(16,'Bocadillo de atún',4.00,'Atún','CALIENTE','Pescado','Pan, Atún, Cebolla, Mayonesa','Jueves'),
(17,'Bocadillo de chorizo',4.50,'Chorizo','CALIENTE','Ninguno','Pan, Chorizo, Pimiento','Viernes'),
(18,'Bocadillo de tortilla',3.00,'Tortilla','CALIENTE','Huevo','Pan, Tortilla, Cebolla','Lunes'),
(19,'Bocadillo de salami',4.50,'Salami','FRIO','Ninguno','Pan, Salami, Queso','Martes'),
(20,'Bocadillo de pavo',4.00,'Pavo','FRIO','Ninguno','Pan, Pavo, Lechuga, Tomate','Miercoles'),
(21,NULL,2.00,'Aquaservice','FRIO','agua','agua','');

/*Table structure for table `bocadillos_alergenos` */

DROP TABLE IF EXISTS `bocadillos_alergenos`;

CREATE TABLE `bocadillos_alergenos` (
  `id_bocadillos` int(11) NOT NULL,
  `id_alergenos` int(11) NOT NULL,
  PRIMARY KEY (`id_bocadillos`,`id_alergenos`),
  KEY `id_alergenos` (`id_alergenos`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `bocadillos_alergenos` */

/*Table structure for table `pedidos` */

DROP TABLE IF EXISTS `pedidos`;

CREATE TABLE `pedidos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `estado` enum('activo','cancelado') DEFAULT 'activo',
  `fecha` date DEFAULT NULL,
  `Bocadillos` varchar(30) DEFAULT NULL,
  `precio` decimal(5,2) NOT NULL,
  `email_alumno` varchar(50) NOT NULL,
  `nombre_bocadillo` varchar(50) NOT NULL,
  `fecha_pedido` datetime DEFAULT current_timestamp(),
  `fecha_cancelado` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `pedidos` */

insert  into `pedidos`(`id`,`estado`,`fecha`,`Bocadillos`,`precio`,`email_alumno`,`nombre_bocadillo`,`fecha_pedido`,`fecha_cancelado`) values 
(1,'',NULL,NULL,0.00,'','','2025-06-06 18:23:04',NULL),
(2,'','2025-05-28',NULL,0.00,'','','2025-06-06 18:23:04',NULL),
(3,'','2025-12-16',NULL,0.00,'','','2025-06-06 18:23:04',NULL),
(4,'',NULL,NULL,2.00,'faes@gmail.com','Tomatito','2025-06-06 18:23:04',NULL),
(5,'',NULL,NULL,2.00,'faes@gmail.com','Tomatito','2025-06-06 18:23:04',NULL),
(6,'',NULL,NULL,2.00,'juan@alumno.com','Tomatito','2025-06-06 18:23:04',NULL),
(7,'',NULL,NULL,3.00,'juan@alumno.com','Tortilla','2025-06-06 18:23:04',NULL),
(8,'',NULL,NULL,2.00,'','Bocadillo Caliente de tortilla','2025-06-06 18:23:20',NULL),
(9,'',NULL,NULL,2.00,'','Bocadillo frío de Jamón Serrano','2025-06-06 18:23:27',NULL),
(10,'',NULL,NULL,2.00,'','Bocadillo frío de Jamón Serrano','2025-06-06 18:23:33',NULL),
(11,'',NULL,NULL,2.00,'','Bocadillo Caliente de tortilla','2025-06-06 18:23:59',NULL),
(12,'',NULL,NULL,2.00,'','Bocadillo Caliente de tortilla','2025-06-06 18:24:41',NULL),
(13,'cancelado',NULL,NULL,2.00,'','Bocadillo Caliente de tortilla','2025-06-06 18:25:49','2025-06-06 18:25:51'),
(14,'cancelado',NULL,NULL,2.00,'','Bocadillo Caliente de tortilla','2025-06-06 18:42:26','2025-06-08 12:43:04'),
(15,'',NULL,NULL,2.00,'faes@gmail.com','Tomatito','2025-06-06 19:19:38',NULL),
(16,'cancelado',NULL,NULL,2.00,'','Bocadillo Caliente de tortilla','2025-06-06 19:22:08','2025-06-08 12:42:37'),
(17,'cancelado',NULL,NULL,2.00,'','Bocadillo Caliente de tortilla','2025-06-06 19:22:44','2025-06-06 19:23:08'),
(18,'cancelado',NULL,NULL,2.00,'','Bocadillo Caliente de tortilla','2025-06-08 12:38:14','2025-06-08 12:38:21'),
(19,'cancelado',NULL,NULL,2.00,'','Bocadillo Caliente de tortilla','2025-06-08 12:38:23','2025-06-08 12:39:38'),
(20,'cancelado',NULL,NULL,2.00,'','Bocadillo Caliente de tortilla','2025-06-08 12:42:39','2025-06-08 12:42:42'),
(21,'cancelado',NULL,NULL,2.00,'','Bocadillo Caliente de tortilla','2025-06-08 12:43:06','2025-06-08 12:43:08'),
(22,'cancelado',NULL,NULL,2.00,'','Bocadillo Caliente de tortilla','2025-06-08 20:53:17','2025-06-08 20:53:35'),
(23,'cancelado',NULL,NULL,2.00,'','Bocadillo frío de Jamón Serrano','2025-06-08 20:53:38','2025-06-08 20:54:28'),
(24,'cancelado',NULL,NULL,2.00,'','Bocadillo Caliente de tortilla','2025-06-08 20:54:33','2025-06-08 20:54:35'),
(25,'cancelado',NULL,NULL,2.00,'','Bocadillo frío de Jamón Serrano','2025-06-08 20:54:38','2025-06-08 20:54:41'),
(26,'cancelado',NULL,NULL,2.00,'','Bocadillo Caliente de tortilla','2025-06-08 20:54:43','2025-06-08 20:54:45'),
(27,'cancelado',NULL,NULL,2.00,'','Bocadillo Caliente de tortilla','2025-06-09 10:23:16','2025-06-09 10:23:23'),
(28,'cancelado',NULL,NULL,2.00,'','Bocadillo frío de Jamón Serrano','2025-06-09 10:23:27','2025-06-09 10:40:23'),
(29,'cancelado',NULL,NULL,2.00,'','Bocadillo Caliente de tortilla','2025-06-09 10:40:28','2025-06-09 10:40:34'),
(30,'cancelado',NULL,NULL,2.00,'','Bocadillo Caliente de tortilla','2025-06-09 10:40:37','2025-06-09 10:40:48'),
(31,'cancelado',NULL,NULL,2.00,'','Bocadillo Caliente de tortilla','2025-06-09 10:40:50','2025-06-09 10:44:09'),
(32,'cancelado',NULL,NULL,2.00,'','Bocadillo Caliente de tortilla','2025-06-09 10:44:15','2025-06-09 10:59:51'),
(33,'cancelado',NULL,NULL,2.00,'','Bocadillo Caliente de tortilla','2025-06-09 10:59:56','2025-06-09 21:14:17'),
(34,'cancelado',NULL,NULL,2.00,'','Bocadillo Caliente de tortilla','2025-06-09 21:14:20','2025-06-09 21:31:22'),
(35,'activo',NULL,NULL,2.00,'','Bocadillo Caliente de tortilla','2025-06-09 21:31:24',NULL),
(36,'',NULL,NULL,2.00,'juan@alumno.com','Tomatito','2025-06-10 09:54:11',NULL),
(37,'cancelado',NULL,NULL,2.00,'','Bocadillo Caliente de tortilla','2025-06-12 15:55:53','2025-06-12 16:04:57'),
(38,'cancelado',NULL,NULL,2.00,'','Bocadillo frío de Jamón Serrano','2025-06-12 16:04:59','2025-06-12 16:05:01'),
(39,'cancelado',NULL,NULL,2.00,'','Bocadillo Caliente de tortilla','2025-06-17 18:40:26','2025-06-17 18:40:30');

/*Table structure for table `usuario` */

DROP TABLE IF EXISTS `usuario`;

CREATE TABLE `usuario` (
  `email` varchar(100) NOT NULL,
  `PASSWORD` varchar(255) DEFAULT NULL,
  `rol` enum('Alumno','Cocina','Admin') DEFAULT NULL,
  `nombre_completo` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `usuario` */

insert  into `usuario`(`email`,`PASSWORD`,`rol`,`nombre_completo`) values 
('','','Alumno','dan'),
('admin@sistema.com','admin000','Admin','Administrador'),
('chef@cocina.com','cocina789','Cocina','Cocina'),
('faes@gmail.com','Orihuela6','Admin','Administrador'),
('juan@alumno.com','clave456','Alumno','Juan López'),
('luciavera@gmail.com','Alumno77','Alumno','Lucia Vera Lopez'),
('maria@alumno.com','clave123','Alumno','María Gómez'),
('sara@gmail.com','$2y$10$3qhPzjXhjEYiWTkpmqM/Q.9ZGtgZGB822ukifDob.fdqBUBrkjYwS','Alumno','Sara Martienz Esquer');

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
