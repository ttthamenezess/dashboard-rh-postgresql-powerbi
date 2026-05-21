-- ==========================================================
-- Projeto: Dashboard de Recursos Humanos
-- Banco: PostgreSQL
-- Autor: Projeto de Portfólio
-- ==========================================================

-- Crie o banco manualmente no pgAdmin ou execute:
-- CREATE DATABASE dashboard_rh;

-- Após criar o banco dashboard_rh, conecte nele e execute o script abaixo.

-- ==========================================================
-- LIMPEZA OPCIONAL
-- ==========================================================

DROP VIEW IF EXISTS vw_desligamentos_rh;
DROP VIEW IF EXISTS vw_desempenho_rh;
DROP VIEW IF EXISTS vw_frequencia_rh;
DROP VIEW IF EXISTS vw_colaboradores_rh;

DROP TABLE IF EXISTS desligamentos;
DROP TABLE IF EXISTS desempenho;
DROP TABLE IF EXISTS frequencia;
DROP TABLE IF EXISTS salarios;
DROP TABLE IF EXISTS colaboradores;
DROP TABLE IF EXISTS cargos;
DROP TABLE IF EXISTS departamentos;

-- ==========================================================
-- CRIAÇÃO DAS TABELAS
-- ==========================================================

CREATE TABLE departamentos (
    id_departamento SERIAL PRIMARY KEY,
    nome_departamento VARCHAR(100) NOT NULL
);

CREATE TABLE cargos (
    id_cargo SERIAL PRIMARY KEY,
    nome_cargo VARCHAR(100) NOT NULL,
    nivel VARCHAR(50)
);

CREATE TABLE colaboradores (
    id_colaborador SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    genero VARCHAR(30),
    data_nascimento DATE,
    data_admissao DATE NOT NULL,
    status VARCHAR(30) NOT NULL,
    id_departamento INT,
    id_cargo INT,

    CONSTRAINT fk_colaborador_departamento
        FOREIGN KEY (id_departamento)
        REFERENCES departamentos(id_departamento),

    CONSTRAINT fk_colaborador_cargo
        FOREIGN KEY (id_cargo)
        REFERENCES cargos(id_cargo)
);

CREATE TABLE salarios (
    id_salario SERIAL PRIMARY KEY,
    id_colaborador INT NOT NULL,
    salario NUMERIC(10,2) NOT NULL,
    data_inicio DATE NOT NULL,

    CONSTRAINT fk_salario_colaborador
        FOREIGN KEY (id_colaborador)
        REFERENCES colaboradores(id_colaborador)
);

CREATE TABLE frequencia (
    id_frequencia SERIAL PRIMARY KEY,
    id_colaborador INT NOT NULL,
    data_registro DATE NOT NULL,
    faltas INT DEFAULT 0,
    atrasos_minutos INT DEFAULT 0,
    horas_extras NUMERIC(5,2) DEFAULT 0,

    CONSTRAINT fk_frequencia_colaborador
        FOREIGN KEY (id_colaborador)
        REFERENCES colaboradores(id_colaborador)
);

CREATE TABLE desempenho (
    id_desempenho SERIAL PRIMARY KEY,
    id_colaborador INT NOT NULL,
    data_avaliacao DATE NOT NULL,
    nota_desempenho NUMERIC(4,2),
    observacao TEXT,

    CONSTRAINT fk_desempenho_colaborador
        FOREIGN KEY (id_colaborador)
        REFERENCES colaboradores(id_colaborador)
);

CREATE TABLE desligamentos (
    id_desligamento SERIAL PRIMARY KEY,
    id_colaborador INT NOT NULL,
    data_desligamento DATE NOT NULL,
    motivo VARCHAR(150),
    tipo_desligamento VARCHAR(50),

    CONSTRAINT fk_desligamento_colaborador
        FOREIGN KEY (id_colaborador)
        REFERENCES colaboradores(id_colaborador)
);

