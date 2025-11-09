-- Nível 1: Primeiros Passos
-- Conhecendo a Base de Dados

select * from indicados_ao_oscar;
-- 1.1 Quantos registros existem na tabela de indicados ao Oscar?
use  oscar_database ;
 select count(id_registro) as total_registros from indicados_ao_oscar;

-- 1.2 Quais são as diferentes categorias de premiação que existem no banco de dados? Liste todas as categorias únicas.
SELECT DISTINCT categoria 
FROM indicados_ao_oscar
ORDER BY categoria;
-- 1.3 Qual foi o primeiro ano de cerimônia do Oscar registrado na base?

select ano_cerimonia from indicados_ao_oscar
order by ano_cerimonia
limit 1;

-- 1.4 Qual foi o último ano de cerimônia registrado na base?
select ano_cerimonia from indicados_ao_oscar
order by ano_cerimonia desc 
limit 1;

-- 1.5 Quantas cerimônias do Oscar estão registradas no total?
 select count( distinct edicao_cerimonia) as total_cerimonias from indicados_ao_oscar;
 
-- 1.6 Atualize os registros da tabela com os dados do Oscar 2025 (pesquise os vencedores e adicione-os).
INSERT INTO indicados_ao_oscar 
(ano_filmagem, ano_cerimonia, edicao_cerimonia, categoria, nome_indicado, nome_filme, vencedor)
VALUES
  (2024, 2025, 97, 'Melhor Filme', 'Anora', 'Anora', 1),
  (2024, 2025, 97, 'Melhor Diretor', 'Sean Baker', 'Anora', 1),
  (2024, 2025, 97, 'Melhor Ator', 'Adrien Brody', 'The Brutalist', 1),
  (2024, 2025, 97, 'Melhor Atriz', 'Mikey Madison', 'Anora', 1),
  (2024, 2025, 97, 'Melhor Ator Coadjuvante', 'Kieran Culkin', 'A Real Pain', 1),
  (2024, 2025, 97, 'Melhor Atriz Coadjuvante', 'Zoe Saldaña', 'Emilia Pérez', 1),
  (2024, 2025, 97, 'Melhor Filme Internacional', 'I’m Still Here', 'I’m Still Here (Brasil)', 1),
  (2024, 2025, 97, 'Melhor Filme de Animação', 'Flow', 'Flow', 1),
  (2024, 2025, 97, 'Melhor Documentário', 'No Other Land', 'No Other Land', 1),
  (2024, 2025, 97, 'Melhor Trilha Sonora Original', 'The Brutalist', 'The Brutalist', 1),
  (2024, 2025, 97, 'Melhor Design de Produção', 'Wicked', 'Wicked', 1);
