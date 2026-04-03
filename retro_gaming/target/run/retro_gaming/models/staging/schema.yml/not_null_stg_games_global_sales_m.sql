
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select global_sales_m
from "retro_gaming"."main"."stg_games"
where global_sales_m is null



  
  
      
    ) dbt_internal_test