-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 01-Jun-2023 às 03:47
-- Versão do servidor: 10.4.27-MariaDB
-- versão do PHP: 8.2.0

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `fb`
--

-- --------------------------------------------------------

--
-- Estrutura da tabela `clientes`
--

CREATE TABLE `clientes` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) DEFAULT NULL,
  `endereco` varchar(200) DEFAULT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `cpf` varchar(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `clientes`
--

INSERT INTO `clientes` (`id`, `nome`, `endereco`, `telefone`, `cpf`) VALUES
(1, 'ADRIEL VICTOR', 'caxias ma rua Siqueira campos', '99988206958', ''),
(2, '', '', '', ''),
(3, 'João Silva', 'Rua A, 123', '1234567890', ''),
(4, 'Maria Souza', 'Avenida B, 456', '9876543210', ''),
(5, 'João Silva', 'Rua A, 123', '1234567890', ''),
(6, 'Maria Souza', 'Avenida B, 456', '9876543210', ''),
(7, 'João Silva', 'Rua A, 123', '1234567890', ''),
(8, 'João Silva', 'Rua A, 123', '1234567890', ''),
(9, 'ADRIEL VICTOR', 'caxias ma rua Siqueira campos', '99988206958', ''),
(10, '', '', '', ''),
(11, 'João Silva', 'Rua A, 123', '1234567890', ''),
(12, 'Maria Souza', 'Avenida B, 456', '9876543210', ''),
(13, 'João Silva', 'Rua A, 123', '1234567890', ''),
(14, 'Maria Souza', 'Avenida B, 456', '9876543210', ''),
(15, 'João Silva', 'Rua A, 123', '1234567890', ''),
(16, 'João Silva', 'Rua A, 123', '1234567890', ''),
(17, 'ADRIEL VICTOR', 'caxias ma rua Siqueira campos', '99988206958', ''),
(18, '', '', '', ''),
(19, 'João Silva', 'Rua A, 123', '1234567890', ''),
(20, 'Maria Souza', 'Avenida B, 456', '9876543210', ''),
(21, 'João Silva', 'Rua A, 123', '1234567890', ''),
(22, 'Maria Souza', 'Avenida B, 456', '9876543210', ''),
(23, 'João Silva', 'Rua A, 123', '1234567890', ''),
(24, 'João Silva', 'Rua A, 123', '1234567890', ''),
(25, 'joao', 'kgfmaklt', '448845', ''),
(26, '', '', '', ''),
(27, 'calebe', 'ldlmgoekpf', '4564849', ''),
(28, '', '', '', ''),
(29, 'calebe', 'ldlmgoekpf', '4564849', ''),
(30, '', '', '', ''),
(31, 'calebe', 'caxias ma rua Siqueira campos', '99988206958', ''),
(32, '', '', '', ''),
(33, 'jp', 'jdjajkdl', '598489', ''),
(34, '', '', '', ''),
(35, 'Pedro Vinicius', 'Rua 07, Quadra 26 Casa 05', '99988577586', '62131112332'),
(36, 'ADRIEL VICTOR', 'caxias ma rua Siqueira campos', '99988206958', '64702237499'),
(37, 'ADRIEL VICTOR', 'caxias ma rua Siqueira campos', '99988206958', ''),
(38, '', '', '', ''),
(39, 'ADRIEL VICTOR', 'caxias ma rua Siqueira campos', '99988206958', ''),
(40, '', '', '', '');

-- --------------------------------------------------------

--
-- Estrutura da tabela `funcionarios`
--

CREATE TABLE `funcionarios` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) DEFAULT NULL,
  `cargo` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `funcionarios`
--

INSERT INTO `funcionarios` (`id`, `nome`, `cargo`) VALUES
(1, '', ''),
(2, '', ''),
(3, '', ''),
(4, '', ''),
(5, '', ''),
(6, '', '');

-- --------------------------------------------------------

--
-- Estrutura da tabela `itens_venda`
--

CREATE TABLE `itens_venda` (
  `id` int(11) NOT NULL,
  `venda_id` int(11) DEFAULT NULL,
  `produto_id` int(11) DEFAULT NULL,
  `quantidade` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `itens_venda`
--

INSERT INTO `itens_venda` (`id`, `venda_id`, `produto_id`, `quantidade`) VALUES
(1, 1, 1, 2),
(2, 1, 1, 2),
(3, 1, 2, 3),
(13, 14, 3, 5),
(14, 16, 1, 2),
(15, 18, 1, 3),
(16, 20, 39, 2),
(17, 22, 41, 10),
(18, 24, 1, 1),
(20, 26, 39, 2),
(21, 27, 20, 13),
(22, 28, 1, 13),
(23, 29, 25, 3),
(24, 31, 3, 2);

-- --------------------------------------------------------

--
-- Estrutura da tabela `produtos`
--

CREATE TABLE `produtos` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) DEFAULT NULL,
  `preco` decimal(10,2) DEFAULT NULL,
  `estoque` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `produtos`
--

