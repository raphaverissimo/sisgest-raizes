-- ============================================================
-- SisGest Raízes — Schema do Banco de Dados
-- PostgreSQL 15+
-- ============================================================

-- Tabela de usuários do sistema (administradores e voluntários)
CREATE TABLE usuarios (
    id          SERIAL PRIMARY KEY,
    nome        VARCHAR(150) NOT NULL,
    email       VARCHAR(150) UNIQUE NOT NULL,
    senha_hash  VARCHAR(255) NOT NULL,
    perfil      VARCHAR(20)  NOT NULL CHECK (perfil IN ('administrador', 'voluntario')),
    ativo       BOOLEAN DEFAULT TRUE,
    criado_em   TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabela de responsáveis legais
CREATE TABLE responsaveis (
    id          SERIAL PRIMARY KEY,
    nome        VARCHAR(150) NOT NULL,
    parentesco  VARCHAR(50)  NOT NULL,
    telefone    VARCHAR(20)  NOT NULL,
    email       VARCHAR(150),
    criado_em   TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabela de beneficiários
CREATE TABLE beneficiarios (
    id              SERIAL PRIMARY KEY,
    nome            VARCHAR(150) NOT NULL,
    data_nascimento DATE         NOT NULL,
    cpf             VARCHAR(14),
    endereco        VARCHAR(255),
    bairro          VARCHAR(100),
    escola          VARCHAR(150),
    serie_escolar   VARCHAR(50),
    situacao_social VARCHAR(50),
    observacoes     TEXT,
    status          VARCHAR(20) DEFAULT 'ativo' CHECK (status IN ('ativo', 'inativo')),
    responsavel_id  INTEGER REFERENCES responsaveis(id),
    criado_em       TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    atualizado_em   TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabela de voluntários
CREATE TABLE voluntarios (
    id              SERIAL PRIMARY KEY,
    nome            VARCHAR(150) NOT NULL,
    cpf             VARCHAR(14),
    telefone        VARCHAR(20)  NOT NULL,
    email           VARCHAR(150) NOT NULL,
    area_atuacao    VARCHAR(100),
    disponibilidade TEXT,
    ativo           BOOLEAN DEFAULT TRUE,
    usuario_id      INTEGER REFERENCES usuarios(id),
    criado_em       TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabela de atividades/oficinas
CREATE TABLE atividades (
    id              SERIAL PRIMARY KEY,
    nome            VARCHAR(150) NOT NULL,
    tipo            VARCHAR(50)  CHECK (tipo IN ('reforco', 'esporte', 'cultura', 'assistencia')),
    dias_semana     VARCHAR(100),
    horario         VARCHAR(50),
    capacidade_max  INTEGER,
    voluntario_id   INTEGER REFERENCES voluntarios(id),
    ativa           BOOLEAN DEFAULT TRUE,
    criado_em       TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabela de inscrições (beneficiários em atividades)
CREATE TABLE inscricoes (
    id              SERIAL PRIMARY KEY,
    beneficiario_id INTEGER NOT NULL REFERENCES beneficiarios(id),
    atividade_id    INTEGER NOT NULL REFERENCES atividades(id),
    data_inscricao  DATE DEFAULT CURRENT_DATE,
    ativa           BOOLEAN DEFAULT TRUE,
    UNIQUE(beneficiario_id, atividade_id)
);

-- Tabela de registros de frequência
CREATE TABLE frequencias (
    id              SERIAL PRIMARY KEY,
    atividade_id    INTEGER NOT NULL REFERENCES atividades(id),
    beneficiario_id INTEGER NOT NULL REFERENCES beneficiarios(id),
    data_aula       DATE NOT NULL,
    presente        BOOLEAN NOT NULL,
    registrado_por  INTEGER REFERENCES usuarios(id),
    registrado_em   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(atividade_id, beneficiario_id, data_aula)
);

-- Tabela de tipos de auxílios
CREATE TABLE tipos_auxilio (
    id          SERIAL PRIMARY KEY,
    nome        VARCHAR(100) NOT NULL,
    descricao   TEXT,
    ativo       BOOLEAN DEFAULT TRUE
);

-- Tabela de distribuição de auxílios
CREATE TABLE distribuicoes_auxilio (
    id              SERIAL PRIMARY KEY,
    beneficiario_id INTEGER NOT NULL REFERENCES beneficiarios(id),
    tipo_auxilio_id INTEGER NOT NULL REFERENCES tipos_auxilio(id),
    data_entrega    DATE DEFAULT CURRENT_DATE,
    registrado_por  INTEGER REFERENCES usuarios(id),
    observacoes     TEXT,
    criado_em       TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- Índices para performance
-- ============================================================
CREATE INDEX idx_beneficiarios_nome ON beneficiarios(nome);
CREATE INDEX idx_beneficiarios_status ON beneficiarios(status);
CREATE INDEX idx_frequencias_data ON frequencias(data_aula);
CREATE INDEX idx_frequencias_atividade ON frequencias(atividade_id);
CREATE INDEX idx_distribuicoes_beneficiario ON distribuicoes_auxilio(beneficiario_id);
