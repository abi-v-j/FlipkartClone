USE FlipkartCloneDb;
GO

CREATE TABLE dbo.ProductSpecifications
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    ProductId INT NOT NULL,

    SpecificationName NVARCHAR(100) NOT NULL,
    SpecificationValue NVARCHAR(500) NOT NULL,
    DisplayOrder INT NOT NULL DEFAULT 0,

    CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_ProductSpecifications_Products
        FOREIGN KEY (ProductId) REFERENCES dbo.Products(Id)
);
GO