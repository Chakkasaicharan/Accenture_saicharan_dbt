{{ config(materialized='table') }}

---Create a table CUSTOMER_TEMP and load all the records having 
---negative C_ACCTBAL in SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.CUSTOMER table.

select * from {{ source ('jaffle_shop1','CUSTOMER') }} where C_ACCTBAL <0