/* This singular generic test will replace custom generic test in schema.yml file
    Need to provide one case and can be used for multiple models */

{%  test positive_values(model, column_name) %}
    SELECT * FROM {{ model }} WHERE {{ column_name }} <= 0
{% endtest %}