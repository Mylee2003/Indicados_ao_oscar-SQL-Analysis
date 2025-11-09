Nível 6: Análise de Filmes
Toy Story
6.1 A série de filmes Toy Story ganhou Oscars em quais anos?
use oscar_database;
-- 6.2 Quantas indicações a franquia Toy Story recebeu no total?

select count(id_registro) as total from indicados_ao_oscar
where nome_filme = "Toy Story";
-- 6.3 Em quais categorias os filmes Toy Story foram indicados?

-- Crash
-- 6.4 Em qual edição do Oscar o filme "Crash" concorreu?
select distinct edicao_cerimonia from indicados_ao_oscar
 where nome_filme =  "Crash"
 ;

-- 6.5 Quantas indicações o filme "Crash" recebeu?
select count(id_registro) as total from indicados_ao_oscar
where nome_filme = "Crash";

-- 6.6 "Crash" ganhou o Oscar de Melhor Filme?

SELECT 
  CASE WHEN vencedor = 1 THEN 'Sim' ELSE 'Não' END AS vencedor_f
FROM indicados_ao_oscar 
where (categoria = 'BEST PICTURE' OR categoria = 'OUTSTANDING PICTURE') and nome_filme = 'Crash' and vencedor = 1;

-- Central do Brasil
-- 6.7 O filme "Central do Brasil" aparece no banco de dados?
SELECT 
    CASE WHEN EXISTS (
        SELECT 1 
        FROM indicados_ao_oscar
        WHERE nome_filme LIKE '%Central do Brasil%'
    ) THEN 'Sim' ELSE 'Não' END AS aparece;

-- 6.8 Se sim, quantas indicações "Central do Brasil" recebeu?