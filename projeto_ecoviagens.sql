/*
1) Receita total por período. Quanto a empresa está faturando com
experiências sustentáveis?
*/

-- O primeiro exercício eu fiz acompanhando a resolução.
SELECT strftime('%Y', r.data_reserva) AS ano,
    strftime('%m', r.data_reserva) AS mes,
    ROUND(SUM(o.preco * r.qtd_pessoas),2) AS receita_total

FROM reservas AS r

INNER JOIN ofertas AS o
ON r.id_oferta = o.id_oferta

WHERE r.status LIKE 'Concluída%'

GROUP BY ano, mes

ORDER BY ano DESC

/*
2) Valor médio gasto por cliente em cada reserva, considerando
o gasto individual por pessoa?
*/

-- Dentro da modelagem (Star Schema), a tabela ofertas é a tabela
-- fato e a tabela reservas é uma das tabelas dimensão.

-- Foram selecionadas as colunas id_cliente, qtd_pessoas e preço
SELECT r.id_cliente, r.qtd_pessoas, o.preco,
    ROUND(o.preco / r.qtd_pessoas, 2) AS gasto_individual
-- A divisão de preço pela qtd_pessoas busca elucidar o gasto
-- que cada cliente tem de acordo com a sua reserva.
FROM reservas AS r

INNER JOIN ofertas AS o
ON r.id_oferta = o.id_oferta
-- Neste caso, optei por filtrar também pelas reservas já
-- compradas, mas ainda não realizadas, cujo status é
-- Comprada. As que já foram feitas constam como Concluída.
WHERE r.status NOT LIKE 'Cancelada%'
-- Agrupando por cliente para considerar clientes com mais de uma reserva.
GROUP BY id_cliente
-- Ordenando pelo gasto para saber o cliente com maior gasto médio.
ORDER BY gasto_individual DESC

/*
3) Distribuição de reservas por tipo de oferta (atividade ou
hospedagem). Quais tipos de oferta são mais populares?
*/

-- Foram selecionadas as colunas com o tipo de oferta (hospedagem
-- ou atividade), uma contagem das reservas a partir da coluna
-- id_reserva e a soma dos clientes a partir da qtd_pessoas.

SELECT o.tipo_oferta, COUNT(r.id_reserva) AS qtd_reservas,
        SUM(r.qtd_pessoas) AS qtd_clientes

FROM ofertas AS o

INNER JOIN reservas AS r
ON o.id_oferta = r.id_oferta
-- Também optei por incluir as reservas compradas a serem feitas.
WHERE r.status NOT LIKE 'Cancelada%'
-- Agrupando pelo tipo de oferta, temos o nº de reservas e de clientes em cada.
GROUP BY o.tipo_oferta
-- Ordenando de forma descendente para deixar em 1º o tipo de oferta com mais reservas.
ORDER BY qtd_reservas DESC

/*
4) Taxa de repetição de clientes. Estamos conseguindo fidelizar
nossos clientes?
*/

-- Foram selecionadas as colunas id_cliente, data_reserva (que
-- foi transformada em data) e a contagem das reservas a partir
-- da coluna id_reserva 
SELECT id_cliente, DATE(data_reserva) AS data,
    COUNT(id_reserva) AS qtd_reservas

FROM reservas
-- Também optei por incluir as reservas compradas a serem feitas.
WHERE status NOT LIKE 'Cancelada%'
-- Agrupando primeiramente por cliente e, depois, pela data de reserva,
-- pensando em identificar quando foi a última reserva do cliente.
GROUP BY id_cliente, data_reserva
-- Filtrando para selecionar apenas os clientes que têm mais de uma reserva
HAVING COUNT(id_reserva) > 1

/*
5) Avaliação média das ofertas. Quais experiências estão recebendo
as melhores avaliações?
*/

-- Foram selecionadas as colunas tipo_oferta (hospedagem ou
-- atividade), título (especificação da hospedagem/atividade)
-- e nota através das funções round e avg para calcular a média
-- das notas da atividade/hospedagem em questão e arredondando.
SELECT o.tipo_oferta, o.titulo, ROUND(AVG(a.nota),2) AS nota_media

FROM avaliacoes AS a

INNER JOIN ofertas AS o
ON a.id_oferta = o.id_oferta
-- Agrupando primeiramente por tipo de oferta e, depois, pelo título
GROUP BY o.tipo_oferta, o.titulo
-- Ordenando pela nota de forma descendente para visualizar
-- a partir dos títulos que estão melhor rankeados.
ORDER BY nota_media DESC

