USE FlipkartCloneDb;
GO

CREATE TABLE dbo.ProductImages
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    ProductId INT NOT NULL,

    ImageUrl NVARCHAR(500) NOT NULL,
    IsMainImage BIT NOT NULL DEFAULT 0,
    DisplayOrder INT NOT NULL DEFAULT 0,

    CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_ProductImages_Products
        FOREIGN KEY (ProductId) REFERENCES dbo.Products(Id)
);
GO