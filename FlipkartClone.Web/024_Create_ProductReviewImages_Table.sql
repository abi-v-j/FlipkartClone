USE FlipkartCloneDb;
GO

CREATE TABLE dbo.ProductReviewImages
(
    Id INT IDENTITY(1,1) PRIMARY KEY,

    ReviewId INT NOT NULL,
    ImageUrl NVARCHAR(500) NOT NULL,

    CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_ProductReviewImages_ProductReviews
        FOREIGN KEY (ReviewId) REFERENCES dbo.ProductReviews(Id)
);
GO