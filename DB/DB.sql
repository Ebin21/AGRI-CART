/*
SQLyog Community v13.1.2 (64 bit)
MySQL - 5.7.26 : Database - ac
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`ac` /*!40100 DEFAULT CHARACTER SET latin1 */;

USE `ac`;

/*Table structure for table `admin` */

DROP TABLE IF EXISTS `admin`;

CREATE TABLE `admin` (
  `uid` int(10) NOT NULL,
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `uname` varchar(100) NOT NULL,
  `umail` varchar(100) NOT NULL,
  `upswd` varchar(50) NOT NULL,
  `uadrs` varchar(500) NOT NULL,
  `adharno` bigint(50) NOT NULL,
  `pno` bigint(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;

/*Data for the table `admin` */

insert  into `admin`(`uid`,`id`,`uname`,`umail`,`upswd`,`uadrs`,`adharno`,`pno`) values 
(1,1,'ebin','ebinalex.1999@gmail.com','12345','kochi',12345,75318557);

/*Table structure for table `bank` */

DROP TABLE IF EXISTS `bank`;

CREATE TABLE `bank` (
  `bid` int(10) NOT NULL,
  `bname` varchar(100) NOT NULL,
  `location` varchar(1000) NOT NULL,
  `lid` int(20) NOT NULL,
  `eid` int(20) NOT NULL,
  PRIMARY KEY (`bid`),
  KEY `lid` (`lid`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

/*Data for the table `bank` */

/*Table structure for table `bankm` */

DROP TABLE IF EXISTS `bankm`;

CREATE TABLE `bankm` (
  `uid` int(10) DEFAULT NULL,
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `uname` varchar(100) NOT NULL,
  `umail` varchar(100) NOT NULL,
  `upswd` varchar(50) NOT NULL,
  `uadrs` varchar(500) NOT NULL,
  `bname` varchar(100) NOT NULL,
  `bankid` bigint(50) DEFAULT NULL,
  `pno` bigint(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;

/*Data for the table `bankm` */

insert  into `bankm`(`uid`,`id`,`uname`,`umail`,`upswd`,`uadrs`,`bname`,`bankid`,`pno`) values 
(NULL,5,'ashok','adgfshfvh','12345','ecgdufgeuhnter address ','sbi',NULL,46616466),
(NULL,6,'maneeth','ebinalex.225@gmail.com','12345','enter xfgfgcgnfgaddress ','vhgf',NULL,25478936);

/*Table structure for table `bankrep` */

DROP TABLE IF EXISTS `bankrep`;

CREATE TABLE `bankrep` (
  `uid` int(10) DEFAULT NULL,
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `uname` varchar(100) NOT NULL,
  `umail` varchar(100) NOT NULL,
  `upswd` varchar(50) NOT NULL,
  `uadrs` varchar(500) NOT NULL,
  `bname` varchar(100) NOT NULL,
  `bankid` bigint(50) DEFAULT NULL,
  `pno` bigint(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;

/*Data for the table `bankrep` */

insert  into `bankrep`(`uid`,`id`,`uname`,`umail`,`upswd`,`uadrs`,`bname`,`bankid`,`pno`) values 
(NULL,5,'erabgnhg','hjrydrth','123456',' fhtgkycfdyjfw3t6 ','edsss',NULL,32144226),
(NULL,6,'irfanulhaq','irfanulhaq0110','irfan@2000',' vadakke nanavartth','federal',NULL,8075318557);

/*Table structure for table `ceo` */

DROP TABLE IF EXISTS `ceo`;

CREATE TABLE `ceo` (
  `uid` int(10) DEFAULT NULL,
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `uname` varchar(100) NOT NULL,
  `umail` varchar(100) NOT NULL,
  `upswd` varchar(50) NOT NULL,
  `uadrs` varchar(500) NOT NULL,
  `cname` varchar(100) NOT NULL,
  `cid` bigint(50) DEFAULT NULL,
  `pno` bigint(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=15 DEFAULT CHARSET=latin1;

/*Data for the table `ceo` */

insert  into `ceo`(`uid`,`id`,`uname`,`umail`,`upswd`,`uadrs`,`cname`,`cid`,`pno`) values 
(NULL,5,'na','email','psw','adrs','cna',NULL,123),
(NULL,6,'','ebinalex.225@gmail.com','kjj','entftyftyter address ','',NULL,45678952),
(NULL,7,'ebin','ebinalex.225@gmail.com','kjj','entftyftyter address ','',NULL,45678952),
(NULL,8,'ebin','ebinalex.225@gmail.com','kjj','entftyftyter address ','ggfuy',NULL,45678952),
(NULL,9,'irfan','irfan.225@gmail.com','12345','enter vadakkeaddress ','tez',NULL,12387),
(NULL,10,'','irfan.225@gmail.com','12345','enter vadakkeaddress ','',NULL,12387),
(NULL,11,'irfan','irfan.225@gmail.com','12345','enter vadakkeaddress ','tez',NULL,12387),
(NULL,12,'sravan','sravansuresh17@gmail.com','123241','enter address chidgh','jgfg',NULL,4567821),
(NULL,13,'shol','nvjgdfjtfgjkyhdc','123654','enter address hssfuxvdjfggv','dgrht',NULL,1367854),
(NULL,14,'irfan','irfanulhaq0110','123654','VADAKKE','CTEX',NULL,9567309079);

/*Table structure for table `chat` */

DROP TABLE IF EXISTS `chat`;

CREATE TABLE `chat` (
  `id` bigint(20) NOT NULL,
  `id2` int(11) NOT NULL,
  `title` varchar(256) NOT NULL,
  `user1` bigint(20) NOT NULL,
  `user2` bigint(20) NOT NULL,
  `message` text NOT NULL,
  `timestamp` int(10) NOT NULL,
  `user1read` varchar(3) NOT NULL,
  `user2read` varchar(3) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

/*Data for the table `chat` */

/*Table structure for table `comp` */

DROP TABLE IF EXISTS `comp`;

CREATE TABLE `comp` (
  `cid` int(10) NOT NULL AUTO_INCREMENT,
  `cname` varchar(100) NOT NULL,
  `pid` int(20) NOT NULL,
  `eid` int(20) NOT NULL,
  PRIMARY KEY (`cid`),
  KEY `pid` (`pid`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

/*Data for the table `comp` */

/*Table structure for table `complaint` */

DROP TABLE IF EXISTS `complaint`;

CREATE TABLE `complaint` (
  `id` bigint(20) NOT NULL,
  `id2` int(11) NOT NULL,
  `title` varchar(256) NOT NULL,
  `user1` bigint(20) NOT NULL,
  `user2` bigint(20) NOT NULL,
  `message` text NOT NULL,
  `timestamp` int(10) NOT NULL,
  `user1read` varchar(3) NOT NULL,
  `user2read` varchar(3) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

/*Data for the table `complaint` */

/*Table structure for table `comprep` */

DROP TABLE IF EXISTS `comprep`;

CREATE TABLE `comprep` (
  `uid` int(10) DEFAULT NULL,
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `uname` varchar(100) NOT NULL,
  `umail` varchar(100) NOT NULL,
  `upswd` varchar(50) NOT NULL,
  `uadrs` varchar(500) NOT NULL,
  `cname` varchar(100) NOT NULL,
  `cid` bigint(50) DEFAULT NULL,
  `pno` bigint(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;

/*Data for the table `comprep` */

insert  into `comprep`(`uid`,`id`,`uname`,`umail`,`upswd`,`uadrs`,`cname`,`cid`,`pno`) values 
(NULL,5,'irfan','irfanulhaq0110','123654','VADAKKE','CTEX',NULL,9567309079),
(NULL,6,'maneeth','hgjtfgdzgrtfuj','fgjtgjchj','enter addhfjfgjgjfhress ','fdh',NULL,465666546);

/*Table structure for table `farmer` */

DROP TABLE IF EXISTS `farmer`;

CREATE TABLE `farmer` (
  `uid` int(10) NOT NULL,
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `uname` varchar(100) NOT NULL,
  `umail` varchar(100) NOT NULL,
  `upswd` varchar(50) NOT NULL,
  `uadrs` varchar(500) NOT NULL,
  `adharno` bigint(50) NOT NULL,
  `pno` bigint(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;

/*Data for the table `farmer` */

/*Table structure for table `loan` */

DROP TABLE IF EXISTS `loan`;

CREATE TABLE `loan` (
  `lid` int(50) NOT NULL,
  `lname` varchar(100) NOT NULL,
  `lp` int(10) NOT NULL,
  `lamount` int(100) NOT NULL,
  `bank` varchar(50) NOT NULL,
  `status` int(10) NOT NULL,
  `bankid` int(20) NOT NULL,
  PRIMARY KEY (`lid`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

/*Data for the table `loan` */

/*Table structure for table `login` */

DROP TABLE IF EXISTS `login`;

CREATE TABLE `login` (
  `uname` varchar(100) DEFAULT NULL,
  `uid` int(10) NOT NULL AUTO_INCREMENT,
  `pswd` varchar(30) DEFAULT NULL,
  `utype` varchar(30) DEFAULT NULL,
  `status` int(20) DEFAULT NULL,
  PRIMARY KEY (`uid`)
) ENGINE=MyISAM AUTO_INCREMENT=32 DEFAULT CHARSET=latin1;

/*Data for the table `login` */

insert  into `login`(`uname`,`uid`,`pswd`,`utype`,`status`) values 
('ebinalex.225@gmail.com',15,'12345','user',0),
('irfanulhaq0110',16,'irfan@2000','user',0),
('ebinalex.1999@gmail.com',1,'12345','admin',0),
('sravansuresh17@gmail.com',17,'123456','user',0),
('',18,'123456','user',0),
('sreenath77@gmail.com',19,'12345','user',0),
('amal000',20,'123456','user',0),
('irfan.225@gmail.com',21,'12345','user',0),
('adgfshfvh',22,'12345','user',0),
('adgfshfvh',23,'12345','user',0),
('nvjgdfjtfgjkyhdc',24,'123654','user',0),
('nvjgdfjtfgjkyhdc',25,'123654','user',0),
('hgjtfgdzgrtfuj',26,'fgjtgjchj','user',0),
('hgjtfgdzgrtfuj',27,'fgjtgjchj','user',0),
('t2t52',28,'12164','user',0),
('t2t52',29,'12164','user',0),
('hjrydrth',30,'123456','user',0),
('hjrydrth',31,'123456','user',0);

/*Table structure for table `product` */

DROP TABLE IF EXISTS `product`;

CREATE TABLE `product` (
  `pid` int(50) NOT NULL AUTO_INCREMENT,
  `pname` varchar(100) NOT NULL,
  `price` double NOT NULL,
  `seller` varchar(100) NOT NULL,
  `details` varchar(1000) NOT NULL,
  `status` int(10) NOT NULL,
  PRIMARY KEY (`pid`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

/*Data for the table `product` */

/*Table structure for table `user` */

DROP TABLE IF EXISTS `user`;

CREATE TABLE `user` (
  `uid` int(10) NOT NULL,
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `uname` varchar(100) NOT NULL,
  `umail` varchar(100) NOT NULL,
  `upswd` varchar(50) NOT NULL,
  `uadrs` varchar(500) NOT NULL,
  `adharno` bigint(50) NOT NULL,
  `pno` bigint(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;

/*Data for the table `user` */

insert  into `user`(`uid`,`id`,`uname`,`umail`,`upswd`,`uadrs`,`adharno`,`pno`) values 
(15,5,'ebinalex.225@gmail.com','ebinalex.225@gmail.com','12345','kochi 25',12345,8075318557),
(16,6,'irfanulhaq0110','irfanulhaq0110','irfan@2000','vadekke nanavath thrichattkulam p.o cherthala,alappuzha',80022574698,8589989191);

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
