WITH destinos AS (
    SELECT linha FROM {{ ref('silver_itens') }}
    UNION ALL
    SELECT linha FROM {{ ref('silver_rejeitados') }}
),
contagem AS (
    SELECT linha, COUNT(*) AS total
    FROM destinos
    GROUP BY linha
)
SELECT COALESCE(b.linha, c.linha) AS linha
FROM {{ source('bronze', 'online_retail') }} AS b
FULL JOIN contagem AS c USING (linha)
WHERE b.linha IS NULL
   OR c.linha IS NULL
   OR c.total <> 1
