USE FlipkartCloneDb;
GO

CREATE TABLE dbo.UserRoles
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    UserId INT NOT NULL,
    RoleId INT NOT NULL,
    CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_UserRoles_Users
        FOREIGN KEY (UserId) REFERENCES dbo.Users(Id),

    CONSTRAINT FK_UserRoles_Roles
        FOREIGN KEY (RoleId) REFERENCES dbo.Roles(Id),

    CONSTRAINT UQ_UserRoles_User_Role
        UNIQUE (UserId, RoleId)
);
GO