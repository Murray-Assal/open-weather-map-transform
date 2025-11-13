with sky as(
    select *
    from {{ref('_stg_open_weather_map__sky_conditions')}}
)

select
    row_number() over (order by sky_condition) as id,
    sky.*
from sky