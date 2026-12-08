-- phpMyAdmin SQL Dump
-- version 3.2.4
-- http://www.phpmyadmin.net
--
-- Host: localhost
-- Generation Time: Dec 04, 2026 at 09:54 PM
-- Server version: 5.1.41
-- PHP Version: 5.3.1

SET SQL_MODE="NO_AUTO_VALUE_ON_ZERO";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Database: `good_life`
--

-- --------------------------------------------------------

--
-- Table structure for table `contact`
--

CREATE TABLE IF NOT EXISTS `contact` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(30) NOT NULL,
  `email` varchar(30) NOT NULL,
  `message` varchar(200) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `email_2` (`email`),
  UNIQUE KEY `email_3` (`email`),
  KEY `id` (`id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=3 ;

--
-- Dumping data for table `contact`
--

INSERT INTO `contact` (`id`, `name`, `email`, `message`) VALUES
(1, 'gmk', 'gmk@gmail.com', 'hello'),
(2, 'Lynn', '120914uk@saeinstitute.edu', 'Hello Team.');

-- --------------------------------------------------------

--
-- Table structure for table `epk_download`
--

CREATE TABLE IF NOT EXISTS `epk_download` (
  `id` int(20) NOT NULL AUTO_INCREMENT,
  `email` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=11 ;

--
-- Dumping data for table `epk_download`
--

INSERT INTO `epk_download` (`id`, `email`) VALUES
(1, 'gkn@gmail.com'),
(2, 'gmkn@gmail.com'),
(3, 'dmk@gmial.xom'),
(4, 'scs@gmail.com'),
(5, 'gmk1@gmail.xom'),
(6, 'kwdmk@gmail.occ'),
(7, 'we@gmail.xom'),
(8, 'we@dmail.xom'),
(9, 'lkkm@gmail.xom'),
(10, 'lkkm@gmadil.xom');

-- --------------------------------------------------------

--
-- Table structure for table `registration`
--

CREATE TABLE IF NOT EXISTS `registration` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(30) NOT NULL,
  `email` varchar(30) NOT NULL,
  `profession` varchar(30) NOT NULL,
  `password` varchar(30) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=7 ;

--
-- Dumping data for table `registration`
--

INSERT INTO `registration` (`id`, `name`, `email`, `profession`, `password`) VALUES
(1, 'gkm', 'gmk@gmail.com', 'student', 'Farhan@123'),
(2, 'gkm', 'gmk1@gmail.com', 'student', 'Farhan@123'),
(3, 'admin', 'admin@gmail.com', 'others', 'Admin@123'),
(4, 'gmknaxim', 'feff.@gmial.com', 'audience', 'Farhan@123'),
(5, 'Lynn', '120914uk@saeinstitute.edu', 'student', 'Ly1234nn'),
(6, 'joao', 'joao@gmail.com', 'student', 'Joao@123');

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
