{{ config (materialized='table') }}

select count(*) as data  from {{ source('jaffle_shop','CUSTOMER') }}