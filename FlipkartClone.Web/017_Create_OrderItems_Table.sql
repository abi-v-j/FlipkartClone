USE FlipkartCloneDb;
GO

CREATE TABLE dbo.OrderItems
(
    Id INT IDENTITY(1,1) PRIMARY KEY,

    OrderId INT NOT NULL,
    ProductId INT NOT NULL,
    ProductVariantId INT NULL,

    ProductName NVARCHAR(200) NOT NULL,
    SKU NVARCHAR(100) NULL,

    Quantity INT NOT NULL,
    Price DECIMAL(18,2) NOT NULL,
    DiscountAmount DECIMAL(18,2) NOT NULL DEFAULT 0,
    TotalPrice DECIMAL(18,2) NOT NULL,

    CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_OrderItems_Orders
        FOREIGN KEY (OrderId) REFERENCES dbo.Orders(Id),

    CONSTRAINT FK_OrderItems_Products
        FOREIGN KEY (ProductId) REFERENCES dbo.Products(Id),

    CONSTRAINT FK_OrderItems_ProductVariants
        FOREIGN KEY (ProductVariantId) REFERENCES dbo.ProductVariants(Id)
);
GO