USE Weather;
GO

IF OBJECT_ID(N'stg.Region', N'U') IS NULL
BEGIN
    CREATE TABLE stg.Region (
        ShapeName NVARCHAR(100),
        ShapeISO NVARCHAR(10),
        ShapeGroup NVARCHAR(10),
        BoundaryWKT NVARCHAR(MAX),
        CountryName NVARCHAR(100)
    );
END
GO

IF OBJECT_ID(N'stg.Location', N'U') IS NULL
BEGIN
    CREATE TABLE stg.Location (
        QueueId INT NOT NULL PRIMARY KEY,
        Latitude DECIMAL(9,6) NOT NULL,
        Longitude DECIMAL(9,6) NOT NULL,
        CountryCode NVARCHAR(10) NOT NULL,
        CityName NVARCHAR(100),
        Locality NVARCHAR(200),
        City NVARCHAR(200)
    );
END
GO



IF OBJECT_ID(N'stg.WeatherData', N'U') IS NULL
BEGIN
    CREATE TABLE stg.WeatherData (
        Latitude DECIMAL(9,6) NOT NULL,
        Longitude DECIMAL(9,6) NOT NULL,
        MeasurementTime DATETIME NOT NULL,

        Temperature DECIMAL(8,2),
        ApparentTemperature DECIMAL(8,2),
        Precipitation DECIMAL(8,2),
        PrecipitationProbability DECIMAL(8,2),
        Rain DECIMAL(8,2),
        Snowfall DECIMAL(8,2),
        WindDirection DECIMAL(8,2),
        WindSpeed DECIMAL(8,2),
        WindGusts DECIMAL(8,2),
        DirectNormalIrradiance DECIMAL(8,2),
        DiffuseHorizontalIrradiance DECIMAL(8,2),
        ShortwaveRadiation DECIMAL(8,2),
        RelativeHumidity DECIMAL(8,2),
        DewPoint DECIMAL(8,2),
        CloudCover DECIMAL(8,2),
        Visibility DECIMAL(8,2),
        WeatherCondition INT,
        SurfacePressure DECIMAL(6,2),
        VapourPressureDeficit DECIMAL(5,2),
        Evapotranspiration DECIMAL(5,2)
    );
END
GO
