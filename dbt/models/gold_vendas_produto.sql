{{ config(
  schema = 'gold'
) }}

SELECT
  produto,
  descricao,
  SUM(
    quantidade * preco
  ) AS vendas_brutas_gbp
FROM
  {{ ref('silver_itens') }}
WHERE
  quantidade > 0
  AND preco > 0
  AND NOT cancelado
GROUP BY
  produto,
  descricao
