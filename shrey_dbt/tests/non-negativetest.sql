
select * from {{ ref('bronze_sales') }} where gross_amount < 0 And ntl_amount < 0 