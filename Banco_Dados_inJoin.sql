USE ClashRoyaleDB;

-- Liste todas as regiões distintas dos clãs cadastrados no banco de dados.
SELECT DISTINCT regiao  -- serve para eliminar os dados no caso regiões repitidas
FROM Clans; -- fala para o SQL de qual tabela ele deve pegar os dados

-- Liste o nome e o número de troféus dos jogadores, ordenando do maior para o menor número de troféus.
SELECT nome_usuario, trofeus -- escolhe as duas tabelas que eu quero ver 
FROM Jogadores 
ORDER BY trofeus DESC; -- ordena os resultados das tabelas em decrecente (maior para o menor) se quiser crescente é ASC (menor para o maior)

-- Mostre os 5 jogadores com mais troféus em todo o jogo.
SELECT nome_usuario, trofeus -- seleciona as tablelas
FROM Jogadores
ORDER BY trofeus DESC  -- ordena os resultados das tabelas em decrecente (maior para o menor) se quiser crescente é ASC (menor para o maior)
LIMIT 5; -- colocou um limite de quantos resultados iram aparecer 

-- Exiba o menor custo de elixir entre todas as cartas disponíveis.
SELECT MIN(custo_elixir) AS menor_custo_elixir -- MIN retorna o menor valor a existir e o AS é para colocar novo nome ou um apelido para a tabela
FROM Cartas; -- fala para o SQL de qual tabela ele deve pegar os dados

-- Mostre o maior nível alcançado entre todos os jogadores cadastrados.
select max(nivel) as maior_nivel -- Serve para indicar o que queremos visualizar do banco de dados.
from jogadores;

-- Conte quantos jogadores pertencem a cada clã.
SELECT c.nome AS nome_cla, COUNT(j.jogador_id) AS qtd_jogadores -- A função COUNT() conta quantas linhas existem — ou seja, quantos jogadores têm o mesmo clan_id
FROM Clans c -- fala que os dados prncipais vem da tabela clans
LEFT JOIN Jogadores j ON c.clan_id = j.clan_id  -- o Join serve pra unir as tabelas, 
GROUP BY c.nome; 

--  Conte quantos jogadores pertencem a cada clã. (sem join)



-- Calcule a média de troféus entre todos os jogadores cadastrados.
SELECT AVG(trofeus) AS media_trofeus  -- calcula a média dos valores da tabela numerica tipo o numero de jogadores
FROM Jogadores;

-- Liste todas as cartas cujo nome contém a palavra ‘Dragão’
SELECT nome
FROM Cartas
WHERE nome LIKE '%Dragão%'; -- where (onde0 ex: onde acontece tal jogo, quando o '%' fica no inicio e no final significa que pode estar em qualquer lugar do texto, 'Dragão' Exatamente igual a “Dragão”, '%Dragão'	Termina com “Dragão” 'Dragão%'	Começa com “Dragão”


-- Mostre os nomes dos jogadores que pertencem aos clãs ‘Vingadores CR’, ‘The Legends’ ou ‘Lendas BR’.
-- com join
SELECT j.nome_usuario
FROM Jogadores j
JOIN Clans c ON j.clan_id = c.clan_id
WHERE c.nome IN ('Vingadores CR', 'The Legends', 'Lendas BR');
-- sem join 
SELECT 
  j.nome_usuario,
  (SELECT c.nome 
   FROM Cartas c 
   WHERE c.carta_id = cc.carta_id
   LIMIT 1) AS nome_carta,
  cc.nivel
FROM Colecao_Cartas cc
JOIN Jogadores j ON j.jogador_id = cc.jogador_id;


-- “Liste o nome dos jogadores, o nome das cartas e o nível da carta que eles possuem, unindo as tabelas jogadores, colecao_cartas e cartas.
SELECT 
  j.nome_usuario AS jogador,
  c.nome AS carta,
  cc.nivel AS nivel_carta
FROM Jogadores j -- Indica que a tabela principal é Jogadores, e damos a ela o apelido j
JOIN Colecao_Cartas cc ON j.jogador_id = cc.jogador_id -- Aqui, ligamos o jogador à sua coleção de cartas, A tabela Colecao_Cartas é uma tabela intermediária, que diz quais cartas pertencem a qual jogador, e qual o nível de cada carta
JOIN Cartas c ON cc.carta_id = c.carta_id; -- Depois, ligamos a tabela Colecao_Cartas à tabela Cartas, pra poder pegar o nome da carta e outras informações.




















