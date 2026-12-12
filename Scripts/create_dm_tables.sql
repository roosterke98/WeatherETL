USE Weather;
GO

IF OBJECT_ID(N'dm.DimTime', N'U') IS NULL
BEGIN
    CREATE TABLE dm.DimTime (
        TimeKey INT NOT NULL CONSTRAINT PK_DimTime PRIMARY KEY,
        [Datetime] DATETIME NOT NULL,
        [Date] DATE NOT NULL,
        [Year] INT NOT NULL,
        [Month] INT NOT NULL,
        [Day] INT NOT NULL,
        [Hour] INT NOT NULL
    );
END
GO

IF OBJECT_ID(N'dm.DimWeatherCondition', N'U') IS NULL
BEGIN
    CREATE TABLE dm.DimWeatherCondition (
        WeatherConditionKey INT PRIMARY KEY, -- WMO kód
        [Description] NVARCHAR(100) NOT NULL,
        Severity NVARCHAR(50) NOT NULL
    );
END
GO

IF OBJECT_ID(N'dm.DimRegion', N'U') IS NULL
BEGIN
    CREATE TABLE dm.DimRegion (
        RegionKey INT IDENTITY(1,1) PRIMARY KEY,
        CountryCode CHAR(3) NOT NULL,
        RegionName NVARCHAR(100) NOT NULL,
        Boundary GEOGRAPHY NOT NULL,
        CountryName NVARCHAR(100) NULL
    );
END
GO



IF OBJECT_ID(N'dm.DimLocation', N'U') IS NULL
BEGIN
    CREATE TABLE dm.DimLocation (
        LocationKey INT IDENTITY(1,1) PRIMARY KEY,
        [Name] NVARCHAR(100) NULL,
        Latitude DECIMAL(9,6) NOT NULL,
        Longitude DECIMAL(9,6) NOT NULL,
        RegionKey INT NULL,
        Locality NVARCHAR(200) NULL,
        City NVARCHAR(200) NULL,

        CONSTRAINT FK_DimLocation_DimRegion FOREIGN KEY (RegionKey)
            REFERENCES dm.DimRegion(RegionKey)
    );
END
GO


IF OBJECT_ID(N'dm.FactWeather', N'U') IS NULL
BEGIN
    CREATE TABLE dm.FactWeather (
        FactKey BIGINT IDENTITY(1,1) PRIMARY KEY,
        TimeKey INT NOT NULL,
        LocationKey INT NOT NULL,
        WeatherConditionKey INT NULL,
        IsForecast BIT NOT NULL,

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
        SurfacePressure DECIMAL(6,2),
        VapourPressureDeficit DECIMAL(5,2),
        Evapotranspiration DECIMAL(5,2),

        CONSTRAINT FK_FactWeather_DimTime FOREIGN KEY (TimeKey)
            REFERENCES dm.DimTime(TimeKey),
        CONSTRAINT FK_FactWeather_DimLocation FOREIGN KEY (LocationKey)
            REFERENCES dm.DimLocation(LocationKey),
        CONSTRAINT FK_FactWeather_DimWeatherCondition FOREIGN KEY (WeatherConditionKey)
            REFERENCES dm.DimWeatherCondition(WeatherConditionKey)
    );

    CREATE UNIQUE NONCLUSTERED INDEX IX_FactWeather_Location_Time
        ON dm.FactWeather(LocationKey, TimeKey);
END
GO
--Tárolt eljárás az Idő dimenzió feltöltésére
CREATE OR ALTER PROCEDURE dm.LoadDimTime
    @StartDate DATETIME,
    @EndDate DATETIME
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    IF @StartDate > @EndDate RETURN;

    BEGIN TRAN;

    ;WITH HourGenerator AS
    (
        SELECT @StartDate AS CurrentHour
        UNION ALL
        SELECT DATEADD(hour, 1, CurrentHour)
        FROM HourGenerator
        WHERE DATEADD(hour, 1, CurrentHour) <= @EndDate
    )
    INSERT INTO dm.DimTime ([TimeKey], [Datetime], [Date], [Year], [Month], [Day], [Hour])
    SELECT
        CAST(FORMAT(CurrentHour, 'yyyyMMddHH') AS INT),
        CurrentHour,
        CAST(CurrentHour AS DATE),
        YEAR(CurrentHour),
        MONTH(CurrentHour),
        DAY(CurrentHour),
        DATEPART(hour, CurrentHour)
    FROM HourGenerator
    OPTION (MAXRECURSION 0);

    COMMIT;
END;
GO
