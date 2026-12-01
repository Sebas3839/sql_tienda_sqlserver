USE master;
GO
IF DB_ID('PracticaDB') IS NOT NULL
    ALTER DATABASE PracticaDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
GO
DROP DATABASE IF EXISTS PracticaDB;
GO
CREATE DATABASE PracticaDB;
GO
USE PracticaDB;
GO

CREATE TABLE Cliente (
             IdCliente         INT IDENTITY(1,1) NOT NULL,
			 Dni               CHAR(8)           NOT NULL UNIQUE,
			 Nombres           VARCHAR(60)       NOT NULL,
			 ApellidoPaterno   VARCHAR(30)       NOT NULL,
			 ApellidoMaterno   VARCHAR(30)       NULL,
			 Correo            VARCHAR(100)      NULL,
			 FechaRegistro     DATETIME2         NOT NULL DEFAULT GETDATE(),
			 Activo            BIT               NOT NULL DEFAULT 1,

			 CONSTRAINT PK_Cliente PRIMARY KEY (IdCliente)
);

CREATE UNIQUE INDEX UQ_Cliente_Correo 
       ON Cliente(Correo)
	   WHERE Correo IS NOT NULL;

CREATE TABLE Pedido (
             IdPedido          INT IDENTITY(1,1) NOT NULL,
			 IdCliente         INT               NOT NULL,
			 FechaPedido       DATETIME2         NOT NULL DEFAULT GETDATE(),
			 Estado            VARCHAR(20)       NOT NULL DEFAULT 'Pendiente',

			 CONSTRAINT FK_Pedido_Cliente FOREIGN KEY (IdCliente) REFERENCES Cliente(IdCliente),
			 CONSTRAINT PK_Pedido PRIMARY KEY (IdPedido)
);

CREATE TABLE Producto (
             IdProducto        INT IDENTITY(1,1) NOT NULL,
			 Nombre            VARCHAR(50)       NOT NULL UNIQUE,
			 Descripcion       VARCHAR(100)      NOT NULL,
			 PrecioUnitario    DECIMAL(10,2)     NOT NULL,
			 Stock             INT               NOT NULL,

			 CONSTRAINT PK_Producto PRIMARY KEY (IdProducto)
);
ALTER TABLE Producto ADD CONSTRAINT CK_Producto_PrecioUnitario CHECK (PrecioUnitario > 0);
ALTER TABLE Producto ADD CONSTRAINT CK_Producto_Stock CHECK (Stock >= 0);

CREATE TABLE DetallePedido (
             IdProducto       INT                NOT NULL,
			 IdPedido         INT                NOT NULL,
			 Cantidad         INT                NOT NULL,
			 PrecioUnitario   DECIMAL(10,2)      NOT NULL,
			 
			 CONSTRAINT FK_DetallePedido_Producto FOREIGN KEY (IdProducto) REFERENCES Producto(IdProducto),
			 CONSTRAINT FK_DetallePedido_Pedido FOREIGN KEY (IdPedido) REFERENCES Pedido(IdPedido),
			 CONSTRAINT PK_DetallePedido PRIMARY KEY (IdPedido, IdProducto)
);
ALTER TABLE DetallePedido ADD CONSTRAINT CK_DetallePedido_Cantidad CHECK (Cantidad > 0);
ALTER TABLE DetallePedido ADD CONSTRAINT CK_DetallePedido_PrecioUnitario CHECK (PrecioUnitario > 0);

--SELECT name FROM sys.tables;