{%set inc_flag=1%}
{%set last_load=30%}
{%set col_lst=["sales_id","date_sk","gross_amount"]%}
select 
{% for col in col_lst %}

    {{- col -}}
    {%if not loop.last %},
       
    {%endif%}
  
{% endfor %}
from {{ ref('bronze_sles') }}
{% if inc_flag == 1 %}
where date_sk > {{ last_load }}
{% endif %}