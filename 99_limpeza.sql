-- =============================================================================
-- Projeto Final - Banco de Dados I (IFSP Câmpus Birigui)
-- Tema: Diário de Bordo de Motocicletas
-- Estudante: Lucas de Lima Rosena de Oliveira (BI303416X)
-- Arquivo: 99_limpeza.sql
-- =============================================================================
-- AVISO DE OPERAÇÃO DESTRUTIVA:
-- Este script remove TODAS as tabelas e dados do projeto na ordem inversa de
-- dependência referencial. Seu uso é OPCIONAL e restrito exclusivamente ao
-- ambiente de testes para reconstrução limpa da base de dados.
-- =============================================================================

DROP TABLE IF EXISTS customizacao;
DROP TABLE IF EXISTS manutencao;
DROP TABLE IF EXISTS registro_diario;
DROP TABLE IF EXISTS fornecedor;
DROP TABLE IF EXISTS motocicleta;
