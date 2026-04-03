
  
  create view "retro_gaming"."main"."stg_games__dbt_tmp" as (
    with source as (
    select * from "retro_gaming"."main"."vgsales"
), 
renamed as (
    select 
    -- ids
    rank as game_rank

    -- dimensions
    , name as game_name
    , platform
    , genre
    , publisher

    -- year with na handling
    ,  case 
        when year = 'N/A' then null
        else cast(year as integer)
        end as release_year
    -- sales figures in millions
    , na_sales as na_sales_m
    , eu_sales as eu_sales_m
    , jp_sales as jp_sales_m
    , other_sales as other_sales_m
    , global_sales as global_sales_m
    from source
    
)
select * from renamed
  );
