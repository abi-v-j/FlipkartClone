USE FlipkartCloneDb;
GO

IF OBJECT_ID('dbo.usp_PIM_Product_Delete', 'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_PIM_Product_Delete;
GO

CREATE PROCEDURE dbo.usp_PIM_Product_Delete
    @Id INT
AS
BEGIN

    IF NOT EXISTS (
        SELECT 1
        FROM dbo.Products
        WHERE Id = @Id
          AND IsDeleted = 0
    )
    BEGIN
        ;THROW 50001, 'Product not found.', 1;
    END;

    UPDATE dbo.Products
    SET
        IsDeleted = 1,
        IsActive = 0,
        UpdatedAt = GETDATE()
    WHERE Id = @Id
      AND IsDeleted = 0;
END;
GO