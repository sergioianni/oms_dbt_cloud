{{ config(materialized= 'table') }}

select orderid,
       orderdate,
       customerid,
       employeeid,
       storeid,
       status as statuscd,
       case
	       when status = '01' then 'In Progress'
	       when status = '02' then 'Completed'
	       when status = '03' then 'Cancelled'
	       else null
       end as statusdesc,
       case
            when storeid::integer = 1069 then 'Online'
            else 'In Store'
       end as storetype,
       updated_at,
       current_timestamp as dbt_updated_at
  from {{ source('landing', 'orders') }}
