-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 25-07-2025 a las 02:58:29
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `prototipo_anuncios`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ads`
--

CREATE TABLE `ads` (
  `id` int(11) NOT NULL,
  `titulo` varchar(100) NOT NULL,
  `imagen` varchar(100) NOT NULL,
  `url_destino` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ads`
--

INSERT INTO `ads` (`id`, `titulo`, `imagen`, `url_destino`) VALUES
(1, 'Pokemon legends ZA', 'promo_1.jpg', 'https://legends.pokemon.com/es-mx'),
(2, 'Zelda tears of the kingdom', 'promo_2.jpg', 'https://www.nintendo.com/es-es/Juegos/Juegos-de-Nintendo-Switch/The-Legend-of-Zelda-Tears-of-the-Kingdom-1576884.html?srsltid=AfmBOoqdmLp6ARjfEo71hWW3PDT0OzrvQJu_8_Gjl0XTZabuKJe0c9og'),
(3, 'Rocket League season 19', 'promo_3.jpg', 'https://www.rocketleague.com/es-es'),
(4, 'Among us', 'promo_4.jpg', 'https://www-innersloth-com.translate.goog/?_x_tr_sl=en&_x_tr_tl=es&_x_tr_hl=es&_x_tr_pto=tc'),
(5, 'Genshin Impact', 'promo_5.jpg', 'https://genshin.hoyoverse.com/es'),
(6, 'Brawl Stars', 'promo_6.jpg', 'https://supercell.com/en/games/brawlstars'),
(7, 'Pokemon TCG Pocket', 'promo_7.jpg', 'https://tcgpocket.pokemon.com/es-es'),
(8, 'Duolingo', 'promo_8.jpg', 'https://es.duolingo.com'),
(9, 'Los sims 4', 'promo_9.jpg', 'https://www.ea.com/es/games/the-sims/the-sims-4');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clicks`
--

CREATE TABLE `clicks` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `ad_id` int(11) NOT NULL,
  `click_time` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `clicks`
--

INSERT INTO `clicks` (`id`, `user_id`, `ad_id`, `click_time`) VALUES
(21, 1, 2, '2025-07-24 20:40:44'),
(22, 1, 1, '2025-07-24 20:40:46'),
(23, 1, 3, '2025-07-24 20:40:47'),
(24, 1, 6, '2025-07-24 20:40:49'),
(25, 1, 5, '2025-07-24 20:40:50'),
(26, 1, 4, '2025-07-24 20:40:51'),
(27, 1, 9, '2025-07-24 20:40:52'),
(28, 1, 8, '2025-07-24 20:40:53'),
(29, 1, 7, '2025-07-24 20:40:54');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`) VALUES
(1, 'Italo Padovan', 'italo@gmail.com', '$2y$10$JJJHv.NoGL9mKom78sU06uGti/8IIUm7QtrV1RhOZ.Mvi8vy3nV2m');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `ads`
--
ALTER TABLE `ads`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `clicks`
--
ALTER TABLE `clicks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `ad_id` (`ad_id`);

--
-- Indices de la tabla `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `ads`
--
ALTER TABLE `ads`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `clicks`
--
ALTER TABLE `clicks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT de la tabla `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `clicks`
--
ALTER TABLE `clicks`
  ADD CONSTRAINT `clicks_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `clicks_ibfk_2` FOREIGN KEY (`ad_id`) REFERENCES `ads` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
