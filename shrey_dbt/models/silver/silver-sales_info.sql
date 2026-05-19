with bronze_sales as (
    select
        sales_id,
        product_sk,
        customer_sk,
        cast(unit_price as numeric) * cast(quantity as int) as gross_amount,
        payment_method
    from {{ ref('bronze_sles') }}
),

bronze_products as (
    select
        product_sk,
        category
    from {{ ref('bronze_products') }}
),

bronze_customers as (
    select
        customer_sk,
        gender
    from {{ ref('bronze_customers') }}
),

joined as (
    select
        sales.sales_id,
        sales.gross_amount,
        sales.payment_method,
        products.category,
        customers.gender
    from bronze_sales sales
    join bronze_products products
        on sales.product_sk = products.product_sk
    join bronze_customers customers
        on sales.customer_sk = customers.customer_sk
)

select
    category,
    gender,
    sum(gross_amount) as total_sales
from joined
group by category, gender
order by total_sales desc