USE FlipkartCloneDb;
GO

CREATE TABLE dbo.StockTransactions
(
    Id INT IDENTITY(1,1) PRIMARY KEY,

    ProductId INT NOT NULL,
    ProductVariantId INT NULL,

    TransactionType NVARCHAR(50) NOT NULL,
    Quantity INT NOT NULL,

    PreviousStock INT NOT NULL,
    NewStock INT NOT NULL,

    ReferenceType NVARCHAR(50) NULL,
    ReferenceId INT NULL,

    Remarks NVARCHAR(500) NULL,
    CreatedBy INT NULL,

    CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_StockTransactions_Products
        FOREIGN KEY (ProductId) REFERENCES dbo.Products(Id),

    CONSTRAINT FK_StockTransactions_ProductVariants
        FOREIGN KEY (ProductVariantId) REFERENCES dbo.ProductVariants(Id),

    CONSTRAINT FK_StockTransactions_Users
        FOREIGN KEY (CreatedBy) REFERENCES dbo.Users(Id)
);
GO