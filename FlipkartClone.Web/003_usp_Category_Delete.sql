USE FlipkartCloneDb;
GO

IF OBJECT_ID('dbo.usp_PIM_Category_Delete', 'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_PIM_Category_Delete;
GO

CREATE PROCEDURE dbo.usp_PIM_Category_Delete
    @Id INT
AS
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM dbo.Categories
        WHERE Id = @Id
          AND IsDeleted = 0
    )
    BEGIN
        ;THROW 50001, 'Category not found.', 1;
    END;

    IF EXISTS (
        SELECT 1
        FROM dbo.Categories
        WHERE ParentCategoryId = @Id
          AND IsDeleted = 0
    )
    BEGIN
        ;THROW 50002, 'Cannot delete category. This category has sub categories.', 1;
    END;

    IF EXISTS (
        SELECT 1
        FROM dbo.Products
        WHERE CategoryId = @Id
          AND IsDeleted = 0
    )
    BEGIN
        ;THROW 50003, 'Cannot delete category. Products are mapped with this category.', 1;
    END;

    UPDATE dbo.Categories
    SET
        IsDeleted = 1,
        IsActive = 0,
        UpdatedAt = GETDATE()
    WHERE Id = @Id
      AND IsDeleted = 0;
END;
GO