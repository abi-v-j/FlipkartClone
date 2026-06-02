USE FlipkartCloneDb;
GO

CREATE TABLE dbo.OrderStatusHistory
(
    Id INT IDENTITY(1,1) PRIMARY KEY,

    OrderId INT NOT NULL,
    OrderStatus NVARCHAR(50) NOT NULL,
    Remarks NVARCHAR(500) NULL,

    CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_OrderStatusHistory_Orders
        FOREIGN KEY (OrderId) REFERENCES dbo.Orders(Id)
);
GO