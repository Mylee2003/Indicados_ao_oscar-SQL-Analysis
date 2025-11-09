# 🎬 Oscar - Exercícios SQL

Bem-vindo(a) à **Base de Dados do Oscar**!

O **Oscar**, oficialmente chamado *Academy Awards*, é a premiação mais prestigiada da indústria cinematográfica mundial. Desde 1929, é organizada anualmente pela **Academia de Artes e Ciências Cinematográficas (AMPAS)**, reconhecendo as maiores conquistas do cinema em diversas categorias como atuação, direção, roteiro, trilha sonora e muito mais.

Este projeto tem como objetivo **explorar e analisar os dados históricos do Oscar** utilizando **consultas SQL**, permitindo compreender melhor a evolução do cinema ao longo de quase um século, identificar padrões, tendências e curiosidades sobre os indicados e vencedores.

Através de dez níveis de desafios, é possível desenvolver e aplicar habilidades fundamentais em **banco de dados relacionais**, **consultas SQL**, **operações de atualização** e **análises estatísticas e históricas**.

---

## 🗂 Estrutura do Projeto

A base de dados principal é composta pela tabela:

### `indicados_ao_oscar`

| Campo | Tipo | Descrição |
|-------|------|-----------|
| `id_registro` | `INT (PK, AI)` | Identificador único do registro |
| `ano_filmagem` | `INT` | Ano de filmagem do filme |
| `ano_cerimonia` | `INT` | Ano da cerimônia do Oscar |
| `edicao_cerimonia` | `INT` | Número da edição do Oscar |
| `categoria` | `VARCHAR(255)` | Categoria de premiação |
| `nome_indicado` | `VARCHAR(512)` | Nome do indicado (pessoa ou filme) |
| `nome_filme` | `VARCHAR(255)` | Nome do filme indicado |
| `vencedor` | `VARCHAR(5)` | Indica se o registro é vencedor (1/0 ou true/false) |

---

## 🎯 Objetivo dos Exercícios

Os exercícios foram divididos em **10 níveis de complexidade**, abrangendo desde consultas simples até análises avançadas e históricas.  
Cada nível tem como meta reforçar o domínio sobre diferentes aspectos da linguagem SQL.

---

### 📊 **Nível 1 – Primeiros Passos**
Introdução à base de dados: contagem de registros, identificação de categorias e períodos cobertos pela base, e inserção dos dados mais recentes.

### 🎬 **Nível 2 – Explorando Categorias**
Análise de frequência das categorias, evolução e descontinuação de prêmios ao longo do tempo.

### 🌟 **Nível 3 – Atores e Atrizes Famosos**
Consultas específicas sobre nomes consagrados do cinema como **Natalie Portman**, **Viola Davis**, **Amy Adams** e **Denzel Washington**, explorando suas indicações e vitórias.

### 🏆 **Nível 4 – Vencedores Históricos**
Identificação dos primeiros vencedores, dos filmes premiados e de estatísticas gerais sobre vitórias.

### 🎭 **Nível 5 – Análise de Indicações**
Investigação sobre frequência de indicações, múltiplas nomeações e artistas com versatilidade em diferentes categorias.

### 🎥 **Nível 6 – Análise de Filmes**
Estudos de casos com franquias e produções específicas, como **Toy Story**, **Crash** e **Central do Brasil**.

### 📅 **Nível 7 – Análise Temporal**
Agrupamentos por década, evolução de categorias, crescimento histórico das indicações e tendências temporais.

### 🔄 **Nível 8 – Operações de Atualização**
Execução de comandos de modificação: `UPDATE`, `INSERT` e `DELETE`, simulando manutenção e limpeza de dados.

### 🎯 **Nível 9 – Questões Históricas e Sociais**
Foco em **representatividade e diversidade** no Oscar: primeiras indicações de artistas negros, mulheres diretoras, e coincidências entre grandes nomes da premiação.

### 🔍 **Nível 10 – Análise Avançada**
Consultas complexas e estatísticas, identificando relações entre categorias, taxas de vitória, médias de indicações e “surpresas” da história do Oscar.

---

## 🧠 Habilidades Desenvolvidas

- Compreensão de **estruturas de banco de dados relacionais**
- Escrita e interpretação de **consultas SQL complexas**
- Uso de funções de **agregação**, **junções (JOINs)** e **subconsultas**
- Aplicação de **operações de atualização e limpeza de dados**
- Análise histórica e crítica de **dados reais e culturais**

---

## 💡 Conclusão

Este projeto permite não apenas praticar SQL em um contexto real e envolvente, mas também compreender como a análise de dados pode revelar **tendências sociais, históricas e artísticas** do cinema.  
Explorar a base do Oscar é mergulhar na história do cinema mundial — com o poder da linguagem SQL.

---

### 👩‍💻 Desenvolvido por
**Emile Neres Batista**

**Professor:** * [Gabriel Augusto](https://github.com/gabaugusto) *   
**Curso:** Instituto PROA – Projeto de Banco de Dados
 
