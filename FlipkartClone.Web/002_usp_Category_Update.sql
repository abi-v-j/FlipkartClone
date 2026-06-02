USE FlipkartCloneDb;
GO

IF OBJECT_ID('dbo.usp_PIM_Category_Update', 'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_PIM_Category_Update;
GO

CREATE PROCEDURE dbo.usp_PIM_Category_Update
    @Id INT,
    @CategoryName NVARCHAR(100),
    @ParentCategoryId INT = NULL,
    @CategoryImageUrl NVARCHAR(500) = NULL,
    @DisplayOrder INT = 0,
    @IsActive BIT = 1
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

    IF (@ParentCategoryId IS NOT NULL)
    BEGIN
        IF (@ParentCategoryId = @Id)
        BEGIN
            ;THROW 50002, 'Category cannot be its own parent.', 1;
        END;

        IF NOT EXISTS (
            SELECT 1
            FROM dbo.Categories
            WHERE Id = @ParentCategoryId
              AND IsDeleted = 0
        )
        BEGIN
            ;THROW 50003, 'Parent category not found.', 1;
        END;
    END;

    IF EXISTS (
        SELECT 1
        FROM dbo.Categories
        WHERE CategoryName = @CategoryName
          AND ISNULL(ParentCategoryId, 0) = ISNULL(@ParentCategoryId, 0)
          AND Id <> @Id
          AND IsDeleted = 0
    )
    BEGIN
        ;THROW 50004, 'Category name already exists.', 1;
    END;

    UPDATE dbo.Categories
    SET
        CategoryName = @CategoryName,
        ParentCategoryId = @ParentCategoryId,
        CategoryImageUrl = @CategoryImageUrl,
        DisplayOrder = @DisplayOrder,
        IsActive = @IsActive,
        UpdatedAt = GETDATE()
    WHERE Id = @Id
      AND IsDeleted = 0;
END;
GO