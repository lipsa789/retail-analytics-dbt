WITH source AS (

    SELECT *
    FROM {{ source('retail_raw', 'supplier') }}

),

standardized AS (

    SELECT
        S_SUPPKEY AS SUPPLIER_ID,
        TRIM(S_NAME) AS SUPPLIER_NAME,
        TRIM(S_ADDRESS) AS SUPPLIER_ADDRESS,
        S_NATIONKEY AS NATION_ID,
        TRIM(S_PHONE) AS PHONE_NUMBER,
        CAST(S_ACCTBAL AS NUMBER(18,2)) AS ACCOUNT_BALANCE,
        TRIM(S_COMMENT) AS SUPPLIER_COMMENT

    FROM source

)

SELECT *
FROM standardized