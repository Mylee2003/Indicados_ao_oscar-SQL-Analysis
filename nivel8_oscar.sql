--  Nível 8: Operações de Atualização
-- 8.1 No campo "vencedor", altere todos os valores "true" (string) para true (booleano) e "false" (string) para false (booleano).
-- Para 'true' → TRUE

-- permitir alterar toda a tabela ->
SET SQL_SAFE_UPDATES = 0;
-- reativar proteção para não alterar toda a tabela só determinado id ->
SET SQL_SAFE_UPDATES = 1;

-- transformar o tipo para string
select * from indicados_ao_oscar;
ALTER TABLE indicados_ao_oscar
MODIFY COLUMN vencedor VARCHAR(5);

UPDATE indicados_ao_oscar
SET vencedor = CASE
    WHEN vencedor = 1 THEN 'true'
    WHEN vencedor = 0 THEN 'false'
END;

UPDATE indicados_ao_oscar
SET vencedor = true
WHERE vencedor = 'true';


-- Para 'false' → FALSE
UPDATE indicados_ao_oscar
SET vencedor = FALSE
WHERE vencedor = 'false';
-- 8.2 Inclua no banco 3 filmes que nunca foram nomeados ao Oscar, mas que você acha que merecem.
INSERT INTO indicados_ao_oscar 
    (ano_filmagem, nome_filme, categoria, vencedor, edicao_cerimonia) 
VALUES
    (2019, 'Bacurau', 'BEST PICTURE', 0, 92),
    (2003, 'Cidade de Deus', 'BEST PICTURE', 0, 76),
    (2015, 'Que Horas Ela Volta?', 'BEST PICTURE', 0, 88);

ALTER TABLE indicados_ao_oscar
MODIFY COLUMN edicao_cerimonia INT DEFAULT 0;

-- -- 8.3 Adicione uma nova categoria chamada "BEST INTERNATIONAL FEATURE FILM" com alguns vencedores recentes (2020-2024).
INSERT INTO indicados_ao_oscar 
    (ano_filmagem, nome_filme, categoria, vencedor, edicao_cerimonia) 
VALUES
    (2020, 'Another Round', 'BEST INTERNATIONAL FEATURE FILM', 1, 93),
    (2021, 'Drive My Car', 'BEST INTERNATIONAL FEATURE FILM', 1, 94),
    (2022, 'All Quiet on the Western Front', 'BEST INTERNATIONAL FEATURE FILM', 1, 95),
    (2023, 'Past Lives', 'BEST INTERNATIONAL FEATURE FILM', 1, 96),
    (2024, 'A Hero', 'BEST INTERNATIONAL FEATURE FILM', 1, 97);


-- 8.4 Corrija possíveis erros de digitação nos nomes dos filmes (ex: espaços extras, caracteres especiais desnecessários).

UPDATE indicados_ao_oscar
SET nome_filme = TRIM(nome_filme);

-- 8.5 Remova todos os registros com valor NULL no campo nome_do_filme.

DELETE FROM indicados_ao_oscar
WHERE nome_filme IS NULL;
