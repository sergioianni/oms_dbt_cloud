{{ config(materialized='table') }}

select so.orderid,
       so.orderdate,
       so.customerid,
       so.employeeid,
       so.storeid,
       so.statuscd,
       so.statusdesc,
       count(distinct so.orderid) as ordercount,
       sum(soi.TotalPrice) as revenue,
       so.updated_at
  from {{ ref('stg_orders') }} as so
  left join {{ ref('stg_orderitems') }} as soi
    on so.orderid = soi.orderid
 group by
       so.orderid,
       so.orderdate,
       so.customerid,
       so.employeeid,
       so.storeid,
       so.statuscd,
       so.statusdesc,
       so.updated_at
