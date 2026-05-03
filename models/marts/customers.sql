{{ config(materialized='table') }}

WITH customers AS (
    SELECT
        ID AS customer_id,
        FIRST_NAME AS first_name,
        LAST_NAME AS last_name
    FROM {{ source('hevo', 'RAW_CUSTOMERS') }}
),

orders AS (
    SELECT
        ID AS order_id,
        USER_ID AS customer_id,
        ORDER_DATE AS order_date,
        STATUS AS status
    FROM {{ source('hevo', 'RAW_ORDERS') }}
),

payments AS (
    SELECT
        ORDER_ID AS order_id,
        AMOUNT AS amount
    FROM {{ source('hevo', 'RAW_PAYMENTS') }}
),

customer_orders AS (
    SELECT
        customer_id,
        MIN(order_date) AS first_order,
        MAX(order_date) AS most_recent_order,
        COUNT(order_id) AS number_of_orders
    FROM orders
    GROUP BY customer_id
),

customer_payments AS (
    SELECT
        orders.customer_id,
        SUM(payments.amount) AS customer_lifetime_value
    FROM payments
    LEFT JOIN orders ON payments.order_id = orders.order_id
    GROUP BY orders.customer_id
),

final AS (
    SELECT
        customers.customer_id,
        customers.first_name,
        customers.last_name,
        customer_orders.first_order,
        customer_orders.most_recent_order,
        customer_orders.number_of_orders,
        customer_payments.customer_lifetime_value
    FROM customers
    LEFT JOIN customer_orders
        ON customers.customer_id = customer_orders.customer_id
    LEFT JOIN customer_payments
        ON customers.customer_id = customer_payments.customer_id
)

SELECT * FROM final
