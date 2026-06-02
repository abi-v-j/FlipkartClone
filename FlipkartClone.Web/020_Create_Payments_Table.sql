USE FlipkartCloneDb;
GO

CREATE TABLE dbo.Payments
(
    Id INT IDENTITY(1,1) PRIMARY KEY,

    PaymentNumber NVARCHAR(50) NOT NULL UNIQUE,

    OrderId INT NOT NULL,
    UserId INT NOT NULL,

    PaymentMethod NVARCHAR(50) NOT NULL,
    PaymentGateway NVARCHAR(100) NULL,

    TransactionId NVARCHAR(150) NULL,
    GatewayPaymentId NVARCHAR(150) NULL,
    GatewayOrderId NVARCHAR(150) NULL,

    PaymentStatus NVARCHAR(50) NOT NULL DEFAULT 'Pending',
    Amount DECIMAL(18,2) NOT NULL,
    Currency NVARCHAR(10) NOT NULL DEFAULT 'INR',

    PaidAt DATETIME NULL,
    FailureReason NVARCHAR(500) NULL,

    RefundStatus NVARCHAR(50) NOT NULL DEFAULT 'NotRequested',

    CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),
    UpdatedAt DATETIME NULL,

    CONSTRAINT FK_Payments_Orders
        FOREIGN KEY (OrderId) REFERENCES dbo.Orders(Id),

    CONSTRAINT FK_Payments_Users
        FOREIGN KEY (UserId) REFERENCES dbo.Users(Id)
);
GO