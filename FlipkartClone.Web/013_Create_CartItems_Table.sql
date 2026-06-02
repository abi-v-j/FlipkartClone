USE FlipkartCloneDb;
GO

CREATE TABLE dbo.CartItems
(
    Id INT IDENTITY(1,1) PRIMARY KEY,

    CartId INT NOT NULL,
    ProductId INT NOT NULL,
    ProductVariantId INT NULL,

    Quantity INT NOT NULL DEFAULT 1,
    Price DECIMAL(18,2) NOT NULL,

    CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),
    UpdatedAt DATETIME NULL,

    CONSTRAINT FK_CartItems_Carts
        FOREIGN KEY (CartId) REFERENCES dbo.Carts(Id),

    CONSTRAINT FK_CartItems_Products
        FOREIGN KEY (ProductId) REFERENCES dbo.Products(Id),

    CONSTRAINT FK_CartItems_ProductVariants
        FOREIGN KEY (ProductVariantId) REFERENCES dbo.ProductVariants(Id)
);
GO