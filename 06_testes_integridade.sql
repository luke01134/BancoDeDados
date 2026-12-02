
-- T01: Duplicidade de valor único (UNIQUE / RN01)
-- Regra testada: placa em motocicleta deve ser única.
-- Resultado esperado: ERRO 23505 (unique_violation) na restrição motocicleta_placa_key.
-- -----------------------------------------------------------------------------
INSERT INTO motocicleta (placa, marca, modelo, ano_fabricacao, cor, quilometragem_atual, cilindrada)
VALUES ('ABC1D23', 'Honda', 'CB 300F Twister', 2024, 'Preta', 5000, 293);

-- -----------------------------------------------------------------------------
-- T02: Referência a registro inexistente (FOREIGN KEY / RN05)
-- Regra testada: id_motocicleta em registro_diario deve existir em motocicleta.
-- Resultado esperado: ERRO 23503 (foreign_key_violation) em fk_registro_motocicleta.
-- -----------------------------------------------------------------------------
INSERT INTO registro_diario (id_motocicleta, id_fornecedor, data_registro, quilometragem, valor_total, tipo_registro, descricao)
VALUES (999, 1, '2026-06-01', 10000, 200.00, 'Manutenção', 'Teste de chave estrangeira inválida');

-- -----------------------------------------------------------------------------
-- T03: Ausência de valor obrigatório (NOT NULL / RN03)
-- Regra testada: nome do fornecedor é obrigatório.
-- Resultado esperado: ERRO 23502 (not_null_violation) na coluna nome.
-- -----------------------------------------------------------------------------
INSERT INTO fornecedor (nome, categoria, cidade, telefone, cnpj)
VALUES (NULL, 'Oficina', 'Birigui', '(18) 3642-9999', NULL);

-- -----------------------------------------------------------------------------
-- T04: Violação de restrição de domínio (CHECK / RN05)
-- Regra testada: valor_total em registro_diario deve ser >= 0.
-- Resultado esperado: ERRO 23514 (check_violation) em chk_registro_valor.
-- -----------------------------------------------------------------------------
INSERT INTO registro_diario (id_motocicleta, id_fornecedor, data_registro, quilometragem, valor_total, tipo_registro, descricao)
VALUES (1, 1, '2026-06-10', 19000, -150.00, 'Manutenção', 'Teste de valor negativo inválido');

-- -----------------------------------------------------------------------------
-- T05: Violação de integridade referencial na exclusão (ON DELETE RESTRICT / RN08)
-- Regra testada: Não é permitido excluir motocicleta que possua registros de diário.
-- Resultado esperado: ERRO 23503 (foreign_key_violation) em fk_registro_motocicleta.
-- -----------------------------------------------------------------------------
DELETE FROM motocicleta
WHERE id_motocicleta = 1;