-- ==========================================================
-- INSERTS
-- ==========================================================

INSERT INTO departamentos (nome_departamento) VALUES
('Recursos Humanos'),
('Tecnologia'),
('Financeiro'),
('Comercial'),
('Atendimento'),
('Operações'),
('Marketing');

INSERT INTO cargos (nome_cargo, nivel) VALUES
('Assistente de RH', 'Júnior'),
('Analista de Dados', 'Júnior'),
('Analista Financeiro', 'Pleno'),
('Vendedor', 'Júnior'),
('Atendente', 'Júnior'),
('Coordenador de Operações', 'Sênior'),
('Analista de Marketing', 'Pleno'),
('Desenvolvedor Back-end', 'Pleno'),
('Supervisor de Atendimento', 'Sênior');

INSERT INTO colaboradores 
(nome, genero, data_nascimento, data_admissao, status, id_departamento, id_cargo) 
VALUES
('Ana Paula Santos', 'Feminino', '1995-04-12', '2023-01-10', 'Ativo', 1, 1),
('Bruno Henrique Lima', 'Masculino', '1992-08-25', '2022-11-05', 'Ativo', 2, 2),
('Carla Mendes Oliveira', 'Feminino', '1989-03-18', '2021-06-15', 'Ativo', 3, 3),
('Diego Ramos Silva', 'Masculino', '1998-12-02', '2024-02-01', 'Ativo', 4, 4),
('Fernanda Costa Almeida', 'Feminino', '1996-07-30', '2023-09-12', 'Ativo', 5, 5),
('Gabriel Souza Martins', 'Masculino', '1987-01-22', '2020-03-20', 'Ativo', 6, 6),
('Helena Rocha Pereira', 'Feminino', '1993-10-09', '2022-05-08', 'Ativo', 7, 7),
('Igor Batista Fernandes', 'Masculino', '1991-11-14', '2021-08-19', 'Ativo', 2, 8),
('Juliana Ferreira Gomes', 'Feminino', '1999-05-27', '2024-01-15', 'Ativo', 5, 5),
('Lucas Andrade Moreira', 'Masculino', '1994-02-11', '2023-04-03', 'Ativo', 4, 4),
('Mariana Lopes Vieira', 'Feminino', '1990-09-05', '2020-10-21', 'Ativo', 1, 1),
('Nicolas Pereira Dias', 'Masculino', '1997-06-17', '2023-07-01', 'Ativo', 2, 2),
('Patricia Nunes Carvalho', 'Feminino', '1988-12-28', '2019-02-14', 'Ativo', 3, 3),
('Rafael Oliveira Castro', 'Masculino', '1995-01-19', '2022-12-10', 'Desligado', 6, 6),
('Sofia Martins Ribeiro', 'Feminino', '1998-04-03', '2024-03-05', 'Ativo', 7, 7),
('Thiago Almeida Barbosa', 'Masculino', '1992-07-08', '2021-01-25', 'Desligado', 4, 4),
('Vanessa Rocha Lima', 'Feminino', '1996-11-23', '2023-08-14', 'Ativo', 5, 9),
('William Santos Reis', 'Masculino', '1986-05-16', '2018-09-10', 'Ativo', 6, 6),
('Yasmin Duarte Alves', 'Feminino', '2000-02-20', '2024-04-01', 'Ativo', 1, 1),
('Caio Henrique Moura', 'Masculino', '1993-03-29', '2022-07-18', 'Ativo', 2, 8);

