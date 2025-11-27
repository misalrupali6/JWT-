USE [JWT]
GO
/****** Object:  Table [dbo].[Products]    Script Date: 26-11-2025 06:12:05 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Products](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](150) NULL,
	[Price] [decimal](18, 2) NULL,
	[Quantity] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Users]    Script Date: 26-11-2025 06:12:05 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Users](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Email] [nvarchar](256) NOT NULL,
	[PasswordHash] [nvarchar](500) NOT NULL,
	[FullName] [nvarchar](200) NULL,
	[CreatedAt] [datetime] NOT NULL,
	[Role] [nvarchar](50) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[Email] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Users] ADD  DEFAULT (getutcdate()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[Users] ADD  DEFAULT ('User') FOR [Role]
GO
/****** Object:  StoredProcedure [dbo].[sp_AddProduct]    Script Date: 26-11-2025 06:12:05 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[sp_AddProduct]
    @Name NVARCHAR(150),
    @Price DECIMAL(18,2),
    @Quantity INT
AS
BEGIN
    INSERT INTO Products (Name, Price, Quantity)
    VALUES (@Name, @Price, @Quantity);
END
GO
/****** Object:  StoredProcedure [dbo].[sp_DeleteProduct]    Script Date: 26-11-2025 06:12:05 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[sp_DeleteProduct]
    @Id INT
AS
BEGIN
    DELETE FROM Products WHERE Id = @Id;
END
GO
/****** Object:  StoredProcedure [dbo].[sp_GetProductById]    Script Date: 26-11-2025 06:12:05 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[sp_GetProductById] @Id INT
AS
BEGIN
    SELECT * FROM Products WHERE Id = @Id;
END
GO
/****** Object:  StoredProcedure [dbo].[sp_GetProducts]    Script Date: 26-11-2025 06:12:05 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[sp_GetProducts]
AS
BEGIN
    SELECT * FROM Products;
END
GO
/****** Object:  StoredProcedure [dbo].[sp_GetUserByEmail]    Script Date: 26-11-2025 06:12:05 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE PROCEDURE [dbo].[sp_GetUserByEmail]
@Email NVARCHAR(256)
AS
BEGIN
SET NOCOUNT ON;
SELECT Id, Email, PasswordHash, FullName, CreatedAt,Role FROM dbo.Users WHERE Email = @Email;
END
GO
/****** Object:  StoredProcedure [dbo].[sp_RegisterUser]    Script Date: 26-11-2025 06:12:05 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE PROCEDURE [dbo].[sp_RegisterUser]
@Email NVARCHAR(256),
@PasswordHash NVARCHAR(500),
@FullName NVARCHAR(200),
@Role NVARCHAR(200)
AS
BEGIN
SET NOCOUNT ON;
INSERT INTO dbo.Users (Email, PasswordHash, FullName,Role)
VALUES (@Email, @PasswordHash, @FullName,@Role);
SELECT CAST(SCOPE_IDENTITY() AS INT) AS NewId;
END
GO
/****** Object:  StoredProcedure [dbo].[sp_UpdateProduct]    Script Date: 26-11-2025 06:12:05 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[sp_UpdateProduct]
    @Id INT,
    @Name NVARCHAR(150),
    @Price DECIMAL(18,2),
    @Quantity INT
AS
BEGIN
    UPDATE Products SET
        Name = @Name,
        Price = @Price,
        Quantity = @Quantity
    WHERE Id = @Id;
END
GO
