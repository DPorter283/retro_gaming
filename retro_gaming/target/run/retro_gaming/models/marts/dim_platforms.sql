
  
    
    

    create  table
      "retro_gaming"."main"."dim_platforms__dbt_tmp"
  
    as (
      with games as (
    select * from "retro_gaming"."main"."stg_games"
),
platforms as (
    select 
    platform, 
    count(distinct game_name) as total_games
    ,min(release_year) as first_release_year
    ,max(release_year)  as latest_release_year
    , round(sum(global_sales_m), 2) as total_global_sales_m
    , round(avg(global_sales_m),2 ) as avg_global_sales_m
    from games
    group by platform
)
select * from platforms
    );
  
  