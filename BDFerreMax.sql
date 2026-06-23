DROP DATABASE IF EXISTS bd_ferremax;
CREATE DATABASE bd_ferremax;
USE bd_ferremax;

-- ==========================
-- SEGURIDAD
-- ==========================

CREATE TABLE roles(
    id_rol BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) UNIQUE NOT NULL,
    descripcion VARCHAR(255)
);

CREATE TABLE usuarios(
    id_usuario BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    activo BOOLEAN DEFAULT TRUE,
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE usuario_roles(
    id_usuario BIGINT,
    id_rol BIGINT,
    PRIMARY KEY(id_usuario,id_rol),
    FOREIGN KEY(id_usuario) REFERENCES usuarios(id_usuario),
    FOREIGN KEY(id_rol) REFERENCES roles(id_rol)
);

-- ==========================
-- CLIENTES
-- ==========================

CREATE TABLE clientes(
    id_cliente BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_usuario BIGINT UNIQUE,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100),
    dni VARCHAR(20),
    telefono VARCHAR(20),
    direccion VARCHAR(255),
    fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(id_usuario) REFERENCES usuarios(id_usuario)
);

-- ==========================
-- CATALOGO
-- ==========================

CREATE TABLE categorias(
    id_categoria BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(255),
    activo BOOLEAN DEFAULT TRUE
);

CREATE TABLE marcas(
    id_marca BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    activo BOOLEAN DEFAULT TRUE
);

CREATE TABLE productos(
    id_producto BIGINT AUTO_INCREMENT PRIMARY KEY,
    codigo VARCHAR(50) UNIQUE,
    nombre VARCHAR(150) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10,2) NOT NULL,
    stock_actual INT DEFAULT 0,
    stock_minimo INT DEFAULT 0,
    id_categoria BIGINT,
    id_marca BIGINT,
    activo BOOLEAN DEFAULT TRUE,

    FOREIGN KEY(id_categoria)
        REFERENCES categorias(id_categoria),

    FOREIGN KEY(id_marca)
        REFERENCES marcas(id_marca)
);

CREATE TABLE producto_imagenes(
    id_imagen BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_producto BIGINT,
    url_imagen VARCHAR(500),

    FOREIGN KEY(id_producto)
        REFERENCES productos(id_producto)
);

-- ==========================
-- FAVORITOS
-- ==========================

CREATE TABLE favoritos(
    id_cliente BIGINT,
    id_producto BIGINT,

    PRIMARY KEY(id_cliente,id_producto),

    FOREIGN KEY(id_cliente)
        REFERENCES clientes(id_cliente),

    FOREIGN KEY(id_producto)
        REFERENCES productos(id_producto)
);

-- ==========================
-- VALORACIONES
-- ==========================

CREATE TABLE valoraciones(
    id_valoracion BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_cliente BIGINT,
    id_producto BIGINT,
    estrellas INT,
    comentario TEXT,

    FOREIGN KEY(id_cliente)
        REFERENCES clientes(id_cliente),

    FOREIGN KEY(id_producto)
        REFERENCES productos(id_producto)
);

-- ==========================
-- PROVEEDORES
-- ==========================

CREATE TABLE proveedores(
    id_proveedor BIGINT AUTO_INCREMENT PRIMARY KEY,
    ruc VARCHAR(20),
    razon_social VARCHAR(150),
    telefono VARCHAR(20),
    correo VARCHAR(100),
    direccion VARCHAR(255)
);

-- ==========================
-- COMPRAS
-- ==========================

CREATE TABLE compras(
    id_compra BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_proveedor BIGINT,
    fecha_compra DATETIME DEFAULT CURRENT_TIMESTAMP,
    total DECIMAL(12,2),

    FOREIGN KEY(id_proveedor)
        REFERENCES proveedores(id_proveedor)
);

CREATE TABLE detalle_compras(
    id_detalle_compra BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_compra BIGINT,
    id_producto BIGINT,
    cantidad INT,
    costo_unitario DECIMAL(10,2),

    FOREIGN KEY(id_compra)
        REFERENCES compras(id_compra),

    FOREIGN KEY(id_producto)
        REFERENCES productos(id_producto)
);

-- ==========================
-- VENTAS
-- ==========================

