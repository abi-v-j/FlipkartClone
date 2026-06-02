USE FlipkartCloneDb;
GO

CREATE TABLE dbo.Coupons
(
    Id INT IDENTITY(1,1) PRIMARY KEY,

    CouponCode NVARCHAR(50) NOT NULL UNIQUE,
    CouponName NVARCHAR(100) NOT NULL,

    DiscountType NVARCHAR(20) NOT NULL,
    DiscountValue DECIMAL(18,2) NOT NULL,

    MinimumOrderAmount DECIMAL(18,2) NULL,
    MaximumDiscountAmount DECIMAL(18,2) NULL,

    StartDate DATETIME NOT NULL,
    EndDate DATETIME NOT NULL,

    UsageLimit INT NULL,

    IsActive BIT NOT NULL DEFAULT 1,
    IsDeleted BIT NOT NULL DEFAULT 0,

    CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),
    UpdatedAt DATETIME NULL
);
GO