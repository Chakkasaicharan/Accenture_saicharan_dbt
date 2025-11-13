{{ config(materialized='table') }}

---Find out the First and second Nations which have highest no of customers. 
--Use the customer table mentioned in Q2.

select distinct(a.N_NATIONKEY) from {{ source('jaffle_shop','NATION') }} a
inner join {{ source('jaffle_shop','CUSTOMER')}} b on a.N_NATIONKEY=b.C_NATIONKEY
order by a.N_NATIONKEY desc limit 2

