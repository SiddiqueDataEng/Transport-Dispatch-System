/*
 * Transport Dispatch System
 * Project #21 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: MSSQL, SQL Agent
 * Created: 2013
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'TransportDB')
BEGIN
    ALTER DATABASE TransportDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE TransportDB;
END
GO

CREATE DATABASE TransportDB
ON PRIMARY
(
    NAME = 'TransportDB_Data',
    FILENAME = 'C:\SQLData\TransportDB_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'TransportDB_Log',
    FILENAME = 'C:\SQLData\TransportDB_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE TransportDB SET RECOVERY SIMPLE;
ALTER DATABASE TransportDB SET AUTO_UPDATE_STATISTICS ON;
GO

USE TransportDB;
GO

PRINT 'Database TransportDB created successfully';
PRINT 'Project: Transport Dispatch System';
PRINT 'Description: Dispatch schedules and trip assignments coordination';
GO
