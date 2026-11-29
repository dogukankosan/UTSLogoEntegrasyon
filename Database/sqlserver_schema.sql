-- UTSLogoWebAPI - SQL Server database (UTSLOGO)
-- Schema only, no data. Derived from the queries used in the Web API code.
-- Review column sizes before running on production.

IF DB_ID(N'UTSLOGO') IS NULL
    CREATE DATABASE UTSLOGO;
GO

USE UTSLOGO;
GO

IF OBJECT_ID(N'dbo.Customers', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Customers
    (
        ID           SMALLINT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Customers PRIMARY KEY,
        CustomerGUID UNIQUEIDENTIFIER       NOT NULL CONSTRAINT UQ_Customers_CustomerGUID UNIQUE,
        CustomerName NVARCHAR(250)          NOT NULL CONSTRAINT UQ_Customers_CustomerName UNIQUE,
        UTSToken     NVARCHAR(500)          NOT NULL CONSTRAINT DF_Customers_UTSToken DEFAULT (N''),
        [Count]      INT                    NOT NULL CONSTRAINT DF_Customers_Count DEFAULT (0),
        [Status]     BIT                    NOT NULL CONSTRAINT DF_Customers_Status DEFAULT (1),
        CreatedDate  DATETIME               NOT NULL CONSTRAINT DF_Customers_CreatedDate DEFAULT (GETDATE()),
        UpdatedDate  DATETIME               NULL
    );
END
GO

IF OBJECT_ID(N'dbo.ErrorLogs', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.ErrorLogs
    (
        ID         INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_ErrorLogs PRIMARY KEY,
        CustomerID SMALLINT          NOT NULL CONSTRAINT DF_ErrorLogs_CustomerID DEFAULT (0),
        Details    NVARCHAR(MAX)     NULL,
        CreatedDate DATETIME         NOT NULL CONSTRAINT DF_ErrorLogs_CreatedDate DEFAULT (GETDATE())
    );

    CREATE INDEX IX_ErrorLogs_CustomerID ON dbo.ErrorLogs (CustomerID);
END
GO
