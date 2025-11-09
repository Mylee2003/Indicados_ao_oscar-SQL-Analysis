-- Nível 7: Análise Temporal
use oscar_database;
-- 7.1 Quantas indicações aconteceram por década? Agrupe por década (1920s, 1930s, etc.) e mostre o total.
SELECT 
    FLOOR(ano_cerimonia / 10) * 10 AS decada_cerimonia,
    COUNT(*) AS total_indicacoes
FROM indicados_ao_oscar
GROUP BY decada_cerimonia
ORDER BY decada_cerimonia;

-- 7.2 Em qual década houve o maior número de indicações?

SELECT 
    FLOOR(ano_cerimonia / 10) * 10 AS decada_cerimonia,
    COUNT(*) AS total_indicacoes
FROM indicados_ao_oscar
GROUP BY decada_cerimonia
ORDER BY total_indicacoes desc
limit 1
;
-- 7.3 Como o número de categorias evoluiu ao longo dos anos? Mostre quantas categorias únicas existiam a cada década.
SELECT 
    FLOOR(ano_cerimonia / 10) * 10 AS decada_cerimonia,
    COUNT(DISTINCT categoria) AS total_categorias
FROM indicados_ao_oscar
GROUP BY decada_cerimonia
ORDER BY decada_cerimonia;

-- 7.4 Qual foi o ano com o maior número de indicações registradas?

select  ano_cerimonia, count(id_registro) as nIndicacoes from indicados_ao_oscar
group by ano_cerimonia
order by  nIndicacoes desc
limit 1 ;

-- 7.5 Calcule a taxa de crescimento de indicações comparando a primeira década com a última.
WITH indicacoes_por_decada AS (SELECT FLOOR(ano_cerimonia / 10) * 10 AS decada,
       COUNT(*) AS total_indicacoes
FROM indicados_ao_oscar
GROUP BY decada
ORDER BY decada)SELECT 
    ((MAX(total_indicacoes) - MIN(total_indicacoes)) * 100.0 / MIN(total_indicacoes)) AS taxa_crescimento_percentual
FROM indicacoes_por_decada;
