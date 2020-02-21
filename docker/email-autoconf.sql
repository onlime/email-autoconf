--
-- Table structure for table `mailmap`
--

DROP TABLE IF EXISTS `mailmap`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mailmap` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `address` varchar(255) NOT NULL DEFAULT '',
  `dest` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10389 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mailmap`
--

LOCK TABLES `mailmap` WRITE;
/*!40000 ALTER TABLE `mailmap` DISABLE KEYS */;
INSERT INTO `mailmap` VALUES (10388,'testaddress@example.com','testuser');
/*!40000 ALTER TABLE `mailmap` ENABLE KEYS */;
UNLOCK TABLES;
