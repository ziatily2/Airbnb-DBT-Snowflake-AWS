{% set configs = [
    {
        "table" : "DATAAIRBNB.GOLD.onebigtable",
        "columns" : "GOLD_onebigtable.BOOKING_ID, GOLD_onebigtable.LISTING_ID, GOLD_onebigtable.HOST_ID,GOLD_onebigtable.TOTAL_AMOUNT, GOLD_onebigtable.SERVICE_FEE, GOLD_onebigtable.CLEANING_FEE, GOLD_onebigtable.ACCOMMODATES, GOLD_onebigtable.BEDROOMS, GOLD_onebigtable.BATHROOMS, GOLD_onebigtable.PRICE_PER_NIGHT, GOLD_onebigtable.RESPONSE_RATE",
        "alias" : "GOLD_onebigtable"
    },
    { 
        "table" : "DATAAIRBNB.GOLD.DIM_LISTINGS",
        "columns" : "",
        "alias" : "DIM_listings",
        "join_condition" : "GOLD_onebigtable.listing_id = DIM_listings.listing_id"
    },
    {
        "table" : "DATAAIRBNB.GOLD.DIM_HOSTS",
        "columns" : "",
        "alias" : "DIM_hosts",
        "join_condition" : "GOLD_onebigtable.host_id = DIM_hosts.host_id"
    }
] %}



SELECT 
        {{ configs[0]['columns'] }}

FROM
    {% for config in configs %}
    {% if loop.first %}
      {{ config['table'] }} AS {{ config['alias'] }}
    {% else %}
        LEFT JOIN {{ config['table'] }} AS {{ config['alias'] }}
        ON {{ config['join_condition'] }}
        {% endif %}
        {% endfor %}