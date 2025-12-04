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
-- Table structure for table `aditivos_nutritivos`
--

DROP TABLE IF EXISTS `aditivos_nutritivos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aditivos_nutritivos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(120) NOT NULL,
  `descricao` text DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `nome` (`nome`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aditivos_nutritivos`
--

LOCK TABLES `aditivos_nutritivos` WRITE;
/*!40000 ALTER TABLE `aditivos_nutritivos` DISABLE KEYS */;
INSERT INTO `aditivos_nutritivos` VALUES (1,'Vitaminas A+C','Complexo vitamínico A e C','2025-11-26 19:44:31'),(2,'Vitamina D','Suplemento vitamina D','2025-11-26 19:44:31');
/*!40000 ALTER TABLE `aditivos_nutritivos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `conservantes`
--

DROP TABLE IF EXISTS `conservantes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `conservantes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(120) NOT NULL,
  `descricao` text DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `nome` (`nome`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `conservantes`
--

LOCK TABLES `conservantes` WRITE;
/*!40000 ALTER TABLE `conservantes` DISABLE KEYS */;
INSERT INTO `conservantes` VALUES (1,'Sorbato de Potássio','Conservante utilizado em baixas concentrações','2025-11-26 19:44:31'),(2,'Benzoato de Sódio','Conservante comum para evitar crescimento microbiano','2025-11-26 19:44:31');
/*!40000 ALTER TABLE `conservantes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ingredientes`
--

DROP TABLE IF EXISTS `ingredientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ingredientes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `unidade_medida` varchar(20) DEFAULT 'g',
  `estoque` decimal(10,3) DEFAULT 0.000,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `nome` (`nome`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ingredientes`
--

LOCK TABLES `ingredientes` WRITE;
/*!40000 ALTER TABLE `ingredientes` DISABLE KEYS */;
INSERT INTO `ingredientes` VALUES (1,'Açúcar','g',50000.000,'2025-11-26 19:44:31'),(2,'Polpa de Morango','g',20000.000,'2025-11-26 19:44:31'),(3,'Leite Integral','ml',30000.000,'2025-11-26 19:44:31'),(4,'Cacau em Pó','g',10000.000,'2025-11-26 19:44:31'),(5,'Polpa de Limão','g',10000.000,'2025-11-26 19:44:31'),(6,'Leite Condensado','g',8000.000,'2025-11-26 19:44:31'),(7,'Polpa de Coco','g',12000.000,'2025-11-26 19:44:31');
/*!40000 ALTER TABLE `ingredientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lotes_producao`
--

DROP TABLE IF EXISTS `lotes_producao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lotes_producao` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codigo_lote` varchar(80) NOT NULL,
  `picole_id` int(11) NOT NULL,
  `data_producao` date NOT NULL,
  `validade` date DEFAULT NULL,
  `quantidade_produzida` int(11) NOT NULL DEFAULT 0,
  `quantidade_disponivel` int(11) NOT NULL DEFAULT 0,
  `observacoes` text DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo_lote` (`codigo_lote`),
  KEY `idx_lotes_picole` (`picole_id`,`data_producao`),
  CONSTRAINT `lotes_producao_ibfk_1` FOREIGN KEY (`picole_id`) REFERENCES `picoles` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lotes_producao`
--

LOCK TABLES `lotes_producao` WRITE;
/*!40000 ALTER TABLE `lotes_producao` DISABLE KEYS */;
INSERT INTO `lotes_producao` VALUES (1,'L20250001',1,'2025-11-01','2026-01-01',1200,837,'Produção padrão morango','2025-11-26 19:44:31'),(2,'L20250002',2,'2025-11-05','2026-01-05',800,280,'Produção chocolate','2025-11-26 19:44:31'),(3,'L20250003',3,'2025-11-10','2026-01-10',1000,989,'Produção limão','2025-11-26 19:44:31');
/*!40000 ALTER TABLE `lotes_producao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movimentacao_estoque`
--

DROP TABLE IF EXISTS `movimentacao_estoque`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movimentacao_estoque` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tipo` enum('entrada','saida') NOT NULL,
  `origem` varchar(100) DEFAULT NULL,
  `destino` varchar(100) DEFAULT NULL,
  `ingrediente_id` int(11) DEFAULT NULL,
  `lote_id` int(11) DEFAULT NULL,
  `quantidade` decimal(10,3) NOT NULL,
  `unidade` varchar(20) DEFAULT 'g',
  `data_movimento` timestamp NOT NULL DEFAULT current_timestamp(),
  `observacao` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ingrediente_id` (`ingrediente_id`),
  KEY `lote_id` (`lote_id`),
  CONSTRAINT `movimentacao_estoque_ibfk_1` FOREIGN KEY (`ingrediente_id`) REFERENCES `ingredientes` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `movimentacao_estoque_ibfk_2` FOREIGN KEY (`lote_id`) REFERENCES `lotes_producao` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movimentacao_estoque`
--

LOCK TABLES `movimentacao_estoque` WRITE;
/*!40000 ALTER TABLE `movimentacao_estoque` DISABLE KEYS */;
/*!40000 ALTER TABLE `movimentacao_estoque` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nota_fiscal_itens`
--

DROP TABLE IF EXISTS `nota_fiscal_itens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nota_fiscal_itens` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nota_fiscal_id` int(11) NOT NULL,
  `lote_producao_id` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `nota_fiscal_id` (`nota_fiscal_id`),
  KEY `lote_producao_id` (`lote_producao_id`),
  CONSTRAINT `nota_fiscal_itens_ibfk_1` FOREIGN KEY (`nota_fiscal_id`) REFERENCES `notas_fiscais` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `nota_fiscal_itens_ibfk_2` FOREIGN KEY (`lote_producao_id`) REFERENCES `lotes_producao` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nota_fiscal_itens`
--

LOCK TABLES `nota_fiscal_itens` WRITE;
/*!40000 ALTER TABLE `nota_fiscal_itens` DISABLE KEYS */;
INSERT INTO `nota_fiscal_itens` VALUES (1,1,1,500,2.50,1250.00),(2,1,2,500,3.00,1500.00),(3,2,3,300,2.20,660.00),(4,2,1,160,2.50,400.00),(5,3,1,20,12.00,240.00),(6,5,2,20,12.00,240.00),(7,6,1,43,54.00,2322.00),(8,7,2,200,13.00,2600.00),(9,8,2,100,30.00,3000.00),(10,9,1,300,10.00,3000.00),(11,10,2,200,12.00,2400.00),(12,11,3,11,21.00,231.00);
/*!40000 ALTER TABLE `nota_fiscal_itens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notas_fiscais`
--

DROP TABLE IF EXISTS `notas_fiscais`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notas_fiscais` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `numero` varchar(80) NOT NULL,
  `serie` varchar(20) DEFAULT NULL,
  `data_emissao` date NOT NULL,
  `revendedor_id` int(11) NOT NULL,
  `total` decimal(12,2) NOT NULL DEFAULT 0.00,
  `status` enum('emitida','cancelada') DEFAULT 'emitida',
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `numero` (`numero`,`serie`),
  KEY `revendedor_id` (`revendedor_id`),
  KEY `idx_notas_data_revendedor` (`data_emissao`,`revendedor_id`),
  CONSTRAINT `notas_fiscais_ibfk_1` FOREIGN KEY (`revendedor_id`) REFERENCES `revendedores` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notas_fiscais`
--

LOCK TABLES `notas_fiscais` WRITE;
/*!40000 ALTER TABLE `notas_fiscais` DISABLE KEYS */;
INSERT INTO `notas_fiscais` VALUES (1,'NF-0001','1','2025-11-12',1,3000.00,'emitida','2025-11-26 19:44:31'),(2,'NF-0002','1','2025-11-15',2,1500.00,'emitida','2025-11-26 19:44:31'),(3,'4619364379','1','2025-11-27',1,240.00,'emitida','2025-11-27 17:16:16'),(5,'8764321','1','2025-11-27',1,240.00,'emitida','2025-11-27 17:18:31'),(6,'643298754','2','2025-11-27',1,2322.00,'emitida','2025-11-27 17:28:04'),(7,'638746784','1','2025-11-27',1,2600.00,'emitida','2025-11-27 19:03:43'),(8,'p-1313','2','2025-11-27',3,3000.00,'emitida','2025-11-27 19:07:44'),(9,'p-1535','1','2025-11-27',1,3000.00,'emitida','2025-11-27 19:08:02'),(10,'p-748','2','2025-11-26',1,2400.00,'emitida','2025-11-27 19:08:46'),(11,'eqf3q','3qq3','2025-06-27',1,231.00,'emitida','2025-11-27 19:10:48');
/*!40000 ALTER TABLE `notas_fiscais` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `picole_aditivos`
--

DROP TABLE IF EXISTS `picole_aditivos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `picole_aditivos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `picole_id` int(11) NOT NULL,
  `aditivo_id` int(11) NOT NULL,
  `dosagem` varchar(60) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `picole_id` (`picole_id`,`aditivo_id`),
  KEY `aditivo_id` (`aditivo_id`),
  CONSTRAINT `picole_aditivos_ibfk_1` FOREIGN KEY (`picole_id`) REFERENCES `picoles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `picole_aditivos_ibfk_2` FOREIGN KEY (`aditivo_id`) REFERENCES `aditivos_nutritivos` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `picole_aditivos`
--

LOCK TABLES `picole_aditivos` WRITE;
/*!40000 ALTER TABLE `picole_aditivos` DISABLE KEYS */;
INSERT INTO `picole_aditivos` VALUES (1,1,1,'0.5%'),(2,2,2,'0.2%'),(3,4,1,'0,5'),(4,5,2,'0,5'),(5,6,2,'0,5'),(6,7,1,'0,5'),(7,9,2,'0,5');
/*!40000 ALTER TABLE `picole_aditivos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `picole_conservantes`
--

DROP TABLE IF EXISTS `picole_conservantes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `picole_conservantes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `picole_id` int(11) NOT NULL,
  `conservante_id` int(11) NOT NULL,
  `dosagem` varchar(60) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `picole_id` (`picole_id`,`conservante_id`),
  KEY `conservante_id` (`conservante_id`),
  CONSTRAINT `picole_conservantes_ibfk_1` FOREIGN KEY (`picole_id`) REFERENCES `picoles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `picole_conservantes_ibfk_2` FOREIGN KEY (`conservante_id`) REFERENCES `conservantes` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `picole_conservantes`
--

LOCK TABLES `picole_conservantes` WRITE;
/*!40000 ALTER TABLE `picole_conservantes` DISABLE KEYS */;
INSERT INTO `picole_conservantes` VALUES (1,1,1,'0.05%'),(2,2,2,'0.05%'),(3,4,1,'5'),(4,5,2,'5'),(5,6,2,'5'),(6,7,1,'5');
/*!40000 ALTER TABLE `picole_conservantes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `picole_ingredientes`
--

DROP TABLE IF EXISTS `picole_ingredientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `picole_ingredientes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `picole_id` int(11) NOT NULL,
  `ingrediente_id` int(11) NOT NULL,
  `quantidade` decimal(10,3) NOT NULL,
  `unidade` varchar(20) DEFAULT 'g',
  PRIMARY KEY (`id`),
  UNIQUE KEY `picole_id` (`picole_id`,`ingrediente_id`),
  KEY `ingrediente_id` (`ingrediente_id`),
  CONSTRAINT `picole_ingredientes_ibfk_1` FOREIGN KEY (`picole_id`) REFERENCES `picoles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `picole_ingredientes_ibfk_2` FOREIGN KEY (`ingrediente_id`) REFERENCES `ingredientes` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `picole_ingredientes`
--

LOCK TABLES `picole_ingredientes` WRITE;
/*!40000 ALTER TABLE `picole_ingredientes` DISABLE KEYS */;
INSERT INTO `picole_ingredientes` VALUES (1,1,2,60.000,'g'),(2,1,1,15.000,'g'),(3,2,4,20.000,'g'),(4,2,3,70.000,'ml'),(5,3,5,50.000,'g'),(6,3,1,10.000,'g'),(7,4,1,200.000,'2'),(8,5,7,200.000,'12'),(9,6,4,200.000,'20'),(10,8,6,43.000,'56'),(11,9,1,200.000,'12');
/*!40000 ALTER TABLE `picole_ingredientes` ENABLE KEYS */;
UNLOCK TABLES;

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
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `picoles`
--

