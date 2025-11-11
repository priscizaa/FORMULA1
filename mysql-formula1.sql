drop database if exists formula1;
create database formula1;
use formula1;

-- TABELAS
CREATE TABLE pais (
    id_pais INT AUTO_INCREMENT PRIMARY KEY,
    nome_pais VARCHAR(50) NOT NULL UNIQUE,
    continente VARCHAR(50) NOT NULL
);

CREATE TABLE equipe (
    id_equipe INT AUTO_INCREMENT PRIMARY KEY,
    nome_equipe VARCHAR(50) NOT NULL UNIQUE,
    chefe_equipe VARCHAR(50) NOT NULL
);

CREATE TABLE piloto (
    id_piloto INT AUTO_INCREMENT PRIMARY KEY,
    nome_piloto VARCHAR(50) NOT NULL,
    id_equipe INT NOT NULL,
    id_pais INT NOT NULL,
    FOREIGN KEY (id_equipe) REFERENCES equipe(id_equipe),
    FOREIGN KEY (id_pais) REFERENCES pais(id_pais)
);

CREATE TABLE campeonato (
    id_campeonato INT AUTO_INCREMENT PRIMARY KEY,
    ano_campeonato YEAR NOT NULL UNIQUE CHECK (ano_campeonato >= 2000)
);

CREATE TABLE grande_premio (
    id_gp INT AUTO_INCREMENT PRIMARY KEY,
    nome_gp VARCHAR(50) NOT NULL,
    data_gp DATE NOT NULL,
    numero_voltas INT NOT NULL CHECK (numero_voltas > 0),
    id_pais INT NOT NULL,
    id_campeonato INT NOT NULL,
    FOREIGN KEY (id_pais) REFERENCES pais(id_pais),
    FOREIGN KEY (id_campeonato) REFERENCES campeonato(id_campeonato)
);

CREATE TABLE pontuacao (
    id_pontuacao INT AUTO_INCREMENT PRIMARY KEY,
    pontos INT NOT NULL CHECK (pontos >= 0)
);

CREATE TABLE obtem_piloto_grande_pr (
    id_piloto INT NOT NULL,
    id_gp INT NOT NULL,
    id_pontuacao INT NOT NULL,
    PRIMARY KEY (id_piloto, id_gp),
    FOREIGN KEY (id_piloto) REFERENCES piloto(id_piloto),
    FOREIGN KEY (id_gp) REFERENCES grande_premio(id_gp),
    FOREIGN KEY (id_pontuacao) REFERENCES pontuacao(id_pontuacao)
);

-- INSERÇÕES (10 registros em cada tabela)
INSERT INTO pais (nome_pais, continente) VALUES
('Brasil', 'América do Sul'),
('Itália', 'Europa'),
('Reino Unido', 'Europa'),
('Alemanha', 'Europa'),
('Espanha', 'Europa'),
('França', 'Europa'),
('Japão', 'Ásia'),
('Austrália', 'Oceania'),
('Canadá', 'América do Norte'),
('Estados Unidos', 'América do Norte');

INSERT INTO equipe (nome_equipe, chefe_equipe) VALUES
('Ferrari', 'Mattia Binotto'),
('Mercedes', 'Toto Wolff'),
('Red Bull', 'Christian Horner'),
('McLaren', 'Andrea Stella'),
('Aston Martin', 'Mike Krack'),
('Alpine', 'Bruno Famin'),
('AlphaTauri', 'Laurent Mekies'),
('Williams', 'James Vowles'),
('Haas', 'Ayao Komatsu'),
('Sauber', 'Andreas Seidl');

INSERT INTO piloto (nome_piloto, id_equipe, id_pais) VALUES
('Lewis Hamilton', 2, 3),
('Charles Leclerc', 1, 2),
('Max Verstappen', 3, 4),
('Lando Norris', 4, 3),
('Fernando Alonso', 5, 5),
('Pierre Gasly', 6, 6),
('Yuki Tsunoda', 7, 7),
('Alex Albon', 8, 8),
('Kevin Magnussen', 9, 4),
('Valtteri Bottas', 10, 4);

INSERT INTO campeonato (ano_campeonato) VALUES
(2016), (2017), (2018), (2019), (2020),
(2021), (2022), (2023), (2024), (2025);

INSERT INTO grande_premio (nome_gp, data_gp, numero_voltas, id_pais, id_campeonato) VALUES
('GP do Brasil', '2025-03-20', 71, 1, 10),
('GP da Itália', '2025-04-10', 53, 2, 10),
('GP do Japão', '2025-05-15', 58, 7, 10),
('GP da Austrália', '2025-06-01', 58, 8, 10),
('GP do Canadá', '2025-07-05', 70, 9, 10),
('GP da Espanha', '2025-08-12', 66, 5, 10),
('GP da França', '2025-09-18', 53, 6, 10),
('GP da Alemanha', '2025-10-10', 60, 4, 10),
('GP dos EUA', '2025-11-02', 56, 10, 10),
('GP do Reino Unido', '2025-12-01', 52, 3, 10);

INSERT INTO pontuacao (pontos) VALUES
(25), (18), (15), (12), (10), (8), (6), (4), (2), (1);

INSERT INTO obtem_piloto_grande_pr (id_piloto, id_gp, id_pontuacao) VALUES
(1, 1, 1),
(2, 1, 2),
(3, 1, 3),
(1, 2, 1),
(2, 2, 3),
(3, 2, 2),
(4, 3, 1),
(5, 3, 4),
(6, 4, 2),
(7, 4, 3);

-- COMANDOS SOLICITADOS

SET SQL_SAFE_UPDATES = 0;
DELETE FROM piloto WHERE nome_piloto = 'Kevin Magnussen';
SET SQL_SAFE_UPDATES = 1;

UPDATE equipe
SET chefe_equipe = 'Franz Tost'
WHERE nome_equipe = 'AlphaTauri';

SELECT nome_piloto, nome_equipe
FROM piloto
INNER JOIN equipe USING (id_equipe)
ORDER BY nome_piloto ASC;

SELECT nome_gp, numero_voltas
FROM grande_premio
WHERE numero_voltas BETWEEN 55 AND 70
AND id_pais IN (4, 5, 6);

SELECT p.nome_piloto, e.nome_equipe
FROM piloto p
INNER JOIN equipe e ON p.id_equipe = e.id_equipe
WHERE e.nome_equipe LIKE '%Red%';

SELECT p.nome_piloto, e.nome_equipe
FROM piloto p
INNER JOIN equipe e ON p.id_equipe = e.id_equipe
WHERE e.nome_equipe NOT LIKE '%Ferrari%';
