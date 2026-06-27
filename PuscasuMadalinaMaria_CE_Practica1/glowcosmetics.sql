-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 02, 2025 at 05:39 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `glowcosmetics`
--

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `categoryId` int(11) NOT NULL COMMENT 'Identificador unico',
  `categoryName` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT 'Nombre de la categoria',
  `categoryDescription` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT 'Descripcion de la categoria',
  `categoryImage` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT 'Archivo de imagen'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`categoryId`, `categoryName`, `categoryDescription`, `categoryImage`) VALUES
(1, 'Cuidado facial', 'Productos diseñados para hidratar, limpiar y rejuvenecer la piel del rostro.', 'glowcosmetics9.png'),
(2, 'Maquillaje', 'Sombras, labiales y productos para resaltar tu belleza natural.', 'glowcosmetics10.png'),
(3, 'Perfumes', 'Fragancias elegantes para cada estilo y ocasion.', 'glowcosmetics3.png'),
(4, 'Sueros y tratamientos', 'Sueros y tratamientos especificos para el cuidado intesivo de la piel', 'glowcosmetics18.png'),
(5, 'Cuidado corporal', 'Productos para hidratar, nutrir y revitalizar la piel del cuerpo, dejandola suave y luminosa', 'glowcosmetics6.png'),
(6, 'Ritual Corporal', 'Descubre una experiencia sensorial diseñada para revitalizar, hidratar y equilibrar tu piel. Tratamientos suaves y nutritivos pensados para envolver tu cuerpo en bienestar y luminosidad.', 'glowcosmetics12.png');

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `customerId` int(11) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `address` varchar(255) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`customerId`, `first_name`, `last_name`, `address`, `email`, `phone`) VALUES
(1, 'Madalina-Maria', 'Puscasu', 'Calle Enric Granados 58-60', 'mpuscasu0@uoc.edu', '643352940'),
(2, 'Antonia', 'Torres', 'Carrer Amistat', 'antoniatorres@hotmail.com', '8883838'),
(3, 'Valentina', 'Sanchez', 'Calle Sol 1', 'valentinasanchez@gmail.com', '444444444'),
(4, 'Maria', 'Cardoso', 'Calle Magdalena 1', 'mariacardoso@yahoo.com', '99222222'),
(5, 'Ana Maria', 'Lopez', 'Calle del Conducto', 'ana.marialopez@gmail.com', '222222222'),
(6, 'Maria', 'Noguerra', 'Calle Enric2', 'noguerramaria@yahoo.com', '777777777'),
(7, 'Madalina', 'Maria', 'Calle Granados', 'mm.puscasu13@yahoo.com', '1111111'),
(8, 'Mateo', 'Navarro', 'Calle X', 'mateonavaro@gmail.com', '4444444'),
(9, 'Rosa', 'Valderama ', 'Calle Primavera', 'rosavalderama@gmail.com', '000000000'),
(10, 'Juana', 'Sanchez', 'Calle 1', 'juanasanchez@gmail.com', '22222222'),
(11, 'Cristina', 'Delgado', 'Calle 10', 'cristinadelgado@gmail.com', '333333333'),
(12, 'Madalina-Maria', 'Puscasu', 'Carrer Amistad', 'mpuscasu0@uoc.edu', '000000000'),
(13, 'MADALINA MARIA', 'PUSCASU', 'Calle Enric Granados 58-60', 'mpuscasu0@uoc.edu', '643352940'),
(14, 'MADALINA MARIA', 'PUSCASU', 'Calle Enric Granados 58-60', 'mpuscasu0@uoc.edu', '643352940'),
(15, 'MADALINA MARIA', 'PUSCASU', 'Calle Enric Granados 58-60', 'mpuscasu0@uoc.edu', '643352940'),
(16, 'MADALINA MARIA', 'PUSCASU', 'Calle Enric Granados 58-60', 'mpuscasu0@uoc.edu', '643352940');

-- --------------------------------------------------------

--
-- Table structure for table `order_detail`
--

