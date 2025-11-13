{{ config(materialized='table') }}
--Get me the all the nations from SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.NATION table where 
--the Nation name starts/ends with “A”.
--N_NAME

--N_NAME
select * from {{ source('jaffle_shop','NATION') }} where N_NAME like 'A%' and N_NAME like '%A'