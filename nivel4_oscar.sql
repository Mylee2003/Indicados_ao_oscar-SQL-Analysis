-- 4.1 Quem ganhou o primeiro Oscar para Melhor Atriz (ACTRESS)? Em que ano e por qual filme?

select nome_indicado,  ano_cerimonia, nome_filme from indicados_ao_oscar
where categoria = "ACTRESS" limit 1;

-- 4.2 Quem ganhou o primeiro Oscar para Melhor Ator (ACTOR)? Em que ano e por qual filme?

select nome_indicado,  ano_cerimonia, nome_filme from indicados_ao_oscar
where categoria = "ACTOR" limit 1;

-- 4.3 Quantos vencedores existem ao todo na base de dados?

select count(vencedor) from indicados_ao_oscar
where vencedor = 1;

-- 4.4 Liste todos os filmes que ganharam o Oscar de Melhor Filme (categoria "OUTSTANDING PICTURE" ou "BEST PICTURE").
SELECT *
FROM indicados_ao_oscar
WHERE categoria IN ("OUTSTANDING PICTURE", "BEST PICTURE")
  AND vencedor = 1;

-- 4.5 Quantos filmes diferentes já ganharam o Oscar?

select distinct count(nome_filme) from indicados_ao_oscar where  vencedor = 1; 