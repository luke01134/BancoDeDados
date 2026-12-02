
-- 1. Motocicletas (6 registros; placa PQR9S01 sem registros para demonstrar LEFT JOIN)
INSERT INTO motocicleta (placa, marca, modelo, ano_fabricacao, cor, quilometragem_atual, cilindrada) VALUES
('ABC1D23', 'Honda',    'CB 500X',       2023, 'Vermelha', 18500, 471),
('FGH4I56', 'Yamaha',   'MT-03',         2022, 'Azul',     24200, 321),
('JKL7M89', 'Honda',    'XRE 300',       2021, 'Preta',    31400, 291),
('MNO2P34', 'Kawasaki', 'Ninja 400',     2024, 'Verde',     9800, 399),
('STU5V67', 'Honda',    'CG 160 Titan',  2020, 'Prata',    45600, 162),
('PQR9S01', 'Triumph',  'Tiger 900',     2025, 'Branca',    1200, 888);

-- 2. Fornecedores (6 registros; ID 6 sem atendimentos vinculados; ID 5 sem CNPJ)
INSERT INTO fornecedor (nome, categoria, cidade, telefone, cnpj) VALUES
('Oficina Moto Forte',      'Oficina',        'Birigui',    '(18) 3642-1101', '11222333000181'),
('Birigui Moto Peças',      'Loja de Peças',  'Birigui',    '(18) 3641-2202', '22333444000172'),
('Concessionária Moto Sul', 'Concessionária', 'Araçatuba',  '(18) 3622-3303', '33444555000163'),
('Mecânica Duas Rodas',     'Oficina',        'Birigui',    '(18) 99711-4404','44555666000154'),
('Carlos Silva Custom',     'Autônomo',       'Penápolis',  '(18) 99622-5505', NULL),
('Acessórios Estrada Real', 'Loja de Peças',  'Bauru',      '(14) 3212-6606', '55666777000145');

-- 3. Registros de Diário (12 movimentações/eventos: 7 manutenções + 5 customizações)
-- IDs 8, 10 e 12 possuem id_fornecedor = NULL (instalação própria)
INSERT INTO registro_diario (id_motocicleta, id_fornecedor, data_registro, quilometragem, valor_total, tipo_registro, descricao) VALUES
(1, 1,    '2025-03-15', 12000, 280.00, 'Manutenção',   'Troca de óleo sintético e filtro de óleo'),
(1, 3,    '2025-08-10', 15200, 680.00, 'Manutenção',   'Revisão periódica dos 15.000 km com troca de velas'),
(2, 1,    '2025-09-22', 21000, 520.00, 'Manutenção',   'Substituição do kit relação completo'),
(2, 4,    '2025-11-05', 22800, 195.00, 'Manutenção',   'Troca de pastilhas de freio dianteiras'),
(3, 4,    '2026-01-18', 29500, 890.00, 'Manutenção',   'Troca de pneu traseiro e alinhamento de roda'),
(4, 3,    '2026-02-20',  8500, 450.00, 'Manutenção',   'Troca de fluido de freio, líquido de arrefecimento e óleo'),
(5, 2,    '2026-03-12', 44000, 140.00, 'Manutenção',   'Troca de óleo mineral e filtro de ar'),
(1, NULL, '2025-07-04', 14500, 290.00, 'Customização', 'Instalação de protetor de motor e carenagem'),
(2, 5,    '2025-10-14', 22000, 740.00, 'Customização', 'Instalação de escapamento esportivo em inox'),
(3, NULL, '2026-04-02', 30800, 240.00, 'Customização', 'Instalação de banco conforto em gel'),
(4, 2,    '2026-07-15',  9600, 620.00, 'Customização', 'Instalação de bolha fumê aerodinâmica e sliders'),
(5, NULL, '2026-05-19', 45100, 115.00, 'Customização', 'Instalação de retrovisores esportivos articulados');

-- 4. Manutenções (7 registros especializados: 4 preventivas + 3 corretivas)
INSERT INTO manutencao (id_registro, tipo_manutencao, peca_servico, km_proxima_revisao) VALUES
(1, 'Preventiva', 'Óleo 10W30 e filtro de óleo',                 16000),
(2, 'Preventiva', 'Revisão 15.000 km e velas iridium',           21000),
(3, 'Corretiva',  'Kit relação corrente, coroa e pinhão',        36000),
(4, 'Corretiva',  'Pastilhas de freio dianteiras sinterizadas',  NULL),
(5, 'Corretiva',  'Pneu traseiro 120/80-18 e balanceamento',     NULL),
(6, 'Preventiva', 'Fluidos completos e filtro de óleo',          14500),
(7, 'Preventiva', 'Óleo 20W50 e filtro de ar',                   47000);

-- 5. Customizações (5 registros especializados)
INSERT INTO customizacao (id_registro, nome_acessorio, categoria_acessorio, instalacao_propria) VALUES
(8,  'Protetor de Motor Coyote',        'Segurança',  TRUE),
(9,  'Escapamento Esportivo Full Inox', 'Desempenho', FALSE),
(10, 'Capa Banco Conforto Gel',         'Conforto',   TRUE),
(11, 'Bolha Fumê Esportiva e Sliders',  'Estética',   FALSE),
(12, 'Retrovisor Esportivo Articulado', 'Estética',   TRUE);
