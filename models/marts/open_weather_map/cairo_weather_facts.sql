with sky as (
    select *
    from {{ref('dim_sky')}}
),
weather_facts as (
    select w.id,
    w.sunrise,
    w.sunset,
    w.temp,
    w.feels_like,
    w.pressure,
    w.humidity,
    w.dew_point,
    w.cloudiness,
    w.visibility,
    w.wind_speed,
    w.wind_deg,
    s.id as sky_id
    from {{ref('_stg_open_weather_map__cairo_weather_data')}} w
    join sky s
    on w.sky = s.sky_condition
)
select *
from weather_facts