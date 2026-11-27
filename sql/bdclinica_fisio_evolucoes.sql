USE `bdclinica_fisio`;

CREATE TABLE `evolucoes` (
  `idEvolucao` int NOT NULL AUTO_INCREMENT,
  `idPaciente` int NOT NULL,
  `idUsuario` int NOT NULL,
  `descricao` text COLLATE utf8mb4_general_ci NOT NULL,
  `data` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`idEvolucao`),
  KEY `idPaciente` (`idPaciente`),
  KEY `idUsuario` (`idUsuario`),
  CONSTRAINT `evolucoes_ibfk_1` FOREIGN KEY (`idPaciente`) REFERENCES `pacientes` (`idPaciente`) ON DELETE CASCADE,
  CONSTRAINT `evolucoes_ibfk_2` FOREIGN KEY (`idUsuario`) REFERENCES `usuarios` (`idUsuario`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
