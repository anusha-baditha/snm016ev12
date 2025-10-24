-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: snmdb
-- ------------------------------------------------------
-- Server version	8.0.43

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `file_data`
--

DROP TABLE IF EXISTS `file_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `file_data` (
  `fid` int unsigned NOT NULL AUTO_INCREMENT,
  `filename` varchar(20) NOT NULL,
  `filedata` longblob,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `added_by` int DEFAULT NULL,
  PRIMARY KEY (`fid`),
  KEY `added_by` (`added_by`),
  CONSTRAINT `file_data_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `user` (`userid`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `file_data`
--

LOCK TABLES `file_data` WRITE;
/*!40000 ALTER TABLE `file_data` DISABLE KEYS */;
INSERT INTO `file_data` VALUES (2,'otp.py',_binary 'import random\r\ndef genotp():\r\n    otp=\'\'\r\n    u_l=[chr(i) for i in range(ord(\'A\'),ord(\'Z\')+1)]\r\n    s_l=[chr(i) for i in range(ord(\'a\'),ord(\'z\')+1)]\r\n    for i in range(2):\r\n        otp=otp+random.choice(u_l) #otp=\'\'+\'A\' -- \'A\',otp=\'Ak9\'+\'M\'\r\n        otp=otp+random.choice(s_l)#otp=\'A\'+\'k\' --\'Ak\',otp=\'Ak9M\'+\'u\'\r\n        otp=otp+str(random.randint(0,9)) #otp=\'AK\'+\'9\' --\'Ak9\',otp=\'Ak9Mu\'+\'8\'---\r\n    return otp #\'Ak9Mu8\'\r\n    ','2025-10-17 18:59:18',1),(3,'download.webp',_binary 'RIFF¸\0\0WEBPVP8 ¬\0\0p\0*88>\õr¯R*¦¤?(\ê‹\à‰gnº]”ª\á\Úo8\Õ=\÷\ØÚ¿ÿ!¹³ÿ?ÿsÿƒ˜\Æq\ïU_ÿ×„wÿ¢\0ûµœQo_]d\ÕQ«¯¶ùW¡\å^^8¸\Û!0lªbiÿ™q“\ØI	/?\\¯p#H«c@3î¢º„$FøU.s¥}²…¸\Ùj`—¢Tj)\İ\Üo\İ\ì4‚$»eİ¿@¶ş\Z•S€}Ú²‡.\É9“3*ş\÷!\æ!GNÎœ-d¬¯Ğ±6\ÙÜMƒofÿ\Ïx\Ã3ù\ÔU\îiİ˜¡*’ùB&e\è@±•\ä:…Á\æ\Òuº¦û¹€$Ï¶³7o†B[\×\Øß›O ¶?Ó•uşi¸\é!¹\'7A\×Ü«u\ëÊVj\\ \ã2.\ó1n|B§\0€e²¼@Ø’¢,‚ø=¥j\Z\ò*\ã§’xl2¥Ù‡\Ø?4l*ƒ\â:4uW½\ä’\ãm\â7L\àV|«´\Ãq„®V´q~£µwÉ›k~RR\æ‡¢K+\ìœH*/¡¸\'¿½ÿÕ»\É\"0\Â\rë¤\Ö-\à•\íİ›µ|g3v\óÓ°@XnºüP\re-…\Æş]É¡\Ô_ù\"—SCxbx\ÏQpm\İRd!J\Ö+[\n K«X¯`u»\ô6\ö\Ê!›Îƒ)H\Üp6\çšQ\ßTGÌ—\î\ÄÖ¤\ÄúyŞ‡\Ècl7dEˆ—Ğ7[: ,F‡¥šN02Œ\İJ\ÃÀ,XDgSN-+¿s\ñÁ¬\Ç2\äŸ\êû³\êß€³lH\Ê1tCn$D¿	5\âú„‡ \r6rhJRsıf(X®¿\íá\r¬,¤¦“«Y§\ìj™ \ó\r\ì\ÃvvH\'N,E±ªu`\òŸ‚\ÕB\Ç\ïÚ“šv‚[IA\Ä\"œgµ\'\Ã¬\æh¸¥Æ•O›he½c5\æ\ï\ónj\âa\Õw\÷\ØW\'„\Íd˜€Hy\Å*\'\ì\\\êşÍ¥È¬=~b¦´&±fıC ¨^3cp6¥\È\Ö\á.†„¶5\ã\Ú\á\Å\Ê%0;“\è<\Ğ\á8µ\ëB¬R\Û\ñy8v\ìjŒ\ë5Ó¦l\Â^kEş\Ì«3k$C-°\çbr·\Ã\ç•-~³+r\åÈ‘Xg`sû\ÏÜ¼\ËÔ\âÈ˜Md·\"ZşA1¢š\Â\Õ@\í&\ô\óÅ²‰‹\â8ˆÏ’\n¤(n™\òÆ´	y¡_\ê‰C½\ÔP²œ\Ä \ñQVŒ\Å¯\ïLû\òGº\æ\ê9}º\ö\Øuk\Z=…›€KY¡ _\Ña‹¨P?£¤­—p&\Û,¼&\Ñ\Ì\Ö\èÓ¤³l‘	¬IÍ ºf„.;\Òa·/\Î\İ\Âl4U\ïD[šy\ê\×8^Iz\ì8~¾\Zs\è%¡G^\Ü\Ø˜\ËOÙ’\÷¶>oª™È¦	€Hy\åm~4`\nu®‘Q\ï?I\â	\óLº\÷\n:W<¥\ÔoNk¬\İP±‘ı\Ä4º½\é\ÄRû\æff\"ˆš¡pDK\ë1Ê†\ŞLÊ£Ã¾ˆ#\ò \ón%r©RÉ¹*\ã^\"Š^—m‘:\é\ìhn\íš\r¢\Ò\ãvG’f¾5;\Ã)\Ç[\Üh\ĞÁ\ôĞºš|G0\0\0ş\ô/d\0\0˜ˆ]|L:\ée=&!\ÄY±@\0vù»\ÚÑª½¨e)ºşy}ú0X}4\Ğ}šÁNN\"½´•!\â\Ô\õ\Ç\n7\çø\ô¿gtM‹\Ået}E7Á#ƒVyš`\î\ÈşšM \\­Ş…T;E\Í,\Êûƒ «\ö•ø»`I&.\Î\ğ¡)M’†BÕª\0\0=;\ÏÀj!mg»¤\Ù\ñ=³\ÑNPËw=X“D\òyšº\ãF¹gV$aW)\á\ğ®^\í\È{\ô2g\İ\å®Qh$bOøBMWwB\áLÍ©ù\æCM\ÉøG»$\ĞO´\Î3X@\Şø\Ó{“•)\÷ı\È6#z\É\ñ\Îk\Ï\ê‹Õ¨«$u)Fœ²Ö°¸&\ã´$C©~nHıa¨¾K±:\æ0-&“˜\ö—bû\ò\ó.	`¬³s\ğ–º×»0#M£\ZK‰\ì\Ê\õO¿»\\9c%«•/}ß¾\ZH„«tu+O)H›e\Úp·ı‘!\÷Á\Ú\"[\Ç%€\0#GS,j\"³=œU\èršŒ\Õ\Ã7«\æDª*H@\ã&k ¾ds \n\ZÎ˜“4ƒ¾hı•Ü­\ól\Í\Æv\Åùş\Å}}\â…ı\Ä)NZ(Fg50\rÚ·xD|Ê\õ\r\Ì1U\ò\Øp\rŠ²l?{rş4\Â\ö#Ğ¢?}l&\Ë\Õ\Ş\õj\àÎ˜Å›q´…øq‡\Ú\âÊ¢‚}(\r\ßüHz\Z1¾J\è¶ÂºI/\ã	º“\'6;O¿O¸3m\ê\æÙ¦\÷g‹\çc‡\Û5ÈŸ°\ïˆ6˜4(\ØNÕºcO®´\0S6‚\Ò\Ñ\ëEBkX¶W-\Ã[°\0…Knÿ\õL\Â\í›\Şr&ü”&€~f_\ÊÌ”uÿvd&A+\ã¢O Áq+j\Ä>q\Z\ç…Í£ìŸµ9¶\0\Õ\ì\à\Ş\×\Í	¥FZ¬½ÀF†\\ş\É\ì-Ğ¹\ôG.\Û^Iü\æeQ\Â\æ\Úù\à(ˆs\ë\ë¤\"\×!¸5†\Ø}y7:6¤ú\É¸¼\ë>¤·{ø\Èt…M¹\\ƒ97À†X™«U\ÌıP„\ÔA°`©y\Ï\É]%.(\È1®p\é‡A¢\rsQL\Ù\nxD¦wN\æø\Ä\ö§Ür]üE?‹0Rÿ@­n\rª¼<oØ“ÜŸ´û#D¡\ó\ğ6…¢‡J¦Â‡\Ê#.ra;\ÅÁ4	Q6\ñ‚\ñ°$¹‡…®\æ’=\Ô/\09f¹\Ü	µf\Í=\ñÁ_şojÆ‘¶@E³.\ç×‚«\ñ‡\óg\ò•=$«—°&YQB\äZ²\Û\ìh·—\Î\Î\Ä\Ùb;vš\òZ\ÇI+\\\ã…\Îc\Ç\r­Ï\Ú\ğE\Ğ\"\İ	†;:I½’‘_²Cµ|b\Ù\Ë\ö.»ri\â‡:°]t9\Üşq\Ã.¯œ\óI¸\Ô\ÛÇ¾üjr°¤Î˜‘\ğ‰©\0¨	\ĞH]\÷¦\\¯q0JO€Hb.VsK\r¢¨l„8\á\îIù\ë.p\Ïy\ğS0Ÿ[Å¢Yo\íW\ÔH_¤Ò„V½Š\ÙI‹hcN8P\óO—ˆN\á\ì\'\"B\ïV\à\×E®\Ó\Z€\ÅP‡P\Ş\ÃxÜ¶\ËG>Ö¿:k–¤ı\ß\ÑF\ÍùmM`}«‰ûZx;©?ı\Õk\"±,\á\éx\Ù#¾‡Ş¿,;@º¥‡	z¢\ó\êy½E€¹£k_\Ï&®,M\Z™„\ÄJx¼«_ûÿ\Ë5qP*‡\×)JÊ¨\Â?\á_–\Æ=PsŠ\Z²˜¶˜@™\r\à5q9\"&¨\å8(\İ\àŠ\n\Èa61Bo–¤\\{ ¯-\Şˆq\ì\"D´º\ÌÍ³S\ö}Ã’U¯FA\èû\Ø\ä\ï¸Å€(¶\ĞX\nO\Æ5°L\÷²‡Go¿h8\Z\"¸ù= \ß\Õ\ô0\Ëj\"e„ıF}T|ú%V¹\Õ/Û‹o·¬\Ñr3\Æe\âz\æ¬}\õu¦6ø\ñNº\í¯0]i\ZN\ö<o\à¿™VG}H—x;\Í\'\é\óı\â\Z\Ø«rv¶\äQl¯*\ñ®fûw\Üûüzƒ\ßrVSeL\"YÊ£9šJ\Øg\éÏ«{<?«¡\\T^\Ä\÷|S\r\ÔHH\ßx(—\Âk\ò\ï\óF8hG¦mÁ‹e‚\Î\Ò\ñ\Î\Æy}h\à\ó„\õŠzŠƒ$Z.lL\Î-¢¿\Z\ævD\Çşş¬rsÛ¤\ÈÂ¡{p\à\è\0\à™EN/\âBB\nw-),–\ËN™\÷¶‚\Ä?—4ııÿT\"Z™¹ü¶)BÁMR	I¢+L;n‘\à	;v–ƒ=\ê\nTš–s\çÀ‘9#m‹%\æcg\çe &™,’\Öf\0˜ş`\'vdqB\ÇQ§¿ƒúÁ˜g\ò?\ÇùSOŠŠ€\é\ã\ÌF\É\Èas\éˆ¹\Ôs\ËVS\à.zg>\î\ó¿‡“št\İ[\í\Ô\ñš\àœ\ó¢(\ğú,9ûRÁ`\Ñ\ì£ù\İ\òP>\ÍƒW\ïg¶R\ÍYı\ß;\ã\ìU\ë=ş!€Î¶ŒSj&\ò¦$Ö¶Ö­\"·O\à\í.Ó±\Í\ä\0—a›GF6½ŸTLC\Ï€Ì¼º±11\ì\Û\Å2‰$\Î\í.\Ç\\X0¸;l+Š\Ù\ÒQ‹\0xsw\Ä\÷‰\0?^\\ªY\ó\í¾&\Ñ;Ş…\Ç4À\ì\Ç\êLı	²«¤4Ü©\Ï\ó¬\Z<Sœ!(¢·^V\ç\Ğ\ò_®\ñ<M\è¶˜v\Ã=L• “8\Õ4\È\È6ş¦\Ç¥u\ÄÅƒV\õ†Š£\Û\Í\Ô\áhÿ¡	’W¿•™Ş…9·%\09\ïeŒV†§4ƒ H{+Jt\Ñ3l\Õ\ŞA}»m€?9G<X«\'²·\Ş\ñ\Ñ7O )¯\ØÊ8ĞŸ€¹a\è–\ó\õ\Ñ®Å«%o\'\î8C\ò©\å9+«ÖŠ\Ğ¶\ãZt\ö	#¨\Ãê›\ŞBM0Ê§l!¬¡\÷av\à3ş¤Ü’\ã\Í¥>kƒ>Y:\Ñ3†N\êT[G\ïº¸–™—Ÿ³S™Š£qo~$\å\àP\n_Ë¶/…\çş~\×q\ĞO\ó0®£Éª\Õ\×\r\r4ˆLSO\óB1\0\É*®„V¹½Àg\é\İØ±K\ãÔ¡!~‰„5!Ÿ\ñùX\0,\â¦DYo\îº:\ÓD\îFÅŒ…N.™\ä\ì	ne”Ä©t¥c~N\éa\ã¢üY\ĞozT\î—\Ø{M‰†iw*+h\îF¥½ok4$lCk¹Ÿ\ÏD!\És\×4\Ã\í©Ç¥ffI\ÓL”û‘€ŸO\éM\ÄM\êŸ\ÇÄ‰ºGe)vu8CL AŸyË¢úqp-Ç´£µ‚°¥UFL=‡µ\Ü\n»\Ä\ç\ß\ì\ÙV\óX$\ÂúÁ‰-\0”\n|€—M\Ö\ó\Ä_\İ\Úf½\r\Ùa\Ö0­\ó\Ñ\ŞÃ¹h‹Ò\ç\Ó\ä\İW·L–™¯üÎ®@\Å0Y-¡¸\õ°B\÷¥¨>ºG%jt(¯Æ—ú+­AtKmP¥\âTp.\ËPO?\êR_?@øÀ¼\×*\ß5Z(İŠ)©\È\ëÌ´9\Ø_?.2aø\è\0\ËbV¹\Ğ4µ1Ü˜RXÄ…¶‘,]/rÌ…œV3A$Œ\â&¤›Ÿ\Ğ#û¤\ns½R\ÛH+\nØª\í+†n\Ï\Ë\Í\ÅY=_\æ\\›‡\íU…j,[2¥y¤d—y\ÔO\è\Îj\Ã%|\Ö?û\× ~\ÒN\ÇX(*yd­2 ÂƒG­IË¹aª& \İ³\ã\Èa–,\Za\ÄÖ¿Õ\ö¶-Qc\àã£KwW\Å\ğ\Ç0²\è\Óı«\rĞ™@\ÅX\ŞQ\åtsÀÿœŒXœs¢\Ù\å³D´€@\Û!³‡ÿ/¦\ğ\ÖÛ³Î¸M®YH)j\"—©\ZÑ¨¢\É\ÚJÛ‰\à©\ä.\ğMXØ—\0\ÎB‰¹\É\Ì\Æg\Ï*³C\ñ)£Ê\ßû\æ~a\İ\r\ö³5OiŸ¶´2Àº\Õ¼ŸgG…\ä\à\n\Ä!!´b6D‹©8	\ö‘\æ¬b\\z\Ü\ò¤\Â\\<üš\Ö_\Ë,ùz \È?–7ø˜u¥\îh’²…‘Ç€\òxt–I›š \ï¯\"²\Ê\ãœ.‚8r!b\õh\ÉtˆÆÏBAÜ£\ÊN¦\âZ\ï<T‡˜—:+‘±¼¢v\ïnYüIş\Ä\"Œ\Û:I\Ù9‚\ëH\ê´>{\ì³|9º\ÈG\á\íJ€X»6¶?z\òı\áÀ¢¨5…Ü¡Pq\É9²r\r\ê†Ó›\Ç&¯¥w¯N!ÀnŒ\Æ<\Û90[\Z	†i\ô\î9K\Ê\Ëú\Ô\É{‚–Z\Îvw8Oˆ0\ÏioÍ\ÚÏ“‘©±\Ï(\çG\Óf¨\õuFSZ\n@~“¿ƒşhK³bœ\Z\÷9\ÑÁX®³;FR´scL>~ù{g¹éŒ™\\âœ¨ù”ÿ°NÁ\n\éfxQT:H\×ş—ng\ÏÌ’PbB•Oƒ>˜t‹\ğO$wp¼’(0¨ß— \Ù\Í(\n^/FQ¡Wk\Õ\ò\òÍ¹\Òı†Á\Z\å\å·\àA¨%\à\ğ\rù‘>\õ†/5$­¶Œe2§€p3’ùQ\'Ú´*\\A¸¹\ó\ópLM«\ås´0\Ü`š;^\ñ\ÉJ€M\ÑüY¾\ğ7\å²V. ù§\ä—k\Ü#Õ­•$Ğ‹\ãı\ÎDü\Ç~³\êƒL\àª<\à‡#Ûƒ‘¸›\ÎR8u„\é\Úrı7#0\ÚJ\Ë\ë·ç¸¥	y‚xÓ‚¡<ªÁ\í\ÃEq‹À\Ä\õ‘ ¯uY& ü^ª\÷]·†º\æ†\÷¬_Ëªıù\Í.\ã–FU\n-r”\÷U¿+\Ë`\Õ&Dn§+\Úp\r¼¤œØ—•Bú\Ôpøb=°“”\ØK,¨¿›Prjr!\ÔIˆ_\Û-\Ù@Vk\ÄûB²‡L•\ë¸\Æ\ãO\Ö\æ\ß\r\õ©Ç‚\á\õ8‡´\Î\ËÀûg\ñ\Ç\Ó\ätV) Ö¢½\Î\ßTY9`\ÌSúù‰v\ğ.\"0\ñ\İ8_\÷s¶ˆTŒ5\á…\\^«Q3°T\è\ß-[\\€”yKtX\ÇÌº\Ûú2l\òœH;›\ñ<\ê4Œ\Ç\Ù?ú„hx\ã‡cJF¢B\0.$Kœ\0\0\ÑjM\Ü0d\nÍ€\0\0\0\0','2025-10-18 18:13:52',1),(4,'download.jpeg',_binary 'ÿ\Øÿ\à\0JFIF\0\0\0\0\0\0ÿ\á\0xExif\0\0II*\0\0\0\0\0\07\0\0\0&\0\0\0˜‚\0\0\0\0]\0\0\0\0\0\0\0English bulldog. Close-up portrait on a grey backgroundMarina Maslennikovaÿ\í\0Photoshop 3.0\08BIM\0\0\0\0\0P\0fotojagodkax\07English bulldog. Close-up portrait on a grey backgroundt\0Marina Maslennikovan\0Getty Images/iStockphoto\0ÿ\á[http://ns.adobe.com/xap/1.0/\0<?xpacket begin=\"ï»¿\" id=\"W5M0MpCehiHzreSzNTczkc9d\"?>\n<x:xmpmeta xmlns:x=\"adobe:ns:meta/\">\n	<rdf:RDF xmlns:rdf=\"http://www.w3.org/1999/02/22-rdf-syntax-ns#\">\n		<rdf:Description rdf:about=\"\" xmlns:photoshop=\"http://ns.adobe.com/photoshop/1.0/\" xmlns:Iptc4xmpCore=\"http://iptc.org/std/Iptc4xmpCore/1.0/xmlns/\"   xmlns:GettyImagesGIFT=\"http://xmp.gettyimages.com/gift/1.0/\" xmlns:dc=\"http://purl.org/dc/elements/1.1/\" xmlns:plus=\"http://ns.useplus.org/ldf/xmp/1.0/\"  xmlns:iptcExt=\"http://iptc.org/std/Iptc4xmpExt/2008-02-29/\" xmlns:xmpRights=\"http://ns.adobe.com/xap/1.0/rights/\" dc:Rights=\"Marina Maslennikova\" photoshop:Credit=\"Getty Images/iStockphoto\" GettyImagesGIFT:AssetID=\"121092239\" xmpRights:WebStatement=\"https://www.gettyimages.com/eula?utm_medium=organic&amp;utm_source=google&amp;utm_campaign=iptcurl\" >\n<dc:creator><rdf:Seq><rdf:li>fotojagodka</rdf:li></rdf:Seq></dc:creator><dc:description><rdf:Alt><rdf:li xml:lang=\"x-default\">English bulldog. Close-up portrait on a grey background</rdf:li></rdf:Alt></dc:description>\n<plus:Licensor><rdf:Seq><rdf:li rdf:parseType=\'Resource\'><plus:LicensorURL>https://www.gettyimages.com/detail/121092239?utm_medium=organic&amp;utm_source=google&amp;utm_campaign=iptcurl</plus:LicensorURL></rdf:li></rdf:Seq></plus:Licensor>\n		</rdf:Description>\n	</rdf:RDF>\n</x:xmpmeta>\n<?xpacket end=\"w\"?>\nÿ\Û\0„\0		\n\n	\r\r\r \"\" $(4,$&1\'-=-157:::#+?D?8C49:7\n\n\n\r\r\Z\Z7%%77777777777777777777777777777777777777777777777777ÿÀ\0\0x\0x\"\0ÿ\Ä\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0ÿ\Ä\07\0\0\0\0\0\0!1QAa\"2qB‘¡Ár±\Ñ\ğ#$R\ñ3\áÿ\Ä\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0ÿ\Ä\0\0\0\0\0\0\0\0\0\0\0!1\"AQÿ\Ú\0\0\0?\0>8½¨¨\â§\Å‘\Ó##ˆv¢?jzGSªPˆı©\á)\ò<qŒ\Èêƒ»W¨Q\ÆQÕ‡u9 N	RbœÚ˜E²šR‰\ÙKe\0\'µ1£¢\Ù+\Ï,ã¡ +\ä‹Úƒ–/j·’<u,±\Ğjib¥FKZT˜’‰E¯#JRƒ\Ù\"\ÖOÅ¾2M1¤²Ó¶½\Ò\ñ$­\ò\Å\í\îAFø\ãY›F\Óm[m\Å\ÃVÿ\0Š\Éı?:\çzuœR\Â\÷\×Gq)uc\Ü\×?7/\ÏQ\ÑÁ\Ã\õúª»\ÍN\ëQ¹\İ7s3\ôg9?‡µ \ß\ß\Çyş\ÓÍ‚H\ÎSÁú•cb’^\ê\æ\á¡	ˆ\r\Øù~ƒ½kü5¡%\õ\è†\İBÄ§27©\ïš\å\Şî§®\Íjw\â\ãD½\ñ\äP…³µ‘@¤d\Úûœÿ\0J\Û%¬Lh6B\÷©\í­¡´#E\0(ãŠœ\ğs\õ\Åuc,\ö¸s\Êe\ä\Ğ­\â\ŞBÂ¤¹\æ§d…p\Z4Ï¸§HJ\r\é\ó`~´„€\à\ñùÕ¡\Z\Ú\Û3n®J¤\×n¯-$d²¶\îù°Oµh† æ£¹….#\Ú\İGCÚ•›‚]W.·\ñ»\Ï#\ÛKl\Í›[\ÎRs\Ó#§Öµs\Ûf,4l\à\ç‰\Ô\ô›ı?Y\Ô\ç’\Ù\r´\Ó(\ç…\ÛŞ´¾Ô‘&:[M\çFŠZ6+\Õ}PŸR+>KZ®^,r\Âe‰J\ëÊ°¿…vü‡‘J»\'n3jUZj\n•hKüMx\äMµ*´¥\É\õ\ÓJ¤\ñ\n\ÙE\îŒ(B§€\í]6}.\Ê\êú\Şú\â\0\÷\àˆ˜“…Ï·Lÿ\0J\Âÿ\0¼=´¶ú… “3K³\ÊQ\ğ©Ç§t®N~;N\ï\ãr\ã5ˆ-.5+´†,íNu\íG‹I³¡\İ!\å\ÛŞ³\ÓWK\ÓM\Ã\à\Ìü\ÏN\æµK{‡p”c\×§‹™º9ù>¯\Ì\ñb/“ŞšY·e\ÅTA«Á3b&\Ç8«9uAf\í[m†´•§Ü¬¾½1cø‹\áA\é“@ù ’ª¤ù›†[Òˆ\ó$ƒØŒÎ–Æ„«ªü\Ûs\ÜqR\õ\õ¬–­\â(´‹\å[\×TF úƒ\Ó\õ£Ÿ_±†\İdI²¬~gü\Ó\ØùO¯\ÙGwe<R¦ì¯§_\ÃŞ²wV+b–º†˜«æ¤ªÎ€czı\ìø\Ín‚\æ\Ôä‘‘\ïUD‚6`˜\ŞI9¥x\æYl\ç%\Âi\\C•#+\ô¯*SÆcPª:^\×D1½£QR¥F*U\éBR(ªÆ³\âh!qº\Ò\ÕY\Âú;Z¸¸$$GÂ‘‚{\Ğ\Ú- PİDg¯Ö³\Êï¦˜\õ\Ú\Î\â\0b™\"<!•\Åuw\ñ\0½š\Ú[ÿ\0,&<±o	\ó2$ıN;Wr¾>U¸˜\Ã}*ª+Vt˜F¤“»>\ßZ…Ê­\ğ†\î´\ëŸX¤•†V\÷Q»\ßÛ \÷§x\Ç\Æ\ñh¥m­#Yn8E8\Ú;œzQ:Ş§wp\Æ\ÃI\nd\é$­\ÈN:}\ÎÀ\ñ}~«m^lŞ–Ÿ$<’`\àúÔ½½*\õ7Z+ŸkS\ÂfûUªE\×(#\õ­§„ˆV\÷\Ïù0\\w$úzş\ÄL±¹\ò\Í\Ó$ÿ\0†Œ±Hş\Ó¿•\å\nGC†P:SùL\Ïıw/xZ\ß\Ä\Úw™lÁn\Ğel	\ÂO\ãÁ®e¤øV\ò\ËQv\ŞYBıU¸\äpqÁZ\é:\0¹‚\Õdµ˜\İB_\Ê/¸”#§¿· úV·³¤\Ö\é$j7\Ë\ğ\óÏ¥-¨M‹l´·*\È\è}+\ÉÀ\ô4RÀ\Éga\ñg\'œP\ïÌ’qj¼=gŸ¤©\î8¥Z³*d‰¥Œp3€{\Ôp¡a\nH\Ë{\n¸X\Â\ÆT}\Ò*2¿Ò¤\ñ…Œ@*®!\Ö\"}\äB›}:\äU\ë&\äÇµf\õ%h¦\óª|U\ni\\‡VŒ\à‚œ\æ³\÷<\'\ì\ö«¹¸D\èNO\åÒ¬\í/i¢q‚¯\è}hx\0K&n\ç·\íE8‚\Â\İ\"\Ü­\ó·ü˜Mrj\ZF¥ª\Ïwf\ç\ÌP#8°ƒ‚Å‰\ç€1\Ïz\İøİ“ÿ\0\Ó\Ï,‘$%Úƒ–\Ç\Ê>»±\\\Ë\Ã~Ÿ\\Š{ƒ8·†\Ã\Î\ã\íJM.\ÛzVEm$Ñ‰2‡[û\õ\â\ğ\ö¡k£j_hÔ´Ï¶4k˜by6¨|Œ6psW:—‚%´\Ó\á%{™·`Ä‹Œr@\ëı\ë6\Ú|\Ì\0@\Ï\Î1\êùš¦v\\]\óDÕ¬µ«u-\ŞS‚¸e\Ú\ÊGP\Ïz,@‘Ş«u‰\Û?\Êk—ÿ\0/\'[CO—ÿ\0X0SÁV\Î\Ò§\å]D¸X~!\Îxı©X»z\Ø\é$ùA\ôZ	Hp\Î9\ÜI\ÏqQOp\\\ár	@¿ı¥n<½\ÑzuZxz\Ï/qJ½zUª\Ş	2\ŞX6¥t\0–\é·~\è…hÀ\Ë:\÷\ÅWxfo£\Ú\Ä\Ëa>RA\"ş#Ú±5\Ë×˜\Çª5hÂ°r8\è~†¯8u\È<\Zú ğ²‘E\"c\ÒI4\ëĞ™ÿ\0D¶A\ÎŸ\ìhù\î~\Çp¯¶GVŒ((¥€=ÿ\0Z†\ö\ßÏ¶h¤\åÓƒû\Ze \ÆÙ”\çGÁS\÷©)Q\ã\ÉR\ãÃ“e¶|Œı\ã‘Çµ	\áH\í\Ó\Ã\Ñ\Û:e\ó‘¸¿½G\â\ëˆ.´\ò F\ÜV\á¿/Æ™¦<Ø¡e,ª07hµR_Vk<.«\Z|ª\àu\àt¤¶‚\ÍU\ä\ò\ÕC\ÉP\ãŸZ\r,\ÖHİ¤P;”×²N¶\Å7È¤C\Ë\ô;W½*\ô²4\ß¸YO—8\Ãm\Î#ûŠ\èÓ›‡e0•\ò\Éùø=+˜^9·×¢¼%# |\'Ÿú­î›©¬±–8\àúj·´\Ùb\Æ \ÏtO\Ü\ö¢®[Ë’\÷ÁúR±j\óR\ÜC\æ«{*£*c´ª=Û\ã5\íl…1i\Z‘‚Q-\È9¡¬Z#·Zœ?\ÄTÿ\0ZÉ¡Š6p:TrüB§ 8¡\åRP¤\Ô$¢\\t\á½\Åd|K\Ö\ï\ö‹ge8û§¨­\Ì\öşfwtª©,’E6\Ó`¯\Ü\'·j‹Ú¥\Ómc¼9‡{H9\É=}\è\è[e\Æq\éŠ\ÑC¤¬:vªı^\ÈK*?ƒ»5§Ü½ š\î\Ô[\ô`1\òû\Ğ0—n\ØjŞh£`B\àŒŒQ\ö©j\ÈB\"pCqF¶[Òº[bB\ñ’:V›L·\Ûy‚‡Š¤`ªÁÿ\0–®\àˆ*Œ\n¹•Ø¨F\Ô#0sÒ£\ä™=¨Kû‘G?1\á@\îx«gQ‡\ÌJiT,B Q\è1J¶@ı:\èIn„\òZ3\Ì\r\ëJ•a+J\÷\Í\Æ7t\ô\"½.\ê)R¦H%…Uj“L„#”>„”©RªV\Û\é·\Ë\ğ\Ï}4ƒ\ëŠ:;$D*\ãJ•-\ršl\Ói¨¥°ŠQ‡P\n\ò•vviÀ\íV‘!œ\ZT©Â¨®n% rk/e¨6««L@ÿ\0oi\êO\Í!\é\Ç`3úR¥Fÿ\0rŸ›V\ÉÁ¥J•l\Éÿ\Ù','2025-10-18 18:29:03',1);
/*!40000 ALTER TABLE `file_data` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notesdata`
--

DROP TABLE IF EXISTS `notesdata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notesdata` (
  `notesid` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(50) NOT NULL,
  `description` longtext,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `added_by` int NOT NULL,
  PRIMARY KEY (`notesid`),
  KEY `added_by` (`added_by`),
  CONSTRAINT `notesdata_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `user` (`userid`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notesdata`
--

LOCK TABLES `notesdata` WRITE;
/*!40000 ALTER TABLE `notesdata` DISABLE KEYS */;
INSERT INTO `notesdata` VALUES (1,'python','language','2025-10-15 17:59:22',1),(2,'mysql','RDBMS ,sql is used ','2025-10-15 18:34:10',1),(5,'pi','asdfghj','2025-10-22 19:06:46',3);
/*!40000 ALTER TABLE `notesdata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `userid` int NOT NULL AUTO_INCREMENT,
  `username` varchar(30) NOT NULL,
  `usermail` varchar(50) NOT NULL,
  `password` varchar(10) NOT NULL,
  PRIMARY KEY (`userid`),
  UNIQUE KEY `usermail` (`usermail`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'anusha','anusha@codegnan.com','444'),(3,'ambica','ambica@codegnan.com','234');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-24 18:49:56