INSERT INTO `produtos` (`id`, `nome`, `preco`, `estoque`) VALUES
(1, 'Paracetamol', '10.50', 50),
(2, 'Dipirona', '8.75', 30),
(3, 'Ibuprofeno', '12.25', 40),
(4, 'Paracetamol', '10.50', 50),
(5, 'Dipirona', '8.75', 30),
(6, 'Ibuprofeno', '12.25', 40),
(7, 'Paracetamol', '10.50', 50),
(8, 'Dipirona', '8.75', 30),
(9, 'Ibuprofeno', '12.25', 40),
(10, 'Paracetamol', '10.50', 50),
(11, 'Dipirona', '8.75', 30),
(12, 'Ibuprofeno', '12.25', 40),
(13, 'Paracetamol', '10.50', 50),
(14, 'Dipirona', '8.75', 30),
(15, 'Ibuprofeno', '12.25', 40),
(16, 'Paracetamol', '10.50', 50),
(17, 'Dipirona', '8.75', 30),
(18, 'Ibuprofeno', '12.25', 40),
(19, 'Paracetamol', '10.50', 50),
(20, 'Dipirona', '8.75', 30),
(21, 'Ibuprofeno', '12.25', 40),
(22, 'Paracetamol', '10.50', 50),
(23, 'Dipirona', '8.75', 30),
(24, 'Ibuprofeno', '12.25', 40),
(25, 'Paracetamol', '10.50', 50),
(26, 'Dipirona', '8.75', 30),
(27, 'Ibuprofeno', '12.25', 40),
(28, '', '0.00', 0),
(29, '', '0.00', 0),
(30, '', '0.00', 0),
(31, '', '0.00', 0),
(32, '', '0.00', 0),
(33, '', '0.00', 0),
(34, '', '0.00', 0),
(35, '', '0.00', 0),
(36, 'benzentacil', '50.00', 100),
(37, '', '0.00', 0),
(38, '', '0.00', 0),
(39, 'buscopan', '60.00', 80),
(40, '', '0.00', 0),
(41, 'gota do zeca', '20.00', 80),
(42, '', '0.00', 0);

-- --------------------------------------------------------

--
-- Estrutura da tabela `vendas`
--

CREATE TABLE `vendas` (
  `id` int(11) NOT NULL,
  `cliente_id` int(11) DEFAULT NULL,
  `data_venda` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `vendas`
--

INSERT INTO `vendas` (`id`, `cliente_id`, `data_venda`) VALUES
(1, 1, '2023-05-30'),
(3, 1, '2023-05-30'),
(4, 2, '2023-05-30'),
(6, 1, '2023-05-30'),
(7, 1, '2023-05-30'),
(8, 2, '2023-05-30'),
(9, 3, '2023-05-30'),
(10, 1, '2023-05-30'),
(11, 1, '2023-05-30'),
(12, 2, '2023-05-30'),
(13, 3, '2023-05-30'),
(14, 4, '2023-05-30'),
(16, 25, '2023-05-31'),
(18, 31, '2023-05-31'),
(20, 25, '2023-05-31'),
(22, 12, '2023-05-31'),
(24, 1, '2023-05-24'),
(25, 17, '2023-05-31'),
(26, 16, '2023-05-31'),
(27, 10, '2023-05-31'),
(28, 35, '2023-05-31'),
(29, 2, '2023-05-31'),
(31, 39, '2023-05-31');

--
-- Índices para tabelas despejadas
--

--
-- Índices para tabela `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id`);

--
-- Índices para tabela `funcionarios`
--
ALTER TABLE `funcionarios`
  ADD PRIMARY KEY (`id`);

--
-- Índices para tabela `itens_venda`
--
ALTER TABLE `itens_venda`
  ADD PRIMARY KEY (`id`),
  ADD KEY `venda_id` (`venda_id`),
  ADD KEY `produto_id` (`produto_id`);

--
-- Índices para tabela `produtos`
--
ALTER TABLE `produtos`
  ADD PRIMARY KEY (`id`);

--
-- Índices para tabela `vendas`
--
ALTER TABLE `vendas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cliente_id` (`cliente_id`);

--
-- AUTO_INCREMENT de tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `clientes`
--
ALTER TABLE `clientes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT de tabela `funcionarios`
--
ALTER TABLE `funcionarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `itens_venda`
--
ALTER TABLE `itens_venda`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT de tabela `produtos`
--
ALTER TABLE `produtos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT de tabela `vendas`
--
ALTER TABLE `vendas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- Restrições para despejos de tabelas
--

--
-- Limitadores para a tabela `itens_venda`
--
ALTER TABLE `itens_venda`
  ADD CONSTRAINT `itens_venda_ibfk_1` FOREIGN KEY (`venda_id`) REFERENCES `vendas` (`id`),
  ADD CONSTRAINT `itens_venda_ibfk_2` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`);

--
-- Limitadores para a tabela `vendas`
--
ALTER TABLE `vendas`
  ADD CONSTRAINT `vendas_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
