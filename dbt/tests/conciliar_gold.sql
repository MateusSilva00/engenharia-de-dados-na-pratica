{{ config(tags=['conciliacao']) }}

WITH esperado AS (
    SELECT SUM(quantidade * preco) AS total
    FROM {{ ref('silver_itens') }}
    WHERE quantidade > 0
      AND preco > 0
      AND NOT cancelado
),
totais_gold AS (
    SELECT 'dia' AS modelo, SUM(vendas_brutas_gbp) AS total
    FROM {{ ref('gold_vendas_dia') }}
    UNION ALL
    SELECT 'pais', SUM(vendas_brutas_gbp) + {{ 1 if var('demonstrar_divergencia', false) else 0 }}
    FROM {{ ref('gold_vendas_pais') }}
    UNION ALL
    SELECT 'mes', SUM(vendas_brutas_gbp)
    FROM {{ ref('gold_vendas_mes') }}
    UNION ALL
    SELECT 'produto', SUM(vendas_brutas_gbp)
    FROM {{ ref('gold_vendas_produto') }}
    UNION ALL
    SELECT 'cliente_pais', SUM(vendas_brutas_gbp)
    FROM {{ ref('gold_vendas_por_cliente') }}
)
SELECT
    modelo,
    esperado.total AS esperado_gbp,
    totais_gold.total AS observado_gbp,
    totais_gold.total - esperado.total AS diferenca_gbp
FROM totais_gold
CROSS JOIN esperado
WHERE esperado.total IS NULL
   OR totais_gold.total IS DISTINCT FROM esperado.total
