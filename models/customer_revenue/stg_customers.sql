{{ config(materialized='table') }}

select customerid,
       firstname,
       lastname,
       email,
       phone,
       address,
       city,
       state,
       zipcode,
       concat(firstname, ' ', lastname) as customername
  from {{ source('landing', 'customers') }}
  