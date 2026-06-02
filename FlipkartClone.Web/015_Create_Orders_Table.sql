USE FlipkartCloneDb;
GO

CREATE TABLE dbo.Orders
(
    Id INT IDENTITY(1,1) PRIMARY KEY,

    OrderNumber NVARCHAR(50) NOT NULL UNIQUE,
    UserId INT NOT NULL,
    AddressId INT NOT NULL,
    CouponId INT NULL,

    SubTotal DECIMAL(18,2) NOT NULL,
    DiscountAmount DECIMAL(18,2) NOT NULL DEFAULT 0,
    DeliveryCharge DECIMAL(18,2) NOT NULL DEFAULT 0,
    TaxAmount DECIMAL(18,2) NOT NULL DEFAULT 0,
    TotalAmount DECIMAL(18,2) NOT NULL,

    OrderStatus NVARCHAR(50) NOT NULL DEFAULT 'Pending',
    PaymentStatus NVARCHAR(50) NOT NULL DEFAULT 'Pending',

    OrderDate DATETIME NOT NULL DEFAULT GETDATE(),

    CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),
    UpdatedAt DATETIME NULL,

    CONSTRAINT FK_Orders_Users
        FOREIGN KEY (UserId) REFERENCES dbo.Users(Id),

    CONSTRAINT FK_Orders_UserAddresses
        FOREIGN KEY (AddressId) REFERENCES dbo.UserAddresses(Id),

    CONSTRAINT FK_Orders_Coupons
        FOREIGN KEY (CouponId) REFERENCES dbo.Coupons(Id)
);
GO