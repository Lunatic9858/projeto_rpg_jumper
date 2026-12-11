-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 12/12/2026 às 00:05
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `jumper_rpg`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `herois`
--

CREATE TABLE `herois` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `classe` varchar(50) NOT NULL,
  `raca` enum('Humano','Elfo','Anão','Orc') NOT NULL,
  `nivel` varchar(50) DEFAULT '0',
  `bio` text NOT NULL,
  `hp_maximo` int(11) NOT NULL,
  `hp_atual` int(11) NOT NULL DEFAULT 0,
  `avatar` varchar(255) DEFAULT 'avatar-atual.jpg',
  `elemento` enum('Fogo','Agua','Terra','Ar','Nenhum') DEFAULT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `herois`
--

INSERT INTO `herois` (`id`, `nome`, `classe`, `raca`, `nivel`, `bio`, `hp_maximo`, `hp_atual`, `avatar`, `elemento`, `usuario_id`, `criado_em`) VALUES
(4, 'Moon', 'Mago', 'Humano', '17', '', 100, 80, 'uploads/avatar_4.png', NULL, 1, '2026-10-28 22:29:25'),
(11, 'Lunatic', 'Mago', 'Humano', '13', 'jllllkn.n.lyiugoiuguygul.', 22, 0, 'uploads/avatar_11.jpg', NULL, 1, '2026-08-26 22:29:25');

-- --------------------------------------------------------

--
-- Estrutura para tabela `itens`
--

CREATE TABLE `itens` (
  `id` int(11) NOT NULL,
  `heroi_id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `tipo` enum('arma','armadura','acessorio','poçao') NOT NULL,
  `bonus_ataque` int(11) NOT NULL DEFAULT 0,
  `bonus_defesa` int(11) NOT NULL DEFAULT 0,
  `quantidade` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `itens`
--

INSERT INTO `itens` (`id`, `heroi_id`, `nome`, `tipo`, `bonus_ataque`, `bonus_defesa`, `quantidade`) VALUES
(6, 11, 'sword of chaos', 'arma', 23, 0, 1),
(7, 11, 'sword of chaos', 'arma', 23, 0, 1),
(8, 4, 'sword of chaos', 'arma', 23, 0, 1),
(9, 4, 'sword of chaos', 'arma', 23, 0, 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `nick` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `senha_hash` varchar(2550) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `usuarios`
--

INSERT INTO `usuarios` (`id`, `nome`, `nick`, `email`, `senha_hash`) VALUES
(1, 'Leandro', 'Luna', 'pleo98238@gmail.com', '$2y$10$ln2QbyPedPkMD2TtrVeAruSp8vRuesj/JQizxepFDT3V3BEB7Vm4y'),
(5, 'leo', 'Moon', 'mlunatic558@gmail.com', '$2y$10$V2fcVO2BP7CUvtfhWaq5XezphyVKtXt2pgPmJ/W/8VvxZoTzEQIRu');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `herois`
--
ALTER TABLE `herois`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `itens`
--
ALTER TABLE `itens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `heroi_id` (`heroi_id`);

--
-- Índices de tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `herois`
--
ALTER TABLE `herois`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT de tabela `itens`
--
ALTER TABLE `itens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `herois`
--
ALTER TABLE `herois`
  ADD CONSTRAINT `herois_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`);

--
-- Restrições para tabelas `itens`
--
ALTER TABLE `itens`
  ADD CONSTRAINT `itens_ibfk_1` FOREIGN KEY (`heroi_id`) REFERENCES `herois` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
