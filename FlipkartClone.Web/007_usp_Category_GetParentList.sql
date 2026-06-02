USE FlipkartCloneDb;
GO

IF OBJECT_ID('dbo.usp_PIM_Category_GetParentList', 'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_PIM_Category_GetParentList;
GO

CREATE PROCEDURE dbo.usp_PIM_Category_GetParentList
    @ExcludeCategoryId INT = NULL
AS
BEGIN
    SELECT
        Id,
        CategoryName
    FROM dbo.Categories
    WHERE IsDeleted = 0
      AND IsActive = 1
      AND (@ExcludeCategoryId IS NULL OR Id <> @ExcludeCategoryId)
    ORDER BY CategoryName ASC;
END;
GO