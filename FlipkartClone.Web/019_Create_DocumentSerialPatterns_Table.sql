USE FlipkartCloneDb;
GO

CREATE TABLE dbo.DocumentSerialPatterns
(
    Id INT IDENTITY(1,1) PRIMARY KEY,

    DocumentType NVARCHAR(50) NOT NULL UNIQUE,
    Prefix NVARCHAR(20) NOT NULL,

    SerialYear INT NULL,
    SerialMonth INT NULL,

    CurrentNumber INT NOT NULL DEFAULT 0,
    NumberLength INT NOT NULL DEFAULT 6,
    Separator NVARCHAR(5) NOT NULL DEFAULT '-',

    ResetType NVARCHAR(20) NOT NULL DEFAULT 'YEARLY',
    SampleFormat NVARCHAR(100) NULL,

    IsActive BIT NOT NULL DEFAULT 1,

    CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),
    UpdatedAt DATETIME NULL
);
GO