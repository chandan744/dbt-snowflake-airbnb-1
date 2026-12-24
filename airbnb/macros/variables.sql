{%  macro learn_variables() %}

    {% set your_name_jinja = "Chandan" %} -- jinja variables
    {{ log("Hello " ~ your_name_jinja, info=True) }}

    -- DBT variables.
        -- Using terminal. Run this command. dbt run-operation learn_variables --vars '{user_name: ChandanSingh}'
    {{ log("Hello dbt user " ~ var("user_name", "NO USERNAME IS SET!!") ~ "!", info=True) }} -- can be set in dbt_project.yml

    

{% endmacro %}