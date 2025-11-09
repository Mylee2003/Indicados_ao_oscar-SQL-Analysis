 -- Nível 3: Atores e Atrizes Famosos
-- Natalie Portman
-- 3.1 Quantas vezes Natalie Portman foi indicada ao Oscar?

select count(nome_indicado)  from indicados_ao_oscar
where nome_indicado = "Natalie Portman";

-- 3.2 Quantos Oscars Natalie Portman ganhou?
select count(nome_indicado)  from indicados_ao_oscar
where nome_indicado = "Natalie Portman" and vencedor = 1;
-- 3.3 Em quais anos e por quais filmes Natalie Portman foi indicada?

select ano_cerimonia,nome_filme  from indicados_ao_oscar
where nome_indicado = "Natalie Portman";

-- 3.4 Liste todas as indicações de Natalie Portman mostrando: ano, categoria, filme e se venceu.

select ano_cerimonia, categoria, nome_filme, vencedor from indicados_ao_oscar
where nome_indicado = "Natalie Portman";
-- Viola Davis
-- 3.5 Quantas vezes Viola Davis foi indicada ao Oscar?

select count(nome_indicado)  from indicados_ao_oscar
where nome_indicado = "Viola Davis";

-- 3.6 Quantos Oscars Viola Davis ganhou?

select count(nome_indicado)  from indicados_ao_oscar
where nome_indicado = "Viola Davis" and vencedor = 1;

-- 3.7 Por quais filmes Viola Davis foi indicada?
select nome_filme  from indicados_ao_oscar
where nome_indicado = "Viola Davis";


-- Amy Adams
-- 3.8 Amy Adams já ganhou algum Oscar?
select count(nome_indicado)  from indicados_ao_oscar
where nome_indicado = "Amy Adams" and vencedor = 1;

-- 3.9 Quantas vezes Amy Adams foi indicada sem ganhar?
select count(nome_indicado)  from indicados_ao_oscar
where nome_indicado = "Amy Adams" and vencedor = 0;

-- Denzel Washington
-- 3.10 Denzel Washington já ganhou algum Oscar?
select count(nome_indicado)  from indicados_ao_oscar
where nome_indicado = "Denzel Washington" and vencedor = 1;

-- 3.11 Quantas vezes Denzel Washington foi indicado ao Oscar?

select count(nome_indicado)  from indicados_ao_oscar
where nome_indicado = "Denzel Washington";

-- 3.12 Liste todos os Oscars que Denzel Washington ganhou (ano, categoria, filme).

select ano_cerimonia, categoria, nome_filme from indicados_ao_oscar
where nome_indicado = "Denzel Washington" and vencedor = 1;
