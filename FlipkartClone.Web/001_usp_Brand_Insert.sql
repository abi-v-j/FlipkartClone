USE FlipkartCloneDb;
GO

IF OBJECT_ID('dbo.usp_PIM_Brand_Insert', 'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_PIM_Brand_Insert;
GO

CREATE PROCEDURE dbo.usp_PIM_Brand_Insert
    @BrandName NVARCHAR(100),
    @BrandLogoUrl NVARCHAR(500) = NULL,
    @IsActive BIT = 1
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM dbo.Brands
        WHERE BrandName = @BrandName
          AND IsDeleted = 0
    )
    BEGIN
        ;THROW 50001, 'Brand name already exists.', 1;
    END;

    INSERT INTO dbo.Brands
    (
        BrandName,
        BrandLogoUrl,
        IsActive,
        IsDeleted,
        CreatedAt
    )
    VALUES
    (
        @BrandName,
        @BrandLogoUrl,
        @IsActive,
        0,
        GETDATE()
    );

    SELECT SCOPE_IDENTITY() AS NewBrandId;
END;
GO