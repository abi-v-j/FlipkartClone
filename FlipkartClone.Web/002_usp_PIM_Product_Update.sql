USE FlipkartCloneDb;
GO

IF OBJECT_ID('dbo.usp_PIM_Product_Update', 'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_PIM_Product_Update;
GO

CREATE PROCEDURE dbo.usp_PIM_Product_Update
    @Id INT,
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
  
    IF NOT EXISTS (
        SELECT 1
        FROM dbo.Products
        WHERE Id = @Id
          AND IsDeleted = 0
    )
    BEGIN
        ;THROW 50001, 'Product not found.', 1;
    END;

   

    IF EXISTS (
        SELECT 1
        FROM dbo.Products
        WHERE ProductCode = @ProductCode
          AND Id <> @Id
          AND IsDeleted = 0
    )
    BEGIN
        ;THROW 50006, 'Product code already exists.', 1;
    END;

    IF NOT EXISTS (
        SELECT 1
        FROM dbo.Categories
        WHERE Id = @CategoryId
          AND IsDeleted = 0
          AND IsActive = 1
    )
    BEGIN
        ;THROW 50007, 'Selected category not found or inactive.', 1;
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
            ;THROW 50008, 'Selected brand not found or inactive.', 1;
        END;
    END;

    UPDATE dbo.Products
    SET
        ProductName = @ProductName,
        ProductCode = @ProductCode,
        ShortDescription = @ShortDescription,
        Description = @Description,
        CategoryId = @CategoryId,
        BrandId = @BrandId,
        Price = @Price,
        OfferPrice = @OfferPrice,
        StockQuantity = @StockQuantity,
        MainImageUrl = @MainImageUrl,
        IsFeatured = @IsFeatured,
        IsActive = @IsActive,
        UpdatedAt = GETDATE()
    WHERE Id = @Id
      AND IsDeleted = 0;
END;
GO