-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: mysql
-- Tempo de geração: 09/09/2025 às 00:50
-- Versão do servidor: 8.0.43
-- Versão do PHP: 8.2.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `matheus_p_db`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `departamento`
--

CREATE TABLE `departamento` (
  `id_departamento` int NOT NULL,
  `nome_departamento` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `departamento`
--

INSERT INTO `departamento` (`id_departamento`, `nome_departamento`) VALUES
(1, 'Vendas'),
(2, 'TI'),
(3, 'RH'),
(4, 'Diretoria'),
(5, 'Vendas'),
(6, 'TI'),
(7, 'RH'),
(8, 'Diretoria');

-- --------------------------------------------------------

--
-- Estrutura para tabela `funcionarios`
--

CREATE TABLE `funcionarios` (
  `id_funcionario` int NOT NULL,
  `nome_funcionario` varchar(100) NOT NULL,
  `salario` decimal(10,0) NOT NULL,
  `id_departamento` int DEFAULT NULL,
  `id_gerente` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `funcionarios`
--

INSERT INTO `funcionarios` (`id_funcionario`, `nome_funcionario`, `salario`, `id_departamento`, `id_gerente`) VALUES
(1, 'Carlos Santana', 9000, 4, NULL),
(2, 'Beatriz Lima', 6500, 2, 1),
(3, 'Fernando Alves', 6800, 1, 1),
(4, 'Ana Silva', 3000, 1, 3),
(5, 'Bruno Costa', 2200, 1, 3),
(6, 'Daniel Martins', 4500, 2, 2),
(7, 'Eduarda Gomes', 6200, 2, 2),
(8, 'Gustavo Borges', 3500, 3, 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `funcionarios_projetos`
--

CREATE TABLE `funcionarios_projetos` (
  `id_funcionario` int NOT NULL,
  `id_projeto` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `funcionarios_projetos`
--

INSERT INTO `funcionarios_projetos` (`id_funcionario`, `id_projeto`) VALUES
(4, 1),
(6, 1),
(6, 2),
(4, 3),
(7, 4);

-- --------------------------------------------------------

--
-- Estrutura para tabela `projetos`
--

CREATE TABLE `projetos` (
  `id_projeto` int NOT NULL,
  `nome_projeto` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `projetos`
--

INSERT INTO `projetos` (`id_projeto`, `nome_projeto`) VALUES
(1, 'Sistema de CRM'),
(2, 'Aplicativo Mobile Interno'),
(3, 'Campanha de Fim de Ano'),
(4, 'Reestruturação de Servidores'),
(5, 'Projeto Secreto');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `departamento`
--
ALTER TABLE `departamento`
  ADD PRIMARY KEY (`id_departamento`);

--
-- Índices de tabela `funcionarios`
--
ALTER TABLE `funcionarios`
  ADD PRIMARY KEY (`id_funcionario`),
  ADD KEY `id_departamento` (`id_departamento`);

--
-- Índices de tabela `funcionarios_projetos`
--
ALTER TABLE `funcionarios_projetos`
  ADD PRIMARY KEY (`id_funcionario`,`id_projeto`),
  ADD KEY `id_projeto` (`id_projeto`);

--
-- Índices de tabela `projetos`
--
ALTER TABLE `projetos`
  ADD PRIMARY KEY (`id_projeto`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `departamento`
--
ALTER TABLE `departamento`
  MODIFY `id_departamento` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de tabela `funcionarios`
--
ALTER TABLE `funcionarios`
  MODIFY `id_funcionario` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de tabela `projetos`
--
ALTER TABLE `projetos`
  MODIFY `id_projeto` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `funcionarios`
--
ALTER TABLE `funcionarios`
  ADD CONSTRAINT `funcionarios_ibfk_1` FOREIGN KEY (`id_departamento`) REFERENCES `departamento` (`id_departamento`);

--
-- Restrições para tabelas `funcionarios_projetos`
--
ALTER TABLE `funcionarios_projetos`
  ADD CONSTRAINT `funcionarios_projetos_ibfk_1` FOREIGN KEY (`id_funcionario`) REFERENCES `funcionarios` (`id_funcionario`),
  ADD CONSTRAINT `funcionarios_projetos_ibfk_2` FOREIGN KEY (`id_projeto`) REFERENCES `projetos` (`id_projeto`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
