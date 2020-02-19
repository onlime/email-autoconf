-- MySQL dump 10.13  Distrib 5.7.23-24, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: email-autoconf
-- ------------------------------------------------------
-- Server version	5.7.23-24

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
/*!50717 SELECT COUNT(*) INTO @rocksdb_has_p_s_session_variables FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'performance_schema' AND TABLE_NAME = 'session_variables' */;
/*!50717 SET @rocksdb_get_is_supported = IF (@rocksdb_has_p_s_session_variables, 'SELECT COUNT(*) INTO @rocksdb_is_supported FROM performance_schema.session_variables WHERE VARIABLE_NAME=\'rocksdb_bulk_load\'', 'SELECT 0') */;
/*!50717 PREPARE s FROM @rocksdb_get_is_supported */;
/*!50717 EXECUTE s */;
/*!50717 DEALLOCATE PREPARE s */;
/*!50717 SET @rocksdb_enable_bulk_load = IF (@rocksdb_is_supported, 'SET SESSION rocksdb_bulk_load = 1', 'SET @rocksdb_dummy_bulk_load = 0') */;
/*!50717 PREPARE s FROM @rocksdb_enable_bulk_load */;
/*!50717 EXECUTE s */;
/*!50717 DEALLOCATE PREPARE s */;

--
-- Table structure for table `mailaccounts`
--

