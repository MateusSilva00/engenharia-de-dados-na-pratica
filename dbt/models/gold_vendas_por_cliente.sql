SELECT
    cliente AS cliente,
    pais,
    SUM(
        quantidade * preco
    ) AS vendas_brutas_gbp
FROM
    {{ ref('silver_itens') }}
GROUP BY
    1,
    2
ORDER BY
    3 DESC
