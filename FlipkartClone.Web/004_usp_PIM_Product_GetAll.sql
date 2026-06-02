USE FlipkartCloneDb;
GO

IF OBJECT_ID('dbo.usp_PIM_Product_GetAll', 'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_PIM_Product_GetAll;
GO

CREATE PROCEDURE dbo.usp_PIM_Product_GetAll
AS
BEGIN

    SELECT
        P.Id,
        P.ProductName,
        P.ProductCode,
        P.ShortDescription,
        P.Description,
        P.CategoryId,
        C.CategoryName,
        P.BrandId,
        B.BrandName,
        P.Price,
        P.OfferPrice,
        P.StockQuantity,
        P.MainImageUrl,
        P.IsFeatured,
        P.IsActive,
        P.CreatedAt,
        P.UpdatedAt
    FROM dbo.Products P
    INNER JOIN dbo.Categories C
        ON P.CategoryId = C.Id
    LEFT JOIN dbo.Brands B
        ON P.BrandId = B.Id
    WHERE P.IsDeleted = 0
    ORDER BY P.Id DESC;
END;
GO