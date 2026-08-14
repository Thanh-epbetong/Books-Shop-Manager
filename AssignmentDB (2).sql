USE [master]
GO
CREATE DATABASE AssignmentDB
GO
use AssignmentDB
GO
CREATE TABLE [Authors] (
  [id] integer PRIMARY KEY IDENTITY(1, 1),
  [name] nvarchar(255),
  [bio] nvarchar(255),
  [nationality] nvarchar(255),
  [status] nvarchar(255) NOT NULL CHECK ([status] IN ('ACTIVE', 'INACTIVE'))
)
GO

CREATE TABLE [Publishers] (
  [id] integer PRIMARY KEY IDENTITY(1, 1),
  [name] nvarchar(255),
  [address] nvarchar(255),
  [phone] nvarchar(15),
  [status] nvarchar(255) NOT NULL CHECK ([status] IN ('ACTIVE', 'INACTIVE'))
)
GO

CREATE TABLE [Categories] (
  [id] integer PRIMARY KEY IDENTITY(1, 1),
  [name] nvarchar(255),
  [description] nvarchar(255),
  [status] nvarchar(255) NOT NULL CHECK ([status] IN ('ACTIVE', 'INACTIVE'))
)
GO

CREATE TABLE [Books] (
  [id] integer PRIMARY KEY IDENTITY(1, 1),
  [author_id] integer,
  [publisher_id] integer,
  [cat_id] integer,
  [title] nvarchar(255),
  [description] nvarchar(255),
  [price] decimal(10,2),
  [cover_image] text,
  [page_count] integer,
  [publication_year] integer,
  [status] nvarchar(255) NOT NULL CHECK ([status] IN ('AVAILABLE', 'OUT_OF_STOCK', 'COMING_SOON', 'ACTIVE', 'INACTIVE'))
)
GO

CREATE TABLE [Users] (
  [id] integer PRIMARY KEY IDENTITY(1, 1),
  [username] nvarchar(255) UNIQUE,
  [password] nvarchar(255),
  [email] nvarchar(255) UNIQUE,
  [full_name] nvarchar(50),
  [phone_num] nvarchar(12),
  [role] nvarchar(50) NOT NULL CHECK ([role] IN ('ADMIN', 'CUSTOMER')),
  [is_active] bit DEFAULT (1),
  [created_at] datetime DEFAULT GETDATE()
)
GO

CREATE TABLE [Carts] (
  [id] integer PRIMARY KEY IDENTITY(1, 1),
  [user_id] integer,
  [created_at] datetime DEFAULT GETDATE(),
  [update_at] datetime DEFAULT GETDATE()
)
GO

CREATE TABLE [CartItems] (
  [id] integer PRIMARY KEY IDENTITY(1, 1),
  [cart_id] integer,
  [book_id] integer,
  [quantity] integer,
  [price_at_add] decimal(18, 0) NOT NULL,
  [created_at]   datetime DEFAULT GETDATE(),
)
GO

CREATE TABLE [Orders] (
  [id] integer PRIMARY KEY IDENTITY(1, 1),
  [user_id] integer,
  [order_date] datetime,
  [total_amount] decimal(10,2),
  [shipping_address] nvarchar(255),
  [note] nvarchar(max),
  [status] nvarchar(255) NOT NULL CHECK ([status] IN ('PENDING', 'CONFIRMED', 'PROCESSING', 'DELIVERING', 'DELIVERED', 'CANCELLED'))
  )
GO

CREATE TABLE [OrderItems] (
  [id] integer PRIMARY KEY IDENTITY(1, 1),
  [order_id] integer,
  [book_id] integer,
  [quantity] integer,
  [price_at_purchase] decimal(10,2)
)
GO

CREATE TABLE [Reviews] (
[id] integer PRIMARY KEY IDENTITY(1, 1),
  [user_id] integer,
  [book_id] integer,
  [rating] integer,
  [comment] nvarchar(max),
  [created_at] datetime DEFAULT GETDATE()
)
GO

ALTER TABLE [Books] ADD FOREIGN KEY ([author_id]) REFERENCES [Authors] ([id])
GO

ALTER TABLE [Books] ADD FOREIGN KEY ([publisher_id]) REFERENCES [Publishers] ([id])
GO

ALTER TABLE [Books] ADD FOREIGN KEY ([cat_id]) REFERENCES [Categories] ([id])
GO

ALTER TABLE [Carts] ADD FOREIGN KEY ([user_id]) REFERENCES [Users] ([id])
GO

ALTER TABLE [CartItems] ADD FOREIGN KEY ([cart_id]) REFERENCES [Carts] ([id])
GO

ALTER TABLE [CartItems] ADD FOREIGN KEY ([book_id]) REFERENCES [Books] ([id])
GO

ALTER TABLE [Orders] ADD FOREIGN KEY ([user_id]) REFERENCES [Users] ([id])
GO

ALTER TABLE [OrderItems] ADD FOREIGN KEY ([order_id]) REFERENCES [Orders] ([id])
GO

ALTER TABLE [OrderItems] ADD FOREIGN KEY ([book_id]) REFERENCES [Books] ([id])
GO

ALTER TABLE [Reviews] ADD FOREIGN KEY ([user_id]) REFERENCES [Users] ([id])
GO

ALTER TABLE [Reviews] ADD FOREIGN KEY ([book_id]) REFERENCES [Books] ([id])
GO
