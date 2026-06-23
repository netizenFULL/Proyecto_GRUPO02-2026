USE bd_ferremax;

DROP PROCEDURE IF EXISTS add_column_if_missing;

DELIMITER $$
CREATE PROCEDURE add_column_if_missing(
	IN p_table_name VARCHAR(64),
	IN p_column_name VARCHAR(64),
	IN p_column_definition TEXT
)
BEGIN
	IF NOT EXISTS (
		SELECT 1
		FROM information_schema.COLUMNS
		WHERE TABLE_SCHEMA = DATABASE()
		  AND TABLE_NAME = p_table_name
		  AND COLUMN_NAME = p_column_name
	) THEN
		SET @sql = CONCAT('ALTER TABLE ', p_table_name, ' ADD COLUMN ', p_column_name, ' ', p_column_definition);
		PREPARE stmt FROM @sql;
		EXECUTE stmt;
		DEALLOCATE PREPARE stmt;
	END IF;
END$$
DELIMITER ;

CALL add_column_if_missing('clientes', 'tipo_documento', "VARCHAR(12) NULL DEFAULT 'DNI'");
CALL add_column_if_missing('clientes', 'numero_documento', 'VARCHAR(20) NULL');
CALL add_column_if_missing('clientes', 'razon_social', 'VARCHAR(160) NULL');
CALL add_column_if_missing('clientes', 'direccion_fiscal', 'VARCHAR(220) NULL');
CALL add_column_if_missing('clientes', 'email_facturacion', 'VARCHAR(120) NULL');
CALL add_column_if_missing('clientes', 'telefono_verificado', 'BOOLEAN NOT NULL DEFAULT FALSE');

CALL add_column_if_missing('usuarios', 'proveedor_auth', "VARCHAR(20) NOT NULL DEFAULT 'LOCAL'");
CALL add_column_if_missing('usuarios', 'google_id', 'VARCHAR(120) NULL');
CALL add_column_if_missing('usuarios', 'foto_perfil', 'VARCHAR(300) NULL');
CALL add_column_if_missing('usuarios', 'email_verificado', 'BOOLEAN NOT NULL DEFAULT FALSE');

DROP PROCEDURE IF EXISTS add_column_if_missing;

CREATE TABLE IF NOT EXISTS pedidos (
	id_pedido BIGINT AUTO_INCREMENT PRIMARY KEY,
	id_cliente BIGINT NULL,
	id_usuario BIGINT NULL,
	fecha_pedido DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
	estado VARCHAR(20) NOT NULL DEFAULT 'PENDIENTE',
	subtotal DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
	igv DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
	total DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
	direccion_entrega VARCHAR(220) NULL,
	observacion VARCHAR(250) NULL,
	CONSTRAINT fk_pedidos_cliente FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
	CONSTRAINT fk_pedidos_usuario FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS pedido_detalles (
	id_pedido_detalle BIGINT AUTO_INCREMENT PRIMARY KEY,
	id_pedido BIGINT NOT NULL,
	id_producto BIGINT NOT NULL,
	cantidad INT NOT NULL,
	precio_unitario DECIMAL(10, 2) NOT NULL,
	total_linea DECIMAL(10, 2) NOT NULL,
	CONSTRAINT fk_pedido_detalles_pedido FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido),
	CONSTRAINT fk_pedido_detalles_producto FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS pagos (
	id_pago BIGINT AUTO_INCREMENT PRIMARY KEY,
	id_pedido BIGINT NOT NULL,
	pasarela VARCHAR(30) NOT NULL,
	codigo_operacion VARCHAR(120) NULL,
	estado VARCHAR(20) NOT NULL DEFAULT 'PENDIENTE',
	moneda VARCHAR(3) NOT NULL DEFAULT 'PEN',
	monto DECIMAL(10, 2) NOT NULL,
	fecha_pago DATETIME NULL,
	respuesta_pasarela TEXT NULL,
	CONSTRAINT fk_pagos_pedido FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS comprobantes (
	id_comprobante BIGINT AUTO_INCREMENT PRIMARY KEY,
	id_pedido BIGINT NOT NULL,
	tipo VARCHAR(12) NOT NULL,
	serie VARCHAR(8) NOT NULL,
	correlativo INT NOT NULL,
	fecha_emision DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
	subtotal DECIMAL(10, 2) NOT NULL,
	igv DECIMAL(10, 2) NOT NULL,
	total DECIMAL(10, 2) NOT NULL,
	estado VARCHAR(20) NOT NULL DEFAULT 'EMITIDO',
	pdf_url VARCHAR(250) NULL,
	observacion VARCHAR(250) NULL,
	CONSTRAINT uk_comprobantes_serie_correlativo UNIQUE (tipo, serie, correlativo),
	CONSTRAINT fk_comprobantes_pedido FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

DROP PROCEDURE IF EXISTS add_index_if_missing;

DELIMITER $$
CREATE PROCEDURE add_index_if_missing(
	IN p_table_name VARCHAR(64),
	IN p_index_name VARCHAR(64),
	IN p_index_definition TEXT
)
BEGIN
	IF NOT EXISTS (
		SELECT 1
		FROM information_schema.STATISTICS
		WHERE TABLE_SCHEMA = DATABASE()
		  AND TABLE_NAME = p_table_name
		  AND INDEX_NAME = p_index_name
	) THEN
		SET @sql = CONCAT('CREATE INDEX ', p_index_name, ' ON ', p_table_name, ' ', p_index_definition);
		PREPARE stmt FROM @sql;
		EXECUTE stmt;
		DEALLOCATE PREPARE stmt;
	END IF;
END$$
DELIMITER ;

CALL add_index_if_missing('pedidos', 'idx_pedidos_estado_fecha', '(estado, fecha_pedido)');
CALL add_index_if_missing('pagos', 'idx_pagos_estado', '(estado)');
CALL add_index_if_missing('comprobantes', 'idx_comprobantes_fecha', '(fecha_emision)');

DROP PROCEDURE IF EXISTS add_index_if_missing;
