USE master;
GO


IF NOT EXISTS (SELECT * FROM sys.server_principals WHERE name = 'svcWeather')
BEGIN
    CREATE LOGIN svcWeather WITH PASSWORD = 'Weather2026!';
END
GO

USE Weather;
GO


IF NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = 'svcWeather')
BEGIN
    CREATE USER svcWeather FOR LOGIN svcWeather;
END
GO

GRANT SELECT ON SCHEMA::dm TO svcWeather;

GRANT SELECT, INSERT, UPDATE ON SCHEMA::meta TO svcWeather;

DENY SELECT, INSERT, UPDATE, DELETE ON SCHEMA::stg TO svcWeather;
DENY SELECT, INSERT, UPDATE, DELETE ON SCHEMA::dw TO svcWeather;
GO