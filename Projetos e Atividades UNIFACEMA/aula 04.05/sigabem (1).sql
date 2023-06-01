-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 05-Maio-2023 às 01:29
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
-- Banco de dados: `sigabem`
--

-- --------------------------------------------------------

--
-- Estrutura da tabela `administrativo`
--

CREATE TABLE `administrativo` (
  `ID_ADM` int(10) NOT NULL,
  `SALARIO_ADM` decimal(45,0) NOT NULL,
  `CARGO_ADM` varchar(15) NOT NULL,
  `ID_FUNCIONARIO` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `funcionarios`
--

CREATE TABLE `funcionarios` (
  `ID_FUNCIONARIO` int(10) NOT NULL,
  `NOME_FUNCIONARIO` varchar(20) NOT NULL,
  `ENDERECO_FUNCIONARIO` varchar(30) NOT NULL,
  `TELEFONE_FUNCIONARIO` varchar(11) NOT NULL,
  `DATAAD_FUNCIONARIO` date NOT NULL,
  `CPF_FUNCIONARIO` varchar(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `funcionarios`
--

INSERT INTO `funcionarios` (`ID_FUNCIONARIO`, `NOME_FUNCIONARIO`, `ENDERECO_FUNCIONARIO`, `TELEFONE_FUNCIONARIO`, `DATAAD_FUNCIONARIO`, `CPF_FUNCIONARIO`) VALUES
(1222, '[value-2]', '[value-3]', '[value-4]', '0000-00-00', '[value-6]'),
(1550, 'CRISTO', '[value-3]', '[value-4]', '0000-00-00', '[value-6]');

-- --------------------------------------------------------

--
-- Estrutura da tabela `motorista`
--

CREATE TABLE `motorista` (
  `ID_MOTORISTA` int(10) NOT NULL,
  `CNH_MOTORISTA` varchar(15) NOT NULL,
  `SALARIO_MOTORISTA` decimal(10,0) NOT NULL,
  `ID_FUNCIONARIO` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `rota`
--

CREATE TABLE `rota` (
  `ID_ROTA` int(11) NOT NULL,
  `LONGITUDE` double NOT NULL,
  `LATITUDE` double NOT NULL,
  `HORAs_ROTA` date NOT NULL,
  `HORAc_ROTA` date NOT NULL,
  `ID_MOTORISTA` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tabelas despejadas
--

--
-- Índices para tabela `administrativo`
--
ALTER TABLE `administrativo`
  ADD PRIMARY KEY (`ID_ADM`),
  ADD KEY `ID_FUNCIONARIO` (`ID_FUNCIONARIO`);

--
-- Índices para tabela `funcionarios`
--
ALTER TABLE `funcionarios`
  ADD PRIMARY KEY (`ID_FUNCIONARIO`);

--
-- Índices para tabela `motorista`
--
ALTER TABLE `motorista`
  ADD PRIMARY KEY (`ID_MOTORISTA`),
  ADD KEY `ID_FUNCIONARIO` (`ID_FUNCIONARIO`);

--
-- Índices para tabela `rota`
--
ALTER TABLE `rota`
  ADD PRIMARY KEY (`ID_ROTA`),
  ADD KEY `ID_MOTORISTA` (`ID_MOTORISTA`);

--
-- AUTO_INCREMENT de tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `administrativo`
--
ALTER TABLE `administrativo`
  MODIFY `ID_ADM` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `funcionarios`
--
ALTER TABLE `funcionarios`
  MODIFY `ID_FUNCIONARIO` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1551;

--
-- AUTO_INCREMENT de tabela `motorista`
--
ALTER TABLE `motorista`
  MODIFY `ID_MOTORISTA` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `rota`
--
ALTER TABLE `rota`
  MODIFY `ID_ROTA` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Restrições para despejos de tabelas
--

--
-- Limitadores para a tabela `administrativo`
--
ALTER TABLE `administrativo`
  ADD CONSTRAINT `FK_ID_ADM` FOREIGN KEY (`ID_ADM`) REFERENCES `funcionarios` (`ID_FUNCIONARIO`);

--
-- Limitadores para a tabela `motorista`
--
ALTER TABLE `motorista`
  ADD CONSTRAINT `FK_ID_MOTORISTA` FOREIGN KEY (`ID_MOTORISTA`) REFERENCES `funcionarios` (`ID_FUNCIONARIO`);

--
-- Limitadores para a tabela `rota`
--
ALTER TABLE `rota`
  ADD CONSTRAINT `FK_ID_ROTA` FOREIGN KEY (`ID_ROTA`) REFERENCES `motorista` (`ID_MOTORISTA`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
