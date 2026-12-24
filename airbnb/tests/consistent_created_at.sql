SELECT
    r.*
FROM {{ ref('fct_reviews') }} r

JOIN {{ ref('dim_listings_cleansed')}} lc
ON r.listing_id = lc.listing_id
AND r.review_date < lc.created_at