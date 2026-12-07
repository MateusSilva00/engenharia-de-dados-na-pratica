SELECT cliente, pais, COUNT(*) AS linhas
FROM {{ ref('gold_vendas_por_cliente') }}
GROUP BY cliente, pais
HAVING COUNT(*) > 1
