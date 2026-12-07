{{ config(
    materialized = 'view',
    tags = ['staging']
) }}

SELECT
    linha,
    TRIM(nota) AS nota,
    TRIM(produto) AS produto,
    quantidade,
    preco
FROM
    {{ source(
        'bronze',
        'online_retail'
    ) }}
WHERE
    UPPER (LEFT(TRIM(nota), 1)) = 'C'
