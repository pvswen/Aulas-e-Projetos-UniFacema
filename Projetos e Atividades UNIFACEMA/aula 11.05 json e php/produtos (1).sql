-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 12-Maio-2023 às 01:52
-- Versão do servidor: 10.4.20-MariaDB
-- versão do PHP: 7.3.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `lojazul`
--

-- --------------------------------------------------------

--
-- Estrutura da tabela `produtos`
--

CREATE TABLE `produtos` (
  `id_Produto` int(11) NOT NULL,
  `nome_Produto` varchar(45) NOT NULL,
  `valor_Produto` double NOT NULL,
  `qtd_Produto` int(11) NOT NULL,
  `Desc_Produto` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Extraindo dados da tabela `produtos`
--

INSERT INTO `produtos` (`id_Produto`, `nome_Produto`, `valor_Produto`, `qtd_Produto`, `Desc_Produto`) VALUES
(1, 'Produto A', 10.99, 5, 'Esta é a descrição do Produto A.'),
(2, 'Produto B', 15.49, 8, 'Aqui está a descrição do Produto B.'),
(3, 'Produto C', 20.99, 3, 'Essa é a descrição do Produto C.'),
(4, 'Produto D', 5.99, 12, 'Descrição do Produto D.'),
(5, 'Produto E', 8.99, 7, 'Esta é a descrição do Produto E.'),
(6, 'Produto F', 12.99, 2, 'Aqui está a descrição do Produto F.'),
(7, 'Produto G', 9.99, 6, 'Essa é a descrição do Produto G.'),
(8, 'Produto H', 18.99, 4, 'Descrição do Produto H.'),
(9, 'Produto I', 14.99, 9, 'Esta é a descrição do Produto I.'),
(10, 'Produto J', 7.99, 1, 'Aqui está a descrição do Produto J.'),
(11, 'Produto K', 11.99, 3, 'Essa é a descrição do Produto K.'),
(12, 'Produto L', 9.49, 6, 'Descrição do Produto L.'),
(13, 'Produto M', 16.99, 2, 'Esta é a descrição do Produto M.'),
(14, 'Produto N', 22.49, 4, 'Aqui está a descrição do Produto N.'),
(15, 'Produto O', 7.99, 7, 'Essa é a descrição do Produto O.'),
(16, 'Produto P', 12.99, 3, 'Descrição do Produto P.'),
(17, 'Produto Q', 19.99, 5, 'Esta é a descrição do Produto Q.'),
(18, 'Produto R', 13.99, 10, 'Aqui está a descrição do Produto R.'),
(19, 'Produto S', 6.99, 8, 'Essa é a descrição do Produto S.'),
(20, 'Produto T', 9.99, 3, 'Descrição do Produto T.');

--
-- Índices para tabelas despejadas
--

--
-- Índices para tabela `produtos`
--
ALTER TABLE `produtos`
  ADD PRIMARY KEY (`id_Produto`);

--
-- AUTO_INCREMENT de tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `produtos`
--
ALTER TABLE `produtos`
  MODIFY `id_Produto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
