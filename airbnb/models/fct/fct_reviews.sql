{{
    config(
        materialized='incremental',
        on_schema_change='fail',
        event_time= 'review_date'
    )
}}

WITH src_reviews AS (
    SELECT 
    {{ dbt_utils.generate_surrogate_key(['listing_id', 'review_date', 'reviewer_name', 'review_text']) }} as review_id,
    *
    FROM {{ ref('src_reviews') }}
)
SELECT * FROM src_reviews
WHERE review_text IS NOT NULL

/* For incremental load but will not work if backfill needs to run on specific dates
{% if is_incremental() %}
    AND review_date > (SELECT max(review_date) FROM {{ this }} )
{% endif %}
*/

/* For incremental load with specific dates backfill */
{% if is_incremental() %}
    {% if var("start_date", False) and var("end_date", False) %} -- Check if variable exist or return False
        {{ log('Loading ' ~ this ~ ' incrementally (start_date: ' ~ var("start_date") ~ ', end_date: ' ~ var("end_date"), info=True) }}
        AND review_date >= '{{ var("start_date") }}'
        AND review_date < '{{ var("end_date") }}'
    {% else %}
        AND review_date > (SELECT max(review_date) FROM {{ this }} )
        {{ log('Loading ' ~ this ~ ' incrementally (all missing dates)', info=True) }}
    {% endif %}
{% endif %}
