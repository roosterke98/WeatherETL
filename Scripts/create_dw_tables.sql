USE Weather;
GO

SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;
GO

IF OBJECT_ID(N'dw.Region', N'U') IS NULL
BEGIN
    CREATE TABLE dw.Region (
        RegionId INT IDENTITY(1,1) PRIMARY KEY,
        CountryCode CHAR(3) NOT NULL,
        RegionName NVARCHAR(100) NOT NULL,
        Boundary GEOGRAPHY NOT NULL,
        ValidFrom DATETIME2 NOT NULL DEFAULT GETDATE(),
        ValidTo DATETIME2 NOT NULL DEFAULT '9999-12-31',
        IsCurrent BIT NOT NULL DEFAULT 1,
        CountryName NVARCHAR(100) NULL
    );
END
GO



CREATE SPATIAL INDEX IX_dw_Region_Boundary ON dw.Region(Boundary);
GO

IF OBJECT_ID(N'dw.Location', N'U') IS NULL
BEGIN
    CREATE TABLE dw.Location (
        LocationId INT IDENTITY(1,1) PRIMARY KEY,
        Latitude DECIMAL(9,6) NOT NULL,
        Longitude DECIMAL(9,6) NOT NULL,
        CityName NVARCHAR(100) NULL,
        RegionId INT NULL,
        ValidFrom DATETIME2 NOT NULL DEFAULT GETDATE(),
        ValidTo DATETIME2 NOT NULL DEFAULT '9999-12-31',
        IsCurrent BIT NOT NULL DEFAULT 1,
        Locality NVARCHAR(200) NULL,
        City NVARCHAR(200) NULL
    );
END
GO


IF OBJECT_ID(N'dw.WeatherData', N'U') IS NULL
BEGIN
    CREATE TABLE dw.WeatherData (
        WeatherDataId BIGINT IDENTITY(1,1) PRIMARY KEY,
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

        IsForecast BIT NOT NULL,
        LoadTimeStamp DATETIME2 NOT NULL DEFAULT GETDATE(),

        ValidFrom DATETIME2 NOT NULL DEFAULT GETDATE(),
        ValidTo DATETIME2 NOT NULL DEFAULT '9999-12-31',
        IsCurrent BIT NOT NULL DEFAULT 1,

        SurfacePressure DECIMAL(6,2),
        VapourPressureDeficit DECIMAL(5,2),
        Evapotranspiration DECIMAL(5,2)
    );

    CREATE UNIQUE NONCLUSTERED INDEX IX_dw_WeatherData_Lookup
        ON dw.WeatherData(Latitude, Longitude, MeasurementTime)
        WHERE IsCurrent = 1;
END
GO
