
  
    
    

    create  table
      "retro_gaming"."main"."fct_game_sales__dbt_tmp"
  
    as (
      

with games as (
    select * from "retro_gaming"."main"."stg_games"

    
),
final as (
    select 
    game_rank
    , game_name
    , platform
    , genre
    , publisher
    , release_year
    , na_sales_m
    , eu_sales_m
    , jp_sales_m
    , other_sales_m
    , global_sales_m
    , round(na_sales_m/nullif(global_sales_m,0) * 100,2) as na_sales_pct
    , round(eu_sales_m/nullif(global_sales_m,0) * 100,2) as eu_sales_pct
    , round(jp_sales_m/nullif(global_sales_m,0) * 100,2) as jp_sales_pct

    from games
)
select * from final
    );
  
  
  