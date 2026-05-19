with dedup_query as (
    select *,
        row_number() over(
            partition by id
            order by updateddate desc
        ) as deduplicate_id
    from {{ source('source', 'items') }}
)

select
    id,
    name,
    category,
    updateddate
from dedup_query
where deduplicate_id = 1