/*
SQLyog Community v13.3.1 (64 bit)
MySQL - 10.4.32-MariaDB : Database - dblending
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`dblending` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `dblending`;

/*Table structure for table `application_requirements` */

DROP TABLE IF EXISTS `application_requirements`;

CREATE TABLE `application_requirements` (
  `application_id` int(11) NOT NULL,
  `requirement_id` int(11) NOT NULL,
  `submitted_date` date DEFAULT NULL,
  `file_reference` varchar(255) DEFAULT NULL,
  `verification_status` enum('Pending','Verified','Rejected') DEFAULT NULL,
  `verified_by` int(11) DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  PRIMARY KEY (`application_id`,`requirement_id`),
  KEY `fk_app_requirements_requirement` (`requirement_id`),
  KEY `fk_app_requirements_employee` (`verified_by`),
  CONSTRAINT `fk_app_requirements_application` FOREIGN KEY (`application_id`) REFERENCES `loan_applications` (`application_id`),
  CONSTRAINT `fk_app_requirements_employee` FOREIGN KEY (`verified_by`) REFERENCES `employees` (`employee_id`),
  CONSTRAINT `fk_app_requirements_requirement` FOREIGN KEY (`requirement_id`) REFERENCES `loan_requirements` (`requirement_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `application_requirements` */

insert  into `application_requirements`(`application_id`,`requirement_id`,`submitted_date`,`file_reference`,`verification_status`,`verified_by`,`verified_at`,`remarks`) values 
(1,1,'2024-01-10','DOC-APP1-REQ1.pdf','Verified',2,'2024-01-11 10:00:00','Valid UMID ID'),
(1,2,'2024-01-10','DOC-APP1-REQ2.pdf','Verified',2,'2024-01-11 10:05:00','Brgy Clearance Zone 1'),
(1,3,'2024-01-10','DOC-APP1-REQ3.pdf','Verified',2,'2024-01-11 10:10:00','Teacher Payslip'),
(1,4,'2024-01-10','DOC-APP1-REQ4.pdf','Verified',2,'2024-01-11 10:15:00','SORECO II Bill'),
(1,5,'2024-01-10','DOC-APP1-REQ5.jpg','Verified',2,'2024-01-11 10:20:00','2x2 Photo verified'),
(1,6,'2024-01-10','DOC-APP1-REQ6.pdf','Verified',2,'2024-01-11 10:25:00','Motorcycle OR/CR verified'),
(2,1,'2024-01-11','DOC-APP2-REQ1.pdf','Verified',2,'2024-01-12 09:00:00','Driver License'),
(2,2,'2024-01-11','DOC-APP2-REQ2.pdf','Verified',2,'2024-01-12 09:05:00','Brgy Clearance Zone 4'),
(2,3,'2024-01-11','DOC-APP2-REQ3.pdf','Verified',2,'2024-01-12 09:10:00','Store Sales Ledger'),
(2,4,'2024-01-11','DOC-APP2-REQ4.pdf','Verified',2,'2024-01-12 09:15:00','Water Bill'),
(2,5,'2024-01-11','DOC-APP2-REQ5.jpg','Verified',2,'2024-01-12 09:20:00','2x2 Photo verified'),
(2,6,'2024-01-11','DOC-APP2-REQ6.pdf','Verified',2,'2024-01-12 09:25:00','Appliance receipt verified'),
(3,1,'2024-01-12','DOC-APP3-REQ1.pdf','Verified',2,'2024-01-13 11:00:00','Voter ID'),
(3,2,'2024-01-12','DOC-APP3-REQ2.pdf','Verified',2,'2024-01-13 11:05:00','Brgy Clearance Fabrica'),
(3,3,'2024-01-12','DOC-APP3-REQ3.pdf','Verified',2,'2024-01-13 11:10:00','Tricycle Franchise Document'),
(3,4,'2024-01-12','DOC-APP3-REQ4.pdf','Verified',2,'2024-01-13 11:15:00','Electric Bill'),
(3,5,'2024-01-12','DOC-APP3-REQ5.jpg','Verified',2,'2024-01-13 11:20:00','2x2 Photo verified'),
(3,6,'2024-01-12','DOC-APP3-REQ6.pdf','Verified',2,'2024-01-13 11:25:00','Tricycle OR/CR'),
(4,1,'2024-01-15','DOC-APP4-REQ1.pdf','Verified',2,'2024-01-15 14:00:00','Postal ID'),
(4,2,'2024-01-15','DOC-APP4-REQ2.pdf','Verified',2,'2024-01-15 14:05:00','Brgy Clearance Otavi'),
(4,3,'2024-01-15','DOC-APP4-REQ3.pdf','Verified',2,'2024-01-15 14:10:00','Government Payslip'),
(4,4,'2024-01-15','DOC-APP4-REQ4.pdf','Verified',2,'2024-01-15 14:15:00','SORECO Bill'),
(4,5,'2024-01-15','DOC-APP4-REQ5.jpg','Verified',2,'2024-01-15 14:20:00','2x2 Photo verified'),
(4,6,'2024-01-15','DOC-APP4-REQ6.pdf','Verified',2,'2024-01-15 14:25:00','Co-maker Statement'),
(5,1,'2024-01-16','DOC-APP5-REQ1.pdf','Verified',2,'2024-01-17 10:00:00','PhilHealth ID'),
(5,2,'2024-01-16','DOC-APP5-REQ2.pdf','Verified',2,'2024-01-17 10:05:00','Brgy Clearance Padang'),
(5,3,'2024-01-16','DOC-APP5-REQ3.pdf','Verified',2,'2024-01-17 10:10:00','RSBSA Farmer Certificate'),
(5,4,'2024-01-16','DOC-APP5-REQ4.pdf','Verified',2,'2024-01-17 10:15:00','Electric Bill'),
(5,5,'2024-01-16','DOC-APP5-REQ5.jpg','Verified',2,'2024-01-17 10:20:00','2x2 Photo verified'),
(5,6,'2024-01-16','DOC-APP5-REQ6.pdf','Verified',2,'2024-01-17 10:25:00','Land Title OCT'),
(6,1,'2024-01-18','DOC-APP6-REQ1.pdf','Verified',2,'2024-01-19 13:00:00','SSID Card'),
(6,2,'2024-01-18','DOC-APP6-REQ2.pdf','Verified',2,'2024-01-19 13:05:00','Brgy Clearance Somagongsong'),
(6,3,'2024-01-18','DOC-APP6-REQ3.pdf','Verified',2,'2024-01-19 13:10:00','Tailoring Income Records'),
(6,4,'2024-01-18','DOC-APP6-REQ4.pdf','Verified',2,'2024-01-19 13:15:00','SORECO Bill'),
(6,5,'2024-01-18','DOC-APP6-REQ5.jpg','Verified',2,'2024-01-19 13:20:00','2x2 Photo verified'),
(6,6,'2024-01-18','DOC-APP6-REQ6.pdf','Verified',2,'2024-01-19 13:25:00','Equipment Receipt'),
(7,1,'2024-01-20','DOC-APP7-REQ1.pdf','Verified',2,'2024-01-21 15:00:00','Voter ID'),
(7,2,'2024-01-20','DOC-APP7-REQ2.pdf','Verified',2,'2024-01-21 15:05:00','Brgy Clearance San Juan'),
(7,3,'2024-01-20','DOC-APP7-REQ3.pdf','Verified',2,'2024-01-21 15:10:00','Fisherman Permit/License'),
(7,4,'2024-01-20','DOC-APP7-REQ4.pdf','Verified',2,'2024-01-21 15:15:00','Electric Bill'),
(7,5,'2024-01-20','DOC-APP7-REQ5.jpg','Verified',2,'2024-01-21 15:20:00','2x2 Photo verified'),
(7,6,'2024-01-20','DOC-APP7-REQ6.pdf','Verified',2,'2024-01-21 15:25:00','Boat Engine Document'),
(8,1,'2024-01-22','DOC-APP8-REQ1.pdf','Verified',5,'2024-01-23 09:30:00','PRC ID Nurse'),
(8,2,'2024-01-22','DOC-APP8-REQ2.pdf','Verified',5,'2024-01-23 09:35:00','Brgy Clearance San Julian'),
(8,3,'2024-01-22','DOC-APP8-REQ3.pdf','Verified',5,'2024-01-23 09:40:00','Hospital Payslip'),
(8,4,'2024-01-22','DOC-APP8-REQ4.pdf','Verified',5,'2024-01-23 09:45:00','Irosin Water Bill'),
(8,5,'2024-01-22','DOC-APP8-REQ5.jpg','Verified',5,'2024-01-23 09:50:00','2x2 Photo verified'),
(8,6,'2024-01-22','DOC-APP8-REQ6.pdf','Verified',5,'2024-01-23 09:55:00','Toyota Vios OR/CR'),
(9,1,'2024-01-25','DOC-APP9-REQ1.pdf','Verified',5,'2024-01-26 10:00:00','Driver License'),
(9,2,'2024-01-25','DOC-APP9-REQ2.pdf','Verified',5,'2024-01-26 10:05:00','Brgy Clearance San Pedro'),
(9,3,'2024-01-25','DOC-APP9-REQ3.pdf','Verified',5,'2024-01-26 10:10:00','Auto Shop Income Statement'),
(9,4,'2024-01-25','DOC-APP9-REQ4.pdf','Verified',5,'2024-01-26 10:15:00','SORECO Bill'),
(9,5,'2024-01-25','DOC-APP9-REQ5.jpg','Verified',5,'2024-01-26 10:20:00','2x2 Photo verified'),
(9,6,'2024-01-25','DOC-APP9-REQ6.pdf','Verified',5,'2024-01-26 10:25:00','Hydraulic Lift Invoice'),
(10,1,'2024-01-28','DOC-APP10-REQ1.pdf','Verified',5,'2024-01-29 11:00:00','UMID ID'),
(10,2,'2024-01-28','DOC-APP10-REQ2.pdf','Verified',5,'2024-01-29 11:05:00','Brgy Clearance Monbon'),
(10,3,'2024-01-28','DOC-APP10-REQ3.pdf','Verified',5,'2024-01-29 11:10:00','Mayors Business Permit'),
(10,4,'2024-01-28','DOC-APP10-REQ4.pdf','Verified',5,'2024-01-29 11:15:00','Water District Bill'),
(10,5,'2024-01-28','DOC-APP10-REQ5.jpg','Verified',5,'2024-01-29 11:20:00','2x2 Photo verified'),
(10,6,'2024-01-28','DOC-APP10-REQ6.pdf','Verified',5,'2024-01-29 11:25:00','Kitchen Equipment List'),
(11,1,'2024-02-02','DOC-APP11-REQ1.pdf','Verified',5,'2024-02-03 14:00:00','Postal ID'),
(11,2,'2024-02-02','DOC-APP11-REQ2.pdf','Verified',5,'2024-02-03 14:05:00','Brgy Clearance Gabao'),
(11,3,'2024-02-02','DOC-APP11-REQ3.pdf','Verified',5,'2024-02-03 14:10:00','Employment Certificate'),
(11,4,'2024-02-02','DOC-APP11-REQ4.pdf','Verified',5,'2024-02-03 14:15:00','SORECO Bill'),
(11,5,'2024-02-02','DOC-APP11-REQ5.jpg','Verified',5,'2024-02-03 14:20:00','2x2 Photo verified'),
(11,6,'2024-02-02','DOC-APP11-REQ6.pdf','Verified',5,'2024-02-03 14:25:00','Workstation Receipt'),
(12,1,'2024-02-05','DOC-APP12-REQ1.pdf','Verified',5,'2024-02-06 09:00:00','Voter ID'),
(12,2,'2024-02-05','DOC-APP12-REQ2.pdf','Verified',5,'2024-02-06 09:05:00','Brgy Clearance Bulusan Rd'),
(12,3,'2024-02-05','DOC-APP12-REQ3.pdf','Verified',5,'2024-02-06 09:10:00','Market Stall Pass/Permit'),
(12,4,'2024-02-05','DOC-APP12-REQ4.pdf','Verified',5,'2024-02-06 09:15:00','Electric Bill'),
(12,5,'2024-02-05','DOC-APP12-REQ5.jpg','Verified',5,'2024-02-06 09:20:00','2x2 Photo verified'),
(12,6,'2024-02-05','DOC-APP12-REQ6.pdf','Verified',5,'2024-02-06 09:25:00','Inventory List'),
(13,1,'2024-02-08','DOC-APP13-REQ1.pdf','Verified',5,'2024-02-09 10:00:00','Driver License'),
(13,2,'2024-02-08','DOC-APP13-REQ2.pdf','Verified',5,'2024-02-09 10:05:00','Brgy Clearance Patuag'),
(13,3,'2024-02-08','DOC-APP13-REQ3.pdf','Verified',5,'2024-02-09 10:10:00','Contractor Record/Income'),
(13,4,'2024-02-08','DOC-APP13-REQ4.pdf','Verified',5,'2024-02-09 10:15:00','SORECO Bill'),
(13,5,'2024-02-08','DOC-APP13-REQ5.jpg','Verified',5,'2024-02-09 10:20:00','2x2 Photo verified'),
(13,6,'2024-02-08','DOC-APP13-REQ6.pdf','Verified',5,'2024-02-09 10:25:00','Tool Quotation'),
(14,1,'2024-02-10','DOC-APP14-REQ1.pdf','Verified',5,'2024-02-11 11:30:00','PhilHealth ID'),
(14,2,'2024-02-10','DOC-APP14-REQ2.pdf','Verified',5,'2024-02-11 11:35:00','Brgy Clearance Bacolod'),
(14,3,'2024-02-10','DOC-APP14-REQ3.pdf','Verified',5,'2024-02-11 11:40:00','Company Payslips'),
(14,4,'2024-02-10','DOC-APP14-REQ4.pdf','Verified',5,'2024-02-11 11:45:00','Water Bill'),
(14,5,'2024-02-10','DOC-APP14-REQ5.jpg','Verified',5,'2024-02-11 11:50:00','2x2 Photo verified'),
(14,6,'2024-02-10','DOC-APP14-REQ6.pdf','Verified',5,'2024-02-11 11:55:00','Gold Jewelry Appraisal'),
(15,1,'2024-02-12','DOC-APP15-REQ1.pdf','Verified',8,'2024-02-13 13:00:00','Passport'),
(15,2,'2024-02-12','DOC-APP15-REQ2.pdf','Verified',8,'2024-02-13 13:05:00','Brgy Clearance Manabang'),
(15,3,'2024-02-12','DOC-APP15-REQ3.pdf','Verified',8,'2024-02-13 13:10:00','Audited Financial Statements'),
(15,4,'2024-02-12','DOC-APP15-REQ4.pdf','Verified',8,'2024-02-13 13:15:00','SORECO Bill'),
(15,5,'2024-02-12','DOC-APP15-REQ5.jpg','Verified',8,'2024-02-13 13:20:00','2x2 Photo verified'),
(15,6,'2024-02-12','DOC-APP15-REQ6.pdf','Verified',8,'2024-02-13 13:25:00','Land Title TCT-109283'),
(16,1,'2024-02-15','DOC-APP16-REQ1.pdf','Verified',8,'2024-02-16 10:00:00','PRC ID'),
(16,2,'2024-02-15','DOC-APP16-REQ2.pdf','Verified',8,'2024-02-16 10:05:00','Brgy Clearance Paradijon'),
(16,3,'2024-02-15','DOC-APP16-REQ3.pdf','Verified',8,'2024-02-16 10:10:00','Bank Payslip'),
(16,4,'2024-02-15','DOC-APP16-REQ4.pdf','Verified',8,'2024-02-16 10:15:00','Gubat Water District'),
(16,5,'2024-02-15','DOC-APP16-REQ5.jpg','Verified',8,'2024-02-16 10:20:00','2x2 Photo verified'),
(16,6,'2024-02-15','DOC-APP16-REQ6.pdf','Verified',8,'2024-02-16 10:25:00','Co-maker ID'),
(17,1,'2024-02-18','DOC-APP17-REQ1.pdf','Verified',8,'2024-02-19 14:00:00','Driver License'),
(17,2,'2024-02-18','DOC-APP17-REQ2.pdf','Verified',8,'2024-02-19 14:05:00','Brgy Clearance Cota Na Daco'),
(17,3,'2024-02-18','DOC-APP17-REQ3.pdf','Verified',8,'2024-02-19 14:10:00','Services Logbook/Income'),
(17,4,'2024-02-18','DOC-APP17-REQ4.pdf','Verified',8,'2024-02-19 14:15:00','SORECO Bill'),
(17,5,'2024-02-18','DOC-APP17-REQ5.jpg','Verified',8,'2024-02-19 14:20:00','2x2 Photo verified'),
(17,6,'2024-02-18','DOC-APP17-REQ6.pdf','Verified',8,'2024-02-19 14:25:00','Tools Receipt'),
(18,1,'2024-02-20','DOC-APP18-REQ1.pdf','Verified',8,'2024-02-21 09:00:00','Passport'),
(18,2,'2024-02-20','DOC-APP18-REQ2.pdf','Verified',8,'2024-02-21 09:05:00','Brgy Clearance Panganiban'),
(18,3,'2024-02-20','DOC-APP18-REQ3.pdf','Verified',8,'2024-02-21 09:10:00','DepEd Salary Grade Certificate'),
(18,4,'2024-02-20','DOC-APP18-REQ4.pdf','Verified',8,'2024-02-21 09:15:00','Electric Bill'),
(18,5,'2024-02-20','DOC-APP18-REQ5.jpg','Verified',8,'2024-02-21 09:20:00','2x2 Photo verified'),
(18,6,'2024-02-20','DOC-APP18-REQ6.pdf','Verified',8,'2024-02-21 09:25:00','Commercial Lot Title TCT-449120'),
(19,1,'2024-02-22','DOC-APP19-REQ1.pdf','Verified',8,'2024-02-23 11:00:00','Voter ID'),
(19,2,'2024-02-22','DOC-APP19-REQ2.pdf','Verified',8,'2024-02-23 11:05:00','Brgy Clearance Rizal'),
(19,3,'2024-02-22','DOC-APP19-REQ3.pdf','Verified',8,'2024-02-23 11:10:00','Welding Shop Permit'),
(19,4,'2024-02-22','DOC-APP19-REQ4.pdf','Verified',8,'2024-02-23 11:15:00','SORECO Bill'),
(19,5,'2024-02-22','DOC-APP19-REQ5.jpg','Verified',8,'2024-02-23 11:20:00','2x2 Photo verified'),
(19,6,'2024-02-22','DOC-APP19-REQ6.pdf','Verified',8,'2024-02-23 11:25:00','Equipment Receipt'),
(20,1,'2024-02-25','DOC-APP20-REQ1.pdf','Verified',8,'2024-02-26 15:00:00','PRC ID Pharmacist'),
(20,2,'2024-02-25','DOC-APP20-REQ2.pdf','Verified',8,'2024-02-26 15:05:00','Brgy Clearance Bentuco'),
(20,3,'2024-02-25','DOC-APP20-REQ3.pdf','Verified',8,'2024-02-26 15:10:00','FDA / Mayors Permit'),
(20,4,'2024-02-25','DOC-APP20-REQ4.pdf','Verified',8,'2024-02-26 15:15:00','Water District Bill'),
(20,5,'2024-02-25','DOC-APP20-REQ5.jpg','Verified',8,'2024-02-26 15:20:00','2x2 Photo verified'),
(20,6,'2024-02-25','DOC-APP20-REQ6.pdf','Verified',8,'2024-02-26 15:25:00','Multicab Van OR/CR'),
(41,1,'2024-03-26','DOC-APP41-REQ1.pdf','Verified',2,'2024-03-27 10:00:00','Valid UMID ID'),
(41,2,'2024-03-26','DOC-APP41-REQ2.pdf','Verified',2,'2024-03-27 10:05:00','Brgy Clearance Zone 1'),
(41,3,'2024-03-26','DOC-APP41-REQ3.pdf','Verified',2,'2024-03-27 10:10:00','Teacher Payslip'),
(41,4,'2024-03-26','DOC-APP41-REQ4.pdf','Verified',2,'2024-03-27 10:15:00','SORECO II Bill'),
(41,5,'2024-03-26','DOC-APP41-REQ5.jpg','Verified',2,'2024-03-27 10:20:00','2x2 Photo verified'),
(41,6,'2024-03-26','DOC-APP41-REQ6.pdf','Verified',2,'2024-03-27 10:25:00','Motorcycle OR/CR verified'),
(42,1,'2024-03-27','DOC-APP42-REQ1.pdf','Verified',2,'2024-03-28 09:00:00','Driver License'),
(42,2,'2024-03-27','DOC-APP42-REQ2.pdf','Verified',2,'2024-03-28 09:05:00','Brgy Clearance Zone 4'),
(42,3,'2024-03-27','DOC-APP42-REQ3.pdf','Verified',2,'2024-03-28 09:10:00','Store Sales Ledger'),
(42,4,'2024-03-27','DOC-APP42-REQ4.pdf','Verified',2,'2024-03-28 09:15:00','Water Bill'),
(42,5,'2024-03-27','DOC-APP42-REQ5.jpg','Verified',2,'2024-03-28 09:20:00','2x2 Photo verified'),
(42,6,'2024-03-27','DOC-APP42-REQ6.pdf','Verified',2,'2024-03-28 09:25:00','Appliance receipt verified'),
(43,1,'2024-03-29','DOC-APP43-REQ1.pdf','Verified',2,'2024-03-30 11:00:00','Voter ID'),
(43,2,'2024-03-29','DOC-APP43-REQ2.pdf','Verified',2,'2024-03-30 11:05:00','Brgy Clearance Fabrica'),
(43,3,'2024-03-29','DOC-APP43-REQ3.pdf','Verified',2,'2024-03-30 11:10:00','Tricycle Franchise Document'),
(43,4,'2024-03-29','DOC-APP43-REQ4.pdf','Verified',2,'2024-03-30 11:15:00','Electric Bill'),
(43,5,'2024-03-29','DOC-APP43-REQ5.jpg','Verified',2,'2024-03-30 11:20:00','2x2 Photo verified'),
(43,6,'2024-03-29','DOC-APP43-REQ6.pdf','Verified',2,'2024-03-30 11:25:00','Tricycle OR/CR'),
(44,1,'2024-03-31','DOC-APP44-REQ1.pdf','Verified',2,'2024-04-01 14:00:00','Postal ID'),
(44,2,'2024-03-31','DOC-APP44-REQ2.pdf','Verified',2,'2024-04-01 14:05:00','Brgy Clearance Otavi'),
(44,3,'2024-03-31','DOC-APP44-REQ3.pdf','Verified',2,'2024-04-01 14:10:00','Government Payslip'),
(44,4,'2024-03-31','DOC-APP44-REQ4.pdf','Verified',2,'2024-04-01 14:15:00','SORECO Bill'),
(44,5,'2024-03-31','DOC-APP44-REQ5.jpg','Verified',2,'2024-04-01 14:20:00','2x2 Photo verified'),
(44,6,'2024-03-31','DOC-APP44-REQ6.pdf','Verified',2,'2024-04-01 14:25:00','Co-maker Statement'),
(45,1,'2024-04-02','DOC-APP45-REQ1.pdf','Verified',2,'2024-04-03 10:00:00','PhilHealth ID'),
(45,2,'2024-04-02','DOC-APP45-REQ2.pdf','Verified',2,'2024-04-03 10:05:00','Brgy Clearance Padang'),
(45,3,'2024-04-02','DOC-APP45-REQ3.pdf','Verified',2,'2024-04-03 10:10:00','RSBSA Farmer Certificate'),
(45,4,'2024-04-02','DOC-APP45-REQ4.pdf','Verified',2,'2024-04-03 10:15:00','Electric Bill'),
(45,5,'2024-04-02','DOC-APP45-REQ5.jpg','Verified',2,'2024-04-03 10:20:00','2x2 Photo verified'),
(45,6,'2024-04-02','DOC-APP45-REQ6.pdf','Verified',2,'2024-04-03 10:25:00','Land Title OCT'),
(46,1,'2024-04-03','DOC-APP46-REQ1.pdf','Verified',2,'2024-04-04 13:00:00','SSID Card'),
(46,2,'2024-04-03','DOC-APP46-REQ2.pdf','Verified',2,'2024-04-04 13:05:00','Brgy Clearance Somagongsong'),
(46,3,'2024-04-03','DOC-APP46-REQ3.pdf','Verified',2,'2024-04-04 13:10:00','Tailoring Income Records'),
(46,4,'2024-04-03','DOC-APP46-REQ4.pdf','Verified',2,'2024-04-04 13:15:00','SORECO Bill'),
(46,5,'2024-04-03','DOC-APP46-REQ5.jpg','Verified',2,'2024-04-04 13:20:00','2x2 Photo verified'),
(46,6,'2024-04-03','DOC-APP46-REQ6.pdf','Verified',2,'2024-04-04 13:25:00','Equipment Receipt'),
(47,1,'2024-04-04','DOC-APP47-REQ1.pdf','Verified',2,'2024-04-05 15:00:00','Voter ID'),
(47,2,'2024-04-04','DOC-APP47-REQ2.pdf','Verified',2,'2024-04-05 15:05:00','Brgy Clearance San Juan'),
(47,3,'2024-04-04','DOC-APP47-REQ3.pdf','Verified',2,'2024-04-05 15:10:00','Fisherman Permit/License'),
(47,4,'2024-04-04','DOC-APP47-REQ4.pdf','Verified',2,'2024-04-05 15:15:00','Electric Bill'),
(47,5,'2024-04-04','DOC-APP47-REQ5.jpg','Verified',2,'2024-04-05 15:20:00','2x2 Photo verified'),
(47,6,'2024-04-04','DOC-APP47-REQ6.pdf','Verified',2,'2024-04-05 15:25:00','Boat Engine Document'),
(48,1,'2024-04-06','DOC-APP48-REQ1.pdf','Verified',5,'2024-04-07 09:30:00','PRC ID Nurse'),
(48,2,'2024-04-06','DOC-APP48-REQ2.pdf','Verified',5,'2024-04-07 09:35:00','Brgy Clearance San Julian'),
(48,3,'2024-04-06','DOC-APP48-REQ3.pdf','Verified',5,'2024-04-07 09:40:00','Hospital Payslip'),
(48,4,'2024-04-06','DOC-APP48-REQ4.pdf','Verified',5,'2024-04-07 09:45:00','Irosin Water Bill'),
(48,5,'2024-04-06','DOC-APP48-REQ5.jpg','Verified',5,'2024-04-07 09:50:00','2x2 Photo verified'),
(48,6,'2024-04-06','DOC-APP48-REQ6.pdf','Verified',5,'2024-04-07 09:55:00','Toyota Vios OR/CR'),
(49,1,'2024-04-07','DOC-APP49-REQ1.pdf','Verified',5,'2024-04-08 10:00:00','Driver License'),
(49,2,'2024-04-07','DOC-APP49-REQ2.pdf','Verified',5,'2024-04-08 10:05:00','Brgy Clearance San Pedro'),
(49,3,'2024-04-07','DOC-APP49-REQ3.pdf','Verified',5,'2024-04-08 10:10:00','Auto Shop Income Statement'),
(49,4,'2024-04-07','DOC-APP49-REQ4.pdf','Verified',5,'2024-04-08 10:15:00','SORECO Bill'),
(49,5,'2024-04-07','DOC-APP49-REQ5.jpg','Verified',5,'2024-04-08 10:20:00','2x2 Photo verified'),
(49,6,'2024-04-07','DOC-APP49-REQ6.pdf','Verified',5,'2024-04-08 10:25:00','Hydraulic Lift Invoice'),
(50,1,'2024-04-09','DOC-APP50-REQ1.pdf','Verified',5,'2024-04-10 11:00:00','UMID ID'),
(50,2,'2024-04-09','DOC-APP50-REQ2.pdf','Verified',5,'2024-04-10 11:05:00','Brgy Clearance Monbon'),
(50,3,'2024-04-09','DOC-APP50-REQ3.pdf','Verified',5,'2024-04-10 11:10:00','Mayors Business Permit'),
(50,4,'2024-04-09','DOC-APP50-REQ4.pdf','Verified',5,'2024-04-10 11:15:00','Water District Bill'),
(50,5,'2024-04-09','DOC-APP50-REQ5.jpg','Verified',5,'2024-04-10 11:20:00','2x2 Photo verified'),
(50,6,'2024-04-09','DOC-APP50-REQ6.pdf','Verified',5,'2024-04-10 11:25:00','Kitchen Equipment List'),
(51,1,'2024-04-11','DOC-APP51-REQ1.pdf','Verified',5,'2024-04-12 14:00:00','Postal ID'),
(51,2,'2024-04-11','DOC-APP51-REQ2.pdf','Verified',5,'2024-04-12 14:05:00','Brgy Clearance Gabao'),
(51,3,'2024-04-11','DOC-APP51-REQ3.pdf','Verified',5,'2024-04-12 14:10:00','Employment Certificate'),
(51,4,'2024-04-11','DOC-APP51-REQ4.pdf','Verified',5,'2024-04-12 14:15:00','SORECO Bill'),
(51,5,'2024-04-11','DOC-APP51-REQ5.jpg','Verified',5,'2024-04-12 14:20:00','2x2 Photo verified'),
(51,6,'2024-04-11','DOC-APP51-REQ6.pdf','Verified',5,'2024-04-12 14:25:00','Workstation Receipt'),
(52,1,'2024-04-13','DOC-APP52-REQ1.pdf','Verified',5,'2024-04-14 09:00:00','Voter ID'),
(52,2,'2024-04-13','DOC-APP52-REQ2.pdf','Verified',5,'2024-04-14 09:05:00','Brgy Clearance Bulusan Rd'),
(52,3,'2024-04-13','DOC-APP52-REQ3.pdf','Verified',5,'2024-04-14 09:10:00','Market Stall Pass/Permit'),
(52,4,'2024-04-13','DOC-APP52-REQ4.pdf','Verified',5,'2024-04-14 09:15:00','Electric Bill'),
(52,5,'2024-04-13','DOC-APP52-REQ5.jpg','Verified',5,'2024-04-14 09:20:00','2x2 Photo verified'),
(52,6,'2024-04-13','DOC-APP52-REQ6.pdf','Verified',5,'2024-04-14 09:25:00','Inventory List'),
(53,1,'2024-04-15','DOC-APP53-REQ1.pdf','Verified',5,'2024-04-16 10:00:00','Driver License'),
(53,2,'2024-04-15','DOC-APP53-REQ2.pdf','Verified',5,'2024-04-16 10:05:00','Brgy Clearance Patuag'),
(53,3,'2024-04-15','DOC-APP53-REQ3.pdf','Verified',5,'2024-04-16 10:10:00','Contractor Record/Income'),
(53,4,'2024-04-15','DOC-APP53-REQ4.pdf','Verified',5,'2024-04-16 10:15:00','SORECO Bill'),
(53,5,'2024-04-15','DOC-APP53-REQ5.jpg','Verified',5,'2024-04-16 10:20:00','2x2 Photo verified'),
(53,6,'2024-04-15','DOC-APP53-REQ6.pdf','Verified',5,'2024-04-16 10:25:00','Tool Quotation'),
(54,1,'2024-04-16','DOC-APP54-REQ1.pdf','Verified',5,'2024-04-17 11:30:00','PhilHealth ID'),
(54,2,'2024-04-16','DOC-APP54-REQ2.pdf','Verified',5,'2024-04-17 11:35:00','Brgy Clearance Bacolod'),
(54,3,'2024-04-16','DOC-APP54-REQ3.pdf','Verified',5,'2024-04-17 11:40:00','Company Payslips'),
(54,4,'2024-04-16','DOC-APP54-REQ4.pdf','Verified',5,'2024-04-17 11:45:00','Water Bill'),
(54,5,'2024-04-16','DOC-APP54-REQ5.jpg','Verified',5,'2024-04-17 11:50:00','2x2 Photo verified'),
(54,6,'2024-04-16','DOC-APP54-REQ6.pdf','Verified',5,'2024-04-17 11:55:00','Gold Jewelry Appraisal'),
(55,1,'2024-04-17','DOC-APP55-REQ1.pdf','Verified',8,'2024-04-18 13:00:00','Passport'),
(55,2,'2024-04-17','DOC-APP55-REQ2.pdf','Verified',8,'2024-04-18 13:05:00','Brgy Clearance Manabang'),
(55,3,'2024-04-17','DOC-APP55-REQ3.pdf','Verified',8,'2024-04-18 13:10:00','Audited Financial Statements'),
(55,4,'2024-04-17','DOC-APP55-REQ4.pdf','Verified',8,'2024-04-18 13:15:00','SORECO Bill'),
(55,5,'2024-04-17','DOC-APP55-REQ5.jpg','Verified',8,'2024-04-18 13:20:00','2x2 Photo verified'),
(55,6,'2024-04-17','DOC-APP55-REQ6.pdf','Verified',8,'2024-04-18 13:25:00','Land Title TCT-109284'),
(56,1,'2024-04-19','DOC-APP56-REQ1.pdf','Verified',8,'2024-04-20 10:00:00','PRC ID'),
(56,2,'2024-04-19','DOC-APP56-REQ2.pdf','Verified',8,'2024-04-20 10:05:00','Brgy Clearance Paradijon'),
(56,3,'2024-04-19','DOC-APP56-REQ3.pdf','Verified',8,'2024-04-20 10:10:00','Bank Payslip'),
(56,4,'2024-04-19','DOC-APP56-REQ4.pdf','Verified',8,'2024-04-20 10:15:00','Gubat Water District'),
(56,5,'2024-04-19','DOC-APP56-REQ5.jpg','Verified',8,'2024-04-20 10:20:00','2x2 Photo verified'),
(56,6,'2024-04-19','DOC-APP56-REQ6.pdf','Verified',8,'2024-04-20 10:25:00','Co-maker ID'),
(57,1,'2024-04-20','DOC-APP57-REQ1.pdf','Verified',8,'2024-04-21 14:00:00','Driver License'),
(57,2,'2024-04-20','DOC-APP57-REQ2.pdf','Verified',8,'2024-04-21 14:05:00','Brgy Clearance Cota Na Daco'),
(57,3,'2024-04-20','DOC-APP57-REQ3.pdf','Verified',8,'2024-04-21 14:10:00','Services Logbook/Income'),
(57,4,'2024-04-20','DOC-APP57-REQ4.pdf','Verified',8,'2024-04-21 14:15:00','SORECO Bill'),
(57,5,'2024-04-20','DOC-APP57-REQ5.jpg','Verified',8,'2024-04-21 14:20:00','2x2 Photo verified'),
(57,6,'2024-04-20','DOC-APP57-REQ6.pdf','Verified',8,'2024-04-21 14:25:00','Tools Receipt'),
(58,1,'2024-04-21','DOC-APP58-REQ1.pdf','Verified',8,'2024-04-22 09:00:00','Passport'),
(58,2,'2024-04-21','DOC-APP58-REQ2.pdf','Verified',8,'2024-04-22 09:05:00','Brgy Clearance Panganiban'),
(58,3,'2024-04-21','DOC-APP58-REQ3.pdf','Verified',8,'2024-04-22 09:10:00','DepEd Salary Grade Certificate'),
(58,4,'2024-04-21','DOC-APP58-REQ4.pdf','Verified',8,'2024-04-22 09:15:00','Electric Bill'),
(58,5,'2024-04-21','DOC-APP58-REQ5.jpg','Verified',8,'2024-04-22 09:20:00','2x2 Photo verified'),
(58,6,'2024-04-21','DOC-APP58-REQ6.pdf','Verified',8,'2024-04-22 09:25:00','Commercial Lot Title TCT-449121'),
(59,1,'2024-04-23','DOC-APP59-REQ1.pdf','Verified',8,'2024-04-24 11:00:00','Voter ID'),
(59,2,'2024-04-23','DOC-APP59-REQ2.pdf','Verified',8,'2024-04-24 11:05:00','Brgy Clearance Rizal'),
(59,3,'2024-04-23','DOC-APP59-REQ3.pdf','Verified',8,'2024-04-24 11:10:00','Welding Shop Permit'),
(59,4,'2024-04-23','DOC-APP59-REQ4.pdf','Verified',8,'2024-04-24 11:15:00','SORECO Bill'),
(59,5,'2024-04-23','DOC-APP59-REQ5.jpg','Verified',8,'2024-04-24 11:20:00','2x2 Photo verified'),
(59,6,'2024-04-23','DOC-APP59-REQ6.pdf','Verified',8,'2024-04-24 11:25:00','Equipment Receipt'),
(60,1,'2024-04-25','DOC-APP60-REQ1.pdf','Verified',8,'2024-04-26 15:00:00','PRC ID Pharmacist'),
(60,2,'2024-04-25','DOC-APP60-REQ2.pdf','Verified',8,'2024-04-26 15:05:00','Brgy Clearance Bentuco'),
(60,3,'2024-04-25','DOC-APP60-REQ3.pdf','Verified',8,'2024-04-26 15:10:00','FDA / Mayors Permit'),
(60,4,'2024-04-25','DOC-APP60-REQ4.pdf','Verified',8,'2024-04-26 15:15:00','Water District Bill'),
(60,5,'2024-04-25','DOC-APP60-REQ5.jpg','Verified',8,'2024-04-26 15:20:00','2x2 Photo verified'),
(60,6,'2024-04-25','DOC-APP60-REQ6.pdf','Verified',8,'2024-04-26 15:25:00','Multicab Van OR/CR'),
(61,1,'2024-04-26','DOC-APP61-REQ1.pdf','Verified',11,'2024-04-27 10:00:00','Valid UMID ID'),
(61,2,'2024-04-26','DOC-APP61-REQ2.pdf','Verified',11,'2024-04-27 10:05:00','Brgy Clearance Tigaoran'),
(61,3,'2024-04-26','DOC-APP61-REQ3.pdf','Verified',11,'2024-04-27 10:10:00','RSBSA Farmer Certificate'),
(61,4,'2024-04-26','DOC-APP61-REQ4.pdf','Verified',11,'2024-04-27 10:15:00','SORECO II Bill'),
(61,5,'2024-04-26','DOC-APP61-REQ5.jpg','Verified',11,'2024-04-27 10:20:00','2x2 Photo verified'),
(62,1,'2024-04-27','DOC-APP62-REQ1.pdf','Verified',11,'2024-04-28 09:00:00','Postal ID'),
(62,2,'2024-04-27','DOC-APP62-REQ2.pdf','Verified',11,'2024-04-28 09:05:00','Brgy Clearance Poblacion'),
(62,3,'2024-04-27','DOC-APP62-REQ3.pdf','Verified',11,'2024-04-28 09:10:00','DTI Business Registration'),
(62,4,'2024-04-27','DOC-APP62-REQ4.pdf','Verified',11,'2024-04-28 09:15:00','Water Bill'),
(62,5,'2024-04-27','DOC-APP62-REQ5.jpg','Verified',11,'2024-04-28 09:20:00','2x2 Photo verified'),
(63,1,'2024-04-29','DOC-APP63-REQ1.pdf','Verified',11,'2024-04-30 11:00:00','Driver License'),
(63,2,'2024-04-29','DOC-APP63-REQ2.pdf','Verified',11,'2024-04-30 11:05:00','Brgy Clearance San Rafael'),
(63,3,'2024-04-29','DOC-APP63-REQ3.pdf','Verified',11,'2024-04-30 11:10:00','Bus Driver License'),
(63,4,'2024-04-29','DOC-APP63-REQ4.pdf','Verified',11,'2024-04-30 11:15:00','SORECO Bill'),
(63,5,'2024-04-29','DOC-APP63-REQ5.jpg','Verified',11,'2024-04-30 11:20:00','2x2 Photo verified'),
(64,1,'2024-04-30','DOC-APP64-REQ1.pdf','Verified',11,'2024-05-01 14:00:00','SSID Card'),
(64,2,'2024-04-30','DOC-APP64-REQ2.pdf','Verified',11,'2024-05-01 14:05:00','Brgy Clearance San Bartolome'),
(64,3,'2024-04-30','DOC-APP64-REQ3.pdf','Verified',11,'2024-05-01 14:10:00','Bakery Business Permit'),
(64,4,'2024-04-30','DOC-APP64-REQ4.pdf','Verified',11,'2024-05-01 14:15:00','SORECO Bill'),
(64,5,'2024-04-30','DOC-APP64-REQ5.jpg','Verified',11,'2024-05-01 14:20:00','2x2 Photo verified'),
(65,1,'2024-05-02','DOC-APP65-REQ1.pdf','Verified',11,'2024-05-03 10:00:00','Passport'),
(65,2,'2024-05-02','DOC-APP65-REQ2.pdf','Verified',11,'2024-05-03 10:05:00','Brgy Clearance La Esperanza'),
(65,3,'2024-05-02','DOC-APP65-REQ3.pdf','Verified',11,'2024-05-03 10:10:00','ITR & Financial Statements'),
(65,4,'2024-05-02','DOC-APP65-REQ4.pdf','Verified',11,'2024-05-03 10:15:00','Electric Bill'),
(65,5,'2024-05-02','DOC-APP65-REQ5.jpg','Verified',11,'2024-05-03 10:20:00','2x2 Photo verified'),
(66,1,'2024-05-03','DOC-APP66-REQ1.pdf','Verified',11,'2024-05-04 13:00:00','Voter ID'),
(66,2,'2024-05-03','DOC-APP66-REQ2.pdf','Verified',11,'2024-05-04 13:05:00','Brgy Clearance San Isidro'),
(66,3,'2024-05-03','DOC-APP66-REQ3.pdf','Verified',11,'2024-05-04 13:10:00','Tailoring Income Logbook'),
(66,4,'2024-05-03','DOC-APP66-REQ4.pdf','Verified',11,'2024-05-04 13:15:00','SORECO Bill'),
(66,5,'2024-05-03','DOC-APP66-REQ5.jpg','Verified',11,'2024-05-04 13:20:00','2x2 Photo verified'),
(67,1,'2024-05-05','DOC-APP67-REQ1.pdf','Verified',11,'2024-05-06 15:00:00','PRC ID'),
(67,2,'2024-05-05','DOC-APP67-REQ2.pdf','Verified',11,'2024-05-06 15:05:00','Brgy Clearance Peñafrancia'),
(67,3,'2024-05-05','DOC-APP67-REQ3.pdf','Verified',11,'2024-05-06 15:10:00','Certificate of Employment'),
(67,4,'2024-05-05','DOC-APP67-REQ4.pdf','Verified',11,'2024-05-06 15:15:00','Electric Bill'),
(67,5,'2024-05-05','DOC-APP67-REQ5.jpg','Verified',11,'2024-05-06 15:20:00','2x2 Photo verified'),
(68,1,'2024-05-06','DOC-APP68-REQ1.pdf','Verified',2,'2024-05-07 09:30:00','PhilHealth ID'),
(68,2,'2024-05-06','DOC-APP68-REQ2.pdf','Verified',2,'2024-05-07 09:35:00','Brgy Clearance San Sebastian'),
(68,3,'2024-05-06','DOC-APP68-REQ3.pdf','Verified',2,'2024-05-07 09:40:00','Livestock Business Certificate'),
(68,4,'2024-05-06','DOC-APP68-REQ4.pdf','Verified',2,'2024-05-07 09:45:00','SORECO II Bill'),
(68,5,'2024-05-06','DOC-APP68-REQ5.jpg','Verified',2,'2024-05-07 09:50:00','2x2 Photo verified'),
(69,1,'2024-05-07','DOC-APP69-REQ1.pdf','Verified',2,'2024-05-08 10:00:00','Driver License'),
(69,2,'2024-05-07','DOC-APP69-REQ2.pdf','Verified',2,'2024-05-08 10:05:00','Brgy Clearance Zone 2'),
(69,3,'2024-05-07','DOC-APP69-REQ3.pdf','Verified',2,'2024-05-08 10:10:00','IT Employment Proof'),
(69,4,'2024-05-07','DOC-APP69-REQ4.pdf','Verified',2,'2024-05-08 10:15:00','Water Bill'),
(69,5,'2024-05-07','DOC-APP69-REQ5.jpg','Verified',2,'2024-05-08 10:20:00','2x2 Photo verified'),
(70,1,'2024-05-09','DOC-APP70-REQ1.pdf','Verified',5,'2024-05-10 11:00:00','UMID ID'),
(70,2,'2024-05-09','DOC-APP70-REQ2.pdf','Verified',5,'2024-05-10 11:05:00','Brgy Clearance San Juan'),
(70,3,'2024-05-09','DOC-APP70-REQ3.pdf','Verified',5,'2024-05-10 11:10:00','Daycare Teacher Payslip'),
(70,4,'2024-05-09','DOC-APP70-REQ4.pdf','Verified',5,'2024-05-10 11:15:00','Irosin Water Bill'),
(70,5,'2024-05-09','DOC-APP70-REQ5.jpg','Verified',5,'2024-05-10 11:20:00','2x2 Photo verified');

/*Table structure for table `audit_logs` */

DROP TABLE IF EXISTS `audit_logs`;

CREATE TABLE `audit_logs` (
  `audit_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `table_name` varchar(64) NOT NULL,
  `record_id` varchar(64) NOT NULL,
  `action_type` enum('INSERT','UPDATE','DELETE','LOGIN','LOGOUT') NOT NULL,
  `old_value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`old_value`)),
  `new_value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`new_value`)),
  `performed_by` varchar(100) DEFAULT NULL,
  `performed_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`audit_id`)
) ENGINE=InnoDB AUTO_INCREMENT=193 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `audit_logs` */

insert  into `audit_logs`(`audit_id`,`table_name`,`record_id`,`action_type`,`old_value`,`new_value`,`performed_by`,`performed_at`) values 
(1,'payments','1','INSERT',NULL,'{\"loan_id\": 1, \"schedule_id\": 1, \"receipt_no\": \"OR-2024-0001\", \"amount_paid\": 5166.67}','root@localhost','2026-09-22 15:16:37'),
(2,'payments','2','INSERT',NULL,'{\"loan_id\": 1, \"schedule_id\": 2, \"receipt_no\": \"OR-2024-0002\", \"amount_paid\": 5166.67}','root@localhost','2026-09-22 15:16:37'),
(3,'payments','3','INSERT',NULL,'{\"loan_id\": 1, \"schedule_id\": 3, \"receipt_no\": \"OR-2024-0003\", \"amount_paid\": 5166.67}','root@localhost','2026-09-22 15:16:37'),
(4,'payments','4','INSERT',NULL,'{\"loan_id\": 1, \"schedule_id\": 4, \"receipt_no\": \"OR-2024-0004\", \"amount_paid\": 5166.67}','root@localhost','2026-09-22 15:16:37'),
(5,'payments','5','INSERT',NULL,'{\"loan_id\": 1, \"schedule_id\": 5, \"receipt_no\": \"OR-2024-0005\", \"amount_paid\": 5166.67}','root@localhost','2026-09-22 15:16:37'),
(6,'payments','6','INSERT',NULL,'{\"loan_id\": 1, \"schedule_id\": 6, \"receipt_no\": \"OR-2024-0006\", \"amount_paid\": 5166.67}','root@localhost','2026-09-22 15:16:37'),
(7,'payments','7','INSERT',NULL,'{\"loan_id\": 1, \"schedule_id\": 7, \"receipt_no\": \"OR-2024-0007\", \"amount_paid\": 5166.67}','root@localhost','2026-09-22 15:16:37'),
(8,'payments','8','INSERT',NULL,'{\"loan_id\": 1, \"schedule_id\": 8, \"receipt_no\": \"OR-2024-0008\", \"amount_paid\": 5166.67}','root@localhost','2026-09-22 15:16:37'),
(9,'payments','9','INSERT',NULL,'{\"loan_id\": 2, \"schedule_id\": 13, \"receipt_no\": \"OR-2024-0009\", \"amount_paid\": 3933.33}','root@localhost','2026-09-22 15:16:37'),
(10,'payments','10','INSERT',NULL,'{\"loan_id\": 2, \"schedule_id\": 14, \"receipt_no\": \"OR-2024-0010\", \"amount_paid\": 3933.33}','root@localhost','2026-09-22 15:16:37'),
(11,'payments','11','INSERT',NULL,'{\"loan_id\": 2, \"schedule_id\": 15, \"receipt_no\": \"OR-2024-0011\", \"amount_paid\": 3933.33}','root@localhost','2026-09-22 15:16:37'),
(12,'payments','12','INSERT',NULL,'{\"loan_id\": 2, \"schedule_id\": 16, \"receipt_no\": \"OR-2024-0012\", \"amount_paid\": 3933.33}','root@localhost','2026-09-22 15:16:37'),
(13,'payments','13','INSERT',NULL,'{\"loan_id\": 2, \"schedule_id\": 17, \"receipt_no\": \"OR-2024-0013\", \"amount_paid\": 3933.33}','root@localhost','2026-09-22 15:16:37'),
(14,'payments','14','INSERT',NULL,'{\"loan_id\": 3, \"schedule_id\": 19, \"receipt_no\": \"OR-2024-0014\", \"amount_paid\": 2066.67}','root@localhost','2026-09-22 15:16:37'),
(15,'payments','15','INSERT',NULL,'{\"loan_id\": 3, \"schedule_id\": 20, \"receipt_no\": \"OR-2024-0015\", \"amount_paid\": 2066.67}','root@localhost','2026-09-22 15:16:37'),
(16,'payments','16','INSERT',NULL,'{\"loan_id\": 3, \"schedule_id\": 21, \"receipt_no\": \"OR-2024-0016\", \"amount_paid\": 2066.67}','root@localhost','2026-09-22 15:16:37'),
(17,'payments','17','INSERT',NULL,'{\"loan_id\": 3, \"schedule_id\": 22, \"receipt_no\": \"OR-2024-0017\", \"amount_paid\": 2066.67}','root@localhost','2026-09-22 15:16:37'),
(18,'payments','18','INSERT',NULL,'{\"loan_id\": 3, \"schedule_id\": 23, \"receipt_no\": \"OR-2024-0018\", \"amount_paid\": 2066.67}','root@localhost','2026-09-22 15:16:37'),
(19,'payments','19','INSERT',NULL,'{\"loan_id\": 3, \"schedule_id\": 24, \"receipt_no\": \"OR-2024-0019\", \"amount_paid\": 2066.65}','root@localhost','2026-09-22 15:16:37'),
(20,'payments','20','INSERT',NULL,'{\"loan_id\": 4, \"schedule_id\": 25, \"receipt_no\": \"OR-2024-0020\", \"amount_paid\": 3100.00}','root@localhost','2026-09-22 15:16:37'),
(21,'payments','21','INSERT',NULL,'{\"loan_id\": 4, \"schedule_id\": 26, \"receipt_no\": \"OR-2024-0021\", \"amount_paid\": 3100.00}','root@localhost','2026-09-22 15:16:37'),
(22,'payments','22','INSERT',NULL,'{\"loan_id\": 4, \"schedule_id\": 27, \"receipt_no\": \"OR-2024-0022\", \"amount_paid\": 3100.00}','root@localhost','2026-09-22 15:16:37'),
(23,'payments','23','INSERT',NULL,'{\"loan_id\": 4, \"schedule_id\": 28, \"receipt_no\": \"OR-2024-0023\", \"amount_paid\": 3100.00}','root@localhost','2026-09-22 15:16:37'),
(24,'payments','24','INSERT',NULL,'{\"loan_id\": 4, \"schedule_id\": 29, \"receipt_no\": \"OR-2024-0024\", \"amount_paid\": 3100.00}','root@localhost','2026-09-22 15:16:37'),
(25,'payments','25','INSERT',NULL,'{\"loan_id\": 4, \"schedule_id\": 30, \"receipt_no\": \"OR-2024-0025\", \"amount_paid\": 3100.00}','root@localhost','2026-09-22 15:16:37'),
(26,'payments','26','INSERT',NULL,'{\"loan_id\": 4, \"schedule_id\": 31, \"receipt_no\": \"OR-2024-0026\", \"amount_paid\": 3100.00}','root@localhost','2026-09-22 15:16:37'),
(27,'payments','27','INSERT',NULL,'{\"loan_id\": 4, \"schedule_id\": 32, \"receipt_no\": \"OR-2024-0027\", \"amount_paid\": 3100.00}','root@localhost','2026-09-22 15:16:37'),
(28,'payments','28','INSERT',NULL,'{\"loan_id\": 5, \"schedule_id\": 37, \"receipt_no\": \"OR-2024-0028\", \"amount_paid\": 2604.17}','root@localhost','2026-09-22 15:16:37'),
(29,'payments','29','INSERT',NULL,'{\"loan_id\": 5, \"schedule_id\": 38, \"receipt_no\": \"OR-2024-0029\", \"amount_paid\": 2604.17}','root@localhost','2026-09-22 15:16:37'),
(30,'payments','30','INSERT',NULL,'{\"loan_id\": 5, \"schedule_id\": 39, \"receipt_no\": \"OR-2024-0030\", \"amount_paid\": 2604.17}','root@localhost','2026-09-22 15:16:37'),
(31,'payments','31','INSERT',NULL,'{\"loan_id\": 5, \"schedule_id\": 40, \"receipt_no\": \"OR-2024-0031\", \"amount_paid\": 2604.17}','root@localhost','2026-09-22 15:16:37'),
(32,'payments','32','INSERT',NULL,'{\"loan_id\": 5, \"schedule_id\": 41, \"receipt_no\": \"OR-2024-0032\", \"amount_paid\": 2604.17}','root@localhost','2026-09-22 15:16:37'),
(33,'payments','33','INSERT',NULL,'{\"loan_id\": 5, \"schedule_id\": 42, \"receipt_no\": \"OR-2024-0033\", \"amount_paid\": 2604.17}','root@localhost','2026-09-22 15:16:37'),
(34,'payments','34','INSERT',NULL,'{\"loan_id\": 5, \"schedule_id\": 43, \"receipt_no\": \"OR-2024-0034\", \"amount_paid\": 2604.17}','root@localhost','2026-09-22 15:16:37'),
(35,'payments','35','INSERT',NULL,'{\"loan_id\": 5, \"schedule_id\": 44, \"receipt_no\": \"OR-2024-0035\", \"amount_paid\": 2604.17}','root@localhost','2026-09-22 15:16:37'),
(36,'payments','36','INSERT',NULL,'{\"loan_id\": 6, \"schedule_id\": 49, \"receipt_no\": \"OR-2024-0036\", \"amount_paid\": 2950.00}','root@localhost','2026-09-22 15:16:37'),
(37,'payments','37','INSERT',NULL,'{\"loan_id\": 6, \"schedule_id\": 50, \"receipt_no\": \"OR-2024-0037\", \"amount_paid\": 2950.00}','root@localhost','2026-09-22 15:16:37'),
(38,'payments','38','INSERT',NULL,'{\"loan_id\": 6, \"schedule_id\": 51, \"receipt_no\": \"OR-2024-0038\", \"amount_paid\": 2950.00}','root@localhost','2026-09-22 15:16:37'),
(39,'payments','39','INSERT',NULL,'{\"loan_id\": 6, \"schedule_id\": 52, \"receipt_no\": \"OR-2024-0039\", \"amount_paid\": 2950.00}','root@localhost','2026-09-22 15:16:37'),
(40,'payments','40','INSERT',NULL,'{\"loan_id\": 6, \"schedule_id\": 53, \"receipt_no\": \"OR-2024-0040\", \"amount_paid\": 2950.00}','root@localhost','2026-09-22 15:16:37'),
(41,'payments','41','INSERT',NULL,'{\"loan_id\": 6, \"schedule_id\": 54, \"receipt_no\": \"OR-2024-0041\", \"amount_paid\": 2950.00}','root@localhost','2026-09-22 15:16:37'),
(42,'payments','42','INSERT',NULL,'{\"loan_id\": 7, \"schedule_id\": 55, \"receipt_no\": \"OR-2024-0042\", \"amount_paid\": 2083.33}','root@localhost','2026-09-22 15:16:37'),
(43,'payments','43','INSERT',NULL,'{\"loan_id\": 7, \"schedule_id\": 56, \"receipt_no\": \"OR-2024-0043\", \"amount_paid\": 2083.33}','root@localhost','2026-09-22 15:16:37'),
(44,'payments','44','INSERT',NULL,'{\"loan_id\": 7, \"schedule_id\": 57, \"receipt_no\": \"OR-2024-0044\", \"amount_paid\": 2083.33}','root@localhost','2026-09-22 15:16:37'),
(45,'payments','45','INSERT',NULL,'{\"loan_id\": 7, \"schedule_id\": 58, \"receipt_no\": \"OR-2024-0045\", \"amount_paid\": 2083.33}','root@localhost','2026-09-22 15:16:37'),
(46,'payments','46','INSERT',NULL,'{\"loan_id\": 7, \"schedule_id\": 59, \"receipt_no\": \"OR-2024-0046\", \"amount_paid\": 2083.33}','root@localhost','2026-09-22 15:16:37'),
(47,'payments','47','INSERT',NULL,'{\"loan_id\": 7, \"schedule_id\": 60, \"receipt_no\": \"OR-2024-0047\", \"amount_paid\": 2083.33}','root@localhost','2026-09-22 15:16:37'),
(48,'payments','48','INSERT',NULL,'{\"loan_id\": 7, \"schedule_id\": 61, \"receipt_no\": \"OR-2024-0048\", \"amount_paid\": 2083.33}','root@localhost','2026-09-22 15:16:37'),
(49,'payments','49','INSERT',NULL,'{\"loan_id\": 7, \"schedule_id\": 62, \"receipt_no\": \"OR-2024-0049\", \"amount_paid\": 2083.33}','root@localhost','2026-09-22 15:16:37'),
(50,'payments','50','INSERT',NULL,'{\"loan_id\": 8, \"schedule_id\": 67, \"receipt_no\": \"OR-2024-0050\", \"amount_paid\": 8266.67}','root@localhost','2026-09-22 15:16:37'),
(51,'payments','51','INSERT',NULL,'{\"loan_id\": 8, \"schedule_id\": 68, \"receipt_no\": \"OR-2024-0051\", \"amount_paid\": 8266.67}','root@localhost','2026-09-22 15:16:37'),
(52,'payments','52','INSERT',NULL,'{\"loan_id\": 8, \"schedule_id\": 69, \"receipt_no\": \"OR-2024-0052\", \"amount_paid\": 8266.67}','root@localhost','2026-09-22 15:16:37'),
(53,'payments','53','INSERT',NULL,'{\"loan_id\": 8, \"schedule_id\": 70, \"receipt_no\": \"OR-2024-0053\", \"amount_paid\": 8266.67}','root@localhost','2026-09-22 15:16:37'),
(54,'payments','54','INSERT',NULL,'{\"loan_id\": 8, \"schedule_id\": 71, \"receipt_no\": \"OR-2024-0054\", \"amount_paid\": 8266.67}','root@localhost','2026-09-22 15:16:37'),
(55,'payments','55','INSERT',NULL,'{\"loan_id\": 8, \"schedule_id\": 72, \"receipt_no\": \"OR-2024-0055\", \"amount_paid\": 8266.67}','root@localhost','2026-09-22 15:16:37'),
(56,'payments','56','INSERT',NULL,'{\"loan_id\": 8, \"schedule_id\": 73, \"receipt_no\": \"OR-2024-0056\", \"amount_paid\": 8266.67}','root@localhost','2026-09-22 15:16:37'),
(57,'payments','57','INSERT',NULL,'{\"loan_id\": 8, \"schedule_id\": 74, \"receipt_no\": \"OR-2024-0057\", \"amount_paid\": 8266.67}','root@localhost','2026-09-22 15:16:37'),
(58,'payments','58','INSERT',NULL,'{\"loan_id\": 9, \"schedule_id\": 79, \"receipt_no\": \"OR-2024-0058\", \"amount_paid\": 3100.00}','root@localhost','2026-09-22 15:16:37'),
(59,'payments','59','INSERT',NULL,'{\"loan_id\": 9, \"schedule_id\": 80, \"receipt_no\": \"OR-2024-0059\", \"amount_paid\": 3100.00}','root@localhost','2026-09-22 15:16:37'),
(60,'payments','60','INSERT',NULL,'{\"loan_id\": 9, \"schedule_id\": 81, \"receipt_no\": \"OR-2024-0060\", \"amount_paid\": 3100.00}','root@localhost','2026-09-22 15:16:37'),
(61,'payments','61','INSERT',NULL,'{\"loan_id\": 9, \"schedule_id\": 82, \"receipt_no\": \"OR-2024-0061\", \"amount_paid\": 3100.00}','root@localhost','2026-09-22 15:16:37'),
(62,'payments','62','INSERT',NULL,'{\"loan_id\": 9, \"schedule_id\": 83, \"receipt_no\": \"OR-2024-0062\", \"amount_paid\": 3100.00}','root@localhost','2026-09-22 15:16:37'),
(63,'payments','63','INSERT',NULL,'{\"loan_id\": 9, \"schedule_id\": 84, \"receipt_no\": \"OR-2024-0063\", \"amount_paid\": 3100.00}','root@localhost','2026-09-22 15:16:37'),
(64,'payments','64','INSERT',NULL,'{\"loan_id\": 10, \"schedule_id\": 85, \"receipt_no\": \"OR-2024-0064\", \"amount_paid\": 5900.00}','root@localhost','2026-09-22 15:16:37'),
(65,'payments','65','INSERT',NULL,'{\"loan_id\": 10, \"schedule_id\": 86, \"receipt_no\": \"OR-2024-0065\", \"amount_paid\": 5900.00}','root@localhost','2026-09-22 15:16:37'),
(66,'payments','66','INSERT',NULL,'{\"loan_id\": 10, \"schedule_id\": 87, \"receipt_no\": \"OR-2024-0066\", \"amount_paid\": 5900.00}','root@localhost','2026-09-22 15:16:37'),
(67,'payments','67','INSERT',NULL,'{\"loan_id\": 10, \"schedule_id\": 88, \"receipt_no\": \"OR-2024-0067\", \"amount_paid\": 5900.00}','root@localhost','2026-09-22 15:16:37'),
(68,'payments','68','INSERT',NULL,'{\"loan_id\": 11, \"schedule_id\": 91, \"receipt_no\": \"OR-2024-0068\", \"amount_paid\": 4133.33}','root@localhost','2026-09-22 15:16:37'),
(69,'payments','69','INSERT',NULL,'{\"loan_id\": 11, \"schedule_id\": 92, \"receipt_no\": \"OR-2024-0069\", \"amount_paid\": 4133.33}','root@localhost','2026-09-22 15:16:37'),
(70,'payments','70','INSERT',NULL,'{\"loan_id\": 11, \"schedule_id\": 93, \"receipt_no\": \"OR-2024-0070\", \"amount_paid\": 4133.33}','root@localhost','2026-09-22 15:16:37'),
(71,'payments','71','INSERT',NULL,'{\"loan_id\": 11, \"schedule_id\": 94, \"receipt_no\": \"OR-2024-0071\", \"amount_paid\": 4133.33}','root@localhost','2026-09-22 15:16:37'),
(72,'payments','72','INSERT',NULL,'{\"loan_id\": 12, \"schedule_id\": 97, \"receipt_no\": \"OR-2024-0072\", \"amount_paid\": 1966.67}','root@localhost','2026-09-22 15:16:37'),
(73,'payments','73','INSERT',NULL,'{\"loan_id\": 12, \"schedule_id\": 98, \"receipt_no\": \"OR-2024-0073\", \"amount_paid\": 1966.67}','root@localhost','2026-09-22 15:16:37'),
(74,'payments','74','INSERT',NULL,'{\"loan_id\": 12, \"schedule_id\": 99, \"receipt_no\": \"OR-2024-0074\", \"amount_paid\": 1966.67}','root@localhost','2026-09-22 15:16:37'),
(75,'payments','75','INSERT',NULL,'{\"loan_id\": 12, \"schedule_id\": 100, \"receipt_no\": \"OR-2024-0075\", \"amount_paid\": 1966.67}','root@localhost','2026-09-22 15:16:37'),
(76,'payments','76','INSERT',NULL,'{\"loan_id\": 13, \"schedule_id\": 103, \"receipt_no\": \"OR-2024-0076\", \"amount_paid\": 3100.00}','root@localhost','2026-09-22 15:16:37'),
(77,'payments','77','INSERT',NULL,'{\"loan_id\": 13, \"schedule_id\": 104, \"receipt_no\": \"OR-2024-0077\", \"amount_paid\": 3100.00}','root@localhost','2026-09-22 15:16:37'),
(78,'payments','78','INSERT',NULL,'{\"loan_id\": 13, \"schedule_id\": 105, \"receipt_no\": \"OR-2024-0078\", \"amount_paid\": 3100.00}','root@localhost','2026-09-22 15:16:37'),
(79,'payments','79','INSERT',NULL,'{\"loan_id\": 13, \"schedule_id\": 106, \"receipt_no\": \"OR-2024-0079\", \"amount_paid\": 3100.00}','root@localhost','2026-09-22 15:16:37'),
(80,'payments','80','INSERT',NULL,'{\"loan_id\": 14, \"schedule_id\": 109, \"receipt_no\": \"OR-2024-0080\", \"amount_paid\": 4133.33}','root@localhost','2026-09-22 15:16:37'),
(81,'payments','81','INSERT',NULL,'{\"loan_id\": 14, \"schedule_id\": 110, \"receipt_no\": \"OR-2024-0081\", \"amount_paid\": 4133.33}','root@localhost','2026-09-22 15:16:37'),
(82,'payments','82','INSERT',NULL,'{\"loan_id\": 14, \"schedule_id\": 111, \"receipt_no\": \"OR-2024-0082\", \"amount_paid\": 4133.33}','root@localhost','2026-09-22 15:16:37'),
(83,'payments','83','INSERT',NULL,'{\"loan_id\": 14, \"schedule_id\": 112, \"receipt_no\": \"OR-2024-0083\", \"amount_paid\": 4133.33}','root@localhost','2026-09-22 15:16:37'),
(84,'payments','84','INSERT',NULL,'{\"loan_id\": 14, \"schedule_id\": 113, \"receipt_no\": \"OR-2024-0084\", \"amount_paid\": 4133.33}','root@localhost','2026-09-22 15:16:37'),
(85,'payments','85','INSERT',NULL,'{\"loan_id\": 14, \"schedule_id\": 114, \"receipt_no\": \"OR-2024-0085\", \"amount_paid\": 4133.33}','root@localhost','2026-09-22 15:16:37'),
(86,'payments','86','INSERT',NULL,'{\"loan_id\": 14, \"schedule_id\": 115, \"receipt_no\": \"OR-2024-0086\", \"amount_paid\": 4133.33}','root@localhost','2026-09-22 15:16:37'),
(87,'payments','87','INSERT',NULL,'{\"loan_id\": 15, \"schedule_id\": 121, \"receipt_no\": \"OR-2024-0087\", \"amount_paid\": 8950.00}','root@localhost','2026-09-22 15:16:37'),
(88,'payments','88','INSERT',NULL,'{\"loan_id\": 15, \"schedule_id\": 122, \"receipt_no\": \"OR-2024-0088\", \"amount_paid\": 8950.00}','root@localhost','2026-09-22 15:16:37'),
(89,'payments','89','INSERT',NULL,'{\"loan_id\": 15, \"schedule_id\": 123, \"receipt_no\": \"OR-2024-0089\", \"amount_paid\": 8950.00}','root@localhost','2026-09-22 15:16:37'),
(90,'payments','90','INSERT',NULL,'{\"loan_id\": 15, \"schedule_id\": 124, \"receipt_no\": \"OR-2024-0090\", \"amount_paid\": 8950.00}','root@localhost','2026-09-22 15:16:37'),
(91,'payments','91','INSERT',NULL,'{\"loan_id\": 15, \"schedule_id\": 125, \"receipt_no\": \"OR-2024-0091\", \"amount_paid\": 8950.00}','root@localhost','2026-09-22 15:16:37'),
(92,'payments','92','INSERT',NULL,'{\"loan_id\": 15, \"schedule_id\": 126, \"receipt_no\": \"OR-2024-0092\", \"amount_paid\": 8950.00}','root@localhost','2026-09-22 15:16:37'),
(93,'payments','93','INSERT',NULL,'{\"loan_id\": 15, \"schedule_id\": 127, \"receipt_no\": \"OR-2024-0093\", \"amount_paid\": 8950.00}','root@localhost','2026-09-22 15:16:37'),
(94,'payments','94','INSERT',NULL,'{\"loan_id\": 16, \"schedule_id\": 131, \"receipt_no\": \"OR-2024-0094\", \"amount_paid\": 5166.67}','root@localhost','2026-09-22 15:16:37'),
(95,'payments','95','INSERT',NULL,'{\"loan_id\": 16, \"schedule_id\": 132, \"receipt_no\": \"OR-2024-0095\", \"amount_paid\": 5166.67}','root@localhost','2026-09-22 15:16:37'),
(96,'payments','96','INSERT',NULL,'{\"loan_id\": 16, \"schedule_id\": 133, \"receipt_no\": \"OR-2024-0096\", \"amount_paid\": 5166.67}','root@localhost','2026-09-22 15:16:37'),
(97,'payments','97','INSERT',NULL,'{\"loan_id\": 16, \"schedule_id\": 134, \"receipt_no\": \"OR-2024-0097\", \"amount_paid\": 5166.67}','root@localhost','2026-09-22 15:16:37'),
(98,'payments','98','INSERT',NULL,'{\"loan_id\": 16, \"schedule_id\": 135, \"receipt_no\": \"OR-2024-0098\", \"amount_paid\": 5166.67}','root@localhost','2026-09-22 15:16:37'),
(99,'payments','99','INSERT',NULL,'{\"loan_id\": 16, \"schedule_id\": 136, \"receipt_no\": \"OR-2024-0099\", \"amount_paid\": 5166.67}','root@localhost','2026-09-22 15:16:37'),
(100,'payments','100','INSERT',NULL,'{\"loan_id\": 16, \"schedule_id\": 137, \"receipt_no\": \"OR-2024-0100\", \"amount_paid\": 5166.67}','root@localhost','2026-09-22 15:16:37'),
(101,'payments','101','INSERT',NULL,'{\"loan_id\": 18, \"schedule_id\": 145, \"receipt_no\": \"OR-2024-0101\", \"amount_paid\": 11933.33}','root@localhost','2026-09-22 15:16:37'),
(102,'payments','102','INSERT',NULL,'{\"loan_id\": 18, \"schedule_id\": 146, \"receipt_no\": \"OR-2024-0102\", \"amount_paid\": 11933.33}','root@localhost','2026-09-22 15:16:37'),
(103,'payments','103','INSERT',NULL,'{\"loan_id\": 18, \"schedule_id\": 147, \"receipt_no\": \"OR-2024-0103\", \"amount_paid\": 11933.33}','root@localhost','2026-09-22 15:16:37'),
(104,'payments','104','INSERT',NULL,'{\"loan_id\": 18, \"schedule_id\": 148, \"receipt_no\": \"OR-2024-0104\", \"amount_paid\": 11933.33}','root@localhost','2026-09-22 15:16:37'),
(105,'payments','105','INSERT',NULL,'{\"loan_id\": 18, \"schedule_id\": 149, \"receipt_no\": \"OR-2024-0105\", \"amount_paid\": 11933.33}','root@localhost','2026-09-22 15:16:37'),
(106,'payments','106','INSERT',NULL,'{\"loan_id\": 18, \"schedule_id\": 150, \"receipt_no\": \"OR-2024-0106\", \"amount_paid\": 11933.33}','root@localhost','2026-09-22 15:16:37'),
(107,'payments','107','INSERT',NULL,'{\"loan_id\": 18, \"schedule_id\": 151, \"receipt_no\": \"OR-2024-0107\", \"amount_paid\": 11933.33}','root@localhost','2026-09-22 15:16:37'),
(108,'payments','108','INSERT',NULL,'{\"loan_id\": 20, \"schedule_id\": 159, \"receipt_no\": \"OR-2024-0108\", \"amount_paid\": 6200.00}','root@localhost','2026-09-22 15:16:37'),
(109,'payments','109','INSERT',NULL,'{\"loan_id\": 20, \"schedule_id\": 160, \"receipt_no\": \"OR-2024-0109\", \"amount_paid\": 6200.00}','root@localhost','2026-09-22 15:16:37'),
(110,'payments','110','INSERT',NULL,'{\"loan_id\": 20, \"schedule_id\": 161, \"receipt_no\": \"OR-2024-0110\", \"amount_paid\": 6200.00}','root@localhost','2026-09-22 15:16:37'),
(111,'system_users','13','LOGIN',NULL,'{\"username\": \"admin\"}','admin','2026-10-18 00:47:11'),
(112,'system_users','13','LOGIN',NULL,'{\"username\": \"admin\"}','admin','2026-10-18 00:50:46'),
(113,'system_users','3','LOGIN',NULL,'{\"username\": \"j_mercado\"}','j_mercado','2026-10-18 00:54:39'),
(114,'payments','111','INSERT',NULL,'{\"loan_id\": 21, \"schedule_id\": null, \"receipt_no\": null, \"amount_paid\": null}','root@localhost','2026-10-18 00:56:02'),
(115,'system_users','13','LOGIN',NULL,'{\"username\": \"admin\"}','admin','2026-10-18 01:13:18'),
(116,'system_users','13','LOGIN',NULL,'{\"username\": \"admin\"}','admin','2026-11-10 17:41:14'),
(117,'system_users','1','LOGIN',NULL,'{\"username\": \"j_cruz\"}','j_cruz','2026-11-10 17:51:25'),
(118,'system_users','13','LOGIN',NULL,'{\"username\": \"admin\"}','admin','2026-11-10 18:08:48'),
(119,'system_users','1','LOGIN',NULL,'{\"username\": \"j_cruz\"}','j_cruz','2026-11-10 18:09:10'),
(120,'system_users','13','LOGIN',NULL,'{\"username\": \"admin\"}','admin','2026-11-10 18:18:13'),
(121,'system_users','1','LOGIN',NULL,'{\"username\": \"j_cruz\"}','j_cruz','2026-11-10 18:18:29'),
(122,'system_users','13','LOGIN',NULL,'{\"username\": \"admin\"}','admin','2026-11-10 18:34:49'),
(123,'system_users','1','LOGIN',NULL,'{\"username\": \"j_cruz\"}','j_cruz','2026-11-10 18:45:09'),
(124,'system_users','13','LOGIN',NULL,'{\"username\": \"admin\"}','admin','2026-11-10 18:46:12'),
(125,'system_users','1','LOGIN',NULL,'{\"username\": \"j_cruz\"}','j_cruz','2026-11-10 18:53:53'),
(126,'system_users','13','LOGIN',NULL,'{\"username\": \"admin\"}','admin','2026-11-10 18:54:11'),
(127,'system_users','1','LOGIN',NULL,'{\"username\": \"j_cruz\"}','j_cruz','2026-11-10 18:57:37'),
(128,'system_users','1','LOGIN',NULL,'{\"username\": \"j_cruz\"}','j_cruz','2026-11-10 18:57:41'),
(129,'loan_applications','39','UPDATE','{\"status\": \"Under Review\", \"remarks\": \"Documents being evaluated.\"}','{\"status\": \"Approved\", \"remarks\": \"\"}','root@localhost','2026-11-10 19:02:19'),
(130,'system_users','13','LOGIN',NULL,'{\"username\": \"admin\"}','admin','2026-11-10 19:04:01'),
(131,'loan_applications','40','UPDATE','{\"status\": \"Pending\", \"remarks\": \"Awaiting collateral appraisal.\"}','{\"status\": \"Under Review\", \"remarks\": \"Awaiting collateral appraisal.\"}','root@localhost','2026-11-10 19:07:32'),
(132,'loan_applications','39','UPDATE','{\"status\": \"Approved\", \"remarks\": \"\"}','{\"status\": \"Pending\", \"remarks\": \"\"}','root@localhost','2026-11-10 19:07:45'),
(133,'loan_applications','26','UPDATE','{\"status\": \"Approved\", \"remarks\": \"Approved.\"}','{\"status\": \"Pending\", \"remarks\": \"Approved.\"}','root@localhost','2026-11-10 19:07:56'),
(134,'system_users','1','LOGIN',NULL,'{\"username\": \"j_cruz\"}','j_cruz','2026-11-10 19:11:41'),
(135,'system_users','13','LOGIN',NULL,'{\"username\": \"admin\"}','admin','2026-11-10 19:27:04'),
(136,'loan_applications','69','UPDATE','{\"status\": \"Approved\", \"remarks\": \"Verified.\"}','{\"status\": \"Pending\", \"remarks\": \"\"}','root@localhost','2026-11-10 19:35:10'),
(137,'loan_applications','66','UPDATE','{\"status\": \"Approved\", \"remarks\": \"Approved.\"}','{\"status\": \"Pending\", \"remarks\": \"\"}','root@localhost','2026-11-10 19:35:26'),
(138,'loan_applications','62','UPDATE','{\"status\": \"Approved\", \"remarks\": \"Online store active.\"}','{\"status\": \"Pending\", \"remarks\": \"\"}','root@localhost','2026-11-10 19:35:41'),
(139,'loan_applications','50','UPDATE','{\"status\": \"Approved\", \"remarks\": \"Eatery visited by loan officer.\"}','{\"status\": \"Under Review\", \"remarks\": \"Eatery visited by loan officer.\"}','root@localhost','2026-11-10 19:36:09'),
(140,'loan_applications','56','UPDATE','{\"status\": \"Approved\", \"remarks\": \"Bank employee.\"}','{\"status\": \"Under Review\", \"remarks\": \"Bank employee.\"}','root@localhost','2026-11-10 19:36:19'),
(141,'loan_applications','44','UPDATE','{\"status\": \"Approved\", \"remarks\": \"Salary deduction agreed.\"}','{\"status\": \"Approved\", \"remarks\": \"\"}','root@localhost','2026-11-10 19:36:33'),
(142,'loan_applications','66','UPDATE','{\"status\": \"Pending\", \"remarks\": \"\"}','{\"status\": \"Under Review\", \"remarks\": \"\"}','root@localhost','2026-11-10 19:36:47'),
(143,'loan_applications','62','UPDATE','{\"status\": \"Pending\", \"remarks\": \"\"}','{\"status\": \"Under Review\", \"remarks\": \"\"}','root@localhost','2026-11-10 19:36:57'),
(144,'loan_applications','64','UPDATE','{\"status\": \"Approved\", \"remarks\": \"Baking shop verified.\"}','{\"status\": \"Pending\", \"remarks\": \"\"}','root@localhost','2026-11-10 19:37:11'),
(145,'loan_applications','44','UPDATE','{\"status\": \"Approved\", \"remarks\": \"\"}','{\"status\": \"Pending\", \"remarks\": \"\"}','root@localhost','2026-11-10 19:37:21'),
(146,'loan_applications','52','UPDATE','{\"status\": \"Approved\", \"remarks\": \"Daily vendor verified.\"}','{\"status\": \"Under Review\", \"remarks\": \"Daily vendor verified.\"}','root@localhost','2026-11-10 19:37:39'),
(147,'system_users','13','LOGIN',NULL,'{\"username\": \"admin\"}','admin','2026-11-18 13:38:10'),
(148,'system_users','1','LOGIN',NULL,'{\"username\": \"j_cruz\"}','j_cruz','2026-11-18 13:38:43'),
(149,'system_users','13','LOGIN',NULL,'{\"username\": \"admin\"}','admin','2026-11-18 13:40:17'),
(150,'system_users','13','LOGIN',NULL,'{\"username\": \"admin\"}','admin','2026-11-18 14:10:24'),
(151,'system_users','13','LOGOUT',NULL,'{\"username\":\"admin\"}','admin','2026-11-18 15:15:03'),
(152,'system_users','10','LOGIN',NULL,'{\"username\":\"a_novicio\"}','a_novicio','2026-11-18 15:15:38'),
(153,'system_users','10','LOGOUT',NULL,'{\"username\":\"a_novicio\"}','a_novicio','2026-11-24 13:30:33'),
(154,'system_users','13','LOGIN',NULL,'{\"username\":\"admin\"}','admin','2026-11-24 13:30:53'),
(155,'system_users','13','LOGOUT',NULL,'{\"username\":\"admin\"}','admin','2026-11-24 13:32:10'),
(156,'system_users','1','LOGIN',NULL,'{\"username\":\"j_cruz\"}','j_cruz','2026-11-24 13:32:22'),
(157,'system_users','13','LOGIN',NULL,'{\"username\": \"admin\"}','admin','2026-11-24 13:34:08'),
(158,'loan_applications','70','UPDATE','{\"status\": \"Approved\", \"remarks\": \"Verified teacher.\"}','{\"status\": \"Approved\", \"remarks\": \"Verified Daycare teacher.\"}','root@localhost','2026-11-24 15:32:46'),
(159,'loan_applications','69','UPDATE','{\"status\": \"Pending\", \"remarks\": \"\"}','{\"status\": \"Rejected\", \"remarks\": null}','root@localhost','2026-11-24 15:41:25'),
(160,'loan_applications','69','UPDATE','{\"status\": \"Rejected\", \"remarks\": null}','{\"status\": \"Pending\", \"remarks\": \"\"}','root@localhost','2026-11-24 15:41:44'),
(161,'loan_applications','62','UPDATE','{\"status\": \"Under Review\", \"remarks\": \"\"}','{\"status\": \"Pending\", \"remarks\": \"\"}','root@localhost','2026-11-24 15:42:04'),
(162,'system_users','13','LOGOUT',NULL,'{\"username\":\"admin\"}','admin','2026-11-24 16:21:13'),
(163,'system_users','1','LOGIN',NULL,'{\"username\":\"j_cruz\"}','j_cruz','2026-11-24 16:21:37'),
(164,'system_users','1','LOGOUT',NULL,'{\"username\":\"j_cruz\"}','j_cruz','2026-11-24 16:27:50'),
(165,'system_users','12','LOGIN',NULL,'{\"username\":\"manager\"}','manager','2026-11-24 16:28:55'),
(166,'system_users','12','LOGOUT',NULL,'{\"username\":\"manager\"}','manager','2026-11-24 16:30:14'),
(167,'system_users','12','LOGIN',NULL,'{\"username\":\"manager\"}','manager','2026-11-24 16:30:23'),
(168,'system_users','12','LOGOUT',NULL,'{\"username\":\"manager\"}','manager','2026-11-24 16:31:54'),
(169,'system_users','12','LOGIN',NULL,'{\"username\":\"manager\"}','manager','2026-11-24 16:32:04'),
(170,'system_users','12','LOGOUT',NULL,'{\"username\":\"manager\"}','manager','2026-11-24 16:32:17'),
(171,'system_users','12','LOGIN',NULL,'{\"username\":\"manager\"}','manager','2026-11-24 16:32:34'),
(172,'system_users','12','LOGOUT',NULL,'{\"username\":\"manager\"}','manager','2026-11-24 16:33:00'),
(173,'system_users','10','LOGIN',NULL,'{\"username\":\"cashier\"}','cashier','2026-11-24 16:33:28'),
(174,'system_users','10','LOGOUT',NULL,'{\"username\":\"cashier\"}','cashier','2026-11-24 16:34:08'),
(175,'system_users','11','LOGIN',NULL,'{\"username\":\"loanofficer\"}','loanofficer','2026-11-24 16:34:25'),
(176,'system_users','11','LOGOUT',NULL,'{\"username\":\"loanofficer\"}','loanofficer','2026-11-25 13:55:10'),
(177,'system_users','13','LOGIN',NULL,'{\"username\":\"admin\"}','admin','2026-11-25 13:55:36'),
(178,'loan_applications','74','UPDATE','{\"status\": \"Pending\", \"remarks\": \"\"}','{\"status\": \"Approved\", \"remarks\": null}','root@localhost','2026-11-28 18:22:18'),
(179,'payments','112','INSERT',NULL,'{\"loan_id\": 18, \"schedule_id\": 152, \"receipt_no\": \"OR-2024-0111\", \"amount_paid\": 5000.00}','root@localhost','2026-11-28 18:38:19'),
(180,'loan_applications','78','UPDATE','{\"status\": \"Pending\", \"remarks\": \"\"}','{\"status\": \"Approved\", \"remarks\": null}','root@localhost','2026-11-28 19:10:56'),
(181,'system_users','13','LOGOUT',NULL,'{\"username\":\"admin\"}','admin','2026-11-28 19:26:05'),
(182,'system_users','10','LOGIN',NULL,'{\"username\":\"cashier\"}','cashier','2026-11-28 19:26:17'),
(183,'system_users','13','LOGIN',NULL,'{\"username\":\"admin\"}','admin','2026-11-28 19:30:37'),
(184,'loan_applications','79','UPDATE','{\"status\": \"Pending\", \"remarks\": \"\"}','{\"status\": \"Approved\", \"remarks\": null}','root@localhost','2026-11-28 19:37:17'),
(185,'loan_applications','80','UPDATE','{\"status\": \"Pending\", \"remarks\": \"\"}','{\"status\": \"Approved\", \"remarks\": null}','root@localhost','2026-11-28 19:51:29'),
(186,'system_users','13','LOGIN',NULL,'{\"username\":\"admin\"}','admin','2026-12-02 11:27:34'),
(187,'system_users','13','LOGOUT',NULL,'{\"username\":\"admin\"}','admin','2026-12-02 13:06:10'),
(188,'system_users','13','LOGIN',NULL,'{\"username\":\"admin\"}','admin','2026-12-02 13:06:19'),
(189,'system_users','13','LOGOUT',NULL,'{\"username\":\"admin\"}','admin','2026-12-02 13:06:31'),
(190,'system_users','10','LOGIN',NULL,'{\"username\":\"cashier\"}','cashier','2026-12-02 13:07:06'),
(191,'system_users','10','LOGOUT',NULL,'{\"username\":\"cashier\"}','cashier','2026-12-02 13:07:54'),
(192,'system_users','13','LOGIN',NULL,'{\"username\":\"admin\"}','admin','2026-12-02 13:08:03');

/*Table structure for table `branches` */

DROP TABLE IF EXISTS `branches`;

CREATE TABLE `branches` (
  `branch_id` int(11) NOT NULL AUTO_INCREMENT,
  `branch_code` varchar(10) NOT NULL,
  `branch_name` varchar(100) NOT NULL,
  `address` varchar(255) NOT NULL,
  `contact_number` varchar(20) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `status` enum('Active','Inactive') NOT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`branch_id`),
  UNIQUE KEY `branch_code` (`branch_code`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `branches` */

insert  into `branches`(`branch_id`,`branch_code`,`branch_name`,`address`,`contact_number`,`email`,`status`,`created_at`) values 
(1,'BR-BUL','Bulan Branch','Zone 4, Bulan, Sorsogon','09171110001','bulan.branch@gmail.com','Active','2024-01-01 08:00:00'),
(2,'BR-IRO','Irosin Branch','San Julian, Irosin, Sorsogon','09171110002','irosin.branch@gmail.com','Active','2024-01-01 08:00:00'),
(3,'BR-GUB','Gubat Branch','Manabang, Gubat, Sorsogon','09171110003','gubat.branch@gmail.com','Active','2024-01-01 08:00:00'),
(4,'BR-SMAG','Santa Magdalena Branch','Poblacion, Santa Magdalena, Sorsogon','09171110004','stamagdalena.branch@gmail.com','Active','2024-01-01 08:00:00');

/*Table structure for table `collaterals` */

DROP TABLE IF EXISTS `collaterals`;

CREATE TABLE `collaterals` (
  `collateral_id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` int(11) DEFAULT NULL,
  `collateral_type` varchar(50) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `estimated_value` decimal(12,2) DEFAULT NULL,
  `document_no` varchar(50) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `status` enum('Available','Pledged','Released') DEFAULT NULL,
  PRIMARY KEY (`collateral_id`),
  KEY `fk_collateral_customer` (`customer_id`),
  CONSTRAINT `fk_collateral_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `collaterals` */

