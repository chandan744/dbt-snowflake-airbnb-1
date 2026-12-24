{% macro learn_logging() %}
    {{ log('Hi this is my updated logs', info=True) }} -- info=True print logs into terminal screen
    
    -- To disable logging to {# #} in jinja template
    {# log('Hi this is my old logs', info=True) #}
{% endmacro %}