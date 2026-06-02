USE FlipkartCloneDb;
GO

IF OBJECT_ID('dbo.usp_PIM_Brand_GetById', 'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_PIM_Brand_GetById;
GO

CREATE PROCEDURE dbo.usp_PIM_Brand_GetById
    @Id INT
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
    WHERE Id = @Id
      AND IsDeleted = 0;
END;
GO