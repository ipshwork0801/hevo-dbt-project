# Hevo Data Interview Assignment

## Overview
This project demonstrates a complete data pipeline:
PostgreSQL → Hevo → Snowflake → dbt

## Architecture
- **Source:** PostgreSQL (Neon cloud) with 3 tables
- **Pipeline:** Hevo Data (Pipeline ID: 3412)
- **Destination:** Snowflake (HEVO_DB.SNOW1_PUBLIC)
- **Transformation:** dbt (HEVO_DB.ANALYTICS)

## Prerequisites
- Snowflake account
- dbt-snowflake installed
- Python 3.9+

## Setup Instructions

### 1. Install dbt
```bash
pip3 install dbt-snowflake
```

### 2. Configure dbt profile
Create ~/.dbt/profiles.yml with your Snowflake credentials:
```yaml
hevo_dbt_project:
  outputs:
    dev:
      account: YOUR_ACCOUNT
      database: HEVO_DB
      schema: ANALYTICS
      threads: 1
      type: snowflake
      user: YOUR_USERNAME
      password: YOUR_PASSWORD
      warehouse: COMPUTE_WH
      role: ACCOUNTADMIN
  target: dev
```

### 3. Run dbt
```bash
dbt run
dbt test
```

## dbt Models

### customers (materialized table)
Built from raw_customers, raw_orders, and raw_payments.

| Column | Source | Description |
|--------|--------|-------------|
| customer_id | raw_customers | Primary key |
| first_name | raw_customers | Customer first name |
| last_name | raw_customers | Customer last name |
| first_order | raw_orders | Date of first order |
| most_recent_order | raw_orders | Date of most recent order |
| number_of_orders | raw_orders | Total orders count |
| customer_lifetime_value | raw_payments | Sum of all payments |

## dbt Tests
- customer_id: unique, not_null
- first_name: not_null
- last_name: not_null

## Hevo Pipeline
- Pipeline ID: 3412
- Source: PostgreSQL (Neon)
- Destination: Snowflake
- Ingestion Mode: Logical ReplicationWelcome to your new dbt project!

### Using the starter project

Try running the following commands:
- dbt run
- dbt test


### Resources:
- Learn more about dbt [in the docs](https://docs.getdbt.com/docs/introduction)
- Check out [Discourse](https://discourse.getdbt.com/) for commonly asked questions and answers
- Join the [chat](https://community.getdbt.com/) on Slack for live discussions and support
- Find [dbt events](https://events.getdbt.com) near you
- Check out [the blog](https://blog.getdbt.com/) for the latest news on dbt's development and best practices
