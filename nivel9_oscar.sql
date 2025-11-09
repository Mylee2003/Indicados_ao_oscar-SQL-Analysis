use oscar_database;

-- Nível 9: Questões Históricas e Sociais
-- Representatividade
-- 9.1 Sidney Poitier foi o primeiro ator negro a ser indicado ao Oscar. Em que ano ele foi indicado? Por qual filme?
SELECT ano_cerimonia, nome_filme
FROM indicados_ao_oscar
WHERE nome_indicado = 'Sidney Poitier'
ORDER BY ano_cerimonia ASC
LIMIT 1;


-- 9.2 Sidney Poitier ganhou o Oscar nessa indicação?

SELECT 
  CASE 
    WHEN vencedor = 1 THEN 'Sim'
    ELSE 'Não'
  END AS resposta
FROM indicados_ao_oscar
WHERE nome_indicado = 'Sidney Poitier'
  AND nome_filme = 'The Defiant Ones';


-- 9.3 Quantos atores/atrizes negros foram indicados na categoria ACTOR ou ACTRESS antes de 1970?

SELECT COUNT(DISTINCT nome_indicado) AS total_indicados_negros
FROM indicados_ao_oscar
WHERE ano_cerimonia < 1970
AND nome_indicado IN (
  'Hattie McDaniel',
  'Dorothy Dandridge',
  'Sidney Poitier',
  'Beah Richards'
)
AND (categoria LIKE '%ACTOR%' OR categoria LIKE '%ACTRESS%');

-- 9.4 Liste todos os filmes dirigidos por mulheres que ganharam algum Oscar.
SELECT DISTINCT nome_filme, ano_cerimonia, categoria, nome_indicado
FROM indicados_ao_oscar
WHERE vencedor = 1
AND nome_filme IN (
  'The Hurt Locker',
  'Nomadland',
  'Promising Young Woman',
  'The Power of the Dog'
)
ORDER BY ano_cerimonia;

-- Coincidências
-- 9.5 Denzel Washington e Jamie Foxx já concorreram ao Oscar no mesmo ano?

SELECT 
  CASE 
    WHEN COUNT(*) > 0 THEN 'Sim'
    ELSE 'Não'
  END AS resposta
FROM (
  SELECT ano_cerimonia
  FROM indicados_ao_oscar
  WHERE nome_indicado IN ('Denzel Washington', 'Jamie Foxx')
  GROUP BY ano_cerimonia
  HAVING COUNT(DISTINCT nome_indicado) = 2
) AS subconsulta;

-- 9.6 Se sim, em qual ano e quem ganhou?

SELECT ano_cerimonia, nome_indicado AS vencedor, nome_filme, categoria
FROM indicados_ao_oscar
WHERE ano_cerimonia IN (
  SELECT ano_cerimonia
  FROM indicados_ao_oscar
  WHERE nome_indicado IN ('Denzel Washington', 'Jamie Foxx')
  GROUP BY ano_cerimonia
  HAVING COUNT(DISTINCT nome_indicado) = 2
)
AND vencedor = 1; -- obs: a resposta da 9.5 foi não por isso aqui não ira receber nenhum resultado.
-- 9.7 Encontre casos onde o mesmo filme ganhou Oscar em múltiplas categorias na mesma cerimônia. Mostre o nome do filme e quantas categorias ele venceu.

SELECT nome_filme, ano_cerimonia, COUNT(*) AS total_premios
FROM indicados_ao_oscar
WHERE vencedor = 1
GROUP BY nome_filme, ano_cerimonia
HAVING COUNT(*) > 1
ORDER BY total_premios DESC;