LOCK TABLES `picoles` WRITE;
/*!40000 ALTER TABLE `picoles` DISABLE KEYS */;
INSERT INTO `picoles` VALUES (1,'P-001','Picolé Morango - Normal','normal',1,1,80.00,2.50,'Picolé tradicional de morango.','2025-11-26 19:44:31'),(2,'P-002','Picolé Chocolate Ao Leite','ao_leite',2,1,90.00,3.00,'Picolé cremoso de chocolate ao leite.','2025-11-26 19:44:31'),(3,'P-003','Picolé Limão - Diet','normal',3,1,80.00,2.20,'Picolé refrescante de limão.','2025-11-26 19:44:31'),(4,'7817863924','docinho','ao_leite',2,1,120.00,7.00,'chuihfivhpswr9ohg','2025-11-26 19:47:57'),(5,'p005','branquinho','normal',4,2,120.00,50.00,'hfiuqhfoiafhcHFCIowfh','2025-11-26 19:53:30'),(6,'p-908765432','creme de leite','ao_leite',2,3,200.00,10.00,'sndwjbufhwnkwhfe','2025-11-26 20:17:09'),(7,'p-987654321\'','morango','normal',1,2,200.00,10.00,'rhiqufhaoiahegpQEghods','2025-11-26 20:19:02'),(8,'p-98765432','pudim','normal',3,3,500.00,24.99,'um picole de pudim de limao','2025-11-27 17:27:12'),(9,'p-2663','pudim','ao_leite',2,2,120.00,12.00,'jajsndukjvdhsbdh','2025-11-27 19:03:18');
/*!40000 ALTER TABLE `picoles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `revendedores`
--

DROP TABLE IF EXISTS `revendedores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `revendedores` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `razao_social` varchar(150) NOT NULL,
  `nome_contato` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `telefone` varchar(30) DEFAULT NULL,
  `endereco` varchar(255) DEFAULT NULL,
  `cidade` varchar(80) DEFAULT NULL,
  `estado` varchar(40) DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `revendedores`
--

LOCK TABLES `revendedores` WRITE;
/*!40000 ALTER TABLE `revendedores` DISABLE KEYS */;
INSERT INTO `revendedores` VALUES (1,'Mercado Central LTDA','João Silva','joao@mercadocentral.com','(11)99999-0001','Rua A, 123','São Paulo','SP','2025-11-26 19:44:31'),(2,'Mercearia BomPreco','Maria Souza','maria@bomp@gmail.com','(11)99999-0002','Av. B, 456','Osasco','SP','2025-11-26 19:44:31'),(3,'Distribuidora Norte','Carlos Lima','carlos@distnorte.com','(21)99999-1000','Rua C, 78','Niterói','RJ','2025-11-26 19:44:31');
/*!40000 ALTER TABLE `revendedores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sabores`
--

DROP TABLE IF EXISTS `sabores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sabores` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `descricao` text DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `nome` (`nome`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sabores`
--

LOCK TABLES `sabores` WRITE;
/*!40000 ALTER TABLE `sabores` DISABLE KEYS */;
INSERT INTO `sabores` VALUES (1,'Morango','Picolé sabor morango, feito com polpa natural','2025-11-26 19:44:31'),(2,'Chocolate','Picolé de chocolate ao leite','2025-11-26 19:44:31'),(3,'Limão','Picolé refrescante de limão','2025-11-26 19:44:31'),(4,'Coco','Picolé sabor coco','2025-11-26 19:44:31');
/*!40000 ALTER TABLE `sabores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tipos_embalagem`
--

DROP TABLE IF EXISTS `tipos_embalagem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipos_embalagem` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(80) NOT NULL,
  `descricao` varchar(255) DEFAULT NULL,
  `volume_ml` int(11) DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `nome` (`nome`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipos_embalagem`
--

LOCK TABLES `tipos_embalagem` WRITE;
/*!40000 ALTER TABLE `tipos_embalagem` DISABLE KEYS */;
INSERT INTO `tipos_embalagem` VALUES (1,'Palito Individual','Embalagem plástica individual com palito',80,'2025-11-26 19:44:31'),(2,'Caixa 12 unidades','Caixa com 12 unidades',NULL,'2025-11-26 19:44:31'),(3,'Saco 20 unidades','Saco para revenda com 20 unidades',NULL,'2025-11-26 19:44:31');
/*!40000 ALTER TABLE `tipos_embalagem` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-01 16:50:21
