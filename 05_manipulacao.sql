
-- -----------------------------------------------------------------------------
-- UPDATE 1: Alteração individual (atualizar quilometragem e cor da moto FGH4I56)
-- -----------------------------------------------------------------------------
-- Conferência ANTES:
SELECT id_motocicleta, placa, modelo, cor, quilometragem_atual
FROM motocicleta
WHERE placa = 'FGH4I56';

UPDATE motocicleta
SET quilometragem_atual = 25800,
    cor = 'Azul Metálico'
WHERE placa = 'FGH4I56';

-- Conferência DEPOIS:
SELECT id_motocicleta, placa, modelo, cor, quilometragem_atual
FROM motocicleta
WHERE placa = 'FGH4I56';

-- -----------------------------------------------------------------------------
-- UPDATE 2: Alteração de vários registros por condição (fornecedores de Birigui)
-- -----------------------------------------------------------------------------
-- Conferência ANTES:
SELECT id_fornecedor, nome, cidade, telefone
FROM fornecedor
WHERE cidade = 'Birigui'
ORDER BY id_fornecedor;

UPDATE fornecedor
SET telefone = '+55 ' || telefone
WHERE cidade = 'Birigui'
  AND telefone NOT LIKE '+55%';

-- Conferência DEPOIS:
SELECT id_fornecedor, nome, cidade, telefone
FROM fornecedor
WHERE cidade = 'Birigui'
ORDER BY id_fornecedor;

-- -----------------------------------------------------------------------------
-- UPDATE 3: Alteração com expressão/cálculo (+1000 km na próxima revisão preventiva)
-- -----------------------------------------------------------------------------
-- Conferência ANTES:
SELECT id_registro, tipo_manutencao, peca_servico, km_proxima_revisao
FROM manutencao
WHERE tipo_manutencao = 'Preventiva'
  AND km_proxima_revisao IS NOT NULL
ORDER BY id_registro;

UPDATE manutencao
SET km_proxima_revisao = km_proxima_revisao + 1000
WHERE tipo_manutencao = 'Preventiva'
  AND km_proxima_revisao IS NOT NULL;

-- Conferência DEPOIS:
SELECT id_registro, tipo_manutencao, peca_servico, km_proxima_revisao
FROM manutencao
WHERE tipo_manutencao = 'Preventiva'
  AND km_proxima_revisao IS NOT NULL
ORDER BY id_registro;

-- -----------------------------------------------------------------------------
-- DELETE 1: Exclusão de motocicleta sem registros vinculados (placa PQR9S01)
-- -----------------------------------------------------------------------------
-- Conferência ANTES:
SELECT id_motocicleta, placa, marca, modelo
FROM motocicleta
WHERE placa = 'PQR9S01';

DELETE FROM motocicleta
WHERE placa = 'PQR9S01';

-- Conferência DEPOIS:
SELECT id_motocicleta, placa, marca, modelo
FROM motocicleta
ORDER BY id_motocicleta;

-- -----------------------------------------------------------------------------
-- DELETE 2: Exclusão de registro de diário demonstrando ON DELETE CASCADE
--           (remove registro 12 em registro_diario e sua linha em customizacao)
-- -----------------------------------------------------------------------------
-- Conferência ANTES:
SELECT r.id_registro, r.descricao, c.nome_acessorio
FROM registro_diario r
LEFT JOIN customizacao c ON c.id_registro = r.id_registro
WHERE r.id_registro = 12;

DELETE FROM registro_diario
WHERE id_registro = 12;

-- Conferência DEPOIS:
SELECT COUNT(*) AS restante_registro_12
FROM registro_diario
WHERE id_registro = 12;

SELECT COUNT(*) AS restante_customizacao_12
FROM customizacao
WHERE id_registro = 12;

-- -----------------------------------------------------------------------------
-- DELETE 3: Exclusão de fornecedor demonstrando ON DELETE SET NULL
--           (remove fornecedor 5; registro 9 preserva histórico com id_fornecedor = NULL)
-- -----------------------------------------------------------------------------
-- Conferência ANTES:
SELECT id_fornecedor, nome, cidade
FROM fornecedor
WHERE id_fornecedor = 5;

SELECT id_registro, id_fornecedor, descricao, valor_total
FROM registro_diario
WHERE id_fornecedor = 5;

DELETE FROM fornecedor
WHERE id_fornecedor = 5;

-- Conferência DEPOIS:
SELECT id_fornecedor, nome, cidade
FROM fornecedor
WHERE id_fornecedor = 5;

SELECT id_registro, id_fornecedor, descricao, valor_total
FROM registro_diario
WHERE id_registro = 9;
