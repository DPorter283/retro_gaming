
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select game_name
from "retro_gaming"."main"."stg_games"
where game_name is null



  
  
      
    ) dbt_internal_test