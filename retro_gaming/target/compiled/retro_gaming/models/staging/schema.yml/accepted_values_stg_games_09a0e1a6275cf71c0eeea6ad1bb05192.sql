
    
    

with all_values as (

    select
        genre as value_field,
        count(*) as n_records

    from "retro_gaming"."main"."stg_games"
    group by genre

)

select *
from all_values
where value_field not in (
    'Sports','Platform','Racing','Role-Playing','Puzzle','Misc','Shooter','Simulation','Action','Fighting','Adventure','Strategy'
)


