CREATE DATABASE IF NOT EXISTS jogo_educativo_db;

USE jogo_educativo_db;

CREATE TABLE IF NOT EXISTS pontuacoes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome_jogador VARCHAR(100) NOT NULL,
    pontuacao INT NOT NULL DEFAULT 0,
    nivel_alcancado INT NOT NULL DEFAULT 1,
    data_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Inserções de exemplo (opcional)
INSERT INTO pontuacoes (nome_jogador, pontuacao, nivel_alcancado) VALUES
('Jogador1', 1500, 3),
('Jogador2', 2000, 4),
('Jogador3', 800, 2);