/*
6) Índice de adoção de práticas sustentáveis. Quantas ofertas de
fato têm práticas sustentáveis implementadas?
*/

-- A CTE ofertas_praticas traz como resultado todas as atividades e
-- suas respectivas práticas sustentáveis (ps) implementadas.
WITH ofertas_praticas AS (
    SELECT o.tipo_oferta, o.titulo,
        COALESCE(ps.nome, 'Não tem prática sustentável') AS pratica
    -- Utilizando a função COALESCE, temos a sinalização das ofertas sem ps
    FROM ofertas AS o

    LEFT JOIN oferta_pratica AS op
    ON o.id_oferta = op.id_oferta

    LEFT JOIN praticas_sustentaveis AS ps
    ON op.id_pratica = ps.id_pratica

    GROUP BY o.titulo
)

-- A consulta com base na CTE traz uma contagem com a
-- quantidade total de ofertas que possuem ps
SELECT COUNT(titulo) AS total_ofertas_com_ps

FROM ofertas_praticas
-- Com o filtro aplicado, temos apenas as atividades com ps
WHERE pratica != 'Não tem prática sustentável' 

/*
7) Práticas sustentáveis mais populares. Quais práticas sustentáveis
aparecem com mais frequência nas experiências reservadas?
*/

-- Foram selecionadas as colunas de nome da prática sustentável
-- e também a contagem da quantidade de reservas a partir da coluna
-- id_reserva com o nome qtd_reservas
SELECT ps.nome, COUNT(r.id_reserva) AS qtd_reservas 

FROM ofertas AS o

INNER JOIN reservas AS r 
ON o.id_oferta = r.id_oferta

INNER JOIN oferta_pratica AS op 
ON o.id_oferta = op.id_oferta

INNER JOIN praticas_sustentaveis AS ps 
ON op.id_pratica = ps.id_pratica
-- Agrupando por prática sustentável
GROUP BY ps.nome
-- Ordenando pela qtd_reservas descendente para visualizar
-- a partir das práticas mais frequentes.
ORDER BY qtd_reservas DESC

/*
8) Tempo médio entre reservas dos clientes recorrentes. Com que
frequência os clientes fiéis fazem novas reservas?
*/

-- A CTE reservas_clientes traz como resultado a data da última
-- reserva de cada cliente.
WITH reservas_clientes AS (
    -- Selecionamos todas as reservas válidas SEM agrupar ainda
    SELECT id_cliente, DATE(data_reserva) AS data
    FROM reservas
    -- Também optei por incluir as reservas compradas a serem feitas.
    WHERE status NOT LIKE 'Cancelada%'
),

-- A CTE diff_tempo traz como resultado a diferença de tempo da reserva
-- mais recente com a penúltima de cada cliente.
diff_tempo AS (
    SELECT 
        id_cliente,
        data,
        -- Pegamos a data da reserva anterior do mesmo cliente
        -- através da função LAG nesta window funcion.
        LAG(data) OVER (PARTITION BY id_cliente ORDER BY data) AS data_anterior
    FROM reservas_clientes
)

-- A consulta traz como resultado a data da última reserva,
-- da penúltima reserva e a diferença entre ambas as datas.
SELECT 
    id_cliente,
    data,
    data_anterior,
    -- Calculamos a diferença de dias usando julianday arredondando o valor
    ROUND(julianday(data) - julianday(data_anterior)) AS dias_desde_ultima_reserva
FROM diff_tempo
WHERE data_anterior IS NOT NULL

/*
9) Desempenho médio dos operadores por categoria de oferta
(atividade ou hospedagem). Quais operadores se destacam por tipo
de experiência?
*/

-- Foram selecionadas as colunas nome_fantasia, que traz o nome dos
-- operadores, o tipo de oferta (atividade ou hospedagem) e a nota
-- através das funções round e avg para calcular a média e arredondar.
SELECT op.nome_fantasia, o.tipo_oferta,
    ROUND(AVG(a.nota),2) AS nota_media

FROM ofertas AS o

INNER JOIN operadores AS op
ON o.id_operador = op.id_operador 

INNER JOIN avaliacoes AS a 
ON o.id_oferta = a.id_oferta
-- Agrupando primeiramente pelo nome do operador e, posteriormente,
-- pela atividade exercida pelo operador em questão.
GROUP BY op.nome_fantasia, o.tipo_oferta
-- Ordenando Ordenando pela nota de forma descendente para visualizar
-- a partir dos operadores que estão melhor rankeados.
ORDER BY a.nota DESC