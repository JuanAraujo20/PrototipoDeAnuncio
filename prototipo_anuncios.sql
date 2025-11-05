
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
(1, 'FC Barcelona', 'img1.jpg', 'https://store.fcbarcelona.com/es'),
(2, 'Fortnite', 'img2.jpg', 'https://www.fortnite.com/?lang=es-ES'),
(3, 'Spotify', 'img3.jpg', 'https://open.spotify.com/intl-es'),
(4, 'Playstation', 'img4.jpg', 'https://www.playstation.com/es-ar/'),
(5, 'Samsung', 'img5.jpg', 'https://www.samsung.com/latin/smartphones/galaxy-z-flip7/?cid=latin_pd_search_google_galaxy-z-flip7_launch_foldables_kwd-generic_selam_consideration&gad_source=1&gad_campaignid=23029489917&gbraid=0AAAABAdRyMjngcCytZKwP0ZRhmyPoJFnp&gclid=Cj0KCQjw35bIBhDqAR'),
(6, 'Nike', 'img6.jpg', 'https://www.nike.com/us/es/'),
(7, 'Adidas', 'img7.jpg', 'https://www.adidas.com/us'),
(8, 'Rocket League', 'img8.jpg', 'https://www.rocketleague.com/es-es/'),
(9, 'Minecraft', 'img9.jpg', 'https://www.minecraft.net/es-es');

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
(2, 1, 4, '2025-11-02 00:57:51'),
(3, 1, 1, '2025-11-02 01:07:44'),
(4, 1, 9, '2025-11-02 01:16:17'),
(5, 1, 9, '2025-11-02 01:16:27'),
(6, 2, 9, '2025-11-02 02:21:12'),
(7, 2, 9, '2025-11-02 02:21:17'),
(8, 2, 9, '2025-11-02 02:21:20'),
(9, 2, 9, '2025-11-02 02:21:23'),
(10, 2, 9, '2025-11-02 02:21:26'),
(11, 2, 9, '2025-11-02 02:21:29'),
(12, 2, 9, '2025-11-02 02:21:32'),
(13, 2, 9, '2025-11-02 02:21:51'),
(14, 2, 9, '2025-11-02 02:29:07'),
(15, 2, 9, '2025-11-02 02:29:11'),
(16, 2, 9, '2025-11-02 02:30:27'),
(17, 2, 9, '2025-11-02 02:42:19'),
(18, 2, 9, '2025-11-02 02:42:23'),
(19, 2, 9, '2025-11-02 02:42:45'),
(20, 2, 9, '2025-11-02 02:44:31'),
(21, 2, 9, '2025-11-02 02:45:48'),
(22, 2, 9, '2025-11-02 02:49:06'),
(23, 2, 1, '2025-11-02 02:53:07'),
(24, 2, 2, '2025-11-02 02:53:17'),
(25, 2, 4, '2025-11-02 02:53:31'),
(26, 2, 5, '2025-11-02 02:53:36'),
(27, 2, 9, '2025-11-02 02:53:40'),
(28, 2, 9, '2025-11-02 02:53:44'),
(29, 2, 8, '2025-11-02 02:53:48'),
(30, 2, 9, '2025-11-02 02:53:52'),
(31, 2, 1, '2025-11-02 02:56:24'),
(32, 2, 2, '2025-11-02 02:56:32'),
(33, 2, 9, '2025-11-02 02:56:35'),
(34, 2, 3, '2025-11-02 02:56:38'),
(35, 2, 3, '2025-11-02 02:56:41'),
(36, 2, 3, '2025-11-02 02:56:44'),
(37, 2, 9, '2025-11-02 02:56:47'),
(38, 2, 4, '2025-11-02 02:56:50'),
(39, 2, 4, '2025-11-02 02:56:54'),
(40, 2, 3, '2025-11-02 02:56:59'),
(41, 2, 5, '2025-11-02 02:57:03'),
(42, 2, 5, '2025-11-02 02:57:08'),
(43, 2, 5, '2025-11-02 02:57:11'),
(44, 2, 1, '2025-11-02 02:59:11'),
(45, 2, 9, '2025-11-02 02:59:23'),
(46, 2, 5, '2025-11-02 02:59:25'),
(47, 2, 6, '2025-11-02 02:59:30'),
(48, 2, 7, '2025-11-02 02:59:36'),
(49, 2, 8, '2025-11-02 02:59:42'),
(50, 2, 9, '2025-11-02 02:59:46'),
(51, 2, 3, '2025-11-02 02:59:54'),
(52, 2, 4, '2025-11-02 02:59:58'),
(53, 2, 1, '2025-11-02 03:05:58'),
(54, 1, 1, '2025-11-02 03:06:19'),
(55, 1, 2, '2025-11-02 03:06:26'),
(56, 1, 3, '2025-11-02 03:06:30'),
(57, 1, 4, '2025-11-02 03:06:35'),
(58, 1, 5, '2025-11-02 03:06:41'),
(59, 1, 6, '2025-11-02 03:06:44'),
(60, 1, 7, '2025-11-02 03:06:50'),
(61, 1, 8, '2025-11-02 03:06:54'),
(62, 1, 9, '2025-11-02 03:06:58'),
(63, 1, 2, '2025-11-02 03:07:09'),
(64, 1, 3, '2025-11-02 03:13:10'),
(65, 1, 4, '2025-11-02 03:13:15'),
(66, 1, 5, '2025-11-02 03:13:18'),
(67, 1, 6, '2025-11-02 03:13:21'),
(68, 1, 7, '2025-11-02 03:13:30'),
(69, 1, 8, '2025-11-02 03:13:37'),
(70, 1, 9, '2025-11-02 03:13:41'),
(71, 1, 2, '2025-11-02 03:13:47'),
(72, 2, 1, '2025-11-02 13:25:06'),
(73, 2, 2, '2025-11-02 13:25:14'),
(74, 3, 1, '2025-11-02 18:50:51'),
(75, 4, 1, '2025-11-04 18:30:18'),
(76, 4, 2, '2025-11-04 18:31:07'),
(77, 4, 5, '2025-11-04 18:32:46'),
(78, 4, 7, '2025-11-04 18:33:54'),
(79, 4, 1, '2025-11-04 18:41:14'),
(80, 5, 1, '2025-11-04 18:50:18'),
(81, 4, 6, '2025-11-04 21:21:15'),
(82, 4, 3, '2025-11-04 22:39:43');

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
(1, 'juan', 'juan1@gmail.com', '$2y$10$uhSk4LrfrKOEhA/rE39tEOtJoy2j.br8rW8rHDYOQcvBn1NXKcP5S'),
(2, 'Salomonchi', 'salomonchi@gmail.com', '$2y$10$iIyJSXxCDk7l8QgxQj19XucDVfPyiwjoWeXNBZqkPCcnC3bV5spzq'),
(3, 'juan ', 'juan123@gmail.com', '$2y$10$R6kNGhGtu06QIeJq.QobhuUsLC2yvwyZuAuO1Asbtdpz5Wk.wgC6q'),
(4, 'juanchi', 'juan@gmail.com', '$2y$10$WOUUGekv7T6fGienuzlg9OwIoFAKNz.SJBPkgz3y5iCwB6xJ8k4Xm'),
(5, 'mike', 'mike@gmail.com', '$2y$10$vLhgxTpPluVl2YCYodf7S.BngF0.r6YYoCEwyXINYJCsEarQszO.2');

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
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=83;

--
-- AUTO_INCREMENT de la tabla `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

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
