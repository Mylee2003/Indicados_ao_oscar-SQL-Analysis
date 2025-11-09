--  Nível 10: Análise Avançada

-- 10.1 Quais filmes ganharam o Oscar de Melhor Filme ("OUTSTANDING PICTURE" ou "BEST PICTURE") e Melhor Diretor na mesma cerimônia?
SELECT DISTINCT i1.nome_filme, i1.ano_cerimonia
FROM indicados_ao_oscar i1
JOIN indicados_ao_oscar i2 
  ON i1.nome_filme = i2.nome_filme 
  AND i1.ano_cerimonia = i2.ano_cerimonia
WHERE (
        i1.categoria LIKE '%PICTURE%' 
        OR i1.categoria LIKE '%PRODUCTION%' 
        OR i1.categoria LIKE '%FILME%'
      )
  AND (
        i2.categoria LIKE '%DIRECTING%'
        OR i2.categoria LIKE '%DIRETOR%'
      )
  AND i1.vencedor = 1
  AND i2.vencedor = 1
ORDER BY i1.ano_cerimonia;

 select distinct categoria from indicados_ao_oscar;

-- 10.2 Qual filme recebeu o maior número de indicações em uma única cerimônia?

SELECT nome_filme, ano_cerimonia, COUNT(*) AS total_indicacoes
FROM indicados_ao_oscar
GROUP BY nome_filme, ano_cerimonia
ORDER BY total_indicacoes DESC
LIMIT 1;

-- 10.3 Qual filme teve a maior taxa de conversão (porcentagem de indicações que viraram vitórias)?

SELECT nome_filme, 
       ano_cerimonia,
       COUNT(*) AS total_indicacoes,
       SUM(CASE WHEN vencedor = 1 THEN 1 ELSE 0 END) AS total_vitorias,
	ROUND(SUM(CASE WHEN vencedor = 1 THEN 1 ELSE 0 END) / COUNT(*) * 100,2) AS taxa_conversao
FROM indicados_ao_oscar
GROUP BY nome_filme, ano_cerimonia
HAVING COUNT(*) > 1
ORDER BY taxa_conversao DESC
LIMIT 1;

-- 10.4 Encontre atores que foram indicados em anos consecutivos. Liste o nome e os anos.

-- 10.5 Qual a média de indicações por cerimônia ao longo da história?
SELECT ROUND(AVG(total_indicacoes), 2) AS media_indicacoes_por_cerimonia
FROM (
  SELECT ano_cerimonia, COUNT(*) AS total_indicacoes
  FROM indicados_ao_oscar
  GROUP BY ano_cerimonia
) AS sub;

-- 10.6 Identifique "surpresas" - indicados em categorias principais (ACTOR, ACTRESS, BEST PICTURE) cujo filme só teve uma indicação.
SELECT nome_filme, nome_indicado, categoria, ano_cerimonia
FROM indicados_ao_oscar
WHERE categoria IN ('ACTOR', 'ACTRESS', 'BEST PICTURE')
AND nome_filme IN (
    SELECT nome_filme
    FROM indicados_ao_oscar
    GROUP BY nome_filme, ano_cerimonia
    HAVING COUNT(*) = 1
)
ORDER BY ano_cerimonia;
