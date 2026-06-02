USE FlipkartCloneDb;
GO

CREATE TABLE dbo.UserAddresses
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    UserId INT NOT NULL,

    FullName NVARCHAR(100) NOT NULL,
    Mobile NVARCHAR(20) NOT NULL,
    AlternateMobile NVARCHAR(20) NULL,

    AddressLine1 NVARCHAR(250) NOT NULL,
    AddressLine2 NVARCHAR(250) NULL,
    Landmark NVARCHAR(150) NULL,
    City NVARCHAR(100) NOT NULL,
    State NVARCHAR(100) NOT NULL,
    Pincode NVARCHAR(10) NOT NULL,

    AddressType NVARCHAR(30) NOT NULL DEFAULT 'Home',
    IsDefault BIT NOT NULL DEFAULT 0,

    IsDeleted BIT NOT NULL DEFAULT 0,
    CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),
    UpdatedAt DATETIME NULL,

    CONSTRAINT FK_UserAddresses_Users
        FOREIGN KEY (UserId) REFERENCES dbo.Users(Id)
);
GO