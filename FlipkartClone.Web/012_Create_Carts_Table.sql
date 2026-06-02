USE FlipkartCloneDb;
GO

CREATE TABLE dbo.Carts
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    UserId INT NOT NULL,

    CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),
    UpdatedAt DATETIME NULL,

    CONSTRAINT FK_Carts_Users
        FOREIGN KEY (UserId) REFERENCES dbo.Users(Id)
);
GO