INSERT INTO salarios (id_colaborador, salario, data_inicio) VALUES
(1, 2800.00, '2023-01-10'),
(2, 3500.00, '2022-11-05'),
(3, 4200.00, '2021-06-15'),
(4, 2500.00, '2024-02-01'),
(5, 2200.00, '2023-09-12'),
(6, 6000.00, '2020-03-20'),
(7, 3900.00, '2022-05-08'),
(8, 5200.00, '2021-08-19'),
(9, 2100.00, '2024-01-15'),
(10, 2700.00, '2023-04-03'),
(11, 3000.00, '2020-10-21'),
(12, 3600.00, '2023-07-01'),
(13, 4300.00, '2019-02-14'),
(14, 5800.00, '2022-12-10'),
(15, 4000.00, '2024-03-05'),
(16, 2600.00, '2021-01-25'),
(17, 3400.00, '2023-08-14'),
(18, 6200.00, '2018-09-10'),
(19, 2900.00, '2024-04-01'),
(20, 5100.00, '2022-07-18');

INSERT INTO frequencia 
(id_colaborador, data_registro, faltas, atrasos_minutos, horas_extras) 
VALUES
(1, '2024-01-15', 0, 10, 2.0),
(2, '2024-01-15', 0, 0, 1.5),
(3, '2024-01-15', 1, 20, 0.0),
(4, '2024-01-15', 0, 5, 3.0),
(5, '2024-01-15', 0, 0, 1.0),
(6, '2024-01-15', 0, 15, 2.5),
(7, '2024-01-15', 1, 30, 0.0),
(8, '2024-01-15', 0, 0, 4.0),
(9, '2024-01-15', 0, 8, 1.0),
(10, '2024-01-15', 0, 0, 2.0),

(1, '2024-02-15', 0, 0, 1.0),
(2, '2024-02-15', 1, 25, 0.0),
(3, '2024-02-15', 0, 5, 2.0),
(4, '2024-02-15', 0, 0, 3.5),
(5, '2024-02-15', 1, 40, 0.0),
(6, '2024-02-15', 0, 0, 2.0),
(7, '2024-02-15', 0, 12, 1.5),
(8, '2024-02-15', 0, 0, 4.5),
(9, '2024-02-15', 0, 6, 1.0),
(10, '2024-02-15', 1, 35, 0.0),

(11, '2024-03-15', 0, 0, 2.0),
(12, '2024-03-15', 0, 10, 1.5),
(13, '2024-03-15', 1, 20, 0.0),
(14, '2024-03-15', 0, 0, 3.0),
(15, '2024-03-15', 0, 5, 2.0),
(16, '2024-03-15', 1, 45, 0.0),
(17, '2024-03-15', 0, 0, 1.0),
(18, '2024-03-15', 0, 15, 3.5),
(19, '2024-03-15', 0, 0, 1.5),
(20, '2024-03-15', 0, 8, 2.0);

INSERT INTO desempenho 
(id_colaborador, data_avaliacao, nota_desempenho, observacao) 
VALUES
(1, '2024-03-31', 8.5, 'Boa comunicação e organização nas demandas de RH.'),
(2, '2024-03-31', 9.0, 'Ótima análise de dados e entrega de relatórios.'),
(3, '2024-03-31', 8.2, 'Bom desempenho nas rotinas financeiras.'),
(4, '2024-03-31', 7.5, 'Boa atuação comercial, com oportunidade de evolução em metas.'),
(5, '2024-03-31', 7.8, 'Atendimento cordial e boa resolução de demandas.'),
(6, '2024-03-31', 9.3, 'Excelente liderança e gestão operacional.'),
(7, '2024-03-31', 8.7, 'Boa criatividade e execução de campanhas.'),
(8, '2024-03-31', 9.1, 'Ótimo desempenho técnico em desenvolvimento.'),
(9, '2024-03-31', 7.6, 'Boa evolução no atendimento ao cliente.'),
(10, '2024-03-31', 7.9, 'Bom relacionamento com clientes e equipe.'),

