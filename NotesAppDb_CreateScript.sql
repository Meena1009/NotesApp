-- ============================================
-- Database: NotesAppDb
-- Table: Notes
-- Author: Manish Gour
-- Description: Script for Notes CRUD Web App
-- ============================================

-- 1️⃣  Create Database
IF DB_ID('NotesAppDb') IS NULL
BEGIN
    CREATE DATABASE NotesAppDb;
    PRINT 'Database "NotesAppDb" created successfully.';
END
ELSE
BEGIN
    PRINT 'Database "NotesAppDb" already exists.';
END
GO

-- 2️⃣  Use the new database
USE NotesAppDb;
GO

-- 3️⃣  Create Notes table
IF OBJECT_ID('dbo.Notes', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Notes
    (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        Title NVARCHAR(200) NOT NULL,
        Content NVARCHAR(MAX) NOT NULL,
        Priority INT NOT NULL DEFAULT 1,   -- 0 = Low, 1 = Medium, 2 = High
        CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
        UpdatedAt DATETIME2 NULL
    );

    PRINT 'Table "Notes" created successfully.';
END
ELSE
BEGIN
    PRINT 'Table "Notes" already exists.';
END
GO

-- 4️⃣  Optional: Add index for faster reverse chronological order
IF NOT EXISTS (
    SELECT * FROM sys.indexes WHERE name = 'IX_Notes_CreatedAt' AND object_id = OBJECT_ID('dbo.Notes')
)
BEGIN
    CREATE INDEX IX_Notes_CreatedAt ON dbo.Notes (CreatedAt DESC);
    PRINT 'Index IX_Notes_CreatedAt created successfully.';
END
ELSE
BEGIN
    PRINT 'Index IX_Notes_CreatedAt already exists.';
END
GO

-- 5️⃣  Verify creation
SELECT TOP 1 * FROM dbo.Notes;
GO

PRINT '✅ NotesAppDb is ready to use!';
