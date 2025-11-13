select
    id,
    timezone as location,
    sunrise,
    sunset,
    temp,
    feels_like,
    pressure,
    humidity,
    dew_point,
    clouds as cloudiness,
    visibility,
    wind_speed,
    wind_deg,
    sky
from {{source('open_weather_map','cairo_weather_data')}}