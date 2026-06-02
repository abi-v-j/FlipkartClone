USE FlipkartCloneDb;
GO

CREATE TABLE dbo.Products
(
    Id INT IDENTITY(1,1) PRIMARY KEY,

    ProductName NVARCHAR(200) NOT NULL,
    ProductCode NVARCHAR(50) NOT NULL UNIQUE,

    ShortDescription NVARCHAR(500) NULL,
    Description NVARCHAR(MAX) NULL,

    CategoryId INT NOT NULL,
    BrandId INT NULL,

    Price DECIMAL(18,2) NOT NULL,
    OfferPrice DECIMAL(18,2) NULL,
    StockQuantity INT NOT NULL DEFAULT 0,

    MainImageUrl NVARCHAR(500) NULL,

    IsFeatured BIT NOT NULL DEFAULT 0,
    IsActive BIT NOT NULL DEFAULT 1,
    IsDeleted BIT NOT NULL DEFAULT 0,

    CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),
    UpdatedAt DATETIME NULL,

    CONSTRAINT FK_Products_Categories
        FOREIGN KEY (CategoryId) REFERENCES dbo.Categories(Id),

    CONSTRAINT FK_Products_Brands
        FOREIGN KEY (BrandId) REFERENCES dbo.Brands(Id)
);
GO