with games as (
    select * from {{ ref('stg_games') }}

),
enriched as (
    select
        game_rank
        , game_name
        , platform
        , genre
        , publisher
        , release_year
        , global_sales_m
        , na_sales_m
        , eu_sales_m
        , jp_sales_m
        , other_sales_m
        
        ,{{classify_sales_tier('global_sales_m') }} as sales_tier

        --regional dominance flag
        ,case
            when na_sales_m >= eu_sales_m and na_sales_m >= jp_sales_m then 'NA'
            when eu_sales_m >= jp_sales_m then 'EU'
            else 'JP'
        end as dominant_region

    from games
)
select * from enriched