CREATE TABLE ventas(
    id_venta BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_cliente BIGINT,
    id_usuario BIGINT,
    fecha_venta DATETIME DEFAULT CURRENT_TIMESTAMP,
    subtotal DECIMAL(12,2),
    igv DECIMAL(12,2),
    total DECIMAL(12,2),

    FOREIGN KEY(id_cliente)
        REFERENCES clientes(id_cliente),

    FOREIGN KEY(id_usuario)
        REFERENCES usuarios(id_usuario)
);

CREATE TABLE detalle_ventas(
    id_detalle_venta BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_venta BIGINT,
    id_producto BIGINT,
    cantidad INT,
    precio_unitario DECIMAL(10,2),

    FOREIGN KEY(id_venta)
        REFERENCES ventas(id_venta),

    FOREIGN KEY(id_producto)
        REFERENCES productos(id_producto)
);

-- ==========================
-- INVENTARIO
-- ==========================

CREATE TABLE movimientos_inventario(
    id_movimiento BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_producto BIGINT,
    tipo_movimiento VARCHAR(20),
    cantidad INT,
    observacion VARCHAR(255),
    fecha_movimiento DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY(id_producto)
        REFERENCES productos(id_producto)
);

-- ==========================
-- IA
-- ==========================

CREATE TABLE consultas_ia(
    id_consulta BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_cliente BIGINT,
    pregunta TEXT,
    respuesta LONGTEXT,
    fecha_consulta DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY(id_cliente)
        REFERENCES clientes(id_cliente)
);

-- ==========================
-- AUDITORIA
-- ==========================

CREATE TABLE auditoria(
    id_auditoria BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_usuario BIGINT,
    accion VARCHAR(255),
    entidad VARCHAR(100),
    fecha DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY(id_usuario)
        REFERENCES usuarios(id_usuario)
);

INSERT INTO roles(nombre,descripcion) VALUES
('ADMIN','Administrador del sistema'),
('VENDEDOR','Gestión de ventas'),
('ALMACENERO','Gestión de inventario'),
('CLIENTE','Cliente de la tienda');

INSERT INTO usuarios(username,email,password_hash)
VALUES
('admin','admin@ferremax.com','$2a$10$hashadmin'),
('jose','jose@email.com','$2a$10$hashjose'),
('maria','maria@email.com','$2a$10$hashmaria'),
('carlos','carlos@email.com','$2a$10$hashcarlos');

INSERT INTO usuario_roles VALUES
(1,1),
(2,4),
(3,4),
(4,4);

INSERT INTO clientes
(id_usuario,nombres,apellidos,dni,telefono,direccion)
VALUES
(2,'José','Ramirez','74256318','999111222','Lima'),
(3,'María','Lopez','74125896','999222333','Arequipa'),
(4,'Carlos','Mendoza','75896321','999333444','Trujillo');

INSERT INTO categorias(nombre,descripcion) VALUES
('Herramientas Manuales','Uso manual'),
('Herramientas Eléctricas','Equipos eléctricos'),
('Pinturas','Pinturas y accesorios'),
('Fontanería','Productos de agua');

INSERT INTO marcas(nombre) VALUES
('Truper'),
('Bosch'),
('DeWalt'),
('3M');

INSERT INTO productos
(codigo,nombre,descripcion,precio,stock_actual,stock_minimo,id_categoria,id_marca)
VALUES
('FER001','Martillo Truper','Martillo profesional',45.00,50,10,1,1),
('FER002','Taladro Bosch','Taladro percutor',350.00,20,5,2,2),
('FER003','Pintura Blanca','Galón pintura blanca',90.00,35,10,3,4),
('FER004','Llave Stillson','Llave para tubos',120.00,15,3,1,1);

INSERT INTO producto_imagenes(id_producto,url_imagen) VALUES
(1,'/img/products/martillo.svg'),
(2,'/img/products/taladro.svg'),
(3,'/img/products/pintura.svg'),
(4,'/img/products/llave.svg');

INSERT INTO proveedores
(ruc,razon_social,telefono,correo,direccion)
VALUES
('20111111111','Distribuidora Truper SAC','999444555','ventas@truper.pe','Lima'),
('20222222222','Bosch Perú SAC','999555666','contacto@bosch.pe','Lima');
