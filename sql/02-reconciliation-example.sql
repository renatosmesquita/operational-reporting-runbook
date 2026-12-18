-- Exemplo ilustrativo de reconciliação agregada.
-- Substitua tabelas, dimensões e filtros pelos objetos reais.
-- A consulta pressupõe que as duas fontes já estejam na mesma granularidade.

WITH dw AS (
    SELECT
        reference_period,
        region_code,
        SUM(indicator_value) AS dw_value
    FROM dw_operational_indicator
    WHERE reference_period = DATE '2026-01-01'
    GROUP BY reference_period, region_code
),
official AS (
    SELECT
        reference_period,
        region_code,
        SUM(indicator_value) AS official_value
    FROM official_operational_indicator
    WHERE reference_period = DATE '2026-01-01'
    GROUP BY reference_period, region_code
)
SELECT
    COALESCE(d.reference_period, o.reference_period) AS reference_period,
    COALESCE(d.region_code, o.region_code) AS region_code,
    d.dw_value,
    o.official_value,
    ABS(COALESCE(d.dw_value, 0) - COALESCE(o.official_value, 0)) AS absolute_delta,
    CASE
        WHEN o.official_value IS NULL THEN 'MISSING_OFFICIAL'
        WHEN d.dw_value IS NULL THEN 'MISSING_DW'
        WHEN o.official_value = 0 AND d.dw_value = 0 THEN 'MATCH'
        WHEN o.official_value = 0 THEN 'REVIEW_ZERO_BASE'
        WHEN ABS(d.dw_value - o.official_value) / ABS(o.official_value) <= 0.01
            THEN 'WITHIN_TOLERANCE'
        ELSE 'OUT_OF_TOLERANCE'
    END AS reconciliation_status
FROM dw d
FULL OUTER JOIN official o
    ON d.reference_period = o.reference_period
   AND d.region_code = o.region_code;
