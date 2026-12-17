{{ config(materialized='table') }}

select os.customerid,
       sc.customername,
       sum(os.ordercount) as ordercount,
       sum(os.revenue) as revenue
  from {{ ref('fact_orders') }} as os
  left join {{ ref('stg_customers') }} as sc
    on os.customerid = sc.customerid 
 group by 
       os.customerid, 
       sc.customername
