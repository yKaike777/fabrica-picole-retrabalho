CREATE DATABASE  IF NOT EXISTS `picole_manager` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `picole_manager`;
-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: picole_manager
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `picoles`
--

DROP TABLE IF EXISTS `picoles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `picoles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codigo` varchar(50) NOT NULL,
  `nome` varchar(150) NOT NULL,
  `tipo` enum('normal','ao_leite') NOT NULL DEFAULT 'normal',
  `sabor_id` int(11) NOT NULL,
  `tipo_embalagem_id` int(11) DEFAULT NULL,
  `peso_g` decimal(8,2) DEFAULT NULL,
  `preco_venda` decimal(10,2) NOT NULL DEFAULT 0.00,
  `descricao` text DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `sabor_id` (`sabor_id`),
  KEY `tipo_embalagem_id` (`tipo_embalagem_id`),
  CONSTRAINT `picoles_ibfk_1` FOREIGN KEY (`sabor_id`) REFERENCES `sabores` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `picoles_ibfk_2` FOREIGN KEY (`tipo_embalagem_id`) REFERENCES `tipos_embalagem` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `picoles`
--

LOCK TABLES `picoles` WRITE;
/*!40000 ALTER TABLE `picoles` DISABLE KEYS */;
INSERT INTO `picoles` VALUES (1,'P-001','Picolé Morango - Normal','normal',1,1,80.00,2.50,'Picolé tradicional de morango.','2025-11-26 19:44:31'),(2,'P-002','Picolé Chocolate Ao Leite','ao_leite',2,1,90.00,3.00,'Picolé cremoso de chocolate ao leite.','2025-11-26 19:44:31'),(3,'P-003','Picolé Limão - Diet','normal',3,1,80.00,2.20,'Picolé refrescante de limão.','2025-11-26 19:44:31'),(4,'7817863924','docinho','ao_leite',2,1,120.00,7.00,'chuihfivhpswr9ohg','2025-11-26 19:47:57');
/*!40000 ALTER TABLE `picoles` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-26 16:50:58