CREATE TABLE `order_detail` (
  `lineId` int(11) NOT NULL,
  `orderId` int(11) NOT NULL,
  `productId` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_detail`
--

INSERT INTO `order_detail` (`lineId`, `orderId`, `productId`, `quantity`, `price`, `subtotal`) VALUES
(57, 32, 7, 2, 12.99, 25.98),
(58, 32, 5, 4, 22.75, 91.00),
(59, 32, 1, 1, 18.99, 18.99),
(60, 33, 7, 2, 12.99, 25.98),
(61, 33, 5, 4, 22.75, 91.00),
(62, 33, 1, 1, 18.99, 18.99),
(63, 33, 2, 1, 12.50, 12.50),
(64, 33, 9, 1, 21.50, 21.50),
(65, 34, 1, 2, 18.99, 37.98),
(66, 34, 9, 4, 21.50, 86.00),
(67, 35, 1, 1, 18.99, 18.99),
(68, 35, 7, 1, 12.99, 12.99),
(69, 36, 7, 1, 12.99, 12.99),
(70, 36, 1, 2, 18.99, 37.98),
(71, 36, 2, 1, 12.50, 12.50),
(72, 37, 1, 1, 18.99, 18.99),
(73, 38, 1, 1, 18.99, 18.99),
(74, 39, 1, 1, 18.99, 18.99),
(75, 40, 1, 5, 18.99, 94.95),
(76, 40, 11, 6, 16.55, 99.30),
(77, 40, 7, 1, 12.99, 12.99),
(78, 41, 1, 1, 18.99, 18.99),
(79, 41, 7, 1, 12.99, 12.99),
(80, 41, 6, 1, 18.99, 18.99),
(81, 42, 1, 1, 18.99, 18.99),
(82, 42, 9, 1, 21.50, 21.50),
(83, 43, 6, 2, 18.99, 37.98),
(84, 43, 7, 1, 12.99, 12.99),
(85, 43, 4, 3, 27.90, 83.70),
(86, 44, 2, 1, 12.50, 12.50),
(87, 45, 8, 3, 14.78, 44.34),
(88, 45, 2, 2, 12.50, 25.00),
(89, 45, 1, 2, 18.99, 37.98),
(90, 45, 9, 1, 21.50, 21.50),
(91, 46, 8, 3, 14.78, 44.34),
(92, 46, 2, 2, 12.50, 25.00),
(93, 46, 1, 3, 18.99, 56.97),
(94, 46, 9, 3, 21.50, 64.50),
(95, 47, 2, 1, 12.50, 12.50);

--
-- Triggers `order_detail`
--
DELIMITER $$
CREATE TRIGGER `calculate_subtotal` BEFORE INSERT ON `order_detail` FOR EACH ROW SET NEW.subtotal = NEW.quantity * NEW.price
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `update_order_total` AFTER INSERT ON `order_detail` FOR EACH ROW UPDATE order_header
  SET total = (
      SELECT IFNULL(SUM(subtotal), 0)
      FROM order_detail
      WHERE orderId = NEW.orderId
      )
      WHERE orderId = NEW.orderId
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `order_header`
--

CREATE TABLE `order_header` (
  `orderId` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `order_date` datetime NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `status` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_header`
--

INSERT INTO `order_header` (`orderId`, `customer_id`, `order_date`, `total`, `status`) VALUES
(32, 1, '2025-11-27 18:04:20', 135.97, 'Enviado'),
(33, 2, '2025-11-27 18:06:13', 169.97, 'Enviado'),
(34, 3, '2025-11-27 18:07:13', 123.98, 'Enviado'),
(35, 4, '2025-11-27 18:23:09', 31.98, 'Enviado'),
(36, 5, '2025-11-28 16:22:47', 63.47, 'Enviado'),
(37, 6, '2025-11-28 18:55:08', 18.99, 'Enviado'),
(38, 7, '2025-11-28 20:26:21', 18.99, 'Enviado'),
(39, 8, '2025-11-28 20:49:34', 18.99, 'Enviado'),
(40, 9, '2025-11-29 16:18:12', 207.24, 'Enviado'),
(41, 10, '2025-11-30 16:27:19', 50.97, 'Enviado'),
(42, 11, '2025-11-30 20:36:02', 40.49, 'Enviado'),
(43, 12, '2025-12-01 17:05:22', 134.67, 'Enviado'),
(44, 13, '2025-12-02 17:09:32', 12.50, 'Enviado'),
(45, 14, '2025-12-02 17:23:46', 128.82, 'Enviado'),
(46, 15, '2025-12-02 17:35:48', 190.81, 'Enviado'),
(47, 16, '2025-12-02 17:36:25', 12.50, 'Enviado');

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `productId` int(11) NOT NULL,
  `productName` varchar(150) NOT NULL,
  `productDescription` text NOT NULL,
  `productImage` text NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `category_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`productId`, `productName`, `productDescription`, `productImage`, `price`, `category_id`) VALUES
(1, 'Crema hidratante Glow', 'Crema nutritiva de textura suave, formulada para hidratar en profundidad y dejar la piel tersa, luminosa y equilibrada. Su formula ligera se absorbe rápidamente sin dejar sensación grasa, proporcionando una hidratación duradera ideal para todo tipo de piel. Perfecta para uso diario y para mantener un aspecto saludable y radiante.', 'glowcosmetics14.png', 18.99, 1),
(2, 'Labial Mate Luxe', 'Labial de larga duracion con acabado mate y textura cremosa.', 'glowcosmetics2.png', 12.50, 2),
(3, 'Glow Essence-Perfume Premium', 'Descubre Glow Essence, una fragancia elegante y luminosa diseñada para realzar tu belleza natural. Su frasco transparente y delicado refleja pureza y sofisticación, mientras que su esencia combina notas frescas, florales y un toque dulce que permanece durante horas. Perfecto para mujeres que buscan un aroma moderno, suave y femenino, ideal tanto para el día como para la noche.', 'glowcosmetics15.png', 35.00, 3),
(4, 'Suero Reparador Nocturno', 'Tratamiento intensivo que regenera la piel mientras duermes.', 'glowcosmetics4.png', 27.90, 4),
(5, 'Crema Corporal Nutritiva', 'Crema corporal de textura suave y rápida absorción, diseñada para hidratar profundamente la piel y dejarla luminosa y sedosa durante todo el día. Enriquecida con ingredientes nutritivos y calmantes, mejora la elasticidad y protege la barrera natural de la piel. ', 'glowcosmetics16.png', 22.75, 5),
(6, 'Crema Facial Hidratante Nutritiva', 'Crema facial de rapida absorcion que hidrata, nutre y deja la piel suave y luminosa. Ideal para uso diario y apta para todo tipo de piel. ', 'glowcosmetics8.png', 18.99, 1),
(7, 'Mascara Volumen 24h', 'Mascara de pestañas de larga duración que aporta un volumen máximo, color intenso y definición perfecta durante 24 horas. Su formula ligera evita grumos y mantiene las pestañas elevadas todo el día. Ideal para un look impactante y duradero.', 'glowcosmetics5.png', 12.99, 2),
(8, 'Brillo Labial Intenso ', 'Un brillo labial liquido con acabado ultra-luminoso y color rojo intenso. Su formula ligera y de larga duración mantiene los labios hidratados y con efecto volumen durante todo el día. ', 'glowcosmetics7.png', 14.78, 2),
(9, 'Serum Anti-Acne Glow Control', 'Un serum concentrado que combate el acne, reduce rojeces, atenua cicatrices, ilumina la pile, hidrata profundamente y limpia los poros. Su formula avanzada deja la piel extremadamente suave, equilibrada y con un acabado luminoso. Ideal para pieles con tendencia acenica.', 'glowcosmetics11.png', 21.50, 4),
(10, 'Perfume Glow Esencia Suave', 'Fragancia delicada y luminosa con notas florales y un toque dulce. Ideal para uso diario, aporta una sensación fresca y elegante que acompaña durante todo el día.', 'glowcosmetics13.png', 24.99, 3),
(11, 'Aceite corporal', 'Aceite corporal ligero y sedoso que nutre intensamente sin dejar sensación grasa. Formulado con extractos naturales que suavizan, iluminan y mejoran visiblemente el tono de la piel. Aporta un brillo saludable y duradero, dejando la piel flexible y deliciosamente perfumada.', 'glowcosmetics17.png', 16.55, 5);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`categoryId`);

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`customerId`);

--
-- Indexes for table `order_detail`
--
ALTER TABLE `order_detail`
  ADD PRIMARY KEY (`lineId`);

--
-- Indexes for table `order_header`
--
ALTER TABLE `order_header`
  ADD PRIMARY KEY (`orderId`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`productId`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `categoryId` int(11) NOT NULL AUTO_INCREMENT COMMENT 'Identificador unico', AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `customer`
--
ALTER TABLE `customer`
  MODIFY `customerId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `order_detail`
--
ALTER TABLE `order_detail`
  MODIFY `lineId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=96;

--
-- AUTO_INCREMENT for table `order_header`
--
ALTER TABLE `order_header`
  MODIFY `orderId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `productId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
