select * from {{ source('source', 'dim_dates') }}
