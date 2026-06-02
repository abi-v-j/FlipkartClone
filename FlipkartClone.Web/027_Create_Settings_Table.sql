USE FlipkartCloneDb;
GO

CREATE TABLE dbo.Settings
(
    Id INT IDENTITY(1,1) PRIMARY KEY,

    SettingKey NVARCHAR(100) NOT NULL UNIQUE,
    SettingValue NVARCHAR(MAX) NULL,
    Description NVARCHAR(500) NULL,

    UpdatedAt DATETIME NULL
);
GO