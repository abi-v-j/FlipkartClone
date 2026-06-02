USE FlipkartCloneDb;
GO

IF OBJECT_ID('dbo.usp_PIM_Category_GetById', 'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_PIM_Category_GetById;
GO

CREATE PROCEDURE dbo.usp_PIM_Category_GetById
    @Id INT
AS
BEGIN
    SELECT
        Id,
        CategoryName,
        ParentCategoryId,
        CategoryImageUrl,
        DisplayOrder,
        IsActive,
        IsDeleted,
        CreatedAt,
        UpdatedAt
    FROM dbo.Categories
    WHERE Id = @Id
      AND IsDeleted = 0;
END;
GO