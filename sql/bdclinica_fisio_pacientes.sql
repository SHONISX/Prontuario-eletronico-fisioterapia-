USE `bdclinica_fisio`;

CREATE TABLE `pacientes` (
  `idPaciente` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `idade` int DEFAULT NULL,
  `diagnostico` varchar(300) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `queixaPrincipal` varchar(300) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `objetivos` text COLLATE utf8mb4_general_ci,
  `condutas` text COLLATE utf8mb4_general_ci,
  PRIMARY KEY (`idPaciente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
