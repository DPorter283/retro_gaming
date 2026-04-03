
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select genre
from "retro_gaming"."main"."stg_games"
where genre is null



  
  
      
    ) dbt_internal_test