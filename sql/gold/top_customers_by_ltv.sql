-- Gold Summary Table: Top Customers by Lifetime Value
-- Source: customer_profiles

SELECT "customer_id", "region", "churned", MAX("lifetime_value") AS "max_lifetime_value", MAX("order_count") AS "max_order_count", MAX("avg_spend") AS "max_avg_spend"
FROM "customer_profiles"

GROUP BY "customer_id", "region", "churned"
ORDER BY "max_lifetime_value" DESC
LIMIT 15;
