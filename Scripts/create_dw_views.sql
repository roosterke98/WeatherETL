USE Weather;
GO

CREATE OR ALTER VIEW dw.vw_Load_DimRegion AS
SELECT
    CountryCode,
    CountryName,
    RegionName,
    Boundary
FROM dw.Region
WHERE IsCurrent = 1;
GO


CREATE OR ALTER VIEW dw.vw_Load_DimLocation AS
SELECT
    l.LocationId,
    l.CityName AS [Name],
    l.Latitude,
    l.Longitude,
    l.RegionId AS RegionKey,
    l.Locality,
    l.City
FROM dw.Location l
WHERE l.IsCurrent = 1;
GO

CREATE OR ALTER VIEW dw.vw_Load_FactWeather AS
SELECT
    wd.WeatherDataId AS SourceFactKey,

    wd.MeasurementTime AS TimeBusinessKey,
    wd.Latitude AS LocationLatitude_BK,
    wd.Longitude AS LocationLongitude_BK,
    wd.WeatherCondition AS WeatherBusinessKey,

    wd.IsForecast,
    wd.Temperature,
    wd.ApparentTemperature,
    wd.Precipitation,
    wd.PrecipitationProbability,
    wd.Rain,
    wd.Snowfall,
    wd.WindDirection,
    wd.WindSpeed,
    wd.WindGusts,
    wd.DirectNormalIrradiance,
    wd.DiffuseHorizontalIrradiance,
    wd.ShortwaveRadiation,
    wd.RelativeHumidity,
    wd.DewPoint,
    wd.CloudCover,
    wd.Visibility,
    wd.SurfacePressure,
    wd.VapourPressureDeficit,
    wd.Evapotranspiration
FROM dw.WeatherData wd
WHERE wd.IsCurrent = 1;
GO
