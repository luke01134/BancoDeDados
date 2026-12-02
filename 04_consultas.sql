-- =============================================================================
-- Projeto Final - Banco de Dados I (IFSP Câmpus Birigui)
-- Tema: Diário de Bordo de Motocicletas
-- Estudante: Lucas de Lima Rosena de Oliveira (BI303416X)
-- Arquivo: 04_consultas.sql
-- Descrição: 12 consultas DQL (Q01 a Q12) executadas sobre o estado de
--            referência (imediatamente após 01_estrutura.sql, 02_alteracoes.sql
--            e 03_dados.sql, antes de 05_manipulacao.sql).
-- =============================================================================

-- Q01 [BETWEEN, AND, comparação] (Atende parcialmente à Pergunta 3)
-- Pergunta: Quais registros ocorreram entre 01/06/2025 e 30/06/2026 com valor superior a R$ 300,00?
SELECT id_registro, data_registro, tipo_registro, valor_total, descricao
FROM registro_diario
WHERE data_registro BETWEEN '2025-06-01' AND '2026-06-30'
  AND valor_total > 300.00
ORDER BY data_registro;

-- Q02 [ILIKE, OR]
-- Pergunta: Quais fornecedores atuam em Birigui ou possuem "Moto" no nome?
SELECT id_fornecedor, nome, categoria, cidade, telefone
FROM fornecedor
WHERE cidade = 'Birigui'
   OR nome ILIKE '%Moto%'
ORDER BY id_fornecedor;

-- Q03 [IN, comparação]
-- Pergunta: Quais motocicletas são das marcas Honda ou Yamaha com cilindrada maior ou igual a 250cc?
SELECT id_motocicleta, placa, marca, modelo, ano_fabricacao, cilindrada
FROM motocicleta
WHERE marca IN ('Honda', 'Yamaha')
  AND cilindrada >= 250
ORDER BY cilindrada DESC;

-- Q04 [IS NULL, AND] (Responde à Pergunta 5)
-- Pergunta: Quais registros de customização foram feitos sem vínculo com fornecedor (instalação própria)?
SELECT id_registro, id_motocicleta, data_registro, valor_total, descricao
FROM registro_diario
WHERE tipo_registro = 'Customização'
  AND id_fornecedor IS NULL
ORDER BY id_registro;

-- Q05 [ORDER BY, LIMIT]
-- Pergunta: Quais são os 5 registros de diário mais caros cadastrados?
SELECT id_registro, data_registro, tipo_registro, valor_total, descricao
FROM registro_diario
ORDER BY valor_total DESC, id_registro ASC
LIMIT 5;

-- Q06 [INNER JOIN - 2 tabelas] (Responde à Pergunta 3)
-- Pergunta: Quais são todas as manutenções corretivas realizadas, com data, quilometragem e valor?
SELECT r.id_registro,
       r.data_registro,
       r.quilometragem,
       r.valor_total,
       m.tipo_manutencao,
       m.peca_servico
FROM registro_diario r
INNER JOIN manutencao m ON m.id_registro = r.id_registro
WHERE m.tipo_manutencao = 'Corretiva'
ORDER BY r.data_registro;

-- Q07 [INNER JOIN - 4 tabelas]
-- Pergunta: Qual o histórico completo de manutenções com motocicleta, serviço realizado e fornecedor?
SELECT r.id_registro,
       mo.placa,
       mo.modelo,
       r.data_registro,
       ma.tipo_manutencao,
       ma.peca_servico,
       f.nome AS fornecedor,
       r.valor_total
FROM registro_diario r
INNER JOIN motocicleta mo ON mo.id_motocicleta = r.id_motocicleta
INNER JOIN manutencao ma  ON ma.id_registro    = r.id_registro
INNER JOIN fornecedor f   ON f.id_fornecedor   = r.id_fornecedor
ORDER BY r.data_registro;

-- Q08 [LEFT JOIN incluindo registros sem correspondência] (Responde à Pergunta 2)
-- Pergunta: Quais motocicletas cadastradas possuem ou não registros de diário?
SELECT mo.id_motocicleta,
       mo.placa,
       mo.marca,
       mo.modelo,
       r.id_registro,
       r.data_registro,
       r.tipo_registro,
       r.valor_total
FROM motocicleta mo
LEFT JOIN registro_diario r ON r.id_motocicleta = mo.id_motocicleta
ORDER BY mo.id_motocicleta, r.data_registro;

-- Q09 [GROUP BY, COUNT, SUM] (Responde à Pergunta 1)
-- Pergunta: Qual a quantidade de registros e o valor total gasto por cada motocicleta cadastrada?
SELECT mo.id_motocicleta,
       mo.placa,
       mo.modelo,
       COUNT(r.id_registro)              AS qtd_registros,
       COALESCE(SUM(r.valor_total), 0.00) AS total_gasto
FROM motocicleta mo
LEFT JOIN registro_diario r ON r.id_motocicleta = mo.id_motocicleta
GROUP BY mo.id_motocicleta, mo.placa, mo.modelo
ORDER BY total_gasto DESC, mo.id_motocicleta;

-- Q10 [GROUP BY, COUNT, SUM, AVG, MIN, MAX] (Responde à Pergunta 4)
-- Pergunta: Para cada fornecedor com atendimentos, qual a quantidade, o total, a média, o mínimo e o máximo gasto?
SELECT f.id_fornecedor,
       f.nome,
       f.categoria,
       COUNT(r.id_registro)              AS qtd_atendimentos,
       SUM(r.valor_total)                AS total_movimentado,
       ROUND(AVG(r.valor_total), 2)      AS media_gasto,
       MIN(r.valor_total)                AS menor_valor,
       MAX(r.valor_total)                AS maior_valor
FROM fornecedor f
INNER JOIN registro_diario r ON r.id_fornecedor = f.id_fornecedor
GROUP BY f.id_fornecedor, f.nome, f.categoria
ORDER BY qtd_atendimentos DESC, total_movimentado DESC;

-- Q11 [GROUP BY, HAVING]
-- Pergunta: Quais motocicletas acumularam gastos totais acima de R$ 1.000,00?
SELECT mo.id_motocicleta,
       mo.placa,
       mo.modelo,
       COUNT(r.id_registro) AS qtd_registros,
       SUM(r.valor_total)   AS total_gasto
FROM motocicleta mo
INNER JOIN registro_diario r ON r.id_motocicleta = mo.id_motocicleta
GROUP BY mo.id_motocicleta, mo.placa, mo.modelo
HAVING SUM(r.valor_total) > 1000.00
ORDER BY total_gasto DESC;

-- Q12 [Subconsulta escalar + INNER JOIN]
-- Pergunta: Quais registros tiveram valor acima da média geral de todos os registros?
SELECT r.id_registro,
       mo.placa,
       mo.modelo,
       r.data_registro,
       r.tipo_registro,
       r.valor_total,
       (SELECT ROUND(AVG(valor_total), 2) FROM registro_diario) AS media_geral
FROM registro_diario r
INNER JOIN motocicleta mo ON mo.id_motocicleta = r.id_motocicleta
WHERE r.valor_total > (SELECT AVG(valor_total) FROM registro_diario)
ORDER BY r.valor_total DESC;
