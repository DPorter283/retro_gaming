
    
    

select
    game_rank as unique_field,
    count(*) as n_records

from "retro_gaming"."main"."stg_games"
where game_rank is not null
group by game_rank
having count(*) > 1


