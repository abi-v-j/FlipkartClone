USE FlipkartCloneDb;
GO

CREATE TABLE dbo.ProductReviews
(
    Id INT IDENTITY(1,1) PRIMARY KEY,

    ProductId INT NOT NULL,
    UserId INT NOT NULL,
    OrderId INT NULL,

    Rating INT NOT NULL,
    ReviewTitle NVARCHAR(150) NULL,
    ReviewText NVARCHAR(1000) NULL,

    IsApproved BIT NOT NULL DEFAULT 0,
    IsDeleted BIT NOT NULL DEFAULT 0,

    CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),
    UpdatedAt DATETIME NULL,

    CONSTRAINT FK_ProductReviews_Products
        FOREIGN KEY (ProductId) REFERENCES dbo.Products(Id),

    CONSTRAINT FK_ProductReviews_Users
        FOREIGN KEY (UserId) REFERENCES dbo.Users(Id),

    CONSTRAINT FK_ProductReviews_Orders
        FOREIGN KEY (OrderId) REFERENCES dbo.Orders(Id),

    CONSTRAINT CK_ProductReviews_Rating
        CHECK (Rating BETWEEN 1 AND 5)
);
GO