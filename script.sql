CREATE DATABASE biblioteca;
USE biblioteca;

CREATE TABLE autores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE livros (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    isbn VARCHAR(20),
    ano_publicacao INT,
    autor_id INT,
    CONSTRAINT fk_autor
        FOREIGN KEY (autor_id)
        REFERENCES autores(id)
) ENGINE=InnoDB;

INSERT INTO autores (nome) VALUES ('Autor Exemplo');

INSERT INTO livros (titulo, isbn, ano_publicacao, autor_id)
VALUES ('Livro Válido', '111111111', 2021, 1);

INSERT INTO livros (titulo, isbn, ano_publicacao, autor_id)
VALUES ('Livro Inválido', '222222222', 2022, 999);

SELECT titulo FROM livros;

SELECT * FROM livros
WHERE ano_publicacao > 2020;