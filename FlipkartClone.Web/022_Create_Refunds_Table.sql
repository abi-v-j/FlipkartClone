USE FlipkartCloneDb;
GO

CREATE TABLE dbo.Refunds
(
    Id INT IDENTITY(1,1) PRIMARY KEY,

    RefundNumber NVARCHAR(50) NOT NULL UNIQUE,

    OrderId INT NOT NULL,
    PaymentId INT NOT NULL,
    UserId INT NOT NULL,

    RefundAmount DECIMAL(18,2) NOT NULL,
    RefundReason NVARCHAR(500) NULL,
    RefundStatus NVARCHAR(50) NOT NULL DEFAULT 'Pending',

    GatewayRefundId NVARCHAR(150) NULL,
    RefundedAt DATETIME NULL,

    CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),
    UpdatedAt DATETIME NULL,

    CONSTRAINT FK_Refunds_Orders
        FOREIGN KEY (OrderId) REFERENCES dbo.Orders(Id),

    CONSTRAINT FK_Refunds_Payments
        FOREIGN KEY (PaymentId) REFERENCES dbo.Payments(Id),

    CONSTRAINT FK_Refunds_Users
        FOREIGN KEY (UserId) REFERENCES dbo.Users(Id)
);
GO