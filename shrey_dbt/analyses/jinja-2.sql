{%  set apples=["red","green","yellow"] %}
{% for apple in apples %}
    {%if apple != "green"%}
        {{- apple -}}
    {%else%}
        I hate {{- apple -}}
    {%endif%}
{% endfor %}