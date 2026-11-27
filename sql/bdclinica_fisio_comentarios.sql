USE `bdclinica_fisio`;

CREATE TABLE `comentarios` (
  `idComentario` int NOT NULL AUTO_INCREMENT,
  `idEvolucao` int NOT NULL,
  `idUsuario` int NOT NULL,
  `comentario` text COLLATE utf8mb4_general_ci,
  `dataComentario` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`idComentario`),
  KEY `idEvolucao` (`idEvolucao`),
  KEY `idUsuario` (`idUsuario`),
  CONSTRAINT `comentarios_ibfk_1` FOREIGN KEY (`idEvolucao`) REFERENCES `evolucoes` (`idEvolucao`) ON DELETE CASCADE,
  CONSTRAINT `comentarios_ibfk_2` FOREIGN KEY (`idUsuario`) REFERENCES `usuarios` (`idUsuario`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
