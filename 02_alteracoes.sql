
-- Alteração 1: Adicionar coluna cilindrada na tabela motocicleta com validação CHECK (> 0)
-- Motivo: Permite classificar o porte das motocicletas (RN02) e filtrar consultas
-- por faixa de cilindrada sem recriar a tabela.
ALTER TABLE motocicleta
    ADD COLUMN cilindrada SMALLINT,
    ADD CONSTRAINT chk_moto_cilindrada CHECK (cilindrada IS NULL OR cilindrada > 0);

-- Alteração 2: Ampliar a coluna telefone na tabela fornecedor de VARCHAR(15) para VARCHAR(20)
-- Motivo: Comportar códigos de área, DDI/DDD, ramais e formatação estendida.
ALTER TABLE fornecedor
    ALTER COLUMN telefone TYPE VARCHAR(20);
