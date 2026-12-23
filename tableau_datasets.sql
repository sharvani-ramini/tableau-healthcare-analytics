-- Tableau-ready population health dataset (advanced SQL)
WITH member_cohort AS (
  SELECT member_key,
         MIN(service_date) AS first_claim_date,
         COUNT(*) AS claim_count,
         SUM(paid) AS total_paid,
         CASE WHEN SUM(paid) >= 5000 THEN 'High Utilisation'
              WHEN COUNT(*) >= 6 THEN 'Frequent' ELSE 'Standard' END AS cohort
  FROM silver.claims GROUP BY member_key
)
SELECT c.provider_id, c.cdt_code, c.status, c.service_date,
       c.billed, c.paid, m.cohort,
       SUM(c.paid) OVER (PARTITION BY c.provider_id ORDER BY c.service_date) AS provider_cumulative_paid,
       RANK() OVER (PARTITION BY c.provider_id ORDER BY c.paid DESC) AS claim_rank
FROM silver.claims c JOIN member_cohort m ON m.member_key = c.member_key;
