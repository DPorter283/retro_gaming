
  
    
    

    create  table
      "retro_gaming"."main"."dim_genres__dbt_tmp"
  
    as (
      with games as (
    select * from "retro_gaming"."main"."stg_games"
),
genres as (
    select
    genre
    , count(distinct game_name) as total_games
    , count(distinct platform) as platform_represented
    , round(sum(global_sales_m), 2) as total_global_sales_m
    , round(avg(global_sales_m),2 ) as avg_global_sales_m
    , round(sum(na_sales_m), 2)  as total_na_sales_m
    , round(sum(eu_sales_m), 2)  as total_eu_sales_m
    , round(sum(jp_sales_m), 2)  as total_jp_sales_m
    from games
    group by genre
)
select * from genres
    );
  
  