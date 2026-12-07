-- Rode por seleção no editor SQL do DBeaver. A primeira parte funciona após carregar_postgres.
-- Uma nota, vários produtos
SELECT linha, nota, produto, quantidade, preco
FROM bronze.online_retail WHERE nota = '536365' ORDER BY linha;

-- Cancelamentos
SELECT linha, nota, produto, quantidade, preco
FROM bronze.online_retail
WHERE UPPER(LEFT(TRIM(nota), 1)) = 'C'
ORDER BY linha LIMIT 5;

-- Quantidades negativas
SELECT linha, nota, produto, quantidade, preco
FROM bronze.online_retail WHERE quantidade < 0 ORDER BY linha LIMIT 5;

-- Cliente ausente
SELECT linha, nota, produto, cliente, quantidade, preco
FROM bronze.online_retail WHERE cliente IS NULL ORDER BY linha LIMIT 5;

-- A partir daqui, aguarde executar_dbt terminar.
-- Cobertura da entrada
SELECT
    (SELECT COUNT(*) FROM bronze.online_retail) AS bronze,
    (SELECT COUNT(*) FROM analytics.silver_itens) AS silver,
    (SELECT COUNT(*) FROM analytics.silver_rejeitados) AS rejeitados;

-- Destino dos rejeitados
SELECT linha, nota, produto, motivo_rejeicao
FROM analytics.silver_rejeitados ORDER BY linha LIMIT 5;

-- Eventos preservados na Silver
SELECT COUNT(*) FILTER (WHERE cancelado) AS cancelamentos,
       COUNT(*) FILTER (WHERE quantidade < 0) AS quantidades_negativas,
       COUNT(*) FILTER (WHERE cliente IS NULL) AS clientes_ausentes
FROM analytics.silver_itens;

-- Quantidade vezes preço
SELECT linha, nota, produto, quantidade, preco, quantidade * preco AS valor_gbp
FROM analytics.silver_itens WHERE nota = '536365' ORDER BY linha;

-- Primeiras datas
SELECT * FROM analytics.gold_vendas_dia ORDER BY dia LIMIT 10;

-- Países com maior venda bruta
SELECT * FROM analytics.gold_vendas_pais ORDER BY vendas_brutas_gbp DESC LIMIT 10;

-- Mesmo total por duas dimensões
SELECT (SELECT SUM(vendas_brutas_gbp) FROM analytics.gold_vendas_dia) AS por_dia,
       (SELECT SUM(vendas_brutas_gbp) FROM analytics.gold_vendas_pais) AS por_pais;
