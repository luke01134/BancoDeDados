
-- Arquivo: 01_estrutura.sql
-- Descrição: Criação das tabelas, chaves primárias, chaves estrangeiras,
--            restrições NOT NULL, UNIQUE, CHECK e políticas referenciais.
-- =============================================================================

-- 1. Tabela de Motocicletas
CREATE TABLE motocicleta (
    id_motocicleta      SERIAL          PRIMARY KEY,
    placa               VARCHAR(8)      NOT NULL UNIQUE,
    marca               VARCHAR(50)     NOT NULL,
    modelo              VARCHAR(80)     NOT NULL,
    ano_fabricacao      SMALLINT        NOT NULL,
    cor                 VARCHAR(30)     NOT NULL,
    quilometragem_atual INTEGER         NOT NULL DEFAULT 0,
    CONSTRAINT chk_moto_ano
        CHECK (ano_fabricacao BETWEEN 1950 AND 2026),
    CONSTRAINT chk_moto_km
        CHECK (quilometragem_atual >= 0)
);

-- 2. Tabela de Fornecedores (Oficinas, Lojas de Peças, Concessionárias, Autônomos)
CREATE TABLE fornecedor (
    id_fornecedor       SERIAL          PRIMARY KEY,
    nome                VARCHAR(100)    NOT NULL,
    categoria           VARCHAR(30)     NOT NULL,
    cidade              VARCHAR(60)     NOT NULL,
    telefone            VARCHAR(15),
    cnpj                CHAR(14)        UNIQUE,
    CONSTRAINT chk_fornecedor_categoria
        CHECK (categoria IN ('Oficina', 'Loja de Peças', 'Concessionária', 'Autônomo'))
);

-- 3. Tabela de Registros de Diário (Eventos vinculados a uma motocicleta)
CREATE TABLE registro_diario (
    id_registro         SERIAL          PRIMARY KEY,
    id_motocicleta      INTEGER         NOT NULL,
    id_fornecedor       INTEGER,
    data_registro       DATE            NOT NULL,
    quilometragem       INTEGER         NOT NULL,
    valor_total         NUMERIC(10, 2)  NOT NULL,
    tipo_registro       VARCHAR(20)     NOT NULL,
    descricao           VARCHAR(200)    NOT NULL,
    CONSTRAINT fk_registro_motocicleta
        FOREIGN KEY (id_motocicleta)
        REFERENCES motocicleta (id_motocicleta)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_registro_fornecedor
        FOREIGN KEY (id_fornecedor)
        REFERENCES fornecedor (id_fornecedor)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT chk_registro_km
        CHECK (quilometragem >= 0),
    CONSTRAINT chk_registro_valor
        CHECK (valor_total >= 0),
    CONSTRAINT chk_registro_tipo
        CHECK (tipo_registro IN ('Manutenção', 'Customização'))
);

-- 4. Tabela de Especialização: Manutenções
CREATE TABLE manutencao (
    id_registro         INTEGER         PRIMARY KEY,
    tipo_manutencao     VARCHAR(20)     NOT NULL,
    peca_servico        VARCHAR(120)    NOT NULL,
    km_proxima_revisao  INTEGER,
    CONSTRAINT fk_manutencao_registro
        FOREIGN KEY (id_registro)
        REFERENCES registro_diario (id_registro)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT chk_manutencao_tipo
        CHECK (tipo_manutencao IN ('Preventiva', 'Corretiva')),
    CONSTRAINT chk_manutencao_proxima_km
        CHECK (km_proxima_revisao IS NULL OR km_proxima_revisao > 0)
);

-- 5. Tabela de Especialização: Customizações
CREATE TABLE customizacao (
    id_registro         INTEGER         PRIMARY KEY,
    nome_acessorio      VARCHAR(100)    NOT NULL,
    categoria_acessorio VARCHAR(30)     NOT NULL,
    instalacao_propria  BOOLEAN         NOT NULL DEFAULT FALSE,
    CONSTRAINT fk_customizacao_registro
        FOREIGN KEY (id_registro)
        REFERENCES registro_diario (id_registro)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT chk_customizacao_categoria
        CHECK (categoria_acessorio IN ('Estética', 'Desempenho', 'Conforto', 'Segurança'))
);
