WITH source AS (

    SELECT *
    FROM {{ source('retail_raw', 'orders') }}

),

standardized AS (

    SELECT
        O_ORDERKEY AS ORDER_ID,
        O_CUSTKEY AS CUSTOMER_ID,
        UPPER(TRIM(O_ORDERSTATUS)) AS ORDER_STATUS,
        CAST(O_TOTALPRICE AS NUMBER(18,2)) AS TOTAL_PRICE,
        CAST(O_ORDERDATE AS DATE) AS ORDER_DATE,
        TRIM(O_ORDERPRIORITY) AS ORDER_PRIORITY,
        TRIM(O_CLERK) AS CLERK,
        CAST(O_SHIPPRIORITY AS INTEGER) AS SHIP_PRIORITY,
        TRIM(O_COMMENT) AS ORDER_COMMENT

    FROM source

)

SELECT *
FROM standardized