DROP TABLE IF EXISTS `mailaccounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mailaccounts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `webaboid` int(11) DEFAULT NULL,
  `contactid` int(11) DEFAULT NULL,
  `aboid` int(11) DEFAULT NULL,
  `username` varchar(255) NOT NULL,
  `comment` varchar(255) NOT NULL DEFAULT '',
  `pw_enc` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '',
  `pw_score` tinyint(1) DEFAULT NULL COMMENT 'zxcvbn password strength score (0-4)',
  `pw_entropy` float(6,2) DEFAULT NULL COMMENT 'zxcvbn password strength entropy',
  `pw_changed` timestamp NULL DEFAULT NULL,
  `pwreset_token` char(40) DEFAULT NULL,
  `pwreset_expiry` timestamp NULL DEFAULT NULL,
  `sieve_scriptname` varchar(255) NOT NULL DEFAULT 'airpane_internal',
  `sieve_script` longtext NOT NULL,
  `sieve_script_fixme` tinyint(1) NOT NULL DEFAULT '0',
  `store` tinyint(1) NOT NULL DEFAULT '1',
  `ar_switch` enum('on','off','datespan','weekdays') NOT NULL DEFAULT 'off',
  `ar_recipients` varchar(8192) NOT NULL DEFAULT '',
  `ar_subject` varchar(255) DEFAULT NULL,
  `ar_message` longtext,
  `ar_days` int(11) NOT NULL DEFAULT '7',
  `ar_startdate` date DEFAULT NULL,
  `ar_enddate` date DEFAULT NULL,
  `ar_weekdays` varchar(13) NOT NULL DEFAULT '',
  `quota` int(11) NOT NULL DEFAULT '50',
  `quota_insync` tinyint(1) NOT NULL DEFAULT '1',
  `last_quota_ok` date NOT NULL DEFAULT '1970-01-01',
  `virprot` tinyint(1) NOT NULL DEFAULT '1',
  `spamaction` enum('nothing','delete','folder') NOT NULL DEFAULT 'folder',
  `spamlevel` int(1) NOT NULL DEFAULT '2',
  `smtp_auth` tinyint(1) NOT NULL DEFAULT '1',
  `rcpt_max_upper` int(11) NOT NULL DEFAULT '3000',
  `proxy_server` varchar(255) DEFAULT NULL,
  `proxy_port_imap` int(11) DEFAULT NULL,
  `proxy_port_pop3` int(11) DEFAULT NULL,
  `create_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `protected` tinyint(1) NOT NULL DEFAULT '0',
  `active` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `idx_webaboid` (`webaboid`),
  KEY `idx_username` (`username`),
  KEY `idx_contactid` (`contactid`),
  KEY `fk_mailaccounts_abos_idx` (`aboid`)
) ENGINE=InnoDB AUTO_INCREMENT=2786 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mailaccounts`
--

LOCK TABLES `mailaccounts` WRITE;
/*!40000 ALTER TABLE `mailaccounts` DISABLE KEYS */;
INSERT INTO `mailaccounts` VALUES (2785,1,NULL,NULL,'web1p10','','$6$rounds=90123$Gnl4AQKlc80gXV/o$yglt.dqgCxUFrsuWzmIeLPTp.FnM3o2oovsrdHanlnc34Mi/EysDJnPxcRQ8766ohDtCHR1MK08AGPWqELi.I/',4,135.16,NULL,NULL,NULL,'airpane_internal','require [\"date\",\"fileinto\",\"relational\",\"vacation\"];\n# rule:[airpane_sieve_spamaction]\nif header :contains [\"X-Spam-Level\"] \"\\*\\*\" {\n   fileinto \"INBOX/Spam\";\n      stop;\n}\n# rule:[Scandit_cron]\nif allof (header :contains \"from\" \"\'root\' at\", header :contains \"from\" \"mirasense.com\")\n{\n fileinto \"INBOX/Scandit/cron\";\n      stop;\n}\n# rule:[Scandit_gitlab]\nif header :contains \"from\" \"gitlab@mirasense.com\"\n{\n   fileinto \"INBOX/Scandit/Gitlab\";\n    stop;\n}\n# rule:[gitlab]\nif anyof (header :contains \"from\" \"gitlab@onlime.ch\", header :contains \"reply-to\" \"onlime / airpane-agent\")\n{\n     fileinto \"INBOX/Gitlab\";\n\n    stop;\n}\n# rule:[nic_dnscheck]\nif anyof (header :is \"x-airpane-ref\" \"dnscheck\", header :is \"x-airpane-ref\" \"dnserr\")\n{\n     fileinto \"INBOX/nic\";\n       stop;\n}\n# rule:[nic_mxtoolbox]\nif allof (header :is \"from\" \"noreply@mxtoolbox.com\", header :is \"subject\" \"MxToolbox Blacklist Summary\")\n{\n fileinto \"INBOX/nic\";\n       stop;\n}\n# rule:[nic_registrars]\nif anyof (header :is \"from\" \"hostmaster@inwx.de\", header :contains \"from\" \"no-reply@inwx.de\", header :is \"from\" \"support@namesilo.com\")\n{\n     fileinto \"INBOX/nic\";\n       stop;\n}\n# rule:[nic_reg_transfer]\nif anyof (header :is \"x-airpane-ref\" \"domainRegistrationSuccess\", header :is \"x-airpane-ref\" \"orderDomainTransfer\", header :is \"x-airpane-ref\" \"domainTransferSuccess\")\n{\n   fileinto \"INBOX/nic\";\n       stop;\n}\n# rule:[logs_notify-login]\nif allof (header :contains \"subject\" \"[notify-login]\", header :contains \"to\" \"root@\")\n{\n        fileinto \"INBOX/logs/notify-login\";\n stop;\n}\n# rule:[logs_debian-upgrades]\nif anyof (header :contains \"subject\" \"Debian Package Updates\", header :contains \"subject\" \"Debian package update(s)\", header :is \"subject\" \"Debian security status of web\", header :contains \"subject\" \"unattended-upgrades result for\")\n{\n  fileinto \"INBOX/logs/debian-upgrades\";\n      stop;\n}\n# rule:[logs_airpane]\nif header :contains \"subject\" \"Airpane Profile Report\"\n{\n        fileinto \"INBOX/logs/airpane\";\n      stop;\n}\n# rule:[logs_exception-reports]\nif allof (header :is \"subject\" \"[Onlime.ch] Exception Report (HTTP 404)\", header :contains \"from\" \"info@onlime.ch\")\n{\n     fileinto \"INBOX/logs/exception-reports\";\n    stop;\n}\n# rule:[logs_quotawarn]\nif anyof (header :is \"x-airpane-ref\" \"quotawarn\", header :is \"x-airpane-ref\" \"quotawarnreport\")\n{\n fileinto \"INBOX/logs/customer-warnings\";\n    stop;\n}\n# rule:[logs_quotawarn-webspace]\nif allof (header :contains \"from\" \"info@onlime.ch\", header :contains \"subject\" \"Knapper Speicherplatz fÃ¼r Web Abo\")\n{\n    fileinto \"INBOX/logs/customer-warnings\";\n    stop;\n}\n# rule:[logs_wordfence]\nif allof (header :contains \"from\" \"wordpress@\", header :contains \"subject\" \"[Wordfence Alert]\")\n{\n fileinto \"INBOX/logs/customer-warnings\";\n    stop;\n}\n# rule:[logs_wordfence-activity]\nif allof (header :contains \"from\" \"wordpress@\", header :contains \"subject\" \"Wordfence activity\")\n{\n       fileinto \"INBOX/logs/customer-warnings\";\n    stop;\n}\n# rule:[logs_webappscan]\nif anyof (header :is \"x-airpane-ref\" \"webappscan\", header :is \"x-airpane-ref\" \"webappscanreport\")\n{\n      fileinto \"INBOX/logs/customer-warnings\";\n    stop;\n}\n# rule:[logs_nagios]\nif anyof (header :contains \"from\" \"alert@datenpark.ch\", header :contains \"from\" \"alert@onlime.ch\", header :contains \"from\" \"nagios@behold.onlime.ch\")\n{\n  fileinto \"INBOX/logs/nagios\";\n       stop;\n}\n# rule:[logs_netdata]\nif allof (header :contains \"from\" \"netdata@\", header :contains \"to\" \"root@\")\n{\n      fileinto \"INBOX/logs/netdata\";\n      stop;\n}\n# rule:[logs_changes]\nif anyof (header :is \"To\" \"changes@onlime.ch\", header :is \"From\" \"doc@onlime.ch\")\n{\n fileinto \"INBOX/logs/changes\";\n      stop;\n}\n# rule:[logs_gitlab]\nif header :contains \"from\" \"gitlab@onlime.ch\"\n{\n  fileinto \"INBOX/logs/GitLab\";\n       stop;\n}\n# rule:[logs_mysql-killer]\nif allof (header :contains \"from\" \"root@web.onlime.ch\", header :contains \"subject\" \"/usr/local/sbin/mysql-killer.sh\")\n{\n        fileinto \"INBOX/logs/mysql-killer\";\n stop;\n}\n# rule:[logs_cron-customers]\nif anyof (header :is \"to\" \"web367@gt-db.onlime.ch\", header :is \"to\" \"web320@gp-db.onlime.ch\", header :is \"to\" \"web320@gp-dbtest.onlime.ch\")\n{\n    fileinto \"INBOX/logs/cron-customers\";\n       stop;\n}\n# rule:[logs_blocklist]\nif allof (header :contains \"from\" \"root@web.onlime.ch\", header :contains \"subject\" \"web attackers\")\n{\n     fileinto \"INBOX/logs/blocklist\";\n    stop;\n}\n# rule:[logs_letsencrypt]\nif header :contains \"from\" \"expiry@letsencrypt.org\"\n{\n       fileinto \"INBOX/logs/LetsEncrypt\";\n  stop;\n}\n# rule:[logs_cron]\nif anyof (header :contains \"from\" \"Cron Daemon\", header :contains \"from\" \"CronDaemon\", header :contains \"from\" \"root@\", header :contains \"from\" \"admin@pf\", header :contains \"from\" \"super@pdu\")\n{\n fileinto \"INBOX/logs/cron\";\n stop;\n}\n\r\n',0,1,'off','',NULL,NULL,7,NULL,NULL,'',4096,1,'2020-02-19',1,'folder',1,1,3000,NULL,NULL,NULL,'2018-04-09 11:46:51',0,1);
/*!40000 ALTER TABLE `mailaccounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mailmap`
--

DROP TABLE IF EXISTS `mailmap`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mailmap` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `webaboid` int(11) NOT NULL,
  `mailaccountid` int(11) DEFAULT NULL,
  `mailinglistid` int(11) DEFAULT NULL,
  `address` varchar(255) NOT NULL DEFAULT '',
  `dest` varchar(255) NOT NULL DEFAULT '',
  `create_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `protected` tinyint(1) NOT NULL DEFAULT '0',
  `smtp_accept` tinyint(1) NOT NULL DEFAULT '1' COMMENT 'accept sending via SMTP with this sender address (warning: DOMAIN record acts as catch-all, disabling single sender addresses is only possible if smtp_accept is also disabled on DOMAIN record)',
  `suspended` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'A suspended mailmapping has the same effect like an inactive mailmapping (disabled for both sending and receivinig) but the suspended flag can be user controlled via controlpanel.',
  `active` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10389 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mailmap`
--

LOCK TABLES `mailmap` WRITE;
/*!40000 ALTER TABLE `mailmap` DISABLE KEYS */;
INSERT INTO `mailmap` VALUES (10388,1,2785,NULL,'martin@onlime.ch','web1p10','2018-04-09 11:46:51',0,1,0,1);
/*!40000 ALTER TABLE `mailmap` ENABLE KEYS */;
UNLOCK TABLES;
/*!50112 SET @disable_bulk_load = IF (@is_rocksdb_supported, 'SET SESSION rocksdb_bulk_load = @old_rocksdb_bulk_load', 'SET @dummy_rocksdb_bulk_load = 0') */;
/*!50112 PREPARE s FROM @disable_bulk_load */;
/*!50112 EXECUTE s */;
/*!50112 DEALLOCATE PREPARE s */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2020-02-19 13:48:50
