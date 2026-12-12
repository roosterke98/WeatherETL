USE Weather;
GO

SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;
GO

IF EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_dw_WeatherData_Lookup' AND object_id = OBJECT_ID(N'dw.WeatherData') AND (has_filter = 0 OR is_unique = 0))
    DROP INDEX IX_dw_WeatherData_Lookup ON dw.WeatherData;
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_dw_WeatherData_Lookup' AND object_id = OBJECT_ID(N'dw.WeatherData'))
    CREATE UNIQUE NONCLUSTERED INDEX IX_dw_WeatherData_Lookup
        ON dw.WeatherData(Latitude, Longitude, MeasurementTime)
        WHERE IsCurrent = 1;
GO
