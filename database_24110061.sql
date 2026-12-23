-- Script tao Database SQL Server cho De thi so 12 - Lap trinh Web
-- Sinh vien: Tran Nguyen Tan Tien - MSSV: 24110061 - Ma de: 12

IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'OnlineShop_De12_24110061')
BEGIN
    CREATE DATABASE OnlineShop_De12_24110061;
END
GO

USE OnlineShop_De12_24110061;
GO

-- Cac bang UserRoles, Seller, Users, Category, Product, Cart, CartItem
-- se duoc Hibernate (ddl-auto=update) va DataInitializer_24110061
-- tu dong khoi tao kem du lieu mau khi ung dung Spring Boot khoi dong.
