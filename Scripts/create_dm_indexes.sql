USE Weather;
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'NCCI_FactWeather' AND object_id = OBJECT_ID(N'dm.FactWeather'))
BEGIN
    CREATE NONCLUSTERED COLUMNSTORE INDEX NCCI_FactWeather
        ON dm.FactWeather (
            TimeKey, LocationKey, WeatherConditionKey, IsForecast,
            Temperature, ApparentTemperature, Precipitation, PrecipitationProbability, Rain, Snowfall,
            WindDirection, WindSpeed, WindGusts,
            DirectNormalIrradiance, DiffuseHorizontalIrradiance, ShortwaveRadiation,
            RelativeHumidity, DewPoint, CloudCover, Visibility,
            SurfacePressure, VapourPressureDeficit, Evapotranspiration
        );
END
GO
