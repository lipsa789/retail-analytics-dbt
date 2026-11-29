{% test unique_combination(model,column_name,combination_column) %}

select 
{{column_name}},
{{combination_column}}
from {{model}}
group by {{column_name}},{{combination_column}}
having count(*)>1

{%endtest%}