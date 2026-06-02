USE FlipkartCloneDb;
GO

CREATE TABLE dbo.AdminActivityLogs
(
    Id INT IDENTITY(1,1) PRIMARY KEY,

    AdminUserId INT NOT NULL,
    ActionName NVARCHAR(150) NOT NULL,
    Description NVARCHAR(1000) NULL,
    IpAddress NVARCHAR(50) NULL,

    CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_AdminActivityLogs_Users
        FOREIGN KEY (AdminUserId) REFERENCES dbo.Users(Id)
);
GO