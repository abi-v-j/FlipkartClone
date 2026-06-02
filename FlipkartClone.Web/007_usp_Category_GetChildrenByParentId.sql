USE FlipkartCloneDb;
GO

IF OBJECT_ID('dbo.usp_PIM_Category_GetChildrenByParentId', 'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_PIM_Category_GetChildrenByParentId;
GO

CREATE PROCEDURE dbo.usp_PIM_Category_GetChildrenByParentId
    @ParentCategoryId INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        Id,
        CategoryName
    FROM dbo.Categories
    WHERE ParentCategoryId = @ParentCategoryId
      AND IsDeleted = 0
      AND IsActive = 1
    ORDER BY CategoryName;
END;
GO