insert  into `collaterals`(`collateral_id`,`customer_id`,`collateral_type`,`description`,`estimated_value`,`document_no`,`location`,`status`) values 
(1,1,'Vehicle','Honda Click 125i Motorcycle 2022',75000.00,'ORCR-982341','Bulan, Sorsogon','Pledged'),
(2,2,'Equipment','Commercial Refrigerator and Freezer',35000.00,'INV-882190','Bulan, Sorsogon','Pledged'),
(3,5,'Real Estate','Agricultural Land - 1/2 Hectare',150000.00,'OCT-P-10293','Bulan, Sorsogon','Pledged'),
(4,7,'Vehicle','Yamaha Outboard Motor Engine 15HP',60000.00,'MARINA-7712','Bulan, Sorsogon','Pledged'),
(5,8,'Vehicle','Toyota Vios 2018 Model',380000.00,'ORCR-120938','Irosin, Sorsogon','Pledged'),
(6,9,'Equipment','Heavy Duty Hydraulic Auto Lift',80000.00,'INV-773411','Irosin, Sorsogon','Pledged'),
(7,10,'Equipment','Commercial Stainless Kitchen Equipment',50000.00,'INV-441209','Irosin, Sorsogon','Pledged'),
(8,15,'Real Estate','Warehouse Lot - 300 sqm',500000.00,'TCT-109283','Gubat, Sorsogon','Pledged'),
(9,18,'Real Estate','Commercial Building Lot - 200 sqm',800000.00,'TCT-449120','Gubat, Sorsogon','Pledged'),
(10,20,'Vehicle','Suzuki Carry Multicab Van',180000.00,'ORCR-339102','Gubat, Sorsogon','Pledged'),
(11,21,'Equipment','Kubota Hand Tractor with Trailer',90000.00,'INV-992314','Santa Magdalena, Sorsogon','Pledged'),
(12,24,'Equipment','Industrial Deck Oven 3-Deck',70000.00,'INV-221094','Santa Magdalena, Sorsogon','Pledged'),
(13,25,'Vehicle','Isuzu Elf Dropside Truck',450000.00,'ORCR-882319','Santa Magdalena, Sorsogon','Pledged'),
(14,28,'Real Estate','Piggery Farm Property Lot',250000.00,'OCT-F-55821','Bulan, Sorsogon','Pledged'),
(15,30,'Vehicle','Honda TMX 125 with Sidecar',65000.00,'ORCR-441092','Irosin, Sorsogon','Pledged'),
(16,3,'Vehicle','Kawasaki Barako 175 Tricycle',55000.00,'ORCR-119203','Bulan, Sorsogon','Released'),
(17,6,'Equipment','Singer Industrial Sewing Machine',25000.00,'INV-661029','Bulan, Sorsogon','Released'),
(18,11,'Appliance','High-End Workstation Computer',40000.00,'INV-331092','Irosin, Sorsogon','Available'),
(19,14,'Jewelry','18K Gold Necklace Set 25g',70000.00,'APP-99201','Irosin, Sorsogon','Available'),
(20,22,'Appliance','Commercial Display Chillers',30000.00,'INV-881204','Santa Magdalena, Sorsogon','Available'),
(21,33,'Vehicle','Honda Click 125i Motorcycle 2023',78000.00,'ORCR-982342','Bulan, Sorsogon','Pledged'),
(22,34,'Equipment','Commercial Refrigerator unit',36000.00,'INV-882191','Bulan, Sorsogon','Pledged'),
(23,37,'Real Estate','Agricultural Land - 1 Hectare',160000.00,'OCT-P-10294','Bulan, Sorsogon','Pledged'),
(24,39,'Vehicle','Yamaha Outboard Motor Engine 15HP',62000.00,'MARINA-7713','Bulan, Sorsogon','Pledged'),
(25,40,'Vehicle','Toyota Vios 2019 Model',390000.00,'ORCR-120939','Irosin, Sorsogon','Pledged'),
(26,41,'Equipment','Heavy Duty Hydraulic Auto Lift',82000.00,'INV-773412','Irosin, Sorsogon','Pledged'),
(27,42,'Equipment','Commercial Stainless Kitchen Equipment',52000.00,'INV-441210','Irosin, Sorsogon','Pledged'),
(28,47,'Real Estate','Warehouse Lot - 350 sqm',520000.00,'TCT-109284','Gubat, Sorsogon','Pledged'),
(29,50,'Real Estate','Commercial Building Lot - 250 sqm',850000.00,'TCT-449121','Gubat, Sorsogon','Pledged'),
(30,52,'Vehicle','Suzuki Carry Multicab Van',185000.00,'ORCR-339103','Gubat, Sorsogon','Pledged'),
(31,53,'Equipment','Kubota Hand Tractor with Trailer',92000.00,'INV-992315','Santa Magdalena, Sorsogon','Pledged'),
(32,56,'Equipment','Industrial Deck Oven 3-Deck',72000.00,'INV-221095','Santa Magdalena, Sorsogon','Pledged'),
(33,57,'Vehicle','Isuzu Elf Dropside Truck',460000.00,'ORCR-882320','Santa Magdalena, Sorsogon','Pledged'),
(34,60,'Real Estate','Piggery Farm Property Lot',260000.00,'OCT-F-55822','Bulan, Sorsogon','Pledged'),
(35,62,'Vehicle','Honda TMX 125 with Sidecar',68000.00,'ORCR-441093','Irosin, Sorsogon','Pledged'),
(36,35,'Vehicle','Kawasaki Barako 175 Tricycle',58000.00,'ORCR-119204','Bulan, Sorsogon','Released'),
(37,38,'Equipment','Singer Industrial Sewing Machine',26000.00,'INV-661030','Bulan, Sorsogon','Released'),
(38,43,'Appliance','High-End Workstation Computer',42000.00,'INV-331093','Irosin, Sorsogon','Available'),
(39,46,'Jewelry','18K Gold Necklace Set 25g',72000.00,'APP-99202','Irosin, Sorsogon','Available'),
(40,54,'Appliance','Commercial Display Chillers',32000.00,'INV-881205','Santa Magdalena, Sorsogon','Available'),
(41,44,'Equipment','Sari-Sari Store Glass Counter Display',18000.00,'INV-102931','Irosin, Sorsogon','Available'),
(42,45,'Equipment','Carpentry Power Tool Set',22000.00,'INV-209381','Irosin, Sorsogon','Available'),
(43,48,'Vehicle','Honda Beat 110 Scooter',65000.00,'ORCR-304918','Gubat, Sorsogon','Pledged'),
(44,49,'Equipment','Portable Inverter Welding Machine',15000.00,'INV-401928','Gubat, Sorsogon','Available'),
(45,51,'Equipment','Heavy Duty Cut-Off Machine',16000.00,'INV-501928','Gubat, Sorsogon','Available'),
(46,55,'Vehicle','Toyota HiAce Commuter Van',650000.00,'ORCR-601928','Santa Magdalena, Sorsogon','Pledged'),
(47,58,'Equipment','Industrial Overlock Sewing Machine',28000.00,'INV-701928','Santa Magdalena, Sorsogon','Available'),
(48,59,'Appliance','Air Conditioning Unit 2.0 HP',30000.00,'INV-801928','Santa Magdalena, Sorsogon','Available'),
(49,61,'Equipment','Fiber Optic Fusion Splicer Kit',85000.00,'INV-901928','Bulan, Sorsogon','Available'),
(50,36,'Equipment','Office Computer & Printer Bundle',35000.00,'INV-112938','Bulan, Sorsogon','Available');

