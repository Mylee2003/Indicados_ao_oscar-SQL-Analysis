use oscar_database;
select * from indicados_ao_oscar;
-- 2.1 Quantas indicações existem para cada categoria? Agrupe por categoria e ordene da mais frequente para a menos frequente.
select count(id_registro) as indicações, categoria from indicados_ao_oscar
group by categoria 
order by indicações desc;

-- 2.2 Qual categoria teve mais indicações ao longo da história do Oscar?
select categoria from indicados_ao_oscar
group by categoria 
order by count(id_registro) desc
limit 1 ;
-- 2.3 Qual categoria teve menos indicações ao longo da história?

select categoria from indicados_ao_oscar
group by categoria 
order by count(id_registro) 
limit 1 ;

-- 2.4 A partir de que ano a categoria "ACTRESS" deixou de existir? (Dica: procure a última cerimônia com essa categoria)
select ano_cerimonia from indicados_ao_oscar
where categoria = "ACTRESS"
order by ano_cerimonia desc

limit 1;
-- 2.5 Quais categorias existiam na primeira cerimônia (1928) e não existem mais hoje?


SELECT DISTINCT categoria
FROM indicados_ao_oscar
WHERE ano_cerimonia = 1928
  AND categoria NOT IN (
      SELECT DISTINCT categoria
      FROM indicados_ao_oscar
      WHERE ano_cerimonia = (SELECT MAX(ano_cerimonia) FROM indicados_ao_oscar)
  );

-- 2.6 Liste todas as categorias que contêm a palavra "DIRECTING" no nome.

 SELECT DISTINCT categoria
      FROM indicados_ao_oscar
      where categoria LIKE '%DIRECTING%';


