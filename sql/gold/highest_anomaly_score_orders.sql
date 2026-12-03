-- Gold Summary Table: Highest Anomaly Score Orders
-- Source: mart_gold_orders_bad_rollup_total_revenue_anomalies

SELECT "order_id", "region", "anomaly_direction", MAX("anomaly_score") AS "max_anomaly_score", MAX("total_revenue") AS "max_total_revenue", MAX("expected_value") AS "max_expected_value"
FROM "mart_gold_orders_bad_rollup_total_revenue_anomalies"

GROUP BY "order_id", "region", "anomaly_direction"
ORDER BY "max_anomaly_score" DESC
LIMIT 15;
