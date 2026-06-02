USE FlipkartCloneDb;
GO

INSERT INTO dbo.DocumentSerialPatterns
(
    DocumentType,
    Prefix,
    SerialYear,
    SerialMonth,
    CurrentNumber,
    NumberLength,
    Separator,
    ResetType,
    SampleFormat,
    IsActive
)
VALUES
('ORDER',   'ORD', YEAR(GETDATE()), NULL, 0, 6, '-', 'YEARLY', 'ORD-2026-000001', 1),
('PAYMENT', 'PAY', YEAR(GETDATE()), NULL, 0, 6, '-', 'YEARLY', 'PAY-2026-000001', 1),
('INVOICE', 'INV', YEAR(GETDATE()), NULL, 0, 6, '-', 'YEARLY', 'INV-2026-000001', 1),
('REFUND',  'REF', YEAR(GETDATE()), NULL, 0, 6, '-', 'YEARLY', 'REF-2026-000001', 1);
GO