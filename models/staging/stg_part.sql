WITH source AS (

    SELECT *
    FROM {{ source('retail_raw', 'part') }}

),

standardized AS (

    SELECT
        P_PARTKEY AS PART_ID,
        TRIM(P_NAME) AS PART_NAME,
        TRIM(P_MFGR) AS MANUFACTURER,
        TRIM(P_BRAND) AS BRAND,
        TRIM(P_TYPE) AS PART_TYPE,
        CAST(P_SIZE AS INTEGER) AS PART_SIZE,
        TRIM(P_CONTAINER) AS CONTAINER,
        CAST(P_RETAILPRICE AS NUMBER(18,2)) AS RETAIL_PRICE,
        TRIM(P_COMMENT) AS PART_COMMENT

    FROM source

)

SELECT *
FROM standardized