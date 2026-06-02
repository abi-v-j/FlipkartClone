USE FlipkartCloneDb;
GO

CREATE TABLE dbo.UserCouponUsage
(
    Id INT IDENTITY(1,1) PRIMARY KEY,

    UserId INT NOT NULL,
    CouponId INT NOT NULL,
    OrderId INT NOT NULL,

    UsedAt DATETIME NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_UserCouponUsage_Users
        FOREIGN KEY (UserId) REFERENCES dbo.Users(Id),

    CONSTRAINT FK_UserCouponUsage_Coupons
        FOREIGN KEY (CouponId) REFERENCES dbo.Coupons(Id),

    CONSTRAINT FK_UserCouponUsage_Orders
        FOREIGN KEY (OrderId) REFERENCES dbo.Orders(Id)
);
GO