/*Table structure for table `customer_addresses` */

DROP TABLE IF EXISTS `customer_addresses`;

CREATE TABLE `customer_addresses` (
  `address_id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` int(11) DEFAULT NULL,
  `address_type` enum('Permanent','Current','Business') NOT NULL,
  `house_no` varchar(20) DEFAULT NULL,
  `street` varchar(100) DEFAULT NULL,
  `barangay` varchar(100) NOT NULL,
  `municipality` varchar(100) NOT NULL,
  `province` varchar(100) NOT NULL,
  `postal_code` varchar(10) DEFAULT NULL,
  `is_current` tinyint(1) NOT NULL,
  PRIMARY KEY (`address_id`),
  KEY `fk_customer_addresses_customer` (`customer_id`),
  CONSTRAINT `fk_customer_addresses_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `customer_addresses` */

insert  into `customer_addresses`(`address_id`,`customer_id`,`address_type`,`house_no`,`street`,`barangay`,`municipality`,`province`,`postal_code`,`is_current`) values 
(1,1,'Current','102','Maharlika Highway','Zone 1','Bulan','Sorsogon','4706',1),
(2,2,'Current','45','Rizal Street','Zone 4','Bulan','Sorsogon','4706',1),
(3,3,'Current','12','Aquino Street','Fabrica','Bulan','Sorsogon','4706',1),
(4,4,'Current','88','Real Street','Otavi','Bulan','Sorsogon','4706',1),
(5,5,'Current','23','Magsaysay Ave','Padang','Bulan','Sorsogon','4706',1),
(6,6,'Current','67','Central Road','Somagongsong','Bulan','Sorsogon','4706',1),
(7,7,'Current','101','Coastal Road','San Juan Bag-o','Bulan','Sorsogon','4706',1),
(8,8,'Current','15','San Julian Street','San Julian','Irosin','Sorsogon','4707',1),
(9,9,'Current','30','Bonifacio Street','San Pedro','Irosin','Sorsogon','4707',1),
(10,10,'Current','204','Highway Road','Monbon','Irosin','Sorsogon','4707',1),
(11,11,'Current','55','Burgos Street','Gabao','Irosin','Sorsogon','4707',1),
(12,12,'Current','19','Luna Street','Bulusan Road','Irosin','Sorsogon','4707',1),
(13,13,'Current','72','Market Site','Patuag','Irosin','Sorsogon','4707',1),
(14,14,'Current','8','Provincial Road','Bacolod','Irosin','Sorsogon','4707',1),
(15,15,'Current','40','Pinontingan Road','Manabang','Gubat','Sorsogon','4710',1),
(16,16,'Current','112','Luna Street','Paradijon','Gubat','Sorsogon','4710',1),
(17,17,'Current','89','Rizal Street','Cota Na Daco','Gubat','Sorsogon','4710',1),
(18,18,'Current','233','Main Street','Panganiban','Gubat','Sorsogon','4710',1),
(19,19,'Current','14','Beach Road','Rizal','Gubat','Sorsogon','4710',1),
(20,20,'Current','63','Del Pilar Street','Bentuco','Gubat','Sorsogon','4710',1),
(21,21,'Current','91','Bulusan Highway','Tigaoran','Gubat','Sorsogon','4710',1),
(22,22,'Current','5','Poblacion Road','Poblacion','Santa Magdalena','Sorsogon','4709',1),
(23,23,'Current','18','Coastal Drive','San Rafael','Santa Magdalena','Sorsogon','4709',1),
(24,24,'Current','33','Rizal Extension','San Bartolome','Santa Magdalena','Sorsogon','4709',1),
(25,25,'Current','77','Maharlika Street','La Esperanza','Santa Magdalena','Sorsogon','4709',1),
(26,26,'Current','10','Barangay Road','San Isidro','Santa Magdalena','Sorsogon','4709',1),
(27,27,'Current','42','Central Street','Peñafrancia','Santa Magdalena','Sorsogon','4709',1),
(28,28,'Current','99','Old Road','San Sebastian','Santa Magdalena','Sorsogon','4709',1),
(29,29,'Current','120','Zone 2 Street','Zone 2','Bulan','Sorsogon','4706',1),
(30,30,'Current','301','National Highway','San Juan','Irosin','Sorsogon','4707',1),
(31,33,'Current','105','Maharlika Highway','Zone 1','Bulan','Sorsogon','4706',1),
(32,34,'Current','48','Rizal Street','Zone 4','Bulan','Sorsogon','4706',1),
(33,35,'Current','15','Aquino Street','Fabrica','Bulan','Sorsogon','4706',1),
(34,36,'Current','90','Real Street','Otavi','Bulan','Sorsogon','4706',1),
(35,37,'Current','25','Magsaysay Ave','Padang','Bulan','Sorsogon','4706',1),
(36,38,'Current','70','Central Road','Somagongsong','Bulan','Sorsogon','4706',1),
(37,39,'Current','104','Coastal Road','San Juan Bag-o','Bulan','Sorsogon','4706',1),
(38,40,'Current','18','San Julian Street','San Julian','Irosin','Sorsogon','4707',1),
(39,41,'Current','33','Bonifacio Street','San Pedro','Irosin','Sorsogon','4707',1),
(40,42,'Current','207','Highway Road','Monbon','Irosin','Sorsogon','4707',1),
(41,43,'Current','58','Burgos Street','Gabao','Irosin','Sorsogon','4707',1),
(42,44,'Current','22','Luna Street','Bulusan Road','Irosin','Sorsogon','4707',1),
(43,45,'Current','75','Market Site','Patuag','Irosin','Sorsogon','4707',1),
(44,46,'Current','11','Provincial Road','Bacolod','Irosin','Sorsogon','4707',1),
(45,47,'Current','43','Pinontingan Road','Manabang','Gubat','Sorsogon','4710',1),
(46,48,'Current','115','Luna Street','Paradijon','Gubat','Sorsogon','4710',1),
(47,49,'Current','92','Rizal Street','Cota Na Daco','Gubat','Sorsogon','4710',1),
(48,50,'Current','236','Main Street','Panganiban','Gubat','Sorsogon','4710',1),
(49,51,'Current','17','Beach Road','Rizal','Gubat','Sorsogon','4710',1),
(50,52,'Current','66','Del Pilar Street','Bentuco','Gubat','Sorsogon','4710',1),
(51,53,'Current','94','Bulusan Highway','Tigaoran','Gubat','Sorsogon','4710',1),
(52,54,'Current','8','Poblacion Road','Poblacion','Santa Magdalena','Sorsogon','4709',1),
(53,55,'Current','21','Coastal Drive','San Rafael','Santa Magdalena','Sorsogon','4709',1),
(54,56,'Current','36','Rizal Extension','San Bartolome','Santa Magdalena','Sorsogon','4709',1),
(55,57,'Current','80','Maharlika Street','La Esperanza','Santa Magdalena','Sorsogon','4709',1),
(56,58,'Current','13','Barangay Road','San Isidro','Santa Magdalena','Sorsogon','4709',1),
(57,59,'Current','45','Central Street','Peñafrancia','Santa Magdalena','Sorsogon','4709',1),
(58,60,'Current','102','Old Road','San Sebastian','Santa Magdalena','Sorsogon','4709',1),
(59,61,'Current','123','Zone 2 Street','Zone 2','Bulan','Sorsogon','4706',1),
(60,62,'Current','304','National Highway','San Juan','Irosin','Sorsogon','4707',1);

/*Table structure for table `customers` */

DROP TABLE IF EXISTS `customers`;

CREATE TABLE `customers` (
  `customer_id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_no` varchar(20) DEFAULT NULL,
  `first_name` varchar(50) NOT NULL,
  `middle_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) NOT NULL,
  `birth_date` date NOT NULL,
  `gender` enum('Male','Female','Other') NOT NULL,
  `civil_status` enum('Single','Married','Widowed','Separated') NOT NULL,
  `contact_number` varchar(20) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `occupation` varchar(100) DEFAULT NULL,
  `monthly_income` decimal(12,2) NOT NULL,
  `registration_date` date NOT NULL,
  `status` enum('Active','Inactive') NOT NULL,
  PRIMARY KEY (`customer_id`),
  UNIQUE KEY `customer_no` (`customer_no`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=65 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `customers` */

insert  into `customers`(`customer_id`,`customer_no`,`first_name`,`middle_name`,`last_name`,`birth_date`,`gender`,`civil_status`,`contact_number`,`email`,`occupation`,`monthly_income`,`registration_date`,`status`) values 
(1,'CUST-001','Arnel','Gomez','Escanilla','1988-04-12','Male','Married','09200000001','arnel.escanilla@gmail.com','Public School Teacher',28000.00,'2024-01-05','Active'),
(2,'CUST-002','Beatriz','Luz','Gervacio','1992-08-25','Female','Single','09200000002','beatriz.gervacio@gmail.com','Sari-Sari Store Owner',22000.00,'2024-01-06','Active'),
(3,'CUST-003','Carlos','Mendoza','Dionisio','1983-11-03','Male','Married','09200000003','carlos.dionisio@gmail.com','Tricycle Driver',15000.00,'2024-01-08','Active'),
(4,'CUST-004','Dina','Reyes','Valenzuela','1995-02-14','Female','Single','09200000004','dina.valenzuela@gmail.com','Government Clerk',20000.00,'2024-01-10','Active'),
(5,'CUST-005','Edgardo','Bautista','Francia','1979-06-30','Male','Married','09200000005','edgardo.francia@gmail.com','Farmer',18000.00,'2024-01-12','Active'),
(6,'CUST-006','Flor','Perez','Gotinga','1990-09-18','Female','Married','09200000006','flor.gotinga@gmail.com','Tailor',16000.00,'2024-01-15','Active'),
(7,'CUST-007','Gideon','Ramos','Fortes','1985-01-22','Male','Single','09200000007','gideon.fortes@gmail.com','Fisherman',14000.00,'2024-01-18','Active'),
(8,'CUST-008','Hazel','Garcia','Lelis','1993-05-09','Female','Married','09200000008','hazel.lelis@gmail.com','Nurse',32000.00,'2024-01-20','Active'),
(9,'CUST-009','Ignacio','Hernandez','Ayo','1981-12-05','Male','Married','09200000009','ignacio.ayo@gmail.com','Mechanic',25000.00,'2024-01-22','Active'),
(10,'CUST-010','Jovita','Flores','Fulay','1987-07-11','Female','Widowed','09200000010','jovita.fulay@gmail.com','Eatery Owner',27000.00,'2024-01-25','Active'),
(11,'CUST-011','Kevin','Navarro','Hilario','1996-03-29','Male','Single','09200000011','kevin.hilario@gmail.com','IT Technician',26000.00,'2024-02-01','Active'),
(12,'CUST-012','Lorna','Santos','Labalan','1975-10-14','Female','Married','09200000012','lorna.labalan@gmail.com','Vendor',15000.00,'2024-02-03','Active'),
(13,'CUST-013','Manuel','Castillo','Monreal','1989-08-08','Male','Married','09200000013','manuel.monreal@gmail.com','Carpentering',19000.00,'2024-02-05','Active'),
(14,'CUST-014','Nenita','Alvarez','Nueva','1991-11-20','Female','Single','09200000014','nenita.nueva@gmail.com','Private Employee',21000.00,'2024-02-08','Active'),
(15,'CUST-015','Oscar','Rios','Gimenez','1984-04-02','Male','Married','09200000015','oscar.gimenez@gmail.com','Copra Trader',35000.00,'2024-02-10','Active'),
(16,'CUST-016','Patricia','Villanueva','Frivaldo','1994-01-17','Female','Single','09200000016','patricia.frivaldo@gmail.com','Bank Teller',24000.00,'2024-02-12','Active'),
(17,'CUST-017','Quintin','Agustín','Eugenio','1982-09-09','Male','Separated','09200000017','quintin.eugenio@gmail.com','Electrician',23000.00,'2024-02-15','Active'),
(18,'CUST-018','Rosario','De Leon','Frayna','1978-05-31','Female','Married','09200000018','rosario.frayna@gmail.com','High School Principal',45000.00,'2024-02-18','Active'),
(19,'CUST-019','Salvador','Soriano','Galan','1986-12-24','Male','Married','09200000019','salvador.galan@gmail.com','Welder',20000.00,'2024-02-20','Active'),
(20,'CUST-020','Teresa','Santiago','Enojas','1992-03-05','Female','Single','09200000020','teresa.enojas@gmail.com','Pharmacist',30000.00,'2024-02-22','Active'),
(21,'CUST-021','Urbano','Aquino','Encinares','1980-07-19','Male','Married','09200000021','urbano.encinares@gmail.com','Farmer',17000.00,'2024-02-25','Active'),
(22,'CUST-022','Victoria','Del Rosario','Estipona','1995-10-30','Female','Single','09200000022','victoria.estipona@gmail.com','Online Seller',25000.00,'2024-03-01','Active'),
(23,'CUST-023','Wilfredo','Pineda','Gallanosa','1983-02-11','Male','Married','09200000023','wilfredo.gallanosa@gmail.com','Bus Driver',22000.00,'2024-03-03','Active'),
(24,'CUST-024','Xenia','Valdez','Fuentes','1990-06-21','Female','Married','09200000024','xenia.fuentes@gmail.com','Bake Shop Owner',29000.00,'2024-03-05','Active'),
(25,'CUST-025','Joshua','Mercado','Oseo','1987-11-15','Male','Married','09200000025','josh@gmail.com','Backend Developer',40000.00,'2024-03-08','Active'),
(26,'CUST-026','Zenaida','Domingo','Guab','1976-04-04','Female','Widowed','09200000026','zenaida.guab@gmail.com','Tailor',16000.00,'2024-03-10','Active'),
(27,'CUST-027','Sofia','Fernando','Gacosta','1993-09-12','Female','Married','09200000027','gacosta@gmail.com','Flight Attendant',30000.00,'2024-03-12','Active'),
(28,'CUST-028','Freya','Corpuz','Esparago','1989-01-28','Female','Single','09200000028','faye@gmail.com','Livestock Raiser',31000.00,'2024-03-15','Active'),
(29,'CUST-029','Chris','Tolentino','Lacra','1985-05-16','Male','Single','09200000029','lacra@gmail.com','Frontend Developer',40500.00,'2024-03-18','Active'),
(30,'CUST-030','Danielo','Mendoza','Hina','1992-12-01','Female','Married','09200000030','danielahina@gmail.com','Daycare Teacher',20000.00,'2024-03-20','Active'),
(31,'CUST-031','John',NULL,'Sayson','2026-09-17','Male','Single','9876543212345','sayson@gmail.com','Network Specialist',75000.00,'2026-09-23','Active'),
(32,'CUST-032','Billy',NULL,'Ramirez','2003-11-18','Male','Single','09899999876','ramirez@gmail.com','Application Developer',56000.00,'2026-10-17','Active'),
(33,'CUST-033','Alexander','Santos','Abalos','1986-05-14','Male','Married','09200000033','alexander.abalos@gmail.com','Public School Teacher',29000.00,'2024-03-25','Active'),
(34,'CUST-034','Angelica','Reyes','Balagtas','1993-09-22','Female','Single','09200000034','angelica.balagtas@gmail.com','Sari-Sari Store Owner',24000.00,'2024-03-26','Active'),
(35,'CUST-035','Bernard','Cruz','Cordero','1981-11-04','Male','Married','09200000035','bernard.cordero@gmail.com','Tricycle Driver',16000.00,'2024-03-28','Active'),
(36,'CUST-036','Bernadette','Bautista','Dela Rosa','1994-02-18','Female','Single','09200000036','bernadette.delarosa@gmail.com','Government Clerk',22000.00,'2024-03-30','Active'),
(37,'CUST-037','Christopher','Ocampo','Espinosa','1978-07-31','Male','Married','09200000037','christopher.espinosa@gmail.com','Farmer',19000.00,'2024-04-01','Active'),
(38,'CUST-038','Clarissa','Garcia','Figueroa','1991-10-12','Female','Married','09200000038','clarissa.figueroa@gmail.com','Tailor',17000.00,'2024-04-02','Active'),
(39,'CUST-039','Dominic','Mendoza','Gutierrez','1984-01-25','Male','Single','09200000039','dominic.gutierrez@gmail.com','Fisherman',15000.00,'2024-04-03','Active'),
(40,'CUST-040','Diana','Torres','Hermoso','1992-06-19','Female','Married','09200000040','diana.hermoso@gmail.com','Nurse',34000.00,'2024-04-05','Active'),
(41,'CUST-041','Emman','Tomas','Ibáñez','1980-12-08','Male','Married','09200000041','emman.ibanez@gmail.com','Mechanic',26000.00,'2024-04-06','Active'),
(42,'CUST-042','Elena','Velasco','Javier','1988-08-14','Female','Widowed','09200000042','elena.javier@gmail.com','Eatery Owner',28000.00,'2024-04-08','Active'),
(43,'CUST-043','Francis','Ramos','Laguardia','1995-04-03','Male','Single','09200000043','francis.laguardia@gmail.com','IT Technician',27000.00,'2024-04-10','Active'),
(44,'CUST-044','Felicity','Castro','Magno','1976-11-17','Female','Married','09200000044','felicity.magno@gmail.com','Vendor',16000.00,'2024-04-12','Active'),
(45,'CUST-045','Gabriel','Aquino','Nieves','1987-09-09','Male','Married','09200000045','gabriel.nieves@gmail.com','Carpentering',20000.00,'2024-04-14','Active'),
(46,'CUST-046','Grace','Perez','Ocampo','1990-12-21','Female','Single','09200000046','grace.ocampo@gmail.com','Private Employee',23000.00,'2024-04-15','Active'),
(47,'CUST-047','Hector','Delos Santos','Padilla','1983-05-05','Male','Married','09200000047','hector.padilla@gmail.com','Copra Trader',36000.00,'2024-04-16','Active'),
(48,'CUST-048','Hannah','Santos','Quinto','1993-02-28','Female','Single','09200000048','hannah.quinto@gmail.com','Bank Teller',25000.00,'2024-04-18','Active'),
(49,'CUST-049','Ian','Reyes','Rosales','1982-10-15','Male','Separated','09200000049','ian.rosales@gmail.com','Electrician',24000.00,'2024-04-19','Active'),
(50,'CUST-050','Irene','Cruz','Salazar','1977-06-11','Female','Married','09200000050','irene.salazar@gmail.com','High School Principal',46000.00,'2024-04-20','Active'),
(51,'CUST-051','Jerome','Bautista','Torres','1985-01-07','Male','Married','09200000051','jerome.torres@gmail.com','Welder',21000.00,'2024-04-22','Active'),
(52,'CUST-052','Jacqueline','Ocampo','Urbina','1991-04-16','Female','Single','09200000052','jacqueline.urbina@gmail.com','Pharmacist',31000.00,'2024-04-24','Active'),
(53,'CUST-053','Kenneth','Garcia','Valdez','1979-08-27','Male','Married','09200000053','kenneth.valdez@gmail.com','Farmer',18000.00,'2024-04-25','Active'),
(54,'CUST-054','Kirsten','Mendoza','Yambao','1994-11-02','Female','Single','09200000054','kirsten.yambao@gmail.com','Online Seller',26000.00,'2024-04-26','Active'),
(55,'CUST-055','Jillian','Torres','Corea','1982-03-20','Male','Married','09200000055','lorenzo.zamora@gmail.com','Receptionist',23000.00,'2024-04-28','Active'),
(56,'CUST-056','Zenaida','Tomas','Buban','1989-07-14','Female','Married','09200000056','liezel.abad@gmail.com','Bake Shop Owner',30000.00,'2024-04-29','Active'),
(57,'CUST-057','John Martin','Velasco','Sayson','1986-12-03','Male','Married','09200000057','marco.beltran@gmail.com','Backend Developer',42000.00,'2024-05-01','Active'),
(58,'CUST-058','Faye','Ramos','Esparago','1975-05-19','Female','Widowed','09200000058','maricar.castillo@gmail.com','Tailor',17000.00,'2024-05-02','Active'),
(59,'CUST-059','Daniela','Castro','Hina','1992-10-08','Male','Single','09200000059','nathan.devera@gmail.com','Flight Attendant',32000.00,'2024-05-04','Active'),
(60,'CUST-060','Christian Nhel','Aquino','Gajo','1988-02-14','Female','Single','09200000060','nicolette.enriquez@gmail.com','Livestock Raiser',32000.00,'2024-05-05','Active'),
(61,'CUST-061','Billy','Perez','Ramirez','1984-06-25','Male','Single','09200000061','oliver.flores@gmail.com','Frontend Developer',41500.00,'2024-05-06','Active'),
(62,'CUST-062','Sofia Mae','Delos Santos','Gacosta-Entac','1991-01-30','Female','Married','09200000062','olivia.gonzales@gmail.com','Daycare Teacher',21000.00,'2024-05-08','Active'),
(63,'CUST063','Lalisa',NULL,'Goyal','1997-02-10','Female','Single','09200000062','lisa@gmail.com','Frontend Developer',45000.00,'2026-11-25','Active'),
(64,'CUST064','Ernesto',NULL,'Hina','1997-02-10','Male','Single','09200000062','ernesto@gmail.com','Frontend Developer',60000.00,'2026-11-28','Active');

/*Table structure for table `employees` */

DROP TABLE IF EXISTS `employees`;

CREATE TABLE `employees` (
  `employee_id` int(11) NOT NULL AUTO_INCREMENT,
  `branch_id` int(11) DEFAULT NULL,
  `employee_no` varchar(20) DEFAULT NULL,
  `first_name` varchar(50) NOT NULL,
  `middle_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) NOT NULL,
  `position` varchar(50) NOT NULL,
  `contact_number` varchar(20) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `hire_date` date NOT NULL,
  `status` enum('Active','Inactive') NOT NULL,
  PRIMARY KEY (`employee_id`),
  UNIQUE KEY `employee_no` (`employee_no`),
  UNIQUE KEY `email` (`email`),
  KEY `fk_employees_branch` (`branch_id`),
  CONSTRAINT `fk_employees_branch` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`branch_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `employees` */

insert  into `employees`(`employee_id`,`branch_id`,`employee_no`,`first_name`,`middle_name`,`last_name`,`position`,`contact_number`,`email`,`hire_date`,`status`) values 
(1,1,'EMP-001','Juan','Dela','Cruz','Manager','09181000001','juandelacruz.emp@gmail.com','2023-01-15','Active'),
(2,1,'EMP-002','Maria','Clara','Santos','Loan Officer','09181000002','mariaclara.emp@gmail.com','2023-02-01','Active'),
(3,1,'EMP-003','Jose','Rizal','Mercado','Cashier','09181000003','joserizal.emp@gmail.com','2023-03-10','Active'),
(4,2,'EMP-004','Andres','Castro','Bonifacio','Manager','09181000004','andresbonifacio.emp@gmail.com','2023-01-15','Active'),
(5,2,'EMP-005','Emilio','Aguinaldo','Famy','Loan Officer','09181000005','emiliofamy.emp@gmail.com','2023-02-15','Active'),
(6,2,'EMP-006','Apolinario','Mabini','Maranan','Cashier','09181000006','apolinariomabini.emp@gmail.com','2023-04-01','Active'),
(7,3,'EMP-007','Melchora','Aquino','Ramos','Manager','09181000007','melchoraaquino.emp@gmail.com','2023-01-20','Active'),
(8,3,'EMP-008','Gabriela','Silang','Cariño','Loan Officer','09181000008','gabrielasilang.emp@gmail.com','2023-03-01','Active'),
(9,3,'EMP-009','Marcelo','Del Pilar','Hilario','Cashier','09181000009','marcelodelpilar.emp@gmail.com','2023-05-10','Active'),
(10,4,'EMP-010','Antonio','Luna','Novicio','Manager','09181000010','antonioluna.emp@gmail.com','2023-02-01','Active'),
(11,4,'EMP-011','Juan','Luna','Novicio','Loan Officer','09181000011','juanluna.emp@gmail.com','2023-03-15','Active'),
(12,4,'EMP-012','Gregorio','Del Pilar','Sumpaico','Cashier','09181000012','gregoriodelpilar.emp@gmail.com','2023-06-01','Active');

/*Table structure for table `loan_applications` */

DROP TABLE IF EXISTS `loan_applications`;

CREATE TABLE `loan_applications` (
  `application_id` int(11) NOT NULL AUTO_INCREMENT,
  `application_no` varchar(20) DEFAULT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `assigned_employee_id` int(11) DEFAULT NULL,
  `application_date` date DEFAULT NULL,
  `requested_amount` decimal(12,2) DEFAULT NULL,
  `purpose` varchar(255) DEFAULT NULL,
  `status` enum('Pending','Under Review','Approved','Rejected','Cancelled') DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `additional_details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`additional_details`)),
  PRIMARY KEY (`application_id`),
  UNIQUE KEY `application_no` (`application_no`),
  KEY `fk_application_customer` (`customer_id`),
  KEY `fk_application_product` (`product_id`),
  KEY `fk_application_branch` (`branch_id`),
  KEY `fk_application_employee` (`assigned_employee_id`),
  KEY `idx_loan_applications_branch_status_date` (`branch_id`,`status`,`application_date`),
  CONSTRAINT `fk_application_branch` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`branch_id`),
  CONSTRAINT `fk_application_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`),
  CONSTRAINT `fk_application_employee` FOREIGN KEY (`assigned_employee_id`) REFERENCES `employees` (`employee_id`),
  CONSTRAINT `fk_application_product` FOREIGN KEY (`product_id`) REFERENCES `loan_products` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=82 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `loan_applications` */

insert  into `loan_applications`(`application_id`,`application_no`,`customer_id`,`product_id`,`branch_id`,`assigned_employee_id`,`application_date`,`requested_amount`,`purpose`,`status`,`remarks`,`additional_details`) values 
(1,'APP-2024-001',1,4,1,2,'2024-01-10',50000.00,'House repairs and improvements','Approved','Complete requirements submitted.',NULL),
(2,'APP-2024-002',2,1,1,2,'2024-01-11',20000.00,'Store inventory capital','Approved','Verified business location.',NULL),
(3,'APP-2024-003',3,3,1,2,'2024-01-12',10000.00,'Tricycle maintenance and parts','Approved','Regular customer in Bulan.',NULL),
(4,'APP-2024-004',4,4,1,2,'2024-01-15',30000.00,'Educational expense','Approved','Salary deduction agreed.',NULL),
(5,'APP-2024-005',5,2,1,2,'2024-01-16',25000.00,'Fertilizer and agricultural supplies','Approved','Farm inspected.',NULL),
(6,'APP-2024-006',6,1,1,2,'2024-01-18',15000.00,'Sewing machine purchase','Approved','Sufficient income.',NULL),
(7,'APP-2024-007',7,2,1,2,'2024-01-20',20000.00,'Fishing net and motor repair','Approved','Seasonal fisherman.',NULL),
(8,'APP-2024-008',8,4,2,5,'2024-01-22',80000.00,'Hospitality and medical equipment','Approved','Good credit standing.',NULL),
(9,'APP-2024-009',9,3,2,5,'2024-01-25',15000.00,'Tools procurement','Approved','Passed verification.',NULL),
(10,'APP-2024-010',10,1,2,5,'2024-01-28',30000.00,'Eatery renovation','Approved','Eatery visited by loan officer.',NULL),
(11,'APP-2024-011',11,3,2,5,'2024-02-02',20000.00,'Laptop upgrade','Approved','Proof of employment verified.',NULL),
(12,'APP-2024-012',12,1,2,5,'2024-02-05',10000.00,'Market stall expansion','Approved','Daily vendor verified.',NULL),
(13,'APP-2024-013',13,3,2,5,'2024-02-08',15000.00,'Carpentry equipment','Approved','Approved by manager.',NULL),
(14,'APP-2024-014',14,4,2,5,'2024-02-10',40000.00,'Personal medical bill','Approved','Payslips submitted.',NULL),
(15,'APP-2024-015',15,5,3,8,'2024-02-12',150000.00,'Copra warehouse expansion','Approved','Collateral collateralized.',NULL),
(16,'APP-2024-016',16,4,3,8,'2024-02-15',50000.00,'Family emergency','Approved','Bank employee.',NULL),
(17,'APP-2024-017',17,3,3,8,'2024-02-18',12000.00,'Electrical tools','Approved','Verified skills and income.',NULL),
(18,'APP-2024-018',18,5,3,8,'2024-02-20',200000.00,'School facility upgrade','Approved','High capacity to pay.',NULL),
(19,'APP-2024-019',19,3,3,8,'2024-02-22',15000.00,'Welding machine','Approved','Approved.',NULL),
(20,'APP-2024-020',20,4,3,8,'2024-02-25',60000.00,'Pharmacy additional inventory','Approved','Complete documents.',NULL),
(21,'APP-2024-021',21,2,4,11,'2024-02-28',25000.00,'Rice seeds and fertilizer','Approved','Farm site inspected.',NULL),
(22,'APP-2024-022',22,1,4,11,'2024-03-02',30000.00,'Online store capital stock','Approved','Online store active.',NULL),
(23,'APP-2024-023',23,3,4,11,'2024-03-05',15000.00,'Vehicle repair','Approved','Regular driver in Sta Magdalena.',NULL),
(24,'APP-2024-024',24,1,4,11,'2024-03-08',35000.00,'Oven and baking tools','Approved','Baking shop verified.',NULL),
(25,'APP-2024-025',25,5,4,11,'2024-03-10',100000.00,'Construction equipment purchase','Approved','Heavy equipment collateralized.',NULL),
(26,'APP-2024-026',26,1,4,11,'2024-03-12',15000.00,'Sewing supply inventory','Pending','Approved.',NULL),
(27,'APP-2024-027',27,3,4,11,'2024-03-15',10000.00,'Personal emergency','Approved','Employment verified.',NULL),
(28,'APP-2024-028',28,2,1,2,'2024-03-18',40000.00,'Livestock feeds and medicine','Approved','Piggery farm verified.',NULL),
(29,'APP-2024-029',29,3,1,2,'2024-03-20',12000.00,'Tools replacement','Approved','Verified.',NULL),
(30,'APP-2024-030',30,4,2,5,'2024-03-22',25000.00,'Tuition fees','Approved','Verified teacher.',NULL),
(31,'APP-2024-031',1,1,1,2,'2024-04-01',30000.00,'Side business expansion','Pending','Under initial check.',NULL),
(32,'APP-2024-032',2,3,1,2,'2024-04-02',25000.00,'Store roof repair','Under Review','Waiting for site visit.',NULL),
(33,'APP-2024-033',3,2,1,2,'2024-04-03',20000.00,'Side farming project','Pending','Document verification pending.',NULL),
(34,'APP-2024-034',8,3,2,5,'2024-04-05',20000.00,'Appliance purchase','Pending','Newly submitted.',NULL),
(35,'APP-2024-035',9,1,2,5,'2024-04-06',25000.00,'Auto repair shop tools','Under Review','Evaluating financial standing.',NULL),
(36,'APP-2024-036',15,2,3,8,'2024-04-08',50000.00,'Coconut farm clearing','Rejected','Insufficient capacity to pay second loan.',NULL),
(37,'APP-2024-037',16,1,3,8,'2024-04-10',20000.00,'Small business venture','Pending','Under review by officer.',NULL),
(38,'APP-2024-038',22,3,4,11,'2024-04-12',15000.00,'Gadget purchase','Cancelled','Cancelled by customer.',NULL),
(39,'APP-2024-039',25,3,4,11,'2024-04-15',50000.00,'Vehicle registration fee','Pending','',NULL),
(40,'APP-2024-040',28,5,1,2,'2024-04-18',100000.00,'Poultry farm expansion','Under Review','Awaiting collateral appraisal.',NULL),
(41,'APP-2024-041',33,4,1,2,'2024-03-26',50000.00,'House repairs and improvements','Approved','Complete requirements submitted.',NULL),
(42,'APP-2024-042',34,1,1,2,'2024-03-27',20000.00,'Store inventory capital','Approved','Verified business location.',NULL),
(43,'APP-2024-043',35,3,1,2,'2024-03-29',10000.00,'Tricycle maintenance and parts','Approved','Regular customer in Bulan.',NULL),
(44,'APP-2024-044',36,4,1,2,'2024-03-31',30000.00,'Educational expense','Pending','',NULL),
(45,'APP-2024-045',37,2,1,2,'2024-04-02',25000.00,'Fertilizer and agricultural supplies','Approved','Farm inspected.',NULL),
(46,'APP-2024-046',38,1,1,2,'2024-04-03',15000.00,'Sewing machine purchase','Approved','Sufficient income.',NULL),
(47,'APP-2024-047',39,2,1,2,'2024-04-04',20000.00,'Fishing net and motor repair','Approved','Seasonal fisherman.',NULL),
(48,'APP-2024-048',40,4,2,5,'2024-04-06',80000.00,'Hospitality and medical equipment','Approved','Good credit standing.',NULL),
(49,'APP-2024-049',41,3,2,5,'2024-04-07',15000.00,'Tools procurement','Approved','Passed verification.',NULL),
(50,'APP-2024-050',42,1,2,5,'2024-04-09',30000.00,'Eatery renovation','Under Review','Eatery visited by loan officer.',NULL),
(51,'APP-2024-051',43,3,2,5,'2024-04-11',20000.00,'Laptop upgrade','Approved','Proof of employment verified.',NULL),
(52,'APP-2024-052',44,1,2,5,'2024-04-13',10000.00,'Market stall expansion','Under Review','Daily vendor verified.',NULL),
(53,'APP-2024-053',45,3,2,5,'2024-04-15',15000.00,'Carpentry equipment','Approved','Approved by manager.',NULL),
(54,'APP-2024-054',46,4,2,5,'2024-04-16',40000.00,'Personal medical bill','Approved','Payslips submitted.',NULL),
(55,'APP-2024-055',47,5,3,8,'2024-04-17',150000.00,'Copra warehouse expansion','Approved','Collateral collateralized.',NULL),
(56,'APP-2024-056',48,4,3,8,'2024-04-19',50000.00,'Family emergency','Under Review','Bank employee.',NULL),
(57,'APP-2024-057',49,3,3,8,'2024-04-20',12000.00,'Electrical tools','Approved','Verified skills and income.',NULL),
(58,'APP-2024-058',50,5,3,8,'2024-04-21',200000.00,'School facility upgrade','Approved','High capacity to pay.',NULL),
(59,'APP-2024-059',51,3,3,8,'2024-04-23',15000.00,'Welding machine','Approved','Approved.',NULL),
(60,'APP-2024-060',52,4,3,8,'2024-04-25',60000.00,'Pharmacy additional inventory','Approved','Complete documents.',NULL),
(61,'APP-2024-061',53,2,4,11,'2024-04-26',25000.00,'Rice seeds and fertilizer','Approved','Farm site inspected.',NULL),
(62,'APP-2024-062',54,1,4,11,'2024-04-27',30000.00,'Online store capital stock','Pending','',NULL),
(63,'APP-2024-063',55,3,4,11,'2024-04-29',15000.00,'Vehicle repair','Approved','Regular driver in Sta Magdalena.',NULL),
(64,'APP-2024-064',56,1,4,11,'2024-04-30',35000.00,'Oven and baking tools','Pending','',NULL),
(65,'APP-2024-065',57,5,4,11,'2024-05-02',100000.00,'Construction equipment purchase','Approved','Heavy equipment collateralized.',NULL),
(66,'APP-2024-066',58,1,4,11,'2024-05-03',15000.00,'Sewing supply inventory','Under Review','',NULL),
(67,'APP-2024-067',59,3,4,11,'2024-05-05',10000.00,'Personal emergency','Approved','Employment verified.',NULL),
(68,'APP-2024-068',60,2,1,2,'2024-05-06',40000.00,'Livestock feeds and medicine','Approved','Piggery farm verified.',NULL),
(69,'APP-2024-069',61,3,1,2,'2024-05-07',12000.00,'Tools replacement','Pending','',NULL),
(70,'APP-2024-070',62,4,2,5,'2024-05-09',25000.00,'Tuition fees','Approved','Verified Daycare teacher.',NULL),
(74,'APP-20261125-2FC9',63,3,1,NULL,'2026-11-25',50000.00,NULL,'Approved',NULL,NULL),
(78,'APP-20261128-D505',64,1,1,NULL,'2026-11-28',70000.00,NULL,'Approved',NULL,NULL),
(79,'APP-20261128-7CD6',64,4,3,NULL,'2026-11-28',10000.00,NULL,'Approved',NULL,'{\"term_months\":12}');

/*Table structure for table `loan_approvals` */

DROP TABLE IF EXISTS `loan_approvals`;

CREATE TABLE `loan_approvals` (
  `approval_id` int(11) NOT NULL AUTO_INCREMENT,
  `application_id` int(11) DEFAULT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `decision` enum('Approved','Rejected','Returned') DEFAULT NULL,
  `approved_amount` decimal(12,2) DEFAULT NULL,
  `approval_date` date DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  PRIMARY KEY (`approval_id`),
  KEY `fk_approval_application` (`application_id`),
  KEY `fk_approval_employee` (`employee_id`),
  CONSTRAINT `fk_approval_application` FOREIGN KEY (`application_id`) REFERENCES `loan_applications` (`application_id`),
  CONSTRAINT `fk_approval_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`)
) ENGINE=InnoDB AUTO_INCREMENT=67 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `loan_approvals` */

insert  into `loan_approvals`(`approval_id`,`application_id`,`employee_id`,`decision`,`approved_amount`,`approval_date`,`remarks`) values 
(1,1,1,'Approved',50000.00,'2024-01-12','Fully approved.'),
(2,2,1,'Approved',20000.00,'2024-01-13','Approved for micro-business.'),
(3,3,1,'Approved',10000.00,'2024-01-14','Approved.'),
(4,4,1,'Approved',30000.00,'2024-01-16','Approved under salary program.'),
(5,5,1,'Approved',25000.00,'2024-01-18','Approved for agri support.'),
(6,6,1,'Approved',15000.00,'2024-01-20','Approved.'),
(7,7,1,'Approved',20000.00,'2024-01-22','Approved.'),
(8,8,4,'Approved',80000.00,'2024-01-24','Approved by Irosin Branch Manager.'),
(9,9,4,'Approved',15000.00,'2024-01-27','Approved.'),
(10,10,4,'Approved',30000.00,'2024-01-30','Approved.'),
(11,11,4,'Approved',20000.00,'2024-02-04','Approved.'),
(12,12,4,'Approved',10000.00,'2024-02-06','Approved.'),
(13,13,4,'Approved',15000.00,'2024-02-10','Approved.'),
(14,14,4,'Approved',40000.00,'2024-02-12','Approved.'),
(15,15,7,'Approved',150000.00,'2024-02-14','Approved by Gubat Branch Manager with collateral.'),
(16,16,7,'Approved',50000.00,'2024-02-17','Approved.'),
(17,17,7,'Approved',12000.00,'2024-02-20','Approved.'),
(18,18,7,'Approved',200000.00,'2024-02-22','Approved max amount.'),
(19,19,7,'Approved',15000.00,'2024-02-24','Approved.'),
(20,20,7,'Approved',60000.00,'2024-02-27','Approved.'),
(21,21,10,'Approved',25000.00,'2024-03-01','Approved by Sta Magdalena Branch Manager.'),
(22,22,10,'Approved',30000.00,'2024-03-04','Approved.'),
(23,23,10,'Approved',15000.00,'2024-03-07','Approved.'),
(24,24,10,'Approved',35000.00,'2024-03-10','Approved.'),
(25,25,10,'Approved',100000.00,'2024-03-12','Approved with equipment collateral.'),
(26,26,10,'Approved',10000.00,'2024-03-14','Approved.'),
(27,27,10,'Approved',10000.00,'2024-03-17','Approved.'),
(28,28,1,'Approved',40000.00,'2024-03-20','Approved for Bulan Branch.'),
(29,29,1,'Approved',12000.00,'2024-03-22','Approved.'),
(30,30,4,'Approved',30000.00,'2024-03-25','Approved.'),
(31,39,1,'Approved',50000.00,'2026-11-10',''),
(32,41,1,'Approved',50000.00,'2024-03-28','Fully approved.'),
(33,42,1,'Approved',20000.00,'2024-03-29','Approved for micro-business.'),
(34,43,1,'Approved',10000.00,'2024-03-31','Approved.'),
(35,44,1,'Approved',30000.00,'2024-04-02','Approved under salary program.'),
(36,45,1,'Approved',25000.00,'2024-04-04','Approved for agri support.'),
(37,46,1,'Approved',15000.00,'2024-04-05','Approved.'),
(38,47,1,'Approved',20000.00,'2024-04-06','Approved.'),
(39,48,4,'Approved',80000.00,'2024-04-08','Approved by Irosin Branch Manager.'),
(40,49,4,'Approved',15000.00,'2024-04-09','Approved.'),
(41,50,4,'Approved',30000.00,'2024-04-11','Approved.'),
(42,51,4,'Approved',20000.00,'2024-04-13','Approved.'),
(43,52,4,'Approved',10000.00,'2024-04-15','Approved.'),
(44,53,4,'Approved',15000.00,'2024-04-17','Approved.'),
(45,54,4,'Approved',40000.00,'2024-04-18','Approved.'),
(46,55,7,'Approved',150000.00,'2024-04-19','Approved by Gubat Branch Manager with collateral.'),
(47,56,7,'Approved',50000.00,'2024-04-21','Approved.'),
(48,57,7,'Approved',12000.00,'2024-04-22','Approved.'),
(49,58,7,'Approved',200000.00,'2024-04-23','Approved max amount.'),
(50,59,7,'Approved',15000.00,'2024-04-25','Approved.'),
(51,60,7,'Approved',60000.00,'2024-04-27','Approved.'),
(52,61,10,'Approved',25000.00,'2024-04-28','Approved by Sta Magdalena Branch Manager.'),
(53,62,10,'Approved',30000.00,'2024-04-29','Approved.'),
(54,63,10,'Approved',15000.00,'2024-05-01','Approved.'),
(55,64,10,'Approved',35000.00,'2024-05-02','Approved.'),
(56,65,10,'Approved',100000.00,'2024-05-04','Approved with equipment collateral.'),
(57,66,10,'Approved',15000.00,'2024-05-05','Approved.'),
(58,67,10,'Approved',10000.00,'2024-05-07','Approved.'),
(59,68,1,'Approved',40000.00,'2024-05-08','Approved for Bulan Branch.'),
(60,69,1,'Approved',12000.00,'2024-05-09','Approved.'),
(61,70,4,'Approved',25000.00,'2024-05-11','Approved.'),
(62,69,1,'Rejected',NULL,'2026-11-24',NULL),
(63,74,1,'Approved',50000.00,'2026-11-28','Approved.\r\n'),
(64,78,1,'Approved',70000.00,'2026-11-28',NULL);

/*Table structure for table `loan_collaterals` */

DROP TABLE IF EXISTS `loan_collaterals`;

CREATE TABLE `loan_collaterals` (
  `loan_id` int(11) NOT NULL,
  `collateral_id` int(11) NOT NULL,
  `pledged_value` decimal(12,2) DEFAULT NULL,
  `date_pledged` date DEFAULT NULL,
  `date_released` date DEFAULT NULL,
  `status` enum('Pledged','Released') DEFAULT NULL,
  PRIMARY KEY (`loan_id`,`collateral_id`),
  KEY `fk_loan_collateral_collateral` (`collateral_id`),
  CONSTRAINT `fk_loan_collateral_collateral` FOREIGN KEY (`collateral_id`) REFERENCES `collaterals` (`collateral_id`),
  CONSTRAINT `fk_loan_collateral_loan` FOREIGN KEY (`loan_id`) REFERENCES `loans` (`loan_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `loan_collaterals` */

insert  into `loan_collaterals`(`loan_id`,`collateral_id`,`pledged_value`,`date_pledged`,`date_released`,`status`) values 
(1,1,75000.00,'2024-01-15',NULL,'Pledged'),
(2,2,35000.00,'2024-01-15',NULL,'Pledged'),
(3,16,55000.00,'2024-01-16','2024-07-16','Released'),
(5,3,150000.00,'2024-01-20',NULL,'Pledged'),
(6,17,25000.00,'2024-01-22','2024-07-22','Released'),
(7,4,60000.00,'2024-01-25',NULL,'Pledged'),
(8,5,380000.00,'2024-01-26',NULL,'Pledged'),
(9,6,80000.00,'2024-01-28',NULL,'Pledged'),
(10,7,50000.00,'2024-02-01',NULL,'Pledged'),
(15,8,500000.00,'2024-02-16',NULL,'Pledged'),
(18,9,800000.00,'2024-02-25',NULL,'Pledged'),
(20,10,180000.00,'2024-03-01',NULL,'Pledged'),
(21,11,90000.00,'2024-03-02',NULL,'Pledged'),
(24,12,70000.00,'2024-03-12',NULL,'Pledged'),
(25,13,450000.00,'2024-03-15',NULL,'Pledged'),
(31,21,78000.00,'2024-04-01',NULL,'Pledged'),
(32,22,36000.00,'2024-04-01',NULL,'Pledged'),
(33,36,58000.00,'2024-04-02','2024-10-02','Released'),
(35,23,160000.00,'2024-04-06',NULL,'Pledged'),
(36,37,26000.00,'2024-04-08','2024-10-08','Released'),
(37,24,62000.00,'2024-04-10',NULL,'Pledged'),
(38,25,390000.00,'2024-04-11',NULL,'Pledged'),
(39,26,82000.00,'2024-04-12',NULL,'Pledged'),
(40,27,52000.00,'2024-04-15',NULL,'Pledged'),
(45,28,520000.00,'2024-04-23',NULL,'Pledged'),
(48,29,850000.00,'2024-04-28',NULL,'Pledged'),
(50,30,185000.00,'2024-05-01',NULL,'Pledged'),
(51,31,92000.00,'2024-05-02',NULL,'Pledged'),
(54,32,72000.00,'2024-05-06',NULL,'Pledged'),
(55,33,460000.00,'2024-05-08',NULL,'Pledged');

/*Table structure for table `loan_penalties` */

DROP TABLE IF EXISTS `loan_penalties`;

CREATE TABLE `loan_penalties` (
  `loan_penalty_id` int(11) NOT NULL AUTO_INCREMENT,
  `loan_id` int(11) DEFAULT NULL,
  `schedule_id` int(11) DEFAULT NULL,
  `penalty_id` int(11) DEFAULT NULL,
  `date_assessed` date DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `status` enum('Unpaid','Paid','Waived') DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  PRIMARY KEY (`loan_penalty_id`),
  KEY `fk_loan_penalty_loan` (`loan_id`),
  KEY `fk_loan_penalty_schedule` (`schedule_id`),
  KEY `fk_loan_penalty_penalty` (`penalty_id`),
  CONSTRAINT `fk_loan_penalty_loan` FOREIGN KEY (`loan_id`) REFERENCES `loans` (`loan_id`),
  CONSTRAINT `fk_loan_penalty_penalty` FOREIGN KEY (`penalty_id`) REFERENCES `penalties` (`penalty_id`),
  CONSTRAINT `fk_loan_penalty_schedule` FOREIGN KEY (`schedule_id`) REFERENCES `loan_schedules` (`schedule_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `loan_penalties` */

insert  into `loan_penalties`(`loan_penalty_id`,`loan_id`,`schedule_id`,`penalty_id`,`date_assessed`,`amount`,`status`,`remarks`) values 
(1,10,89,1,'2024-07-02',200.00,'Unpaid','Late payment for July installment'),
(2,10,90,1,'2024-08-02',200.00,'Unpaid','Late payment for August installment'),
(3,11,95,1,'2024-07-06',200.00,'Unpaid','Overdue penalty fee'),
(4,11,96,1,'2024-08-06',200.00,'Unpaid','Overdue penalty fee'),
(5,12,101,1,'2024-07-09',200.00,'Unpaid','Overdue penalty fee'),
(6,12,102,1,'2024-08-09',200.00,'Unpaid','Overdue penalty fee'),
(7,13,107,1,'2024-07-13',200.00,'Unpaid','Overdue penalty fee'),
(8,13,108,1,'2024-08-13',200.00,'Unpaid','Overdue penalty fee'),
(9,17,143,1,'2024-07-23',200.00,'Unpaid','Overdue penalty fee'),
(10,17,144,1,'2024-08-23',200.00,'Unpaid','Overdue penalty fee'),
(11,19,157,1,'2024-07-27',200.00,'Unpaid','Overdue penalty fee'),
(12,19,158,1,'2024-08-27',200.00,'Unpaid','Overdue penalty fee'),
(13,22,176,1,'2024-07-06',200.00,'Unpaid','Overdue penalty fee'),
(14,23,180,1,'2024-07-09',200.00,'Unpaid','Overdue penalty fee'),
(15,24,184,1,'2024-07-13',200.00,'Unpaid','Overdue penalty fee'),
(16,26,194,1,'2024-07-17',200.00,'Unpaid','Overdue penalty fee'),
(17,27,198,1,'2024-07-19',200.00,'Unpaid','Overdue penalty fee'),
(18,29,206,1,'2024-06-26',200.00,'Unpaid','Overdue penalty fee'),
(19,1,3,1,'2024-04-16',200.00,'Waived','Grace period applied by manager'),
(20,4,27,1,'2024-04-19',200.00,'Waived','System delay waiver');

/*Table structure for table `loan_products` */

DROP TABLE IF EXISTS `loan_products`;

CREATE TABLE `loan_products` (
  `product_id` int(11) NOT NULL AUTO_INCREMENT,
  `product_code` varchar(20) DEFAULT NULL,
  `product_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `minimum_amount` decimal(12,2) NOT NULL,
  `maximum_amount` decimal(12,2) NOT NULL,
  `interest_rate` decimal(5,2) NOT NULL,
  `term_months` int(11) NOT NULL,
  `processing_fee` decimal(10,2) NOT NULL,
  `status` enum('Active','Inactive') NOT NULL,
  PRIMARY KEY (`product_id`),
  UNIQUE KEY `product_code` (`product_code`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `loan_products` */

insert  into `loan_products`(`product_id`,`product_code`,`product_name`,`description`,`minimum_amount`,`maximum_amount`,`interest_rate`,`term_months`,`processing_fee`,`status`) values 
(1,'LP-MICRO','Micro-Business Loan','Short-term financing for sari-sari stores and micro enterprises.',5000.00,50000.00,3.00,6,500.00,'Active'),
(2,'LP-AGRI','Agri-Fishery Loan','Financial assistance for farmers, fishermen, and livestock raisers.',10000.00,100000.00,2.50,12,1000.00,'Active'),
(3,'LP-PERSONAL','Personal Express Loan','General purpose loan for emergency and personal needs.',5000.00,30000.00,4.00,6,300.00,'Active'),
(4,'LP-SALARY','Salary Loan','Credit line for government and private employed workers.',10000.00,150000.00,2.00,12,800.00,'Active'),
(5,'LP-SME','SME Commercial Loan','Business expansion loan for small to medium enterprises.',50000.00,500000.00,1.80,24,2500.00,'Active');

/*Table structure for table `loan_requirements` */

DROP TABLE IF EXISTS `loan_requirements`;

CREATE TABLE `loan_requirements` (
  `requirement_id` int(11) NOT NULL AUTO_INCREMENT,
  `requirement_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `is_required` tinyint(1) NOT NULL,
  `status` enum('Active','Inactive') NOT NULL,
  PRIMARY KEY (`requirement_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `loan_requirements` */

insert  into `loan_requirements`(`requirement_id`,`requirement_name`,`description`,`is_required`,`status`) values 
(1,'Valid Government ID','Primary ID (Driver License, UMID, Passport, Voter ID)',1,'Active'),
(2,'Barangay Clearance','Proof of residency from the local barangay',1,'Active'),
(3,'Proof of Income','Payslip, ITR, or Business Permit/Sales record',1,'Active'),
(4,'Proof of Billing','Utility bill (CASURECO/SORECO, Water, Internet) under customer name or address',1,'Active'),
(5,'2x2 ID Picture','Recent passport-sized or 2x2 photograph',1,'Active'),
(6,'Collateral Title/Document','OR/CR for vehicles or Land Title for collateral loans',0,'Active');

/*Table structure for table `loan_schedules` */

DROP TABLE IF EXISTS `loan_schedules`;

CREATE TABLE `loan_schedules` (
  `schedule_id` int(11) NOT NULL AUTO_INCREMENT,
  `loan_id` int(11) DEFAULT NULL,
  `installment_no` int(11) DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `principal_due` decimal(12,2) DEFAULT NULL,
  `interest_due` decimal(12,2) DEFAULT NULL,
  `total_due` decimal(12,2) DEFAULT NULL,
  `amount_paid` decimal(12,2) DEFAULT NULL,
  `balance` decimal(12,2) DEFAULT NULL,
  `status` enum('Pending','Partially Paid','Paid','Overdue') DEFAULT NULL,
  PRIMARY KEY (`schedule_id`),
  KEY `fk_schedule_loan` (`loan_id`),
  KEY `idx_loan_schedules_loan_status_due` (`loan_id`,`status`,`due_date`),
  CONSTRAINT `fk_schedule_loan` FOREIGN KEY (`loan_id`) REFERENCES `loans` (`loan_id`)
) ENGINE=InnoDB AUTO_INCREMENT=752 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `loan_schedules` */

insert  into `loan_schedules`(`schedule_id`,`loan_id`,`installment_no`,`due_date`,`principal_due`,`interest_due`,`total_due`,`amount_paid`,`balance`,`status`) values 
(1,1,1,'2024-02-15',4166.67,1000.00,5166.67,5166.67,0.00,'Paid'),
(2,1,2,'2024-03-15',4166.67,1000.00,5166.67,5166.67,0.00,'Paid'),
(3,1,3,'2024-04-15',4166.67,1000.00,5166.67,5166.67,0.00,'Paid'),
(4,1,4,'2024-05-15',4166.67,1000.00,5166.67,5166.67,0.00,'Paid'),
(5,1,5,'2024-06-15',4166.67,1000.00,5166.67,5166.67,0.00,'Paid'),
(6,1,6,'2024-07-15',4166.67,1000.00,5166.67,5166.67,0.00,'Paid'),
(7,1,7,'2024-08-15',4166.67,1000.00,5166.67,5166.67,0.00,'Paid'),
(8,1,8,'2024-09-15',4166.67,1000.00,5166.67,5166.67,0.00,'Paid'),
(9,1,9,'2024-10-15',4166.67,1000.00,5166.67,0.00,5166.67,'Pending'),
(10,1,10,'2024-11-15',4166.67,1000.00,5166.67,0.00,5166.67,'Pending'),
(11,1,11,'2024-12-15',4166.67,1000.00,5166.67,0.00,5166.67,'Pending'),
(12,1,12,'2025-01-15',4166.63,1000.00,5166.63,0.00,5166.63,'Pending'),
(13,2,1,'2024-02-15',3333.33,600.00,3933.33,3933.33,0.00,'Paid'),
(14,2,2,'2024-03-15',3333.33,600.00,3933.33,3933.33,0.00,'Paid'),
(15,2,3,'2024-04-15',3333.33,600.00,3933.33,3933.33,0.00,'Paid'),
(16,2,4,'2024-05-15',3333.33,600.00,3933.33,3933.33,0.00,'Paid'),
(17,2,5,'2024-06-15',3333.33,600.00,3933.33,3933.33,0.00,'Paid'),
(18,2,6,'2024-07-15',3333.35,600.00,3933.35,0.00,3933.35,'Pending'),
(19,3,1,'2024-02-16',1666.67,400.00,2066.67,2066.67,0.00,'Paid'),
(20,3,2,'2024-03-16',1666.67,400.00,2066.67,2066.67,0.00,'Paid'),
(21,3,3,'2024-04-16',1666.67,400.00,2066.67,2066.67,0.00,'Paid'),
(22,3,4,'2024-05-16',1666.67,400.00,2066.67,2066.67,0.00,'Paid'),
(23,3,5,'2024-06-16',1666.67,400.00,2066.67,2066.67,0.00,'Paid'),
(24,3,6,'2024-07-16',1666.65,400.00,2066.65,2066.65,0.00,'Paid'),
(25,4,1,'2024-02-18',2500.00,600.00,3100.00,3100.00,0.00,'Paid'),
(26,4,2,'2024-03-18',2500.00,600.00,3100.00,3100.00,0.00,'Paid'),
(27,4,3,'2024-04-18',2500.00,600.00,3100.00,3100.00,0.00,'Paid'),
(28,4,4,'2024-05-18',2500.00,600.00,3100.00,3100.00,0.00,'Paid'),
(29,4,5,'2024-06-18',2500.00,600.00,3100.00,3100.00,0.00,'Paid'),
(30,4,6,'2024-07-18',2500.00,600.00,3100.00,3100.00,0.00,'Paid'),
(31,4,7,'2024-08-18',2500.00,600.00,3100.00,3100.00,0.00,'Paid'),
(32,4,8,'2024-09-18',2500.00,600.00,3100.00,3100.00,0.00,'Paid'),
(33,4,9,'2024-10-18',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(34,4,10,'2024-11-18',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(35,4,11,'2024-12-18',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(36,4,12,'2025-01-18',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(37,5,1,'2024-02-20',2083.33,520.84,2604.17,2604.17,0.00,'Paid'),
(38,5,2,'2024-03-20',2083.33,520.84,2604.17,2604.17,0.00,'Paid'),
(39,5,3,'2024-04-20',2083.33,520.84,2604.17,2604.17,0.00,'Paid'),
(40,5,4,'2024-05-20',2083.33,520.84,2604.17,2604.17,0.00,'Paid'),
(41,5,5,'2024-06-20',2083.33,520.84,2604.17,2604.17,0.00,'Paid'),
(42,5,6,'2024-07-20',2083.33,520.84,2604.17,2604.17,0.00,'Paid'),
(43,5,7,'2024-08-20',2083.33,520.84,2604.17,2604.17,0.00,'Paid'),
(44,5,8,'2024-09-20',2083.33,520.84,2604.17,2604.17,0.00,'Paid'),
(45,5,9,'2024-10-20',2083.33,520.84,2604.17,0.00,2604.17,'Pending'),
(46,5,10,'2024-11-20',2083.33,520.84,2604.17,0.00,2604.17,'Pending'),
(47,5,11,'2024-12-20',2083.33,520.84,2604.17,0.00,2604.17,'Pending'),
(48,5,12,'2025-01-20',2083.37,520.76,2604.13,0.00,2604.13,'Pending'),
(49,6,1,'2024-02-22',2500.00,450.00,2950.00,2950.00,0.00,'Paid'),
(50,6,2,'2024-03-22',2500.00,450.00,2950.00,2950.00,0.00,'Paid'),
(51,6,3,'2024-04-22',2500.00,450.00,2950.00,2950.00,0.00,'Paid'),
(52,6,4,'2024-05-22',2500.00,450.00,2950.00,2950.00,0.00,'Paid'),
(53,6,5,'2024-06-22',2500.00,450.00,2950.00,2950.00,0.00,'Paid'),
(54,6,6,'2024-07-22',2500.00,450.00,2950.00,2950.00,0.00,'Paid'),
(55,7,1,'2024-02-25',1666.67,416.66,2083.33,2083.33,0.00,'Paid'),
(56,7,2,'2024-03-25',1666.67,416.66,2083.33,2083.33,0.00,'Paid'),
(57,7,3,'2024-04-25',1666.67,416.66,2083.33,2083.33,0.00,'Paid'),
(58,7,4,'2024-05-25',1666.67,416.66,2083.33,2083.33,0.00,'Paid'),
(59,7,5,'2024-06-25',1666.67,416.66,2083.33,2083.33,0.00,'Paid'),
(60,7,6,'2024-07-25',1666.67,416.66,2083.33,2083.33,0.00,'Paid'),
(61,7,7,'2024-08-25',1666.67,416.66,2083.33,2083.33,0.00,'Paid'),
(62,7,8,'2024-09-25',1666.67,416.66,2083.33,2083.33,0.00,'Paid'),
(63,7,9,'2024-10-25',1666.67,416.66,2083.33,0.00,2083.33,'Pending'),
(64,7,10,'2024-11-25',1666.67,416.66,2083.33,0.00,2083.33,'Pending'),
(65,7,11,'2024-12-25',1666.67,416.66,2083.33,0.00,2083.33,'Pending'),
(66,7,12,'2025-01-25',1666.63,416.74,2083.37,0.00,2083.37,'Pending'),
(67,8,1,'2024-02-26',6666.67,1600.00,8266.67,8266.67,0.00,'Paid'),
(68,8,2,'2024-03-26',6666.67,1600.00,8266.67,8266.67,0.00,'Paid'),
(69,8,3,'2024-04-26',6666.67,1600.00,8266.67,8266.67,0.00,'Paid'),
(70,8,4,'2024-05-26',6666.67,1600.00,8266.67,8266.67,0.00,'Paid'),
(71,8,5,'2024-06-26',6666.67,1600.00,8266.67,8266.67,0.00,'Paid'),
(72,8,6,'2024-07-26',6666.67,1600.00,8266.67,8266.67,0.00,'Paid'),
(73,8,7,'2024-08-26',6666.67,1600.00,8266.67,8266.67,0.00,'Paid'),
(74,8,8,'2024-09-26',6666.67,1600.00,8266.67,8266.67,0.00,'Paid'),
(75,8,9,'2024-10-26',6666.67,1600.00,8266.67,0.00,8266.67,'Pending'),
(76,8,10,'2024-11-26',6666.67,1600.00,8266.67,0.00,8266.67,'Pending'),
(77,8,11,'2024-12-26',6666.67,1600.00,8266.67,0.00,8266.67,'Pending'),
(78,8,12,'2025-01-26',6666.63,1600.00,8266.63,0.00,8266.63,'Pending'),
(79,9,1,'2024-02-28',2500.00,600.00,3100.00,3100.00,0.00,'Paid'),
(80,9,2,'2024-03-28',2500.00,600.00,3100.00,3100.00,0.00,'Paid'),
(81,9,3,'2024-04-28',2500.00,600.00,3100.00,3100.00,0.00,'Paid'),
(82,9,4,'2024-05-28',2500.00,600.00,3100.00,3100.00,0.00,'Paid'),
(83,9,5,'2024-06-28',2500.00,600.00,3100.00,3100.00,0.00,'Paid'),
(84,9,6,'2024-07-28',2500.00,600.00,3100.00,3100.00,0.00,'Paid'),
(85,10,1,'2024-03-01',5000.00,900.00,5900.00,5900.00,0.00,'Paid'),
(86,10,2,'2024-04-01',5000.00,900.00,5900.00,5900.00,0.00,'Paid'),
(87,10,3,'2024-05-01',5000.00,900.00,5900.00,5900.00,0.00,'Paid'),
(88,10,4,'2024-06-01',5000.00,900.00,5900.00,5900.00,0.00,'Paid'),
(89,10,5,'2024-07-01',5000.00,900.00,5900.00,0.00,5900.00,'Overdue'),
(90,10,6,'2024-08-01',5000.00,900.00,5900.00,0.00,5900.00,'Overdue'),
(91,11,1,'2024-03-05',3333.33,800.00,4133.33,4133.33,0.00,'Paid'),
(92,11,2,'2024-04-05',3333.33,800.00,4133.33,4133.33,0.00,'Paid'),
(93,11,3,'2024-05-05',3333.33,800.00,4133.33,4133.33,0.00,'Paid'),
(94,11,4,'2024-06-05',3333.33,800.00,4133.33,4133.33,0.00,'Paid'),
(95,11,5,'2024-07-05',3333.33,800.00,4133.33,0.00,4133.33,'Overdue'),
(96,11,6,'2024-08-05',3333.35,800.00,4133.35,0.00,4133.35,'Overdue'),
(97,12,1,'2024-03-08',1666.67,300.00,1966.67,1966.67,0.00,'Paid'),
(98,12,2,'2024-04-08',1666.67,300.00,1966.67,1966.67,0.00,'Paid'),
(99,12,3,'2024-05-08',1666.67,300.00,1966.67,1966.67,0.00,'Paid'),
(100,12,4,'2024-06-08',1666.67,300.00,1966.67,1966.67,0.00,'Paid'),
(101,12,5,'2024-07-08',1666.67,300.00,1966.67,0.00,1966.67,'Overdue'),
(102,12,6,'2024-08-08',1666.65,300.00,1966.65,0.00,1966.65,'Overdue'),
(103,13,1,'2024-03-12',2500.00,600.00,3100.00,3100.00,0.00,'Paid'),
(104,13,2,'2024-04-12',2500.00,600.00,3100.00,3100.00,0.00,'Paid'),
(105,13,3,'2024-05-12',2500.00,600.00,3100.00,3100.00,0.00,'Paid'),
(106,13,4,'2024-06-12',2500.00,600.00,3100.00,3100.00,0.00,'Paid'),
(107,13,5,'2024-07-12',2500.00,600.00,3100.00,0.00,3100.00,'Overdue'),
(108,13,6,'2024-08-12',2500.00,600.00,3100.00,0.00,3100.00,'Overdue'),
(109,14,1,'2024-03-15',3333.33,800.00,4133.33,4133.33,0.00,'Paid'),
(110,14,2,'2024-04-15',3333.33,800.00,4133.33,4133.33,0.00,'Paid'),
(111,14,3,'2024-05-15',3333.33,800.00,4133.33,4133.33,0.00,'Paid'),
(112,14,4,'2024-06-15',3333.33,800.00,4133.33,4133.33,0.00,'Paid'),
(113,14,5,'2024-07-15',3333.33,800.00,4133.33,4133.33,0.00,'Paid'),
(114,14,6,'2024-08-15',3333.33,800.00,4133.33,4133.33,0.00,'Paid'),
(115,14,7,'2024-09-15',3333.33,800.00,4133.33,4133.33,0.00,'Paid'),
(116,14,8,'2024-10-15',3333.33,800.00,4133.33,0.00,4133.33,'Pending'),
(117,14,9,'2024-11-15',3333.33,800.00,4133.33,0.00,4133.33,'Pending'),
(118,14,10,'2024-12-15',3333.33,800.00,4133.33,0.00,4133.33,'Pending'),
(119,14,11,'2025-01-15',3333.33,800.00,4133.33,0.00,4133.33,'Pending'),
(120,14,12,'2025-02-15',3333.37,800.00,4133.37,0.00,4133.37,'Pending'),
(121,15,1,'2024-03-16',6250.00,2700.00,8950.00,8950.00,0.00,'Paid'),
(122,15,2,'2024-04-16',6250.00,2700.00,8950.00,8950.00,0.00,'Paid'),
(123,15,3,'2024-05-16',6250.00,2700.00,8950.00,8950.00,0.00,'Paid'),
(124,15,4,'2024-06-16',6250.00,2700.00,8950.00,8950.00,0.00,'Paid'),
(125,15,5,'2024-07-16',6250.00,2700.00,8950.00,8950.00,0.00,'Paid'),
(126,15,6,'2024-08-16',6250.00,2700.00,8950.00,8950.00,0.00,'Paid'),
(127,15,7,'2024-09-16',6250.00,2700.00,8950.00,8950.00,0.00,'Paid'),
(128,15,8,'2024-10-16',6250.00,2700.00,8950.00,0.00,8950.00,'Pending'),
(129,15,9,'2024-11-16',6250.00,2700.00,8950.00,0.00,8950.00,'Pending'),
(130,15,10,'2024-12-16',6250.00,2700.00,8950.00,0.00,8950.00,'Pending'),
(131,16,1,'2024-03-18',4166.67,1000.00,5166.67,5166.67,0.00,'Paid'),
(132,16,2,'2024-04-18',4166.67,1000.00,5166.67,5166.67,0.00,'Paid'),
(133,16,3,'2024-05-18',4166.67,1000.00,5166.67,5166.67,0.00,'Paid'),
(134,16,4,'2024-06-18',4166.67,1000.00,5166.67,5166.67,0.00,'Paid'),
(135,16,5,'2024-07-18',4166.67,1000.00,5166.67,5166.67,0.00,'Paid'),
(136,16,6,'2024-08-18',4166.67,1000.00,5166.67,5166.67,0.00,'Paid'),
(137,16,7,'2024-09-18',4166.67,1000.00,5166.67,5166.67,0.00,'Paid'),
(138,16,8,'2024-10-18',4166.67,1000.00,5166.67,0.00,5166.67,'Pending'),
(139,17,1,'2024-03-22',2000.00,480.00,2480.00,2480.00,0.00,'Paid'),
(140,17,2,'2024-04-22',2000.00,480.00,2480.00,2480.00,0.00,'Paid'),
(141,17,3,'2024-05-22',2000.00,480.00,2480.00,2480.00,0.00,'Paid'),
(142,17,4,'2024-06-22',2000.00,480.00,2480.00,2480.00,0.00,'Paid'),
(143,17,5,'2024-07-22',2000.00,480.00,2480.00,0.00,2480.00,'Overdue'),
(144,17,6,'2024-08-22',2000.00,480.00,2480.00,0.00,2480.00,'Overdue'),
(145,18,1,'2024-03-25',8333.33,3600.00,11933.33,11933.33,0.00,'Paid'),
(146,18,2,'2024-04-25',8333.33,3600.00,11933.33,11933.33,0.00,'Paid'),
(147,18,3,'2024-05-25',8333.33,3600.00,11933.33,11933.33,0.00,'Paid'),
(148,18,4,'2024-06-25',8333.33,3600.00,11933.33,11933.33,0.00,'Paid'),
(149,18,5,'2024-07-25',8333.33,3600.00,11933.33,11933.33,0.00,'Paid'),
(150,18,6,'2024-08-25',8333.33,3600.00,11933.33,11933.33,0.00,'Paid'),
(151,18,7,'2024-09-25',8333.33,3600.00,11933.33,11933.33,0.00,'Paid'),
(152,18,8,'2024-10-25',8333.33,3600.00,11933.33,5000.00,6933.33,'Overdue'),
(153,19,1,'2024-03-26',2500.00,600.00,3100.00,3100.00,0.00,'Paid'),
(154,19,2,'2024-04-26',2500.00,600.00,3100.00,3100.00,0.00,'Paid'),
(155,19,3,'2024-05-26',2500.00,600.00,3100.00,3100.00,0.00,'Paid'),
(156,19,4,'2024-06-26',2500.00,600.00,3100.00,3100.00,0.00,'Paid'),
(157,19,5,'2024-07-26',2500.00,600.00,3100.00,0.00,3100.00,'Overdue'),
(158,19,6,'2024-08-26',2500.00,600.00,3100.00,0.00,3100.00,'Overdue'),
(159,20,1,'2024-04-01',5000.00,1200.00,6200.00,6200.00,0.00,'Paid'),
(160,20,2,'2024-05-01',5000.00,1200.00,6200.00,6200.00,0.00,'Paid'),
(161,20,3,'2024-06-01',5000.00,1200.00,6200.00,6200.00,0.00,'Paid'),
(162,20,4,'2024-07-01',5000.00,1200.00,6200.00,6200.00,0.00,'Paid'),
(163,20,5,'2024-08-01',5000.00,1200.00,6200.00,6200.00,0.00,'Paid'),
(164,20,6,'2024-09-01',5000.00,1200.00,6200.00,6200.00,0.00,'Paid'),
(165,20,7,'2024-10-01',5000.00,1200.00,6200.00,0.00,6200.00,'Pending'),
(166,21,1,'2024-04-02',2083.33,520.84,2604.17,2604.17,0.00,'Paid'),
(167,21,2,'2024-05-02',2083.33,520.84,2604.17,2604.17,0.00,'Paid'),
(168,21,3,'2024-06-02',2083.33,520.84,2604.17,2604.17,0.00,'Paid'),
(169,21,4,'2024-07-02',2083.33,520.84,2604.17,2604.17,0.00,'Paid'),
(170,21,5,'2024-08-02',2083.33,520.84,2604.17,2604.17,0.00,'Paid'),
(171,21,6,'2024-09-02',2083.33,520.84,2604.17,2604.17,0.00,'Paid'),
(172,21,7,'2024-10-02',2083.33,520.84,2604.17,0.00,2604.17,'Pending'),
(173,22,1,'2024-04-05',5000.00,900.00,5900.00,5900.00,0.00,'Paid'),
(174,22,2,'2024-05-05',5000.00,900.00,5900.00,5900.00,0.00,'Paid'),
(175,22,3,'2024-06-05',5000.00,900.00,5900.00,5900.00,0.00,'Paid'),
(176,22,4,'2024-07-05',5000.00,900.00,5900.00,0.00,5900.00,'Overdue'),
(177,23,1,'2024-04-08',2500.00,600.00,3100.00,3100.00,0.00,'Paid'),
(178,23,2,'2024-05-08',2500.00,600.00,3100.00,3100.00,0.00,'Paid'),
(179,23,3,'2024-06-08',2500.00,600.00,3100.00,3100.00,0.00,'Paid'),
(180,23,4,'2024-07-08',2500.00,600.00,3100.00,0.00,3100.00,'Overdue'),
(181,24,1,'2024-04-12',5833.33,1050.00,6883.33,6883.33,0.00,'Paid'),
(182,24,2,'2024-05-12',5833.33,1050.00,6883.33,6883.33,0.00,'Paid'),
(183,24,3,'2024-06-12',5833.33,1050.00,6883.33,6883.33,0.00,'Paid'),
(184,24,4,'2024-07-12',5833.33,1050.00,6883.33,0.00,6883.33,'Overdue'),
(185,25,1,'2024-04-15',4166.67,1800.00,5966.67,5966.67,0.00,'Paid'),
(186,25,2,'2024-05-15',4166.67,1800.00,5966.67,5966.67,0.00,'Paid'),
(187,25,3,'2024-06-15',4166.67,1800.00,5966.67,5966.67,0.00,'Paid'),
(188,25,4,'2024-07-15',4166.67,1800.00,5966.67,5966.67,0.00,'Paid'),
(189,25,5,'2024-08-15',4166.67,1800.00,5966.67,5966.67,0.00,'Paid'),
(190,25,6,'2024-09-15',4166.67,1800.00,5966.67,5966.67,0.00,'Paid'),
(191,26,1,'2024-04-16',1666.67,300.00,1966.67,1966.67,0.00,'Paid'),
(192,26,2,'2024-05-16',1666.67,300.00,1966.67,1966.67,0.00,'Paid'),
(193,26,3,'2024-06-16',1666.67,300.00,1966.67,1966.67,0.00,'Paid'),
(194,26,4,'2024-07-16',1666.67,300.00,1966.67,0.00,1966.67,'Overdue'),
(195,27,1,'2024-04-18',1666.67,400.00,2066.67,2066.67,0.00,'Paid'),
(196,27,2,'2024-05-18',1666.67,400.00,2066.67,2066.67,0.00,'Paid'),
(197,27,3,'2024-06-18',1666.67,400.00,2066.67,2066.67,0.00,'Paid'),
(198,27,4,'2024-07-18',1666.67,400.00,2066.67,0.00,2066.67,'Overdue'),
(199,28,1,'2024-04-22',3333.33,833.34,4166.67,4166.67,0.00,'Paid'),
(200,28,2,'2024-05-22',3333.33,833.34,4166.67,4166.67,0.00,'Paid'),
(201,28,3,'2024-06-22',3333.33,833.34,4166.67,4166.67,0.00,'Paid'),
(202,28,4,'2024-07-22',3333.33,833.34,4166.67,4166.67,0.00,'Paid'),
(203,28,5,'2024-08-22',3333.33,833.34,4166.67,4166.67,0.00,'Paid'),
(204,29,1,'2024-04-25',2000.00,480.00,2480.00,2480.00,0.00,'Paid'),
(205,29,2,'2024-05-25',2000.00,480.00,2480.00,2480.00,0.00,'Paid'),
(206,29,3,'2024-06-25',2000.00,480.00,2480.00,1380.00,2480.00,'Partially Paid'),
(207,30,1,'2024-04-28',2083.33,500.00,2583.33,2583.33,0.00,'Paid'),
(208,30,2,'2024-05-28',2083.33,500.00,2583.33,2583.33,0.00,'Paid'),
(209,30,3,'2024-06-28',2083.33,500.00,2583.33,2583.33,0.00,'Paid'),
(210,30,4,'2024-07-28',2083.33,500.00,2583.33,2583.33,0.00,'Paid'),
(211,61,1,'2026-12-28',8333.33,166.67,8500.00,0.00,8500.00,'Pending'),
(212,61,2,'2027-01-28',8333.33,166.67,8500.00,0.00,8500.00,'Pending'),
(213,61,3,'2027-02-28',8333.33,166.67,8500.00,0.00,8500.00,'Pending'),
(214,61,4,'2027-03-28',8333.33,166.67,8500.00,0.00,8500.00,'Pending'),
(215,61,5,'2027-04-28',8333.33,166.67,8500.00,0.00,8500.00,'Pending'),
(216,61,6,'2027-05-28',8333.33,166.67,8500.00,0.00,8500.00,'Pending'),
(217,62,1,'2026-12-28',11666.67,175.00,11841.67,0.00,11841.67,'Pending'),
(218,62,2,'2027-01-28',11666.67,175.00,11841.67,0.00,11841.67,'Pending'),
(219,62,3,'2027-02-28',11666.67,175.00,11841.67,0.00,11841.67,'Pending'),
(220,62,4,'2027-03-28',11666.67,175.00,11841.67,0.00,11841.67,'Pending'),
(221,62,5,'2027-04-28',11666.67,175.00,11841.67,0.00,11841.67,'Pending'),
(222,62,6,'2027-05-28',11666.67,175.00,11841.67,0.00,11841.67,'Pending'),
(223,31,1,'2024-05-01',4166.67,1000.00,5166.67,0.00,5166.67,'Pending'),
(224,32,1,'2024-05-01',3333.33,600.00,3933.33,0.00,3933.33,'Pending'),
(225,33,1,'2024-05-02',1666.67,400.00,2066.67,0.00,2066.67,'Pending'),
(226,34,1,'2024-05-05',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(227,35,1,'2024-05-06',2083.33,520.83,2604.17,0.00,2604.17,'Pending'),
(228,36,1,'2024-05-08',2500.00,450.00,2950.00,0.00,2950.00,'Pending'),
(229,37,1,'2024-05-10',1666.67,416.67,2083.33,0.00,2083.33,'Pending'),
(230,38,1,'2024-05-11',6666.67,1600.00,8266.67,0.00,8266.67,'Pending'),
(231,39,1,'2024-05-12',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(232,40,1,'2024-05-15',5000.00,900.00,5900.00,0.00,5900.00,'Pending'),
(233,41,1,'2024-05-16',3333.33,800.00,4133.33,0.00,4133.33,'Pending'),
(234,42,1,'2024-05-18',1666.67,300.00,1966.67,0.00,1966.67,'Pending'),
(235,43,1,'2024-05-20',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(236,44,1,'2024-05-22',3333.33,800.00,4133.33,0.00,4133.33,'Pending'),
(237,45,1,'2024-05-23',6250.00,2700.00,8950.00,0.00,8950.00,'Pending'),
(238,46,1,'2024-05-25',4166.67,1000.00,5166.67,0.00,5166.67,'Pending'),
(239,47,1,'2024-05-26',2000.00,480.00,2480.00,0.00,2480.00,'Pending'),
(240,48,1,'2024-05-28',8333.33,3600.00,11933.33,0.00,11933.33,'Pending'),
(241,49,1,'2024-05-29',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(242,50,1,'2024-06-01',5000.00,1200.00,6200.00,0.00,6200.00,'Pending'),
(243,51,1,'2024-06-02',2083.33,520.83,2604.17,0.00,2604.17,'Pending'),
(244,52,1,'2024-06-04',5000.00,900.00,5900.00,0.00,5900.00,'Pending'),
(245,53,1,'2024-06-05',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(246,54,1,'2024-06-06',5833.33,1050.00,6883.33,0.00,6883.33,'Pending'),
(247,55,1,'2024-06-08',4166.67,1800.00,5966.67,0.00,5966.67,'Pending'),
(248,56,1,'2024-06-09',1666.67,300.00,1966.67,0.00,1966.67,'Pending'),
(249,57,1,'2024-06-11',1666.67,400.00,2066.67,0.00,2066.67,'Pending'),
(250,58,1,'2024-06-12',3333.33,833.33,4166.67,0.00,4166.67,'Pending'),
(251,59,1,'2024-06-14',2000.00,480.00,2480.00,0.00,2480.00,'Pending'),
(252,60,1,'2024-06-15',2083.33,500.00,2583.33,0.00,2583.33,'Pending'),
(253,31,2,'2024-06-01',4166.67,1000.00,5166.67,0.00,5166.67,'Pending'),
(254,32,2,'2024-06-01',3333.33,600.00,3933.33,0.00,3933.33,'Pending'),
(255,33,2,'2024-06-02',1666.67,400.00,2066.67,0.00,2066.67,'Pending'),
(256,34,2,'2024-06-05',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(257,35,2,'2024-06-06',2083.33,520.83,2604.17,0.00,2604.17,'Pending'),
(258,36,2,'2024-06-08',2500.00,450.00,2950.00,0.00,2950.00,'Pending'),
(259,37,2,'2024-06-10',1666.67,416.67,2083.33,0.00,2083.33,'Pending'),
(260,38,2,'2024-06-11',6666.67,1600.00,8266.67,0.00,8266.67,'Pending'),
(261,39,2,'2024-06-12',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(262,40,2,'2024-06-15',5000.00,900.00,5900.00,0.00,5900.00,'Pending'),
(263,41,2,'2024-06-16',3333.33,800.00,4133.33,0.00,4133.33,'Pending'),
(264,42,2,'2024-06-18',1666.67,300.00,1966.67,0.00,1966.67,'Pending'),
(265,43,2,'2024-06-20',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(266,44,2,'2024-06-22',3333.33,800.00,4133.33,0.00,4133.33,'Pending'),
(267,45,2,'2024-06-23',6250.00,2700.00,8950.00,0.00,8950.00,'Pending'),
(268,46,2,'2024-06-25',4166.67,1000.00,5166.67,0.00,5166.67,'Pending'),
(269,47,2,'2024-06-26',2000.00,480.00,2480.00,0.00,2480.00,'Pending'),
(270,48,2,'2024-06-28',8333.33,3600.00,11933.33,0.00,11933.33,'Pending'),
(271,49,2,'2024-06-29',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(272,50,2,'2024-07-01',5000.00,1200.00,6200.00,0.00,6200.00,'Pending'),
(273,51,2,'2024-07-02',2083.33,520.83,2604.17,0.00,2604.17,'Pending'),
(274,52,2,'2024-07-04',5000.00,900.00,5900.00,0.00,5900.00,'Pending'),
(275,53,2,'2024-07-05',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(276,54,2,'2024-07-06',5833.33,1050.00,6883.33,0.00,6883.33,'Pending'),
(277,55,2,'2024-07-08',4166.67,1800.00,5966.67,0.00,5966.67,'Pending'),
(278,56,2,'2024-07-09',1666.67,300.00,1966.67,0.00,1966.67,'Pending'),
(279,57,2,'2024-07-11',1666.67,400.00,2066.67,0.00,2066.67,'Pending'),
(280,58,2,'2024-07-12',3333.33,833.33,4166.67,0.00,4166.67,'Pending'),
(281,59,2,'2024-07-14',2000.00,480.00,2480.00,0.00,2480.00,'Pending'),
(282,60,2,'2024-07-15',2083.33,500.00,2583.33,0.00,2583.33,'Pending'),
(283,31,3,'2024-07-01',4166.67,1000.00,5166.67,0.00,5166.67,'Pending'),
(284,32,3,'2024-07-01',3333.33,600.00,3933.33,0.00,3933.33,'Pending'),
(285,33,3,'2024-07-02',1666.67,400.00,2066.67,0.00,2066.67,'Pending'),
(286,34,3,'2024-07-05',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(287,35,3,'2024-07-06',2083.33,520.83,2604.17,0.00,2604.17,'Pending'),
(288,36,3,'2024-07-08',2500.00,450.00,2950.00,0.00,2950.00,'Pending'),
(289,37,3,'2024-07-10',1666.67,416.67,2083.33,0.00,2083.33,'Pending'),
(290,38,3,'2024-07-11',6666.67,1600.00,8266.67,0.00,8266.67,'Pending'),
(291,39,3,'2024-07-12',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(292,40,3,'2024-07-15',5000.00,900.00,5900.00,0.00,5900.00,'Pending'),
(293,41,3,'2024-07-16',3333.33,800.00,4133.33,0.00,4133.33,'Pending'),
(294,42,3,'2024-07-18',1666.67,300.00,1966.67,0.00,1966.67,'Pending'),
(295,43,3,'2024-07-20',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(296,44,3,'2024-07-22',3333.33,800.00,4133.33,0.00,4133.33,'Pending'),
(297,45,3,'2024-07-23',6250.00,2700.00,8950.00,0.00,8950.00,'Pending'),
(298,46,3,'2024-07-25',4166.67,1000.00,5166.67,0.00,5166.67,'Pending'),
(299,47,3,'2024-07-26',2000.00,480.00,2480.00,0.00,2480.00,'Pending'),
(300,48,3,'2024-07-28',8333.33,3600.00,11933.33,0.00,11933.33,'Pending'),
(301,49,3,'2024-07-29',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(302,50,3,'2024-08-01',5000.00,1200.00,6200.00,0.00,6200.00,'Pending'),
(303,51,3,'2024-08-02',2083.33,520.83,2604.17,0.00,2604.17,'Pending'),
(304,52,3,'2024-08-04',5000.00,900.00,5900.00,0.00,5900.00,'Pending'),
(305,53,3,'2024-08-05',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(306,54,3,'2024-08-06',5833.33,1050.00,6883.33,0.00,6883.33,'Pending'),
(307,55,3,'2024-08-08',4166.67,1800.00,5966.67,0.00,5966.67,'Pending'),
(308,56,3,'2024-08-09',1666.67,300.00,1966.67,0.00,1966.67,'Pending'),
(309,57,3,'2024-08-11',1666.67,400.00,2066.67,0.00,2066.67,'Pending'),
(310,58,3,'2024-08-12',3333.33,833.33,4166.67,0.00,4166.67,'Pending'),
(311,59,3,'2024-08-14',2000.00,480.00,2480.00,0.00,2480.00,'Pending'),
(312,60,3,'2024-08-15',2083.33,500.00,2583.33,0.00,2583.33,'Pending'),
(313,31,4,'2024-08-01',4166.67,1000.00,5166.67,0.00,5166.67,'Pending'),
(314,32,4,'2024-08-01',3333.33,600.00,3933.33,0.00,3933.33,'Pending'),
(315,33,4,'2024-08-02',1666.67,400.00,2066.67,0.00,2066.67,'Pending'),
(316,34,4,'2024-08-05',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(317,35,4,'2024-08-06',2083.33,520.83,2604.17,0.00,2604.17,'Pending'),
(318,36,4,'2024-08-08',2500.00,450.00,2950.00,0.00,2950.00,'Pending'),
(319,37,4,'2024-08-10',1666.67,416.67,2083.33,0.00,2083.33,'Pending'),
(320,38,4,'2024-08-11',6666.67,1600.00,8266.67,0.00,8266.67,'Pending'),
(321,39,4,'2024-08-12',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(322,40,4,'2024-08-15',5000.00,900.00,5900.00,0.00,5900.00,'Pending'),
(323,41,4,'2024-08-16',3333.33,800.00,4133.33,0.00,4133.33,'Pending'),
(324,42,4,'2024-08-18',1666.67,300.00,1966.67,0.00,1966.67,'Pending'),
(325,43,4,'2024-08-20',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(326,44,4,'2024-08-22',3333.33,800.00,4133.33,0.00,4133.33,'Pending'),
(327,45,4,'2024-08-23',6250.00,2700.00,8950.00,0.00,8950.00,'Pending'),
(328,46,4,'2024-08-25',4166.67,1000.00,5166.67,0.00,5166.67,'Pending'),
(329,47,4,'2024-08-26',2000.00,480.00,2480.00,0.00,2480.00,'Pending'),
(330,48,4,'2024-08-28',8333.33,3600.00,11933.33,0.00,11933.33,'Pending'),
(331,49,4,'2024-08-29',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(332,50,4,'2024-09-01',5000.00,1200.00,6200.00,0.00,6200.00,'Pending'),
(333,51,4,'2024-09-02',2083.33,520.83,2604.17,0.00,2604.17,'Pending'),
(334,52,4,'2024-09-04',5000.00,900.00,5900.00,0.00,5900.00,'Pending'),
(335,53,4,'2024-09-05',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(336,54,4,'2024-09-06',5833.33,1050.00,6883.33,0.00,6883.33,'Pending'),
(337,55,4,'2024-09-08',4166.67,1800.00,5966.67,0.00,5966.67,'Pending'),
(338,56,4,'2024-09-09',1666.67,300.00,1966.67,0.00,1966.67,'Pending'),
(339,57,4,'2024-09-11',1666.67,400.00,2066.67,0.00,2066.67,'Pending'),
(340,58,4,'2024-09-12',3333.33,833.33,4166.67,0.00,4166.67,'Pending'),
(341,59,4,'2024-09-14',2000.00,480.00,2480.00,0.00,2480.00,'Pending'),
(342,60,4,'2024-09-15',2083.33,500.00,2583.33,0.00,2583.33,'Pending'),
(343,31,5,'2024-09-01',4166.67,1000.00,5166.67,0.00,5166.67,'Pending'),
(344,32,5,'2024-09-01',3333.33,600.00,3933.33,0.00,3933.33,'Pending'),
(345,33,5,'2024-09-02',1666.67,400.00,2066.67,0.00,2066.67,'Pending'),
(346,34,5,'2024-09-05',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(347,35,5,'2024-09-06',2083.33,520.83,2604.17,0.00,2604.17,'Pending'),
(348,36,5,'2024-09-08',2500.00,450.00,2950.00,0.00,2950.00,'Pending'),
(349,37,5,'2024-09-10',1666.67,416.67,2083.33,0.00,2083.33,'Pending'),
(350,38,5,'2024-09-11',6666.67,1600.00,8266.67,0.00,8266.67,'Pending'),
(351,39,5,'2024-09-12',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(352,40,5,'2024-09-15',5000.00,900.00,5900.00,0.00,5900.00,'Pending'),
(353,41,5,'2024-09-16',3333.33,800.00,4133.33,0.00,4133.33,'Pending'),
(354,42,5,'2024-09-18',1666.67,300.00,1966.67,0.00,1966.67,'Pending'),
(355,43,5,'2024-09-20',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(356,44,5,'2024-09-22',3333.33,800.00,4133.33,0.00,4133.33,'Pending'),
(357,45,5,'2024-09-23',6250.00,2700.00,8950.00,0.00,8950.00,'Pending'),
(358,46,5,'2024-09-25',4166.67,1000.00,5166.67,0.00,5166.67,'Pending'),
(359,47,5,'2024-09-26',2000.00,480.00,2480.00,0.00,2480.00,'Pending'),
(360,48,5,'2024-09-28',8333.33,3600.00,11933.33,0.00,11933.33,'Pending'),
(361,49,5,'2024-09-29',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(362,50,5,'2024-10-01',5000.00,1200.00,6200.00,0.00,6200.00,'Pending'),
(363,51,5,'2024-10-02',2083.33,520.83,2604.17,0.00,2604.17,'Pending'),
(364,52,5,'2024-10-04',5000.00,900.00,5900.00,0.00,5900.00,'Pending'),
(365,53,5,'2024-10-05',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(366,54,5,'2024-10-06',5833.33,1050.00,6883.33,0.00,6883.33,'Pending'),
(367,55,5,'2024-10-08',4166.67,1800.00,5966.67,0.00,5966.67,'Pending'),
(368,56,5,'2024-10-09',1666.67,300.00,1966.67,0.00,1966.67,'Pending'),
(369,57,5,'2024-10-11',1666.67,400.00,2066.67,0.00,2066.67,'Pending'),
(370,58,5,'2024-10-12',3333.33,833.33,4166.67,0.00,4166.67,'Pending'),
(371,59,5,'2024-10-14',2000.00,480.00,2480.00,0.00,2480.00,'Pending'),
(372,60,5,'2024-10-15',2083.33,500.00,2583.33,0.00,2583.33,'Pending'),
(373,31,6,'2024-10-01',4166.67,1000.00,5166.67,0.00,5166.67,'Pending'),
(374,32,6,'2024-10-01',3333.33,600.00,3933.33,0.00,3933.33,'Pending'),
(375,33,6,'2024-10-02',1666.67,400.00,2066.67,0.00,2066.67,'Pending'),
(376,34,6,'2024-10-05',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(377,35,6,'2024-10-06',2083.33,520.83,2604.17,0.00,2604.17,'Pending'),
(378,36,6,'2024-10-08',2500.00,450.00,2950.00,0.00,2950.00,'Pending'),
(379,37,6,'2024-10-10',1666.67,416.67,2083.33,0.00,2083.33,'Pending'),
(380,38,6,'2024-10-11',6666.67,1600.00,8266.67,0.00,8266.67,'Pending'),
(381,39,6,'2024-10-12',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(382,40,6,'2024-10-15',5000.00,900.00,5900.00,0.00,5900.00,'Pending'),
(383,41,6,'2024-10-16',3333.33,800.00,4133.33,0.00,4133.33,'Pending'),
(384,42,6,'2024-10-18',1666.67,300.00,1966.67,0.00,1966.67,'Pending'),
(385,43,6,'2024-10-20',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(386,44,6,'2024-10-22',3333.33,800.00,4133.33,0.00,4133.33,'Pending'),
(387,45,6,'2024-10-23',6250.00,2700.00,8950.00,0.00,8950.00,'Pending'),
(388,46,6,'2024-10-25',4166.67,1000.00,5166.67,0.00,5166.67,'Pending'),
(389,47,6,'2024-10-26',2000.00,480.00,2480.00,0.00,2480.00,'Pending'),
(390,48,6,'2024-10-28',8333.33,3600.00,11933.33,0.00,11933.33,'Pending'),
(391,49,6,'2024-10-29',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(392,50,6,'2024-11-01',5000.00,1200.00,6200.00,0.00,6200.00,'Pending'),
(393,51,6,'2024-11-02',2083.33,520.83,2604.17,0.00,2604.17,'Pending'),
(394,52,6,'2024-11-04',5000.00,900.00,5900.00,0.00,5900.00,'Pending'),
(395,53,6,'2024-11-05',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(396,54,6,'2024-11-06',5833.33,1050.00,6883.33,0.00,6883.33,'Pending'),
(397,55,6,'2024-11-08',4166.67,1800.00,5966.67,0.00,5966.67,'Pending'),
(398,56,6,'2024-11-09',1666.67,300.00,1966.67,0.00,1966.67,'Pending'),
(399,57,6,'2024-11-11',1666.67,400.00,2066.67,0.00,2066.67,'Pending'),
(400,58,6,'2024-11-12',3333.33,833.33,4166.67,0.00,4166.67,'Pending'),
(401,59,6,'2024-11-14',2000.00,480.00,2480.00,0.00,2480.00,'Pending'),
(402,60,6,'2024-11-15',2083.33,500.00,2583.33,0.00,2583.33,'Pending'),
(403,31,7,'2024-11-01',4166.67,1000.00,5166.67,0.00,5166.67,'Pending'),
(404,34,7,'2024-11-05',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(405,35,7,'2024-11-06',2083.33,520.83,2604.17,0.00,2604.17,'Pending'),
(406,37,7,'2024-11-10',1666.67,416.67,2083.33,0.00,2083.33,'Pending'),
(407,38,7,'2024-11-11',6666.67,1600.00,8266.67,0.00,8266.67,'Pending'),
(408,44,7,'2024-11-22',3333.33,800.00,4133.33,0.00,4133.33,'Pending'),
(409,45,7,'2024-11-23',6250.00,2700.00,8950.00,0.00,8950.00,'Pending'),
(410,46,7,'2024-11-25',4166.67,1000.00,5166.67,0.00,5166.67,'Pending'),
(411,48,7,'2024-11-28',8333.33,3600.00,11933.33,0.00,11933.33,'Pending'),
(412,50,7,'2024-12-01',5000.00,1200.00,6200.00,0.00,6200.00,'Pending'),
(413,51,7,'2024-12-02',2083.33,520.83,2604.17,0.00,2604.17,'Pending'),
(414,55,7,'2024-12-08',4166.67,1800.00,5966.67,0.00,5966.67,'Pending'),
(415,58,7,'2024-12-12',3333.33,833.33,4166.67,0.00,4166.67,'Pending'),
(416,60,7,'2024-12-15',2083.33,500.00,2583.33,0.00,2583.33,'Pending'),
(417,31,8,'2024-12-01',4166.67,1000.00,5166.67,0.00,5166.67,'Pending'),
(418,34,8,'2024-12-05',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(419,35,8,'2024-12-06',2083.33,520.83,2604.17,0.00,2604.17,'Pending'),
(420,37,8,'2024-12-10',1666.67,416.67,2083.33,0.00,2083.33,'Pending'),
(421,38,8,'2024-12-11',6666.67,1600.00,8266.67,0.00,8266.67,'Pending'),
(422,44,8,'2024-12-22',3333.33,800.00,4133.33,0.00,4133.33,'Pending'),
(423,45,8,'2024-12-23',6250.00,2700.00,8950.00,0.00,8950.00,'Pending'),
(424,46,8,'2024-12-25',4166.67,1000.00,5166.67,0.00,5166.67,'Pending'),
(425,48,8,'2024-12-28',8333.33,3600.00,11933.33,0.00,11933.33,'Pending'),
(426,50,8,'2025-01-01',5000.00,1200.00,6200.00,0.00,6200.00,'Pending'),
(427,51,8,'2025-01-02',2083.33,520.83,2604.17,0.00,2604.17,'Pending'),
(428,55,8,'2025-01-08',4166.67,1800.00,5966.67,0.00,5966.67,'Pending'),
(429,58,8,'2025-01-12',3333.33,833.33,4166.67,0.00,4166.67,'Pending'),
(430,60,8,'2025-01-15',2083.33,500.00,2583.33,0.00,2583.33,'Pending'),
(431,31,9,'2025-01-01',4166.67,1000.00,5166.67,0.00,5166.67,'Pending'),
(432,34,9,'2025-01-05',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(433,35,9,'2025-01-06',2083.33,520.83,2604.17,0.00,2604.17,'Pending'),
(434,37,9,'2025-01-10',1666.67,416.67,2083.33,0.00,2083.33,'Pending'),
(435,38,9,'2025-01-11',6666.67,1600.00,8266.67,0.00,8266.67,'Pending'),
(436,44,9,'2025-01-22',3333.33,800.00,4133.33,0.00,4133.33,'Pending'),
(437,45,9,'2025-01-23',6250.00,2700.00,8950.00,0.00,8950.00,'Pending'),
(438,46,9,'2025-01-25',4166.67,1000.00,5166.67,0.00,5166.67,'Pending'),
(439,48,9,'2025-01-28',8333.33,3600.00,11933.33,0.00,11933.33,'Pending'),
(440,50,9,'2025-02-01',5000.00,1200.00,6200.00,0.00,6200.00,'Pending'),
(441,51,9,'2025-02-02',2083.33,520.83,2604.17,0.00,2604.17,'Pending'),
(442,55,9,'2025-02-08',4166.67,1800.00,5966.67,0.00,5966.67,'Pending'),
(443,58,9,'2025-02-12',3333.33,833.33,4166.67,0.00,4166.67,'Pending'),
(444,60,9,'2025-02-15',2083.33,500.00,2583.33,0.00,2583.33,'Pending'),
(445,31,10,'2025-02-01',4166.67,1000.00,5166.67,0.00,5166.67,'Pending'),
(446,34,10,'2025-02-05',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(447,35,10,'2025-02-06',2083.33,520.83,2604.17,0.00,2604.17,'Pending'),
(448,37,10,'2025-02-10',1666.67,416.67,2083.33,0.00,2083.33,'Pending'),
(449,38,10,'2025-02-11',6666.67,1600.00,8266.67,0.00,8266.67,'Pending'),
(450,44,10,'2025-02-22',3333.33,800.00,4133.33,0.00,4133.33,'Pending'),
(451,45,10,'2025-02-23',6250.00,2700.00,8950.00,0.00,8950.00,'Pending'),
(452,46,10,'2025-02-25',4166.67,1000.00,5166.67,0.00,5166.67,'Pending'),
(453,48,10,'2025-02-28',8333.33,3600.00,11933.33,0.00,11933.33,'Pending'),
(454,50,10,'2025-03-01',5000.00,1200.00,6200.00,0.00,6200.00,'Pending'),
(455,51,10,'2025-03-02',2083.33,520.83,2604.17,0.00,2604.17,'Pending'),
(456,55,10,'2025-03-08',4166.67,1800.00,5966.67,0.00,5966.67,'Pending'),
(457,58,10,'2025-03-12',3333.33,833.33,4166.67,0.00,4166.67,'Pending'),
(458,60,10,'2025-03-15',2083.33,500.00,2583.33,0.00,2583.33,'Pending'),
(459,31,11,'2025-03-01',4166.67,1000.00,5166.67,0.00,5166.67,'Pending'),
(460,34,11,'2025-03-05',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(461,35,11,'2025-03-06',2083.33,520.83,2604.17,0.00,2604.17,'Pending'),
(462,37,11,'2025-03-10',1666.67,416.67,2083.33,0.00,2083.33,'Pending'),
(463,38,11,'2025-03-11',6666.67,1600.00,8266.67,0.00,8266.67,'Pending'),
(464,44,11,'2025-03-22',3333.33,800.00,4133.33,0.00,4133.33,'Pending'),
(465,45,11,'2025-03-23',6250.00,2700.00,8950.00,0.00,8950.00,'Pending'),
(466,46,11,'2025-03-25',4166.67,1000.00,5166.67,0.00,5166.67,'Pending'),
(467,48,11,'2025-03-28',8333.33,3600.00,11933.33,0.00,11933.33,'Pending'),
(468,50,11,'2025-04-01',5000.00,1200.00,6200.00,0.00,6200.00,'Pending'),
(469,51,11,'2025-04-02',2083.33,520.83,2604.17,0.00,2604.17,'Pending'),
(470,55,11,'2025-04-08',4166.67,1800.00,5966.67,0.00,5966.67,'Pending'),
(471,58,11,'2025-04-12',3333.33,833.33,4166.67,0.00,4166.67,'Pending'),
(472,60,11,'2025-04-15',2083.33,500.00,2583.33,0.00,2583.33,'Pending'),
(473,31,12,'2025-04-01',4166.67,1000.00,5166.67,0.00,5166.67,'Pending'),
(474,34,12,'2025-04-05',2500.00,600.00,3100.00,0.00,3100.00,'Pending'),
(475,35,12,'2025-04-06',2083.33,520.83,2604.17,0.00,2604.17,'Pending'),
(476,37,12,'2025-04-10',1666.67,416.67,2083.33,0.00,2083.33,'Pending'),
(477,38,12,'2025-04-11',6666.67,1600.00,8266.67,0.00,8266.67,'Pending'),
(478,44,12,'2025-04-22',3333.33,800.00,4133.33,0.00,4133.33,'Pending'),
(479,45,12,'2025-04-23',6250.00,2700.00,8950.00,0.00,8950.00,'Pending'),
(480,46,12,'2025-04-25',4166.67,1000.00,5166.67,0.00,5166.67,'Pending'),
(481,48,12,'2025-04-28',8333.33,3600.00,11933.33,0.00,11933.33,'Pending'),
(482,50,12,'2025-05-01',5000.00,1200.00,6200.00,0.00,6200.00,'Pending'),
(483,51,12,'2025-05-02',2083.33,520.83,2604.17,0.00,2604.17,'Pending'),
(484,55,12,'2025-05-08',4166.67,1800.00,5966.67,0.00,5966.67,'Pending'),
(485,58,12,'2025-05-12',3333.33,833.33,4166.67,0.00,4166.67,'Pending'),
(486,60,12,'2025-05-15',2083.33,500.00,2583.33,0.00,2583.33,'Pending'),
(487,45,13,'2025-05-23',6250.00,2700.00,8950.00,0.00,8950.00,'Pending'),
(488,48,13,'2025-05-28',8333.33,3600.00,11933.33,0.00,11933.33,'Pending'),
(489,55,13,'2025-06-08',4166.67,1800.00,5966.67,0.00,5966.67,'Pending'),
(490,45,14,'2025-06-23',6250.00,2700.00,8950.00,0.00,8950.00,'Pending'),
(491,48,14,'2025-06-28',8333.33,3600.00,11933.33,0.00,11933.33,'Pending'),
(492,55,14,'2025-07-08',4166.67,1800.00,5966.67,0.00,5966.67,'Pending'),
(493,45,15,'2025-07-23',6250.00,2700.00,8950.00,0.00,8950.00,'Pending'),
(494,48,15,'2025-07-28',8333.33,3600.00,11933.33,0.00,11933.33,'Pending'),
(495,55,15,'2025-08-08',4166.67,1800.00,5966.67,0.00,5966.67,'Pending'),
(496,45,16,'2025-08-23',6250.00,2700.00,8950.00,0.00,8950.00,'Pending'),
(497,48,16,'2025-08-28',8333.33,3600.00,11933.33,0.00,11933.33,'Pending'),
(498,55,16,'2025-09-08',4166.67,1800.00,5966.67,0.00,5966.67,'Pending'),
(499,45,17,'2025-09-23',6250.00,2700.00,8950.00,0.00,8950.00,'Pending'),
(500,48,17,'2025-09-28',8333.33,3600.00,11933.33,0.00,11933.33,'Pending'),
(501,55,17,'2025-10-08',4166.67,1800.00,5966.67,0.00,5966.67,'Pending'),
(502,45,18,'2025-10-23',6250.00,2700.00,8950.00,0.00,8950.00,'Pending'),
(503,48,18,'2025-10-28',8333.33,3600.00,11933.33,0.00,11933.33,'Pending'),
(504,55,18,'2025-11-08',4166.67,1800.00,5966.67,0.00,5966.67,'Pending'),
(505,45,19,'2025-11-23',6250.00,2700.00,8950.00,0.00,8950.00,'Pending'),
(506,48,19,'2025-11-28',8333.33,3600.00,11933.33,0.00,11933.33,'Pending'),
(507,55,19,'2025-12-08',4166.67,1800.00,5966.67,0.00,5966.67,'Pending'),
(508,45,20,'2025-12-23',6250.00,2700.00,8950.00,0.00,8950.00,'Pending'),
(509,48,20,'2025-12-28',8333.33,3600.00,11933.33,0.00,11933.33,'Pending'),
(510,55,20,'2026-01-08',4166.67,1800.00,5966.67,0.00,5966.67,'Pending'),
(511,45,21,'2026-01-23',6250.00,2700.00,8950.00,0.00,8950.00,'Pending'),
(512,48,21,'2026-01-28',8333.33,3600.00,11933.33,0.00,11933.33,'Pending'),
(513,55,21,'2026-02-08',4166.67,1800.00,5966.67,0.00,5966.67,'Pending'),
(514,45,22,'2026-02-23',6250.00,2700.00,8950.00,0.00,8950.00,'Pending'),
(515,48,22,'2026-02-28',8333.33,3600.00,11933.33,0.00,11933.33,'Pending'),
(516,55,22,'2026-03-08',4166.67,1800.00,5966.67,0.00,5966.67,'Pending'),
(517,45,23,'2026-03-23',6250.00,2700.00,8950.00,0.00,8950.00,'Pending'),
(518,48,23,'2026-03-28',8333.33,3600.00,11933.33,0.00,11933.33,'Pending'),
(519,55,23,'2026-04-08',4166.67,1800.00,5966.67,0.00,5966.67,'Pending'),
(520,45,24,'2026-04-23',6250.00,2700.00,8950.00,0.00,8950.00,'Pending'),
(521,48,24,'2026-04-28',8333.33,3600.00,11933.33,0.00,11933.33,'Pending'),
(522,55,24,'2026-05-08',4166.67,1800.00,5966.67,0.00,5966.67,'Pending');

/*Table structure for table `loans` */

DROP TABLE IF EXISTS `loans`;

CREATE TABLE `loans` (
  `loan_id` int(11) NOT NULL AUTO_INCREMENT,
  `loan_no` varchar(20) DEFAULT NULL,
  `application_id` int(11) DEFAULT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `release_date` date DEFAULT NULL,
  `principal_amount` decimal(12,2) DEFAULT NULL,
  `interest_rate` decimal(5,2) DEFAULT NULL,
  `term_months` int(11) DEFAULT NULL,
  `monthly_payment` decimal(12,2) DEFAULT NULL,
  `total_interest` decimal(12,2) DEFAULT NULL,
  `total_payable` decimal(12,2) DEFAULT NULL,
  `loan_status` enum('Active','Completed','Defaulted','Cancelled') DEFAULT NULL,
  `outstanding_balance` decimal(12,2) DEFAULT NULL,
  PRIMARY KEY (`loan_id`),
  UNIQUE KEY `loan_no` (`loan_no`),
  UNIQUE KEY `application_id` (`application_id`),
  KEY `fk_loan_customer` (`customer_id`),
  KEY `fk_loan_product` (`product_id`),
  CONSTRAINT `fk_loan_application` FOREIGN KEY (`application_id`) REFERENCES `loan_applications` (`application_id`),
  CONSTRAINT `fk_loan_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`),
  CONSTRAINT `fk_loan_product` FOREIGN KEY (`product_id`) REFERENCES `loan_products` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=65 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `loans` */

insert  into `loans`(`loan_id`,`loan_no`,`application_id`,`customer_id`,`product_id`,`release_date`,`principal_amount`,`interest_rate`,`term_months`,`monthly_payment`,`total_interest`,`total_payable`,`loan_status`,`outstanding_balance`) values 
(1,'LN-2024-001',1,1,4,'2024-01-15',50000.00,2.00,12,5166.67,12000.00,62000.00,'Active',25666.68),
(2,'LN-2024-002',2,2,1,'2024-01-15',20000.00,3.00,6,3933.33,3600.00,23600.00,'Active',3933.35),
(3,'LN-2024-003',3,3,3,'2024-01-16',10000.00,4.00,6,2066.67,2400.00,12400.00,'Completed',0.00),
(4,'LN-2024-004',4,4,4,'2024-01-18',30000.00,2.00,12,3100.00,7200.00,37200.00,'Active',12400.00),
(5,'LN-2024-005',5,5,2,'2024-01-20',25000.00,2.50,12,2604.17,6250.00,31250.00,'Active',10416.68),
(6,'LN-2024-006',6,6,1,'2024-01-22',15000.00,3.00,6,2950.00,2700.00,17700.00,'Completed',0.00),
(7,'LN-2024-007',7,7,2,'2024-01-25',20000.00,2.50,12,2083.33,5000.00,25000.00,'Active',8333.35),
(8,'LN-2024-008',8,8,4,'2024-01-26',80000.00,2.00,12,8266.67,19200.00,99200.00,'Active',33066.68),
(9,'LN-2024-009',9,9,3,'2024-01-28',15000.00,4.00,6,3100.00,3600.00,18600.00,'Completed',0.00),
(10,'LN-2024-010',10,10,1,'2024-02-01',30000.00,3.00,6,5900.00,5400.00,35400.00,'Active',11800.00),
(11,'LN-2024-011',11,11,3,'2024-02-05',20000.00,4.00,6,4133.33,4800.00,24800.00,'Active',8266.67),
(12,'LN-2024-012',12,12,1,'2024-02-08',10000.00,3.00,6,1966.67,1800.00,11800.00,'Active',3933.35),
(13,'LN-2024-013',13,13,3,'2024-02-12',15000.00,4.00,6,3100.00,3600.00,18600.00,'Active',6200.00),
(14,'LN-2024-014',14,14,4,'2024-02-15',40000.00,2.00,12,4133.33,9600.00,49600.00,'Active',20666.68),
(15,'LN-2024-015',15,15,5,'2024-02-16',150000.00,1.80,24,8950.00,64800.00,214800.00,'Active',151500.00),
(16,'LN-2024-016',16,16,4,'2024-02-18',50000.00,2.00,12,5166.67,12000.00,62000.00,'Active',25833.35),
(17,'LN-2024-017',17,17,3,'2024-02-22',12000.00,4.00,6,2480.00,2880.00,14880.00,'Active',4960.00),
(18,'LN-2024-018',18,18,5,'2024-02-25',200000.00,1.80,24,11933.33,86400.00,286400.00,'Active',197866.69),
(19,'LN-2024-019',19,19,3,'2024-02-26',15000.00,4.00,6,3100.00,3600.00,18600.00,'Active',15200.00),
(20,'LN-2024-020',20,20,4,'2024-03-01',60000.00,2.00,12,6200.00,14400.00,74400.00,'Active',37200.00),
(21,'LN-2024-021',21,21,2,'2024-03-02',25000.00,2.50,12,2604.17,6250.00,31250.00,'Active',15625.02),
(22,'LN-2024-022',22,22,1,'2024-03-05',30000.00,3.00,6,5900.00,5400.00,35400.00,'Active',17700.00),
(23,'LN-2024-023',23,23,3,'2024-03-08',15000.00,4.00,6,3100.00,3600.00,18600.00,'Active',9300.00),
(24,'LN-2024-024',24,24,1,'2024-03-12',35000.00,3.00,6,6883.33,6300.00,41300.00,'Active',20650.01),
(25,'LN-2024-025',25,25,5,'2024-03-15',100000.00,1.80,24,5966.67,43200.00,143200.00,'Active',107400.01),
(26,'LN-2024-026',26,26,1,'2024-03-16',10000.00,3.00,6,1966.67,1800.00,11800.00,'Active',5900.01),
(27,'LN-2024-027',27,27,3,'2024-03-18',10000.00,4.00,6,2066.67,2400.00,20400.00,'Active',1000.01),
(28,'LN-2024-028',28,28,2,'2024-03-22',40000.00,2.50,12,4166.67,10000.00,50000.00,'Active',29166.69),
(29,'LN-2024-029',29,29,3,'2024-03-25',12000.00,4.00,6,2480.00,2880.00,14880.00,'Active',9920.00),
(30,'LN-2024-030',30,30,4,'2024-03-28',25000.00,2.00,12,2583.33,6000.00,31000.00,'Active',20666.68),
(31,'LN-2024-031',41,33,4,'2024-04-01',50000.00,2.00,12,5166.67,12000.00,62000.00,'Active',25666.68),
(32,'LN-2024-032',42,34,1,'2024-04-01',20000.00,3.00,6,3933.33,3600.00,23600.00,'Active',3933.35),
(33,'LN-2024-033',43,35,3,'2024-04-02',10000.00,4.00,6,2066.67,2400.00,12400.00,'Completed',0.00),
(34,'LN-2024-034',44,36,4,'2024-04-05',30000.00,2.00,12,3100.00,7200.00,37200.00,'Active',12400.00),
(35,'LN-2024-035',45,37,2,'2024-04-06',25000.00,2.50,12,2604.17,6250.00,31250.00,'Active',10416.68),
(36,'LN-2024-036',46,38,1,'2024-04-08',15000.00,3.00,6,2950.00,2700.00,17700.00,'Completed',0.00),
(37,'LN-2024-037',47,39,2,'2024-04-10',20000.00,2.50,12,2083.33,5000.00,25000.00,'Active',8333.35),
(38,'LN-2024-038',48,40,4,'2024-04-11',80000.00,2.00,12,8266.67,19200.00,99200.00,'Active',33066.68),
(39,'LN-2024-039',49,41,3,'2024-04-12',15000.00,4.00,6,3100.00,3600.00,18600.00,'Completed',0.00),
(40,'LN-2024-040',50,42,1,'2024-04-15',30000.00,3.00,6,5900.00,5400.00,35400.00,'Active',11800.00),
(41,'LN-2024-041',51,43,3,'2024-04-16',20000.00,4.00,6,4133.33,4800.00,24800.00,'Active',8266.67),
(42,'LN-2024-042',52,44,1,'2024-04-18',10000.00,3.00,6,1966.67,1800.00,11800.00,'Active',3933.35),
(43,'LN-2024-043',53,45,3,'2024-04-20',15000.00,4.00,6,3100.00,3600.00,18600.00,'Active',6200.00),
(44,'LN-2024-044',54,46,4,'2024-04-22',40000.00,2.00,12,4133.33,9600.00,49600.00,'Active',20666.68),
(45,'LN-2024-045',55,47,5,'2024-04-23',150000.00,1.80,24,8950.00,64800.00,214800.00,'Active',151500.00),
(46,'LN-2024-046',56,48,4,'2024-04-25',50000.00,2.00,12,5166.67,12000.00,62000.00,'Active',25833.35),
(47,'LN-2024-047',57,49,3,'2024-04-26',12000.00,4.00,6,2480.00,2880.00,14880.00,'Active',4960.00),
(48,'LN-2024-048',58,50,5,'2024-04-28',200000.00,1.80,24,11933.33,86400.00,286400.00,'Active',202866.69),
(49,'LN-2024-049',59,51,3,'2024-04-29',15000.00,4.00,6,3100.00,3600.00,18600.00,'Active',15200.00),
(50,'LN-2024-050',60,52,4,'2024-05-01',60000.00,2.00,12,6200.00,14400.00,74400.00,'Active',37200.00),
(51,'LN-2024-051',61,53,2,'2024-05-02',25000.00,2.50,12,2604.17,6250.00,31250.00,'Active',15625.02),
(52,'LN-2024-052',62,54,1,'2024-05-04',30000.00,3.00,6,5900.00,5400.00,35400.00,'Active',17700.00),
(53,'LN-2024-053',63,55,3,'2024-05-05',15000.00,4.00,6,3100.00,3600.00,18600.00,'Active',9300.00),
(54,'LN-2024-054',64,56,1,'2024-05-06',35000.00,3.00,6,6883.33,6300.00,41300.00,'Active',20650.01),
(55,'LN-2024-055',65,57,5,'2024-05-08',100000.00,1.80,24,5966.67,43200.00,143200.00,'Active',107400.01),
(56,'LN-2024-056',66,58,1,'2024-05-09',10000.00,3.00,6,1966.67,1800.00,11800.00,'Active',5900.01),
(57,'LN-2024-057',67,59,3,'2024-05-11',10000.00,4.00,6,2066.67,2400.00,20400.00,'Active',1000.01),
(58,'LN-2024-058',68,60,2,'2024-05-12',40000.00,2.50,12,4166.67,10000.00,50000.00,'Active',29166.69),
(59,'LN-2024-059',69,61,3,'2024-05-14',12000.00,4.00,6,2480.00,2880.00,14880.00,'Active',9920.00),
(60,'LN-2024-060',70,62,4,'2024-05-15',25000.00,2.00,12,2583.33,6000.00,31000.00,'Active',20666.68),
(61,'LN-20261128-315',74,63,3,'2026-11-28',50000.00,4.00,6,8500.00,1000.00,51000.00,'Active',51000.00),
(62,'LN-20261128-366',78,64,1,'2026-11-28',70000.00,3.00,6,11841.67,1050.00,71050.00,'Active',71050.00);

/*Table structure for table `mv_branch_monthly_collections` */

DROP TABLE IF EXISTS `mv_branch_monthly_collections`;

CREATE TABLE `mv_branch_monthly_collections` (
  `branch_id` int(11) NOT NULL,
  `branch_name` varchar(100) NOT NULL,
  `payment_month` char(7) NOT NULL,
  `payment_count` int(11) NOT NULL,
  `total_collection` decimal(14,2) NOT NULL,
  `refreshed_at` datetime NOT NULL,
  PRIMARY KEY (`branch_id`,`payment_month`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `mv_branch_monthly_collections` */

/*Table structure for table `payment_methods` */

DROP TABLE IF EXISTS `payment_methods`;

CREATE TABLE `payment_methods` (
  `payment_method_id` int(11) NOT NULL AUTO_INCREMENT,
  `method_name` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `status` enum('Active','Inactive') NOT NULL,
  PRIMARY KEY (`payment_method_id`),
  UNIQUE KEY `method_name` (`method_name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `payment_methods` */

insert  into `payment_methods`(`payment_method_id`,`method_name`,`description`,`status`) values 
(1,'Cash','Over-the-counter cash payment','Active'),
(2,'GCash','Mobile e-wallet payment via GCash QR/Transfer','Active'),
(3,'Maya','Mobile e-wallet payment via Maya QR/Transfer','Active'),
(4,'Bank Transfer','Direct online bank transfer (BDO/BPI/LBP)','Active'),
(5,'Check','Post-dated or manager check payment','Active');

/*Table structure for table `payments` */

DROP TABLE IF EXISTS `payments`;

CREATE TABLE `payments` (
  `payment_id` int(11) NOT NULL AUTO_INCREMENT,
  `loan_id` int(11) DEFAULT NULL,
  `schedule_id` int(11) DEFAULT NULL,
  `payment_method_id` int(11) DEFAULT NULL,
  `receipt_no` varchar(30) DEFAULT NULL,
  `payment_date` datetime DEFAULT NULL,
  `amount_paid` decimal(12,2) DEFAULT NULL,
  `received_by` int(11) DEFAULT NULL,
  `reference_no` varchar(50) DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  PRIMARY KEY (`payment_id`),
  UNIQUE KEY `receipt_no` (`receipt_no`),
  KEY `fk_payment_loan` (`loan_id`),
  KEY `fk_payment_schedule` (`schedule_id`),
  KEY `fk_payment_method` (`payment_method_id`),
  KEY `fk_payment_employee` (`received_by`),
  KEY `idx_payments_loan_date` (`loan_id`,`payment_date`),
  CONSTRAINT `fk_payment_employee` FOREIGN KEY (`received_by`) REFERENCES `employees` (`employee_id`),
  CONSTRAINT `fk_payment_loan` FOREIGN KEY (`loan_id`) REFERENCES `loans` (`loan_id`),
  CONSTRAINT `fk_payment_method` FOREIGN KEY (`payment_method_id`) REFERENCES `payment_methods` (`payment_method_id`),
  CONSTRAINT `fk_payment_schedule` FOREIGN KEY (`schedule_id`) REFERENCES `loan_schedules` (`schedule_id`)
) ENGINE=InnoDB AUTO_INCREMENT=113 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `payments` */

insert  into `payments`(`payment_id`,`loan_id`,`schedule_id`,`payment_method_id`,`receipt_no`,`payment_date`,`amount_paid`,`received_by`,`reference_no`,`remarks`) values 
(1,1,1,1,'OR-2024-0001','2024-02-14 10:15:00',5166.67,3,'REF-0001','Paid in cash'),
(2,1,2,2,'OR-2024-0002','2024-03-14 11:20:00',5166.67,3,'GCASH-99201','Paid via GCash'),
(3,1,3,1,'OR-2024-0003','2024-04-15 09:30:00',5166.67,3,'REF-0003','On time payment'),
(4,1,4,1,'OR-2024-0004','2024-05-14 14:10:00',5166.67,3,'REF-0004','Cash payment'),
(5,1,5,2,'OR-2024-0005','2024-06-15 16:00:00',5166.67,3,'GCASH-10293','Paid via GCash'),
(6,1,6,1,'OR-2024-0006','2024-07-12 10:00:00',5166.67,3,'REF-0006','Paid early'),
(7,1,7,4,'OR-2024-0007','2024-08-14 08:30:00',5166.67,3,'BDO-992019','Bank transfer'),
(8,1,8,1,'OR-2024-0008','2024-09-15 11:00:00',5166.67,3,'REF-0008','Cash over counter'),
(9,2,13,1,'OR-2024-0009','2024-02-15 13:00:00',3933.33,3,'REF-0009','Cash payment'),
(10,2,14,1,'OR-2024-0010','2024-03-15 15:30:00',3933.33,3,'REF-0010','Cash payment'),
(11,2,15,2,'OR-2024-0011','2024-04-14 10:45:00',3933.33,3,'GCASH-33920','GCash transfer'),
(12,2,16,1,'OR-2024-0012','2024-05-15 11:15:00',3933.33,3,'REF-0012','Cash payment'),
(13,2,17,1,'OR-2024-0013','2024-06-14 14:00:00',3933.33,3,'REF-0013','Cash payment'),
(14,3,19,1,'OR-2024-0014','2024-02-16 09:00:00',2066.67,3,'REF-0014','Cash payment'),
(15,3,20,1,'OR-2024-0015','2024-03-16 10:00:00',2066.67,3,'REF-0015','Cash payment'),
(16,3,21,1,'OR-2024-0016','2024-04-16 11:00:00',2066.67,3,'REF-0016','Cash payment'),
(17,3,22,1,'OR-2024-0017','2024-05-16 14:00:00',2066.67,3,'REF-0017','Cash payment'),
(18,3,23,1,'OR-2024-0018','2024-06-16 15:00:00',2066.67,3,'REF-0018','Cash payment'),
(19,3,24,1,'OR-2024-0019','2024-07-16 16:00:00',2066.65,3,'REF-0019','Final payment - Loan fully paid'),
(20,4,25,1,'OR-2024-0020','2024-02-18 10:00:00',3100.00,3,'REF-0020','Cash payment'),
(21,4,26,1,'OR-2024-0021','2024-03-18 11:30:00',3100.00,3,'REF-0021','Cash payment'),
(22,4,27,2,'OR-2024-0022','2024-04-18 13:10:00',3100.00,3,'GCASH-77123','Paid via GCash'),
(23,4,28,1,'OR-2024-0023','2024-05-18 09:15:00',3100.00,3,'REF-0023','Cash payment'),
(24,4,29,1,'OR-2024-0024','2024-06-18 10:20:00',3100.00,3,'REF-0024','Cash payment'),
(25,4,30,2,'OR-2024-0025','2024-07-18 14:40:00',3100.00,3,'GCASH-88129','Paid via GCash'),
(26,4,31,1,'OR-2024-0026','2024-08-18 15:50:00',3100.00,3,'REF-0026','Cash payment'),
(27,4,32,1,'OR-2024-0027','2024-09-18 11:10:00',3100.00,3,'REF-0027','Cash payment'),
(28,5,37,1,'OR-2024-0028','2024-02-20 11:00:00',2604.17,3,'REF-0028','Cash payment'),
(29,5,38,1,'OR-2024-0029','2024-03-20 14:00:00',2604.17,3,'REF-0029','Cash payment'),
(30,5,39,1,'OR-2024-0030','2024-04-20 15:30:00',2604.17,3,'REF-0030','Cash payment'),
(31,5,40,1,'OR-2024-0031','2024-05-20 09:30:00',2604.17,3,'REF-0031','Cash payment'),
(32,5,41,1,'OR-2024-0032','2024-06-20 10:45:00',2604.17,3,'REF-0032','Cash payment'),
(33,5,42,1,'OR-2024-0033','2024-07-20 13:15:00',2604.17,3,'REF-0033','Cash payment'),
(34,5,43,1,'OR-2024-0034','2024-08-20 14:00:00',2604.17,3,'REF-0034','Cash payment'),
(35,5,44,1,'OR-2024-0035','2024-09-20 11:30:00',2604.17,3,'REF-0035','Cash payment'),
(36,6,49,1,'OR-2024-0036','2024-02-22 09:00:00',2950.00,3,'REF-0036','Cash payment'),
(37,6,50,1,'OR-2024-0037','2024-03-22 10:15:00',2950.00,3,'REF-0037','Cash payment'),
(38,6,51,1,'OR-2024-0038','2024-04-22 11:30:00',2950.00,3,'REF-0038','Cash payment'),
(39,6,52,1,'OR-2024-0039','2024-05-22 14:00:00',2950.00,3,'REF-0039','Cash payment'),
(40,6,53,1,'OR-2024-0040','2024-06-22 15:20:00',2950.00,3,'REF-0040','Cash payment'),
(41,6,54,1,'OR-2024-0041','2024-07-22 16:00:00',2950.00,3,'REF-0041','Final payment - Loan completed'),
(42,7,55,1,'OR-2024-0042','2024-02-25 10:00:00',2083.33,3,'REF-0042','Cash payment'),
(43,7,56,1,'OR-2024-0043','2024-03-25 11:00:00',2083.33,3,'REF-0043','Cash payment'),
(44,7,57,1,'OR-2024-0044','2024-04-25 13:00:00',2083.33,3,'REF-0044','Cash payment'),
(45,7,58,1,'OR-2024-0045','2024-05-25 14:30:00',2083.33,3,'REF-0045','Cash payment'),
(46,7,59,1,'OR-2024-0046','2024-06-25 15:45:00',2083.33,3,'REF-0046','Cash payment'),
(47,7,60,1,'OR-2024-0047','2024-07-25 09:30:00',2083.33,3,'REF-0047','Cash payment'),
(48,7,61,1,'OR-2024-0048','2024-08-25 10:50:00',2083.33,3,'REF-0048','Cash payment'),
(49,7,62,1,'OR-2024-0049','2024-09-25 11:40:00',2083.33,3,'REF-0049','Cash payment'),
(50,8,67,1,'OR-2024-0050','2024-02-26 10:00:00',8266.67,6,'REF-0050','Cash payment at Irosin'),
(51,8,68,1,'OR-2024-0051','2024-03-26 11:00:00',8266.67,6,'REF-0051','Cash payment'),
(52,8,69,4,'OR-2024-0052','2024-04-26 14:00:00',8266.67,6,'LBP-99012','Bank Transfer'),
(53,8,70,1,'OR-2024-0053','2024-05-26 15:00:00',8266.67,6,'REF-0053','Cash payment'),
(54,8,71,1,'OR-2024-0054','2024-06-26 16:00:00',8266.67,6,'REF-0054','Cash payment'),
(55,8,72,1,'OR-2024-0055','2024-07-26 09:30:00',8266.67,6,'REF-0055','Cash payment'),
(56,8,73,1,'OR-2024-0056','2024-08-26 10:45:00',8266.67,6,'REF-0056','Cash payment'),
(57,8,74,1,'OR-2024-0057','2024-09-26 11:20:00',8266.67,6,'REF-0057','Cash payment'),
(58,9,79,1,'OR-2024-0058','2024-02-28 09:00:00',3100.00,6,'REF-0058','Cash payment'),
(59,9,80,1,'OR-2024-0059','2024-03-28 10:30:00',3100.00,6,'REF-0059','Cash payment'),
(60,9,81,1,'OR-2024-0060','2024-04-28 11:45:00',3100.00,6,'REF-0060','Cash payment'),
(61,9,82,1,'OR-2024-0061','2024-05-28 14:00:00',3100.00,6,'REF-0061','Cash payment'),
(62,9,83,1,'OR-2024-0062','2024-06-28 15:15:00',3100.00,6,'REF-0062','Cash payment'),
(63,9,84,1,'OR-2024-0063','2024-07-28 16:30:00',3100.00,6,'REF-0063','Final installment paid'),
(64,10,85,1,'OR-2024-0064','2024-03-01 10:00:00',5900.00,6,'REF-0064','Cash payment'),
(65,10,86,1,'OR-2024-0065','2024-04-01 11:00:00',5900.00,6,'REF-0065','Cash payment'),
(66,10,87,1,'OR-2024-0066','2024-05-01 13:30:00',5900.00,6,'REF-0066','Cash payment'),
(67,10,88,1,'OR-2024-0067','2024-06-01 14:45:00',5900.00,6,'REF-0067','Cash payment'),
(68,11,91,1,'OR-2024-0068','2024-03-05 09:30:00',4133.33,6,'REF-0068','Cash payment'),
(69,11,92,1,'OR-2024-0069','2024-04-05 10:45:00',4133.33,6,'REF-0069','Cash payment'),
(70,11,93,1,'OR-2024-0070','2024-05-05 13:00:00',4133.33,6,'REF-0070','Cash payment'),
(71,11,94,1,'OR-2024-0071','2024-06-05 14:15:00',4133.33,6,'REF-0071','Cash payment'),
(72,12,97,1,'OR-2024-0072','2024-03-08 10:00:00',1966.67,6,'REF-0072','Cash payment'),
(73,12,98,1,'OR-2024-0073','2024-04-08 11:20:00',1966.67,6,'REF-0073','Cash payment'),
(74,12,99,1,'OR-2024-0074','2024-05-08 14:00:00',1966.67,6,'REF-0074','Cash payment'),
(75,12,100,1,'OR-2024-0075','2024-06-08 15:30:00',1966.67,6,'REF-0075','Cash payment'),
(76,13,103,1,'OR-2024-0076','2024-03-12 09:15:00',3100.00,6,'REF-0076','Cash payment'),
(77,13,104,1,'OR-2024-0077','2024-04-12 10:30:00',3100.00,6,'REF-0077','Cash payment'),
(78,13,105,1,'OR-2024-0078','2024-05-12 13:10:00',3100.00,6,'REF-0078','Cash payment'),
(79,13,106,1,'OR-2024-0079','2024-06-12 14:40:00',3100.00,6,'REF-0079','Cash payment'),
(80,14,109,1,'OR-2024-0080','2024-03-15 11:00:00',4133.33,6,'REF-0080','Cash payment'),
(81,14,110,1,'OR-2024-0081','2024-04-15 13:30:00',4133.33,6,'REF-0081','Cash payment'),
(82,14,111,1,'OR-2024-0082','2024-05-15 14:50:00',4133.33,6,'REF-0082','Cash payment'),
(83,14,112,1,'OR-2024-0083','2024-06-15 16:10:00',4133.33,6,'REF-0083','Cash payment'),
(84,14,113,1,'OR-2024-0084','2024-07-15 09:20:00',4133.33,6,'REF-0084','Cash payment'),
(85,14,114,1,'OR-2024-0085','2024-08-15 10:40:00',4133.33,6,'REF-0085','Cash payment'),
(86,14,115,1,'OR-2024-0086','2024-09-15 11:30:00',4133.33,6,'REF-0086','Cash payment'),
(87,15,121,5,'OR-2024-0087','2024-03-16 10:00:00',8950.00,9,'CHK-001029','Check payment at Gubat'),
(88,15,122,5,'OR-2024-0088','2024-04-16 11:00:00',8950.00,9,'CHK-001030','Check payment'),
(89,15,123,5,'OR-2024-0089','2024-05-16 13:00:00',8950.00,9,'CHK-001031','Check payment'),
(90,15,124,5,'OR-2024-0090','2024-06-16 14:00:00',8950.00,9,'CHK-001032','Check payment'),
(91,15,125,5,'OR-2024-0091','2024-07-16 15:00:00',8950.00,9,'CHK-001033','Check payment'),
(92,15,126,5,'OR-2024-0092','2024-08-16 10:30:00',8950.00,9,'CHK-001034','Check payment'),
(93,15,127,5,'OR-2024-0093','2024-09-16 11:15:00',8950.00,9,'CHK-001035','Check payment'),
(94,16,131,1,'OR-2024-0094','2024-03-18 09:30:00',5166.67,9,'REF-0094','Cash payment'),
(95,16,132,1,'OR-2024-0095','2024-04-18 10:45:00',5166.67,9,'REF-0095','Cash payment'),
(96,16,133,1,'OR-2024-0096','2024-05-18 13:15:00',5166.67,9,'REF-0096','Cash payment'),
(97,16,134,1,'OR-2024-0097','2024-06-18 14:30:00',5166.67,9,'REF-0097','Cash payment'),
(98,16,135,1,'OR-2024-0098','2024-07-18 15:40:00',5166.67,9,'REF-0098','Cash payment'),
(99,16,136,1,'OR-2024-0099','2024-08-18 09:10:00',5166.67,9,'REF-0099','Cash payment'),
(100,16,137,1,'OR-2024-0100','2024-09-18 10:25:00',5166.67,9,'REF-0100','Cash payment'),
(101,18,145,4,'OR-2024-0101','2024-03-25 10:00:00',11933.33,9,'BPI-88210','Bank Transfer'),
(102,18,146,4,'OR-2024-0102','2024-04-25 11:30:00',11933.33,9,'BPI-88211','Bank Transfer'),
(103,18,147,4,'OR-2024-0103','2024-05-25 13:45:00',11933.33,9,'BPI-88212','Bank Transfer'),
(104,18,148,4,'OR-2024-0104','2024-06-25 15:00:00',11933.33,9,'BPI-88213','Bank Transfer'),
(105,18,149,4,'OR-2024-0105','2024-07-25 16:15:00',11933.33,9,'BPI-88214','Bank Transfer'),
(106,18,150,4,'OR-2024-0106','2024-08-25 09:30:00',11933.33,9,'BPI-88215','Bank Transfer'),
(107,18,151,4,'OR-2024-0107','2024-09-25 10:50:00',11933.33,9,'BPI-88216','Bank Transfer'),
(108,20,159,1,'OR-2024-0108','2024-04-01 10:00:00',6200.00,9,'REF-0108','Cash payment'),
(109,20,160,1,'OR-2024-0109','2024-05-01 11:20:00',6200.00,9,'REF-0109','Cash payment'),
(110,20,161,1,'OR-2024-0110','2024-06-01 14:10:00',6200.00,9,'REF-0110','Cash payment'),
(112,18,152,1,'OR-2024-0111','2026-11-28 18:38:19',5000.00,1,'cash','Payment posted through web system');

/*Table structure for table `penalties` */

DROP TABLE IF EXISTS `penalties`;

CREATE TABLE `penalties` (
  `penalty_id` int(11) NOT NULL AUTO_INCREMENT,
  `penalty_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `penalty_type` enum('Fixed','Percentage') NOT NULL,
  `penalty_value` decimal(10,2) NOT NULL,
  `status` enum('Active','Inactive') NOT NULL,
  PRIMARY KEY (`penalty_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `penalties` */

insert  into `penalties`(`penalty_id`,`penalty_name`,`description`,`penalty_type`,`penalty_value`,`status`) values 
(1,'Late Payment Fixed Fee','Standard fee charged for overdue installments','Fixed',200.00,'Active'),
(2,'Late Payment Interest Rate','Percentage fee applied to overdue principal amount','Percentage',2.00,'Active'),
(3,'Returned Check Fee','Penalty fee for bounced or dishonored checks','Fixed',500.00,'Active'),
(4,'Default Penalty Rate','Applied rate for loans defaulting beyond 90 days','Percentage',5.00,'Active');

/*Table structure for table `system_users` */

DROP TABLE IF EXISTS `system_users`;

CREATE TABLE `system_users` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `employee_id` int(11) DEFAULT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('Administrator','Loan Officer','Cashier','Manager') NOT NULL,
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username` (`username`),
  KEY `fk_system_users_employee` (`employee_id`),
  CONSTRAINT `fk_system_users_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `system_users` */

insert  into `system_users`(`user_id`,`employee_id`,`username`,`password_hash`,`role`,`status`,`created_at`) values 
(1,1,'j_cruz','$2y$10$4tee3A7O4zQSwtwpBssfTexQPtP1uyejhFCAFftgkpn4AZN8m6KYa','Administrator','Active','2023-01-15 09:00:00'),
(2,2,'m_santos','$2y$10$4tee3A7O4zQSwtwpBssfTexQPtP1uyejhFCAFftgkpn4AZN8m6KYa','Loan Officer','Active','2023-02-01 09:00:00'),
(3,3,'j_mercado','$2y$10$4tee3A7O4zQSwtwpBssfTexQPtP1uyejhFCAFftgkpn4AZN8m6KYa','Cashier','Active','2023-03-10 09:00:00'),
(4,4,'a_bonifacio','$2y$10$4tee3A7O4zQSwtwpBssfTexQPtP1uyejhFCAFftgkpn4AZN8m6KYa','Manager','Active','2023-01-15 09:00:00'),
(5,5,'e_famy','$2y$10$4tee3A7O4zQSwtwpBssfTexQPtP1uyejhFCAFftgkpn4AZN8m6KYa','Loan Officer','Active','2023-02-15 09:00:00'),
(6,6,'a_maranan','$2y$10$4tee3A7O4zQSwtwpBssfTexQPtP1uyejhFCAFftgkpn4AZN8m6KYa','Cashier','Active','2023-04-01 09:00:00'),
(7,7,'m_ramos','$2y$10$4tee3A7O4zQSwtwpBssfTexQPtP1uyejhFCAFftgkpn4AZN8m6KYa','Manager','Active','2023-01-20 09:00:00'),
(8,8,'g_carino','$2y$10$4tee3A7O4zQSwtwpBssfTexQPtP1uyejhFCAFftgkpn4AZN8m6KYa','Loan Officer','Active','2023-03-01 09:00:00'),
(9,9,'m_hilario','$2y$10$4tee3A7O4zQSwtwpBssfTexQPtP1uyejhFCAFftgkpn4AZN8m6KYa','Cashier','Active','2023-05-10 09:00:00'),
(10,10,'cashier','$2y$10$4tee3A7O4zQSwtwpBssfTexQPtP1uyejhFCAFftgkpn4AZN8m6KYa','Cashier','Active','2023-02-01 09:00:00'),
(11,11,'loanofficer','$2y$10$4tee3A7O4zQSwtwpBssfTexQPtP1uyejhFCAFftgkpn4AZN8m6KYa','Loan Officer','Active','2023-03-15 09:00:00'),
(12,12,'manager','$2y$10$4tee3A7O4zQSwtwpBssfTexQPtP1uyejhFCAFftgkpn4AZN8m6KYa','Manager','Active','2023-06-01 09:00:00'),
(13,1,'admin','$2y$10$4tee3A7O4zQSwtwpBssfTexQPtP1uyejhFCAFftgkpn4AZN8m6KYa','Administrator','Active','2026-10-17 23:06:33');

/* Trigger structure for table `loan_applications` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `trg_loan_application_after_update` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'localhost' */ /*!50003 TRIGGER `trg_loan_application_after_update` AFTER UPDATE ON `loan_applications` FOR EACH ROW BEGIN
  IF NOT (OLD.status <=> NEW.status) OR NOT (OLD.remarks <=> NEW.remarks) THEN
    INSERT INTO audit_logs (
      table_name, record_id, action_type, old_value, new_value, performed_by
    )
    VALUES (
      'loan_applications',
      NEW.application_id,
      'UPDATE',
      JSON_OBJECT('status', OLD.status, 'remarks', OLD.remarks),
      JSON_OBJECT('status', NEW.status, 'remarks', NEW.remarks),
      CURRENT_USER()
    );
  END IF;
END */$$


DELIMITER ;

/* Trigger structure for table `payments` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `trg_payments_after_insert` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'localhost' */ /*!50003 TRIGGER `trg_payments_after_insert` AFTER INSERT ON `payments` FOR EACH ROW BEGIN
  INSERT INTO audit_logs (
    table_name, record_id, action_type, new_value, performed_by
  )
  VALUES (
    'payments',
    NEW.payment_id,
    'INSERT',
    JSON_OBJECT(
      'loan_id', NEW.loan_id,
      'schedule_id', NEW.schedule_id,
      'receipt_no', NEW.receipt_no,
      'amount_paid', NEW.amount_paid
    ),
    CURRENT_USER()
  );
END */$$


DELIMITER ;

/* Function  structure for function  `fn_total_paid` */

/*!50003 DROP FUNCTION IF EXISTS `fn_total_paid` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` FUNCTION `fn_total_paid`(p_loan_id INT) RETURNS decimal(14,2)
    READS SQL DATA
    DETERMINISTIC
BEGIN
  DECLARE v_total DECIMAL(14,2);
  SELECT COALESCE(SUM(amount_paid), 0) INTO v_total
  FROM payments
  WHERE loan_id = p_loan_id;
  RETURN v_total;
END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_change_application_status` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_change_application_status` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_change_application_status`(
  IN p_application_id INT,
  IN p_new_status VARCHAR(20),
  IN p_remarks TEXT
)
BEGIN
  IF p_new_status NOT IN ('Pending', 'Under Review', 'Approved', 'Rejected', 'Cancelled') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid application status.';
  END IF;
  UPDATE loan_applications
  SET status = p_new_status,
      remarks = p_remarks
  WHERE application_id = p_application_id;
  IF ROW_COUNT() = 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Application not found.';
  END IF;
END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_refresh_branch_monthly_collections` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_refresh_branch_monthly_collections` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_refresh_branch_monthly_collections`()
BEGIN
  DELETE FROM mv_branch_monthly_collections;
  
  INSERT INTO mv_branch_monthly_collections (
    branch_id, branch_name, payment_month, payment_count, total_collection, refreshed_at
  )
  SELECT
    b.branch_id,
    b.branch_name,
    DATE_FORMAT(p.payment_date, '%Y-%m') AS payment_month,
    COUNT(p.payment_id) AS payment_count,
    SUM(p.amount_paid) AS total_collection,
    NOW() AS refreshed_at
  FROM payments p
  JOIN loans l ON l.loan_id = p.loan_id
  JOIN loan_applications la ON la.application_id = l.application_id
  JOIN branches b ON b.branch_id = la.branch_id
  GROUP BY b.branch_id, b.branch_name, DATE_FORMAT(p.payment_date, '%Y-%m');
END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_release_approved_loan` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_release_approved_loan` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_release_approved_loan`(
    IN p_application_id INT,
    IN p_release_date DATE
)
BEGIN
    DECLARE v_customer_id INT;
    DECLARE v_product_id INT;
    DECLARE v_approved_amount DECIMAL(12,2);
    DECLARE v_interest_rate DECIMAL(5,2);
    DECLARE v_term_months INT;
    DECLARE v_total_interest DECIMAL(12,2);
    DECLARE v_total_payable DECIMAL(12,2);
    DECLARE v_monthly_payment DECIMAL(12,2);
    DECLARE v_loan_id INT;
    DECLARE v_i INT DEFAULT 1;
    DECLARE v_loan_no VARCHAR(20);

    START TRANSACTION;

    SELECT 
        la.customer_id,
        la.product_id,
        ap.approved_amount,
        lp.interest_rate,
        lp.term_months
    INTO 
        v_customer_id,
        v_product_id,
        v_approved_amount,
        v_interest_rate,
        v_term_months
    FROM loan_applications la
    JOIN loan_approvals ap ON ap.application_id = la.application_id
    JOIN loan_products lp ON lp.product_id = la.product_id
    WHERE la.application_id = p_application_id
      AND la.status = 'Approved'
      AND ap.decision = 'Approved'
    ORDER BY ap.approval_id DESC
    LIMIT 1
    FOR UPDATE;

    IF v_approved_amount IS NULL THEN
        ROLLBACK;
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No approved application found.';
    END IF;

    IF EXISTS (SELECT 1 FROM loans WHERE application_id = p_application_id) THEN
        ROLLBACK;
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Loan has already been released for this application.';
    END IF;

    SET v_total_interest = ROUND(v_approved_amount * (v_interest_rate / 100) * (v_term_months / 12), 2);
    SET v_total_payable = ROUND(v_approved_amount + v_total_interest, 2);
    SET v_monthly_payment = ROUND(v_total_payable / v_term_months, 2);
    SET v_loan_no = CONCAT('LN-', DATE_FORMAT(NOW(), '%Y%m%d'), '-', FLOOR(100 + RAND() * 900));

    INSERT INTO loans (
        loan_no, application_id, customer_id, product_id, release_date,
        principal_amount, interest_rate, term_months, monthly_payment,
        total_interest, total_payable, loan_status, outstanding_balance
    )
    VALUES (
        v_loan_no, p_application_id, v_customer_id, v_product_id, p_release_date,
        v_approved_amount, v_interest_rate, v_term_months, v_monthly_payment,
        v_total_interest, v_total_payable, 'Active', v_total_payable
    );

    SET v_loan_id = LAST_INSERT_ID();

    WHILE v_i <= v_term_months DO
        INSERT INTO loan_schedules (
            loan_id, installment_no, due_date,
            principal_due, interest_due, total_due,
            amount_paid, balance, status
        )
        VALUES (
            v_loan_id,
            v_i,
            DATE_ADD(p_release_date, INTERVAL v_i MONTH),
            ROUND(v_approved_amount / v_term_months, 2),
            ROUND(v_total_interest / v_term_months, 2),
            v_monthly_payment,
            0,
            v_monthly_payment,
            'Pending'
        );

        SET v_i = v_i + 1;
    END WHILE;

    COMMIT;
END */$$
DELIMITER ;

/*Table structure for table `vw_active_loans` */

DROP TABLE IF EXISTS `vw_active_loans`;

/*!50001 DROP VIEW IF EXISTS `vw_active_loans` */;
/*!50001 DROP TABLE IF EXISTS `vw_active_loans` */;

/*!50001 CREATE TABLE  `vw_active_loans`(
 `loan_id` int(11) ,
 `loan_no` varchar(20) ,
 `customer_id` int(11) ,
 `customer_name` varchar(101) ,
 `product_name` varchar(100) ,
 `principal_amount` decimal(12,2) ,
 `monthly_payment` decimal(12,2) ,
 `outstanding_balance` decimal(12,2) ,
 `release_date` date 
)*/;

/*Table structure for table `vw_branch_collection_summary` */

DROP TABLE IF EXISTS `vw_branch_collection_summary`;

/*!50001 DROP VIEW IF EXISTS `vw_branch_collection_summary` */;
/*!50001 DROP TABLE IF EXISTS `vw_branch_collection_summary` */;

/*!50001 CREATE TABLE  `vw_branch_collection_summary`(
 `branch_id` int(11) ,
 `branch_name` varchar(100) ,
 `payment_month` varchar(7) ,
 `payment_count` bigint(21) ,
 `total_collection` decimal(34,2) 
)*/;

/*Table structure for table `vw_customer_loan_summary` */

DROP TABLE IF EXISTS `vw_customer_loan_summary`;

/*!50001 DROP VIEW IF EXISTS `vw_customer_loan_summary` */;
/*!50001 DROP TABLE IF EXISTS `vw_customer_loan_summary` */;

/*!50001 CREATE TABLE  `vw_customer_loan_summary`(
 `customer_id` int(11) ,
 `customer_no` varchar(20) ,
 `customer_name` varchar(101) ,
 `number_of_loans` bigint(21) ,
 `total_principal` decimal(34,2) ,
 `total_outstanding` decimal(34,2) 
)*/;

/*View structure for view vw_active_loans */

/*!50001 DROP TABLE IF EXISTS `vw_active_loans` */;
/*!50001 DROP VIEW IF EXISTS `vw_active_loans` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_active_loans` AS select `l`.`loan_id` AS `loan_id`,`l`.`loan_no` AS `loan_no`,`l`.`customer_id` AS `customer_id`,concat(`c`.`first_name`,' ',`c`.`last_name`) AS `customer_name`,`lp`.`product_name` AS `product_name`,`l`.`principal_amount` AS `principal_amount`,`l`.`monthly_payment` AS `monthly_payment`,`l`.`outstanding_balance` AS `outstanding_balance`,`l`.`release_date` AS `release_date` from ((`loans` `l` join `customers` `c` on(`c`.`customer_id` = `l`.`customer_id`)) join `loan_products` `lp` on(`lp`.`product_id` = `l`.`product_id`)) where `l`.`loan_status` = 'Active' */;

/*View structure for view vw_branch_collection_summary */

/*!50001 DROP TABLE IF EXISTS `vw_branch_collection_summary` */;
/*!50001 DROP VIEW IF EXISTS `vw_branch_collection_summary` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_branch_collection_summary` AS select `b`.`branch_id` AS `branch_id`,`b`.`branch_name` AS `branch_name`,date_format(`p`.`payment_date`,'%Y-%m') AS `payment_month`,count(`p`.`payment_id`) AS `payment_count`,sum(`p`.`amount_paid`) AS `total_collection` from (((`payments` `p` join `loans` `l` on(`l`.`loan_id` = `p`.`loan_id`)) join `loan_applications` `la` on(`la`.`application_id` = `l`.`application_id`)) join `branches` `b` on(`b`.`branch_id` = `la`.`branch_id`)) group by `b`.`branch_id`,`b`.`branch_name`,date_format(`p`.`payment_date`,'%Y-%m') */;

/*View structure for view vw_customer_loan_summary */

/*!50001 DROP TABLE IF EXISTS `vw_customer_loan_summary` */;
/*!50001 DROP VIEW IF EXISTS `vw_customer_loan_summary` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_customer_loan_summary` AS select `c`.`customer_id` AS `customer_id`,`c`.`customer_no` AS `customer_no`,concat(`c`.`first_name`,' ',`c`.`last_name`) AS `customer_name`,count(`l`.`loan_id`) AS `number_of_loans`,coalesce(sum(`l`.`principal_amount`),0) AS `total_principal`,coalesce(sum(`l`.`outstanding_balance`),0) AS `total_outstanding` from (`customers` `c` left join `loans` `l` on(`l`.`customer_id` = `c`.`customer_id`)) group by `c`.`customer_id`,`c`.`customer_no`,`c`.`first_name`,`c`.`last_name` */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
