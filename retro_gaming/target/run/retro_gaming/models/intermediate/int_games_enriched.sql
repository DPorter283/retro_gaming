
  
  create view "retro_gaming"."main"."int_games_enriched__dbt_tmp" as (
    with games as (
    select * from "retro_gaming"."main"."stg_games"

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
        
        ,
    case
        when global_sales_m >= 10 then 'Blockbuster'
        when global_sales_m >= 1 then 'Hit'
        when global_sales_m >= 0.1 then 'Moderate'
        else 'Niche'
    end
 as sales_tier

        --regional dominance flag
        ,case
            when na_sales_m >= eu_sales_m and na_sales_m >= jp_sales_m then 'NA'
            when eu_sales_m >= jp_sales_m then 'EU'
            else 'JP'
        end as dominant_region

    from games
)
select * from enriched
  );
