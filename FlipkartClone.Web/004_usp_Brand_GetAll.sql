USE FlipkartCloneDb;
GO

IF OBJECT_ID('dbo.usp_PIM_Brand_GetAll', 'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_PIM_Brand_GetAll;
GO

CREATE PROCEDURE dbo.usp_PIM_Brand_GetAll
AS
BEGIN
    SELECT
        Id,
        BrandName,
        BrandLogoUrl,
        IsActive,
        IsDeleted,
        CreatedAt,
        UpdatedAt
    FROM dbo.Brands
    WHERE IsDeleted = 0
    ORDER BY Id DESC;
END;
GO