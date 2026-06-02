USE FlipkartCloneDb;
GO

IF OBJECT_ID('dbo.usp_PIM_Brand_Update', 'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_PIM_Brand_Update;
GO

CREATE PROCEDURE dbo.usp_PIM_Brand_Update
    @Id INT,
    @BrandName NVARCHAR(100),
    @BrandLogoUrl NVARCHAR(500) = NULL,
    @IsActive BIT = 1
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
        FROM dbo.Brands
        WHERE BrandName = @BrandName
          AND Id <> @Id
          AND IsDeleted = 0
    )
    BEGIN
        ;THROW 50002, 'Brand name already exists.', 1;
    END;

    UPDATE dbo.Brands
    SET
        BrandName = @BrandName,
        BrandLogoUrl = @BrandLogoUrl,
        IsActive = @IsActive,
        UpdatedAt = GETDATE()
    WHERE Id = @Id
      AND IsDeleted = 0;
END;
GO