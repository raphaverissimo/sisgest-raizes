-- ============================================================
-- SisGest Raízes — Dados de Exemplo (Seed)
-- Execute apenas em ambiente de desenvolvimento/demo
-- ============================================================

-- Usuário administrador de exemplo
INSERT INTO usuarios (nome, email, senha_hash, perfil) VALUES
('Marta Coordenadora', 'admin@projetoraizes.org', '$2b$10$exemplo_hash_bcrypt_aqui', 'administrador'),
('Carlos Voluntário',  'voluntario@projetoraizes.org', '$2b$10$exemplo_hash_bcrypt_aqui2', 'voluntario');

-- Tipos de auxílio
INSERT INTO tipos_auxilio (nome, descricao) VALUES
('Cesta Básica', 'Cesta com alimentos não perecíveis'),
('Uniforme Escolar', 'Kit camiseta + calça ou bermuda'),
('Material Escolar', 'Cadernos, canetas, lápis e borracha'),
('Kit Higiene', 'Sabonete, pasta de dente, shampoo');

-- Voluntários
INSERT INTO voluntarios (nome, telefone, email, area_atuacao) VALUES
('Carlos Silva',   '(11) 91234-5678', 'carlos@email.com', 'Reforço Escolar - Matemática'),
('Ana Pereira',    '(11) 92345-6789', 'ana@email.com',    'Teatro e Artes'),
('Roberto Lima',   '(11) 93456-7890', 'roberto@email.com','Judô e Esportes');

-- Responsáveis
INSERT INTO responsaveis (nome, parentesco, telefone) VALUES
('Maria da Silva',   'Mãe', '(11) 94567-8901'),
('José Costa',       'Pai', '(11) 95678-9012'),
('Rosa Oliveira',    'Mãe', '(11) 96789-0123');

-- Beneficiários
INSERT INTO beneficiarios (nome, data_nascimento, escola, serie_escolar, bairro, situacao_social, responsavel_id) VALUES
('João da Silva',     '2014-03-15', 'E.M. Santos Dumont', '5º ano',  'Jd. Presidente Dutra', 'Baixa renda', 1),
('Ana Costa Lima',    '2017-07-22', 'E.M. Santos Dumont', '2º ano',  'Jd. Presidente Dutra', 'Baixa renda', 2),
('Pedro Oliveira',    '2011-11-08', 'E.E. Monteiro Lobato','8º ano', 'Jd. Romano',           'Baixa renda', 3),
('Maria Souza',       '2015-01-30', 'E.M. Santos Dumont', '4º ano',  'Jd. Presidente Dutra', 'Baixa renda', 1),
('Lucas Pereira',     '2019-05-12', 'EMEI Girassol',       'Pré-II', 'Jd. Romano',           'Baixa renda', 2);

-- Atividades
INSERT INTO atividades (nome, tipo, dias_semana, horario, capacidade_max, voluntario_id) VALUES
('Reforço de Matemática', 'reforco',   'Terça e Quinta', '14h às 16h', 20, 1),
('Teatro e Expressão',    'cultura',   'Quarta',         '15h às 17h', 15, 2),
('Judô Infantil',         'esporte',   'Segunda e Sexta','08h às 09h30', 25, 3);
