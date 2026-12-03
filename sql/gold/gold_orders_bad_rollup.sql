-- Gold Model: gold_orders_bad_rollup
-- Source: dirty_orders_raw LEFT JOIN customer_profiles
-- Generated from plans/gold/gold_orders_bad_rollup.json

SELECT
  base."order_id",
  base."region",
  SUM(CAST(base."price" AS DOUBLE)) AS "total_revenue"
FROM "dirty_orders_raw" AS base
LEFT JOIN "customer_profiles" AS r1
  ON base."region" = r1."region"
GROUP BY base."order_id", base."region"
ORDER BY "total_revenue" DESC;
