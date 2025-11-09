-- Nível 5: Análise de Indicações

use oscar_database;

-- 5.1 Quais atores/atrizes foram indicados mais de uma vez? Liste o nome e o número de indicações.
select nome_indicado, count(*) as numero_indicacoes from indicados_ao_oscar
where categoria like '%ACTOR%' or categoria like '%ACTRESS%'
group by nome_indicado
having count(*) >1
order by numero_indicacoes desc;

-- 5.2 Qual ator ou atriz tem o maior número de indicações na história do Oscar?

select nome_indicado, count(*) as numero_indicacoes from indicados_ao_oscar
where categoria like '%ACTOR%' or categoria like '%ACTRESS%'
group by nome_indicado
having count(*) >1
order by numero_indicacoes desc
limit 1;

-- 5.3 Quais atores foram indicados mais de 3 vezes mas nunca ganharam?

select nome_indicado, count(id_registro) as numero_indicacoes from indicados_ao_oscar
where (categoria like '%ACTOR%' or categoria like '%ACTRESS%')
group by nome_indicado
having count(id_registro) >3 and  sum(vencedor) = 0 
order by numero_indicacoes desc; 


-- 5.5 Quantos indicados têm exatamente 1 indicação na história?
SELECT COUNT(*) AS total
FROM (
    SELECT nome_indicado, COUNT(id_registro)
    FROM indicados_ao_oscar
    GROUP BY nome_indicado
    HAVING COUNT(id_registro) = 1
) AS subquery;



-- 5.6 Quais atores e atrizes foram indicados mais de 3 vezes ao Oscar e venceram pelo menos uma vez?
select nome_indicado, count(id_registro) as numero_indicacoes, sum(vencedor) from indicados_ao_oscar
where (categoria like '%ACTOR%' or categoria like '%ACTRESS%')
group by nome_indicado
having count(id_registro) >3 and  sum(vencedor)>= 1
order by numero_indicacoes desc;