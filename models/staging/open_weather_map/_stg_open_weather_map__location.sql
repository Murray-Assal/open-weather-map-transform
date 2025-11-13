select distinct
     split(timezone, '/')[0] AS continent,
     split(timezone, '/')[1] AS country
from {{source('open_weather_map','cairo_weather_data')}}