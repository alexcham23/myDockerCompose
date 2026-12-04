-- 1. Crear la base de datos solo si no existe
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'AppProduccion')
BEGIN
    CREATE DATABASE [AppProduccion];
END
GO

-- 2. Crear el Login solo si no existe (inyectando el secreto vía -v)
IF NOT EXISTS (SELECT name FROM sys.server_principals WHERE name = N'app_backend_user')
BEGIN
    CREATE LOGIN [app_backend_user] WITH PASSWORD = N'$(APP_PWD)', CHECK_POLICY = ON;
END
GO

-- 3. Crear el User dentro de la BD y asignar roles mínimos solo si no existe
USE [AppProduccion];
GO
IF NOT EXISTS (SELECT name FROM sys.database_principals WHERE name = N'app_backend_user')
BEGIN
    CREATE USER [app_backend_user] FOR LOGIN [app_backend_user];
    ALTER ROLE [db_datareader] ADD MEMBER [app_backend_user];
    ALTER ROLE [db_datawriter] ADD MEMBER [app_backend_user];
END
GO