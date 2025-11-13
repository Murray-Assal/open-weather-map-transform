select distinct
    sky as sky_condition
from {{source('open_weather_map','cairo_weather_data')}}