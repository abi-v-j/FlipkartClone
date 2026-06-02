USE FlipkartCloneDb;
GO

CREATE TABLE dbo.Wishlist
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    UserId INT NOT NULL,
    ProductId INT NOT NULL,

    CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_Wishlist_Users
        FOREIGN KEY (UserId) REFERENCES dbo.Users(Id),

    CONSTRAINT FK_Wishlist_Products
        FOREIGN KEY (ProductId) REFERENCES dbo.Products(Id),

    CONSTRAINT UQ_Wishlist_User_Product
        UNIQUE (UserId, ProductId)
);
GO