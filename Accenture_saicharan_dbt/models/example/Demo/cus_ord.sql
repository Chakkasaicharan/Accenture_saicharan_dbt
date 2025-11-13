{{ config(materialized='table') }}

--Get me the custkey, customer name, customer nationkey, mktsegment 
--and order key of only those customers who have at least one order in order table. 
--Use the same customer and order table mentioned in the above questions.
--C_CUSTKEY,C_NAME,C_NATIONKEY,C_MKTSEGMENT,O_CUSTKEY

select a.C_CUSTKEY,a.C_NAME,a.C_MKTSEGMENT from 
{{ source('jaffle_shop','CUSTOMER') }} a inner join 
{{ source('jaffle_shop','ORDERS') }} b on a.C_CUSTKEY=b.O_CUSTKEY