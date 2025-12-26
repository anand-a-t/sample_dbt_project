{% set var_name = "max verstappen" %}{{ var_name }}

{% set apples = ['red', 'orange', 'yellow'] %}

{% for i in apples %}
    {% if i != 'orange' %}
        {{ i }}
    {% else %}
        I hate {{ i }}
    {% endif %}
{% endfor %}