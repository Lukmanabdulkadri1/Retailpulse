# RetailPulse
RetailPulse is a local-first retail analytics and forecasting project built with Kira Analytics Studio. It transforms raw store operations, order ledgers, and customer profile data through a structured ETL pipeline into analytics-ready Gold marts and a 12-widget interactive executive dashboard.

What it tracks:

Store Performance & Marketing ROI: 90-day KPIs (Revenue, Orders, Avg Basket, Refund Rate) alongside Revenue vs. Ad Spend trends and spend-to-revenue correlation.
14-Day Revenue Forecasting: Actual vs. predicted daily revenue with confidence intervals (mart_daily_store_metrics_revenue_forecast_14d).
Customer & Churn Analytics: Regional Lifetime Value (LTV) across North America, Europe, UK, and APAC, churn breakdown across 1,000 customer profiles, and top high-LTV accounts.
Order Anomaly Monitoring: Automated spike/drop anomaly detection on order revenue by region with a ranked high-anomaly audit table.
## Project Structure
- `config/` — Pipeline configuration
- `plans/` — Visual Silver & Gold transformation plans
- `sql/` — Compiled SQL models
- `exports/` — Exported SQL / dbt models (if generated)

## Data Inventory (7 tables)
- **Bronze (4):** `customer_profiles`, `daily_store_metrics`, `dirty_orders_raw`, `retail_details`
- **Silver (0):** _None_
- **Gold (3):** `gold_orders_bad_rollup`, `mart_daily_store_metrics_revenue_forecast_14d`, `mart_gold_orders_bad_rollup_total_revenue_anomalies`

_Last synced from Kira on 2026-12-03 09:05_

## Dashboard Preview

![Dashboard Preview](assets/dashboard.png)
