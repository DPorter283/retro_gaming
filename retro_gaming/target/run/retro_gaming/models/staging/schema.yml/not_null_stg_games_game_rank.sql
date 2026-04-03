
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select game_rank
from "retro_gaming"."main"."stg_games"
where game_rank is null



  
  
      
    ) dbt_internal_test