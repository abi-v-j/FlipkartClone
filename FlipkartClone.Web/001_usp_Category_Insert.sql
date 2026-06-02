USE FlipkartCloneDb;
GO

IF OBJECT_ID('dbo.usp_PIM_Category_Insert', 'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_PIM_Category_Insert;
GO

CREATE PROCEDURE dbo.usp_PIM_Category_Insert
    @CategoryName NVARCHAR(100),
    @ParentCategoryId INT = NULL,
    @CategoryImageUrl NVARCHAR(500) = NULL,
    @DisplayOrder INT = 0,
    @IsActive BIT = 1
AS
BEGIN
    IF (@ParentCategoryId IS NOT NULL)
    BEGIN
        IF NOT EXISTS (
            SELECT 1
            FROM dbo.Categories
            WHERE Id = @ParentCategoryId
              AND IsDeleted = 0
        )
        BEGIN
            ;THROW 50001, 'Parent category not found.', 1;
        END;
    END;

    IF EXISTS (
        SELECT 1
        FROM dbo.Categories
        WHERE CategoryName = @CategoryName
          AND ISNULL(ParentCategoryId, 0) = ISNULL(@ParentCategoryId, 0)
          AND IsDeleted = 0
    )
    BEGIN
        ;THROW 50002, 'Category name already exists.', 1;
    END;

    INSERT INTO dbo.Categories
    (
        CategoryName,
        ParentCategoryId,
        CategoryImageUrl,
        DisplayOrder,
        IsActive,
        IsDeleted,
        CreatedAt
    )
    VALUES
    (
        @CategoryName,
        @ParentCategoryId,
        @CategoryImageUrl,
        @DisplayOrder,
        @IsActive,
        0,
        GETDATE()
    );

    SELECT SCOPE_IDENTITY() AS NewCategoryId;
END;
GO