-- CREACIÓN DE BASE DE DATOS
-- Sistema de Control de Cosecha y Exportación

CREATE DATABASE AgroExportDB;
GO

USE AgroExportDB;
GO


-- TABLA DE USUARIOS


CREATE TABLE Usuarios (
    id_usuario INT PRIMARY KEY IDENTITY(1,1),
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    telefono VARCHAR(20),
    cargo VARCHAR(50), -- Administrador, Encargado, Trabajador
    usuario VARCHAR(50) UNIQUE NOT NULL,
    contraseña VARCHAR(255) NOT NULL,
    fecha_registro DATETIME DEFAULT GETDATE()
);


-- TABLA DE PRODUCTOS


CREATE TABLE Productos (
    id_producto INT PRIMARY KEY IDENTITY(1,1),
    nombre_producto VARCHAR(100) NOT NULL,
    tipo_producto VARCHAR(100),
    descripcion VARCHAR(255),
    stock_actual DECIMAL(10,2) DEFAULT 0,
    unidad_medida VARCHAR(20), -- kg, toneladas, cajas
    fecha_registro DATETIME DEFAULT GETDATE()
);


-- TABLA DE COSECHAS


CREATE TABLE Cosechas (
    id_cosecha INT PRIMARY KEY IDENTITY(1,1),
    id_producto INT NOT NULL,
    cantidad_cosechada DECIMAL(10,2) NOT NULL,
    fecha_cosecha DATE NOT NULL,
    observaciones VARCHAR(255),

    CONSTRAINT FK_Cosechas_Productos
    FOREIGN KEY (id_producto)
    REFERENCES Productos(id_producto)
);


-- TABLA DE CLIENTES


CREATE TABLE Clientes (
    id_cliente INT PRIMARY KEY IDENTITY(1,1),
    nombre_cliente VARCHAR(100) NOT NULL,
    telefono VARCHAR(20),
    direccion VARCHAR(255),
    tipo_cliente VARCHAR(50) -- Mayorista, Exportador, Minorista
);


-- TABLA DE VENTAS


CREATE TABLE Ventas (
    id_venta INT PRIMARY KEY IDENTITY(1,1),
    id_cliente INT NOT NULL,
    fecha_venta DATE NOT NULL,
    total DECIMAL(10,2) NOT NULL,
    tipo_venta VARCHAR(50), -- Nacional o Exportación

    CONSTRAINT FK_Ventas_Clientes
    FOREIGN KEY (id_cliente)
    REFERENCES Clientes(id_cliente)
);


-- DETALLE DE VENTAS


CREATE TABLE Detalle_Ventas (
    id_detalle INT PRIMARY KEY IDENTITY(1,1),
    id_venta INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad DECIMAL(10,2) NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,

    CONSTRAINT FK_DetalleVentas_Ventas
    FOREIGN KEY (id_venta)
    REFERENCES Ventas(id_venta),

    CONSTRAINT FK_DetalleVentas_Productos
    FOREIGN KEY (id_producto)
    REFERENCES Productos(id_producto)
);


-- TABLA DE EXPORTACIONES


CREATE TABLE Exportaciones (
    id_exportacion INT PRIMARY KEY IDENTITY(1,1),
    id_venta INT NOT NULL,
    pais_destino VARCHAR(100),
    fecha_exportacion DATE,
    empresa_transporte VARCHAR(100),
    estado_exportacion VARCHAR(50), -- Pendiente, Enviado, Entregado

    CONSTRAINT FK_Exportaciones_Ventas
    FOREIGN KEY (id_venta)
    REFERENCES Ventas(id_venta)
);


-- TABLA DE TRABAJADORES


CREATE TABLE Trabajadores (
    id_trabajador INT PRIMARY KEY IDENTITY(1,1),
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    telefono VARCHAR(20),
    cargo VARCHAR(50),
    sueldo DECIMAL(10,2)
);


-- TABLA DE PAGOS


CREATE TABLE Pagos (
    id_pago INT PRIMARY KEY IDENTITY(1,1),
    id_trabajador INT NOT NULL,
    fecha_pago DATE NOT NULL,
    monto DECIMAL(10,2) NOT NULL,
    descripcion VARCHAR(255),

    CONSTRAINT FK_Pagos_Trabajadores
    FOREIGN KEY (id_trabajador)
    REFERENCES Trabajadores(id_trabajador)
);


-- TABLA DE GASTOS


CREATE TABLE Gastos (
    id_gasto INT PRIMARY KEY IDENTITY(1,1),
    descripcion VARCHAR(255) NOT NULL,
    monto DECIMAL(10,2) NOT NULL,
    fecha_gasto DATE NOT NULL,
    tipo_gasto VARCHAR(100) -- Fertilizantes, Transporte, Sueldos, etc
);


-- DATOS DE PRUEBA

INSERT INTO Productos(nombre_producto, tipo_producto, descripcion, stock_actual, unidad_medida)
VALUES
('Manzana Israel', 'Fruta', 'Producto principal de exportación', 5000, 'kg');

INSERT INTO Clientes(nombre_cliente, telefono, direccion, tipo_cliente)
VALUES
('Mercado Mayorista Lima', '999888777', 'Lima - Perú', 'Mayorista');

INSERT INTO Trabajadores(nombre, apellido, telefono, cargo, sueldo)
VALUES
('Juan', 'Pérez', '987654321', 'Recolector', 1500);

-- CONSULTAS IMPORTANTES


-- Ver productos
SELECT * FROM Productos;

SELECT * FROM Trabajadores;

-- Ver ventas realizadas
SELECT * FROM Ventas;

-- Ver exportaciones
SELECT * FROM Exportaciones;

-- Ver pagos a trabajadores
SELECT * FROM Pagos;

-- Ver gastos del negocio
SELECT * FROM Gastos;