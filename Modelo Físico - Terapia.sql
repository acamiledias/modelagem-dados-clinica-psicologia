-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: clinica_psicologia
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `fichario`
--

DROP TABLE IF EXISTS `fichario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fichario` (
  `id_fichario` int NOT NULL AUTO_INCREMENT,
  `id_paciente` int NOT NULL,
  `plano_saude` varchar(50) DEFAULT NULL,
  `convenio_numero` varchar(50) DEFAULT NULL,
  `tipo_sanguineo` varchar(3) DEFAULT NULL,
  `alergias` text,
  `medicamentos_uso` text,
  `historico_familiar` text,
  `queixa_principal` text,
  `estado_civil` varchar(30) DEFAULT NULL,
  `escolaridade` varchar(50) DEFAULT NULL,
  `data_abertura` date NOT NULL,
  PRIMARY KEY (`id_fichario`),
  UNIQUE KEY `id_paciente` (`id_paciente`),
  CONSTRAINT `fichario_ibfk_1` FOREIGN KEY (`id_paciente`) REFERENCES `paciente` (`id_paciente`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Armazena os dados clínicos sensíveis, isolados do cadastro básico.';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fichario`
--

LOCK TABLES `fichario` WRITE;
/*!40000 ALTER TABLE `fichario` DISABLE KEYS */;
INSERT INTO `fichario` VALUES (1,1,'Unimed',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-06-02');
/*!40000 ALTER TABLE `fichario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `paciente`
--

DROP TABLE IF EXISTS `paciente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `paciente` (
  `id_paciente` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `data_nascimento` date NOT NULL,
  `cpf` varchar(14) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `data_admissao` date NOT NULL,
  PRIMARY KEY (`id_paciente`),
  UNIQUE KEY `cpf` (`cpf`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Armazena os dados cadastrais e de contato dos pacientes.';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `paciente`
--

LOCK TABLES `paciente` WRITE;
/*!40000 ALTER TABLE `paciente` DISABLE KEYS */;
INSERT INTO `paciente` VALUES (1,'Carlos Eduardo','1990-05-20','11122233344','carlos@email.com','11999999999','2026-06-02');
/*!40000 ALTER TABLE `paciente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessao`
--

DROP TABLE IF EXISTS `sessao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessao` (
  `id_sessao` int NOT NULL AUTO_INCREMENT,
  `id_vinculo` int NOT NULL,
  `data_hora` datetime NOT NULL,
  `duracao_min` int NOT NULL DEFAULT '50',
  `modalidade` enum('Presencial','Remota') NOT NULL,
  `status_sessao` enum('Agendada','Realizada','Cancelada','Falta') NOT NULL DEFAULT 'Agendada',
  `notas_evolucao` text,
  `valor_cobrado` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id_sessao`),
  KEY `id_vinculo` (`id_vinculo`),
  CONSTRAINT `sessao_ibfk_1` FOREIGN KEY (`id_vinculo`) REFERENCES `vinculo` (`id_vinculo`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Registra os encontros clínicos vinculados a um contrato terapêutico ativo.';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessao`
--

LOCK TABLES `sessao` WRITE;
/*!40000 ALTER TABLE `sessao` DISABLE KEYS */;
INSERT INTO `sessao` VALUES (1,1,'2026-06-05 14:00:00',50,'Presencial','Agendada',NULL,NULL);
/*!40000 ALTER TABLE `sessao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `terapeuta`
--

DROP TABLE IF EXISTS `terapeuta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `terapeuta` (
  `id_terapeuta` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `crp` varchar(20) NOT NULL,
  `especialidade` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `status` enum('Ativo','Férias','Desligado') NOT NULL DEFAULT 'Ativo',
  PRIMARY KEY (`id_terapeuta`),
  UNIQUE KEY `crp` (`crp`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Armazena os profissionais de saúde da clínica.';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `terapeuta`
--

LOCK TABLES `terapeuta` WRITE;
/*!40000 ALTER TABLE `terapeuta` DISABLE KEYS */;
INSERT INTO `terapeuta` VALUES (1,'Dra. Ana Lúcia','12345/SP','TCC','ana@clinica.com','Ativo');
/*!40000 ALTER TABLE `terapeuta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vinculo`
--

DROP TABLE IF EXISTS `vinculo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vinculo` (
  `id_vinculo` int NOT NULL AUTO_INCREMENT,
  `id_terapeuta` int NOT NULL,
  `id_paciente` int NOT NULL,
  `data_inicio` date NOT NULL,
  `data_fim` date DEFAULT NULL,
  `status_vinculo` enum('Ativo','Encerrado') NOT NULL DEFAULT 'Ativo',
  `motivo_encerramento` enum('Alta','Abandono','Transferência','N/A') DEFAULT 'N/A',
  PRIMARY KEY (`id_vinculo`),
  KEY `id_terapeuta` (`id_terapeuta`),
  KEY `id_paciente` (`id_paciente`),
  CONSTRAINT `vinculo_ibfk_1` FOREIGN KEY (`id_terapeuta`) REFERENCES `terapeuta` (`id_terapeuta`) ON DELETE RESTRICT,
  CONSTRAINT `vinculo_ibfk_2` FOREIGN KEY (`id_paciente`) REFERENCES `paciente` (`id_paciente`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Entidade associativa que garante o rastreio do histórico clínico.';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vinculo`
--

LOCK TABLES `vinculo` WRITE;
/*!40000 ALTER TABLE `vinculo` DISABLE KEYS */;
INSERT INTO `vinculo` VALUES (1,1,1,'2026-06-02',NULL,'Ativo','N/A');
/*!40000 ALTER TABLE `vinculo` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-02 16:26:01
