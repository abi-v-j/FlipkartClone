USE FlipkartCloneDb;
GO

CREATE TABLE dbo.Invoices
(
    Id INT IDENTITY(1,1) PRIMARY KEY,

    InvoiceNumber NVARCHAR(50) NOT NULL UNIQUE,

    OrderId INT NOT NULL,
    UserId INT NOT NULL,

    InvoiceDate DATETIME NOT NULL DEFAULT GETDATE(),

    SubTotal DECIMAL(18,2) NOT NULL,
    DiscountAmount DECIMAL(18,2) NOT NULL DEFAULT 0,
    TaxAmount DECIMAL(18,2) NOT NULL DEFAULT 0,
    DeliveryCharge DECIMAL(18,2) NOT NULL DEFAULT 0,
    TotalAmount DECIMAL(18,2) NOT NULL,

    InvoicePdfUrl NVARCHAR(500) NULL,
    IsCancelled BIT NOT NULL DEFAULT 0,

    CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),
    UpdatedAt DATETIME NULL,

    CONSTRAINT FK_Invoices_Orders
        FOREIGN KEY (OrderId) REFERENCES dbo.Orders(Id),

    CONSTRAINT FK_Invoices_Users
        FOREIGN KEY (UserId) REFERENCES dbo.Users(Id)
);
GO