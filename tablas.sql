-- CREAR TABLAS --

-- Tabla de usuarios
CREATE TABLE usuario (
    id_usuario SERIAL PRIMARY KEY,
    nombre TEXT NOT NULL,
    email TEXT UNIQUE,
    creado_en TIMESTAMP DEFAULT NOW()
);

-- Tabla de productos
CREATE TABLE producto (
    id_producto SERIAL PRIMARY KEY,
    nombre TEXT NOT NULL,
    precio NUMERIC(10,2) NOT NULL,
    activo BOOLEAN DEFAULT TRUE
);

-- Tabla de inventario
CREATE TABLE inventario (
    id_producto INT PRIMARY KEY,
    stock INT CHECK (stock >= 0),
    CONSTRAINT fk_inventario_producto
        FOREIGN KEY (id_producto)REFERENCES producto(id_producto)
        ON DELETE CASCADE
);

-- Tabla de ordenes de compra
CREATE TABLE orden_compra (
    id_orden SERIAL PRIMARY KEY,
    id_usuario INT NOT NULL,
    fecha DATE NOT NULL,
    total NUMERIC(12,2),
    CONSTRAINT fk_orden_usuario
        FOREIGN KEY (id_usuario)REFERENCES usuario(id_usuario)
        ON DELETE RESTRICT
);

-- Tabla de items en la orden de compra
CREATE TABLE orden_item (
    id_item SERIAL PRIMARY KEY,
    id_orden INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT CHECK (cantidad > 0),
    precio_unitario NUMERIC(10,2),
    CONSTRAINT fk_item_orden
        FOREIGN KEY (id_orden)REFERENCES orden_compra(id_orden)
        ON DELETE CASCADE,
    CONSTRAINT fk_item_producto
        FOREIGN KEY (id_producto)REFERENCES producto(id_producto),
    CONSTRAINT uq_orden_producto UNIQUE (id_orden, id_producto)
);