(11, '2024-06-30', 8.8, 'Atuação consistente nas demandas internas.'),
(12, '2024-06-30', 8.9, 'Bom uso de indicadores e análises para tomada de decisão.'),
(13, '2024-06-30', 8.4, 'Boa precisão nas análises financeiras.'),
(14, '2024-06-30', 7.2, 'Teve queda de desempenho antes do desligamento.'),
(15, '2024-06-30', 8.6, 'Boa performance em marketing e comunicação.'),
(16, '2024-06-30', 7.0, 'Baixa aderência às metas comerciais antes do desligamento.'),
(17, '2024-06-30', 8.1, 'Boa condução da equipe de atendimento.'),
(18, '2024-06-30', 9.5, 'Excelente desempenho como liderança operacional.'),
(19, '2024-06-30', 8.0, 'Boa adaptação inicial ao setor de RH.'),
(20, '2024-06-30', 9.2, 'Alta qualidade técnica e boa entrega.');

INSERT INTO desligamentos 
(id_colaborador, data_desligamento, motivo, tipo_desligamento) 
VALUES
(14, '2024-05-20', 'Baixo desempenho', 'Involuntário'),
(16, '2024-06-10', 'Pedido de demissão', 'Voluntário');

-- ==========================================================
-- VIEWS PARA POWER BI
-- ==========================================================

CREATE VIEW vw_colaboradores_rh AS
SELECT 
    c.id_colaborador,
    c.nome,
    c.genero,
    c.data_nascimento,
    c.data_admissao,
    c.status,
    d.nome_departamento,
    ca.nome_cargo,
    ca.nivel,
    s.salario
FROM colaboradores c
LEFT JOIN departamentos d 
    ON c.id_departamento = d.id_departamento
LEFT JOIN cargos ca 
    ON c.id_cargo = ca.id_cargo
LEFT JOIN salarios s 
    ON c.id_colaborador = s.id_colaborador;

CREATE VIEW vw_frequencia_rh AS
SELECT 
    f.id_frequencia,
    f.id_colaborador,
    c.nome,
    d.nome_departamento,
    f.data_registro,
    f.faltas,
    f.atrasos_minutos,
    f.horas_extras
FROM frequencia f
INNER JOIN colaboradores c
    ON f.id_colaborador = c.id_colaborador
INNER JOIN departamentos d
    ON c.id_departamento = d.id_departamento;

CREATE VIEW vw_desempenho_rh AS
SELECT 
    des.id_desempenho,
    des.id_colaborador,
    c.nome,
    d.nome_departamento,
    ca.nome_cargo,
    des.data_avaliacao,
    des.nota_desempenho,
    des.observacao
FROM desempenho des
INNER JOIN colaboradores c
    ON des.id_colaborador = c.id_colaborador
INNER JOIN departamentos d
    ON c.id_departamento = d.id_departamento
INNER JOIN cargos ca
    ON c.id_cargo = ca.id_cargo;

CREATE VIEW vw_desligamentos_rh AS
SELECT 
    deslig.id_desligamento,
    deslig.id_colaborador,
    c.nome,
    d.nome_departamento,
    ca.nome_cargo,
    deslig.data_desligamento,
    deslig.motivo,
    deslig.tipo_desligamento
FROM desligamentos deslig
INNER JOIN colaboradores c
    ON deslig.id_colaborador = c.id_colaborador
INNER JOIN departamentos d
    ON c.id_departamento = d.id_departamento
INNER JOIN cargos ca
    ON c.id_cargo = ca.id_cargo;

-- ==========================================================
-- CONSULTA DE VALIDAÇÃO
-- ==========================================================

SELECT 'departamentos' AS tabela, COUNT(*) AS total FROM departamentos
UNION ALL
SELECT 'cargos', COUNT(*) FROM cargos
UNION ALL
SELECT 'colaboradores', COUNT(*) FROM colaboradores
UNION ALL
SELECT 'salarios', COUNT(*) FROM salarios
UNION ALL
SELECT 'frequencia', COUNT(*) FROM frequencia
UNION ALL
SELECT 'desempenho', COUNT(*) FROM desempenho
UNION ALL
SELECT 'desligamentos', COUNT(*) FROM desligamentos;
