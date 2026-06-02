USE FlipkartCloneDb;
GO

IF OBJECT_ID('dbo.usp_PIM_Category_GetAll', 'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_PIM_Category_GetAll;
GO

CREATE PROCEDURE dbo.usp_PIM_Category_GetAll
AS
BEGIN
    SELECT
        C.Id,
        C.CategoryName,
        C.ParentCategoryId,
        P.CategoryName AS ParentCategoryName,
        C.CategoryImageUrl,
        C.DisplayOrder,
        C.IsActive,
        C.IsDeleted,
        C.CreatedAt,
        C.UpdatedAt
    FROM dbo.Categories C
    LEFT JOIN dbo.Categories P
        ON C.ParentCategoryId = P.Id
    WHERE C.IsDeleted = 0
    ORDER BY C.DisplayOrder ASC, C.Id DESC;
END;
GO