USE FlipkartCloneDb;
GO

CREATE TABLE dbo.ProductVariants
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    ProductId INT NOT NULL,

    VariantName NVARCHAR(150) NOT NULL,
    SKU NVARCHAR(100) NOT NULL UNIQUE,

    Color NVARCHAR(50) NULL,
    Size NVARCHAR(50) NULL,
    Storage NVARCHAR(50) NULL,
    RAM NVARCHAR(50) NULL,

    Price DECIMAL(18,2) NOT NULL,
    OfferPrice DECIMAL(18,2) NULL,
    StockQuantity INT NOT NULL DEFAULT 0,

    IsActive BIT NOT NULL DEFAULT 1,
    IsDeleted BIT NOT NULL DEFAULT 0,

    CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),
    UpdatedAt DATETIME NULL,

    CONSTRAINT FK_ProductVariants_Products
        FOREIGN KEY (ProductId) REFERENCES dbo.Products(Id)
);
GO