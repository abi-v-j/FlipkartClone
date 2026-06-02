USE FlipkartCloneDb;
GO

IF OBJECT_ID('dbo.usp_PIM_Brand_Delete', 'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_PIM_Brand_Delete;
GO

CREATE PROCEDURE dbo.usp_PIM_Brand_Delete
    @Id INT
AS
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM dbo.Brands
        WHERE Id = @Id
          AND IsDeleted = 0
    )
    BEGIN
        ;THROW 50001, 'Brand not found.', 1;
    END;

    IF EXISTS (
        SELECT 1
        FROM dbo.Products
        WHERE BrandId = @Id
          AND IsDeleted = 0
    )
    BEGIN
        ;THROW 50002, 'Cannot delete brand. Products are mapped with this brand.', 1;
    END;

    UPDATE dbo.Brands
    SET
        IsDeleted = 1,
        IsActive = 0,
        UpdatedAt = GETDATE()
    WHERE Id = @Id
      AND IsDeleted = 0;
END;
GO