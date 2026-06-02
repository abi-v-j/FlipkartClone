USE FlipkartCloneDb;
GO

IF OBJECT_ID('dbo.usp_PIM_Product_Insert', 'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_PIM_Product_Insert;
GO

CREATE PROCEDURE dbo.usp_PIM_Product_Insert
    @ProductName NVARCHAR(200),
    @ProductCode NVARCHAR(50),
    @ShortDescription NVARCHAR(500) = NULL,
    @Description NVARCHAR(MAX) = NULL,
    @CategoryId INT,
    @BrandId INT = NULL,
    @Price DECIMAL(18,2),
    @OfferPrice DECIMAL(18,2) = NULL,
    @StockQuantity INT = 0,
    @MainImageUrl NVARCHAR(500) = NULL,
    @IsFeatured BIT = 0,
    @IsActive BIT = 1
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM dbo.Products
        WHERE ProductCode = @ProductCode
          AND IsDeleted = 0
    )
    BEGIN
        ;THROW 50001, 'Product code already exists.', 1;
    END;

    IF NOT EXISTS (
        SELECT 1
        FROM dbo.Categories
        WHERE Id = @CategoryId
          AND IsDeleted = 0
          AND IsActive = 1
    )
    BEGIN
        ;THROW 50002, 'Selected category not found or inactive.', 1;
    END;

    IF (@BrandId IS NOT NULL)
    BEGIN
        IF NOT EXISTS (
            SELECT 1
            FROM dbo.Brands
            WHERE Id = @BrandId
              AND IsDeleted = 0
              AND IsActive = 1
        )
        BEGIN
            ;THROW 50003, 'Selected brand not found or inactive.', 1;
        END;
    END;

    INSERT INTO dbo.Products
    (
        ProductName,
        ProductCode,
        ShortDescription,
        Description,
        CategoryId,
        BrandId,
        Price,
        OfferPrice,
        StockQuantity,
        MainImageUrl,
        IsFeatured,
        IsActive,
        IsDeleted,
        CreatedAt
    )
    VALUES
    (
        @ProductName,
        @ProductCode,
        @ShortDescription,
        @Description,
        @CategoryId,
        @BrandId,
        @Price,
        @OfferPrice,
        @StockQuantity,
        @MainImageUrl,
        @IsFeatured,
        @IsActive,
        0,
        GETDATE()
    );
END;
GO