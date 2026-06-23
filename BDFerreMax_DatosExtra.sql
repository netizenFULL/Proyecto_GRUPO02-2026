USE bd_ferremax;

INSERT INTO categorias(nombre, descripcion, activo)
SELECT 'Construccion', 'Materiales para obra gruesa y acabados', TRUE
WHERE NOT EXISTS (SELECT 1 FROM categorias WHERE nombre = 'Construccion');
INSERT INTO categorias(nombre, descripcion, activo)
SELECT 'Electricidad', 'Cables, luminarias, llaves y proteccion electrica', TRUE
WHERE NOT EXISTS (SELECT 1 FROM categorias WHERE nombre = 'Electricidad');
INSERT INTO categorias(nombre, descripcion, activo)
SELECT 'Seguridad', 'EPP, cerraduras, candados y proteccion personal', TRUE
WHERE NOT EXISTS (SELECT 1 FROM categorias WHERE nombre = 'Seguridad');
INSERT INTO categorias(nombre, descripcion, activo)
SELECT 'Jardineria', 'Herramientas y accesorios para jardin', TRUE
WHERE NOT EXISTS (SELECT 1 FROM categorias WHERE nombre = 'Jardineria');
INSERT INTO categorias(nombre, descripcion, activo)
SELECT 'Adhesivos y Selladores', 'Pegamentos, siliconas, fraguas y selladores', TRUE
WHERE NOT EXISTS (SELECT 1 FROM categorias WHERE nombre = 'Adhesivos y Selladores');
INSERT INTO categorias(nombre, descripcion, activo)
SELECT 'Organizacion', 'Cajas, estantes y soluciones de almacenamiento', TRUE
WHERE NOT EXISTS (SELECT 1 FROM categorias WHERE nombre = 'Organizacion');
INSERT INTO categorias(nombre, descripcion, activo)
SELECT 'Automotriz', 'Herramientas y productos para mantenimiento vehicular', TRUE
WHERE NOT EXISTS (SELECT 1 FROM categorias WHERE nombre = 'Automotriz');
INSERT INTO categorias(nombre, descripcion, activo)
SELECT 'Limpieza', 'Equipos y accesorios de limpieza', TRUE
WHERE NOT EXISTS (SELECT 1 FROM categorias WHERE nombre = 'Limpieza');

INSERT INTO marcas(nombre, activo)
SELECT 'Stanley', TRUE WHERE NOT EXISTS (SELECT 1 FROM marcas WHERE nombre = 'Stanley');
INSERT INTO marcas(nombre, activo)
SELECT 'Black+Decker', TRUE WHERE NOT EXISTS (SELECT 1 FROM marcas WHERE nombre = 'Black+Decker');
INSERT INTO marcas(nombre, activo)
SELECT 'Makita', TRUE WHERE NOT EXISTS (SELECT 1 FROM marcas WHERE nombre = 'Makita');
INSERT INTO marcas(nombre, activo)
SELECT 'Sika', TRUE WHERE NOT EXISTS (SELECT 1 FROM marcas WHERE nombre = 'Sika');
INSERT INTO marcas(nombre, activo)
SELECT 'Vencedor', TRUE WHERE NOT EXISTS (SELECT 1 FROM marcas WHERE nombre = 'Vencedor');
INSERT INTO marcas(nombre, activo)
SELECT 'Pavco', TRUE WHERE NOT EXISTS (SELECT 1 FROM marcas WHERE nombre = 'Pavco');
INSERT INTO marcas(nombre, activo)
SELECT 'Philips', TRUE WHERE NOT EXISTS (SELECT 1 FROM marcas WHERE nombre = 'Philips');
INSERT INTO marcas(nombre, activo)
SELECT 'Indeco', TRUE WHERE NOT EXISTS (SELECT 1 FROM marcas WHERE nombre = 'Indeco');
INSERT INTO marcas(nombre, activo)
SELECT 'Yale', TRUE WHERE NOT EXISTS (SELECT 1 FROM marcas WHERE nombre = 'Yale');
INSERT INTO marcas(nombre, activo)
SELECT 'Norton', TRUE WHERE NOT EXISTS (SELECT 1 FROM marcas WHERE nombre = 'Norton');
INSERT INTO marcas(nombre, activo)
SELECT 'Tekno', TRUE WHERE NOT EXISTS (SELECT 1 FROM marcas WHERE nombre = 'Tekno');
INSERT INTO marcas(nombre, activo)
SELECT 'CPP', TRUE WHERE NOT EXISTS (SELECT 1 FROM marcas WHERE nombre = 'CPP');

INSERT INTO productos(codigo,nombre,descripcion,precio,stock_actual,stock_minimo,id_categoria,id_marca,activo) VALUES
('FER005','Cemento Sol Tipo I 42.5 kg','Bolsa de cemento para obras generales',32.90,120,25,(SELECT id_categoria FROM categorias WHERE nombre='Construccion' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='CPP' LIMIT 1),TRUE),
('FER006','Arena fina embolsada 40 kg','Arena lavada para tarrajeo y acabados',18.50,90,20,(SELECT id_categoria FROM categorias WHERE nombre='Construccion' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='CPP' LIMIT 1),TRUE),
('FER007','Pegamento para ceramico 25 kg','Adhesivo para mayolica y porcelanato',29.90,80,15,(SELECT id_categoria FROM categorias WHERE nombre='Adhesivos y Selladores' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Sika' LIMIT 1),TRUE),
('FER008','Fragua blanca 1 kg','Fragua para juntas de ceramico',12.90,70,12,(SELECT id_categoria FROM categorias WHERE nombre='Adhesivos y Selladores' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Sika' LIMIT 1),TRUE),
('FER009','Silicona transparente 280 ml','Sellador multiuso para banos y cocina',16.90,95,20,(SELECT id_categoria FROM categorias WHERE nombre='Adhesivos y Selladores' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Tekno' LIMIT 1),TRUE),
('FER010','Espuma expansiva 500 ml','Espuma para sellado y aislamiento',24.90,45,8,(SELECT id_categoria FROM categorias WHERE nombre='Adhesivos y Selladores' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Sika' LIMIT 1),TRUE),
('FER011','Wincha Stanley 5 m','Cinta metrica resistente con freno',24.90,60,10,(SELECT id_categoria FROM categorias WHERE nombre='Herramientas Manuales' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Stanley' LIMIT 1),TRUE),
('FER012','Destornillador plano 6 pulgadas','Mango antideslizante para trabajo diario',9.90,110,25,(SELECT id_categoria FROM categorias WHERE nombre='Herramientas Manuales' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Stanley' LIMIT 1),TRUE),
('FER013','Destornillador estrella 6 pulgadas','Punta magnetica y mango ergonomico',10.90,105,25,(SELECT id_categoria FROM categorias WHERE nombre='Herramientas Manuales' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Stanley' LIMIT 1),TRUE),
('FER014','Alicate universal 8 pulgadas','Alicate de corte y sujecion para electricista',28.90,55,10,(SELECT id_categoria FROM categorias WHERE nombre='Herramientas Manuales' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Truper' LIMIT 1),TRUE),
('FER015','Llave francesa 10 pulgadas','Llave ajustable cromada',39.90,42,8,(SELECT id_categoria FROM categorias WHERE nombre='Herramientas Manuales' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Truper' LIMIT 1),TRUE),
('FER016','Serrucho profesional 20 pulgadas','Hoja templada para madera',34.90,38,8,(SELECT id_categoria FROM categorias WHERE nombre='Herramientas Manuales' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Stanley' LIMIT 1),TRUE),
('FER017','Nivel de aluminio 24 pulgadas','Nivel para instalacion y construccion',36.90,30,6,(SELECT id_categoria FROM categorias WHERE nombre='Herramientas Manuales' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Stanley' LIMIT 1),TRUE),
('FER018','Set de brocas concreto 5 piezas','Brocas para concreto y ladrillo',27.90,65,12,(SELECT id_categoria FROM categorias WHERE nombre='Herramientas Eléctricas' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Bosch' LIMIT 1),TRUE),
('FER019','Taladro inalambrico 12V','Taladro compacto con bateria recargable',289.90,22,5,(SELECT id_categoria FROM categorias WHERE nombre='Herramientas Eléctricas' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Black+Decker' LIMIT 1),TRUE),
('FER020','Esmeril angular 4 1/2 pulgadas','Equipo para corte y desbaste',199.90,18,4,(SELECT id_categoria FROM categorias WHERE nombre='Herramientas Eléctricas' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Makita' LIMIT 1),TRUE),
('FER021','Sierra caladora 450W','Corte curvo y recto en madera',179.90,16,4,(SELECT id_categoria FROM categorias WHERE nombre='Herramientas Eléctricas' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Black+Decker' LIMIT 1),TRUE),
('FER022','Lijadora orbital 200W','Lijado fino para madera y pared',149.90,19,4,(SELECT id_categoria FROM categorias WHERE nombre='Herramientas Eléctricas' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Makita' LIMIT 1),TRUE),
('FER023','Disco diamantado 4 1/2','Disco para corte de ceramico',18.90,85,20,(SELECT id_categoria FROM categorias WHERE nombre='Herramientas Eléctricas' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Norton' LIMIT 1),TRUE),
('FER024','Disco de corte metal 4 1/2','Disco abrasivo para metal',5.90,150,30,(SELECT id_categoria FROM categorias WHERE nombre='Herramientas Eléctricas' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Norton' LIMIT 1),TRUE),
('FER025','Pintura latex blanco 1 galon','Pintura lavable para interiores',75.90,60,12,(SELECT id_categoria FROM categorias WHERE nombre='Pinturas' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Vencedor' LIMIT 1),TRUE),
('FER026','Pintura latex marfil 1 galon','Acabado mate para interiores',78.90,50,10,(SELECT id_categoria FROM categorias WHERE nombre='Pinturas' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Vencedor' LIMIT 1),TRUE),
('FER027','Esmalte sintetico negro 1/4 galon','Esmalte para metal y madera',27.90,40,8,(SELECT id_categoria FROM categorias WHERE nombre='Pinturas' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='CPP' LIMIT 1),TRUE),
('FER028','Base imprimante 1 galon','Sellador para pared antes de pintar',49.90,45,9,(SELECT id_categoria FROM categorias WHERE nombre='Pinturas' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Tekno' LIMIT 1),TRUE),
('FER029','Rodillo antigota 9 pulgadas','Rodillo para pintura de pared',19.90,80,20,(SELECT id_categoria FROM categorias WHERE nombre='Pinturas' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='3M' LIMIT 1),TRUE),
('FER030','Brocha 2 pulgadas','Brocha para bordes y acabados',8.90,120,30,(SELECT id_categoria FROM categorias WHERE nombre='Pinturas' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='3M' LIMIT 1),TRUE),
('FER031','Cinta masking 24 mm','Cinta para proteger bordes al pintar',7.90,140,30,(SELECT id_categoria FROM categorias WHERE nombre='Pinturas' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='3M' LIMIT 1),TRUE),
('FER032','Tubo PVC agua 1/2 pulgada','Tubo para instalaciones sanitarias',11.90,130,30,(SELECT id_categoria FROM categorias WHERE nombre='Fontanería' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Pavco' LIMIT 1),TRUE),
('FER033','Tubo PVC desague 2 pulgadas','Tubo sanitario para desague',18.90,95,20,(SELECT id_categoria FROM categorias WHERE nombre='Fontanería' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Pavco' LIMIT 1),TRUE),
('FER034','Codo PVC 1/2 pulgada','Accesorio para cambio de direccion',2.50,200,50,(SELECT id_categoria FROM categorias WHERE nombre='Fontanería' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Pavco' LIMIT 1),TRUE),
('FER035','Tee PVC 1/2 pulgada','Conexion triple para agua',3.20,180,40,(SELECT id_categoria FROM categorias WHERE nombre='Fontanería' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Pavco' LIMIT 1),TRUE),
('FER036','Llave de paso 1/2 pulgada','Valvula para control de agua',21.90,65,12,(SELECT id_categoria FROM categorias WHERE nombre='Fontanería' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Truper' LIMIT 1),TRUE),
('FER037','Mezcladora lavatorio','Griferia cromada para bano',119.90,24,5,(SELECT id_categoria FROM categorias WHERE nombre='Fontanería' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Pavco' LIMIT 1),TRUE),
('FER038','Ducha electrica 5500W','Ducha con selector de temperatura',89.90,28,6,(SELECT id_categoria FROM categorias WHERE nombre='Electricidad' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Philips' LIMIT 1),TRUE),
('FER039','Cable THW 12 AWG rojo','Cable electrico por metro',3.90,300,80,(SELECT id_categoria FROM categorias WHERE nombre='Electricidad' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Indeco' LIMIT 1),TRUE),
('FER040','Cable THW 14 AWG negro','Cable electrico flexible por metro',2.90,350,80,(SELECT id_categoria FROM categorias WHERE nombre='Electricidad' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Indeco' LIMIT 1),TRUE),
('FER041','Interruptor simple blanco','Llave de luz para pared',8.90,110,25,(SELECT id_categoria FROM categorias WHERE nombre='Electricidad' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Philips' LIMIT 1),TRUE),
('FER042','Tomacorriente doble blanco','Toma empotrable para pared',11.90,100,25,(SELECT id_categoria FROM categorias WHERE nombre='Electricidad' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Philips' LIMIT 1),TRUE),
('FER043','Foco LED 12W luz fria','Foco ahorrador para hogar',9.90,160,40,(SELECT id_categoria FROM categorias WHERE nombre='Electricidad' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Philips' LIMIT 1),TRUE),
('FER044','Extension electrica 5 m','Extension con multiple toma',34.90,55,10,(SELECT id_categoria FROM categorias WHERE nombre='Electricidad' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Indeco' LIMIT 1),TRUE),
('FER045','Casco de seguridad blanco','Proteccion para obra',24.90,70,15,(SELECT id_categoria FROM categorias WHERE nombre='Seguridad' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='3M' LIMIT 1),TRUE),
('FER046','Guantes de cuero reforzado','Guantes para trabajo pesado',18.90,90,20,(SELECT id_categoria FROM categorias WHERE nombre='Seguridad' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='3M' LIMIT 1),TRUE),
('FER047','Lentes de seguridad transparentes','Proteccion visual para taller',12.90,120,30,(SELECT id_categoria FROM categorias WHERE nombre='Seguridad' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='3M' LIMIT 1),TRUE),
('FER048','Respirador contra polvo','Mascarilla reutilizable para obra',39.90,60,15,(SELECT id_categoria FROM categorias WHERE nombre='Seguridad' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='3M' LIMIT 1),TRUE),
('FER049','Candado Yale 50 mm','Candado de seguridad para puerta',34.90,65,12,(SELECT id_categoria FROM categorias WHERE nombre='Seguridad' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Yale' LIMIT 1),TRUE),
('FER050','Cerradura pomo dormitorio','Cerradura de pomo con llave',49.90,38,8,(SELECT id_categoria FROM categorias WHERE nombre='Seguridad' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Yale' LIMIT 1),TRUE),
('FER051','Manguera jardin 15 m','Manguera flexible con conectores',44.90,35,7,(SELECT id_categoria FROM categorias WHERE nombre='Jardineria' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Truper' LIMIT 1),TRUE),
('FER052','Tijera podadora 8 pulgadas','Podadora manual para jardin',32.90,45,8,(SELECT id_categoria FROM categorias WHERE nombre='Jardineria' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Truper' LIMIT 1),TRUE),
('FER053','Pala punta huevo','Pala metalica con mango de madera',42.90,32,6,(SELECT id_categoria FROM categorias WHERE nombre='Jardineria' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Truper' LIMIT 1),TRUE),
('FER054','Rastrillo metalico 14 dientes','Rastrillo para limpieza de jardin',29.90,28,6,(SELECT id_categoria FROM categorias WHERE nombre='Jardineria' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Truper' LIMIT 1),TRUE),
('FER055','Pulverizador manual 2 L','Pulverizador para plantas y limpieza',24.90,40,8,(SELECT id_categoria FROM categorias WHERE nombre='Jardineria' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Truper' LIMIT 1),TRUE),
('FER056','Caja organizadora 30 L','Caja plastica con tapa',35.90,60,12,(SELECT id_categoria FROM categorias WHERE nombre='Organizacion' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Truper' LIMIT 1),TRUE),
('FER057','Estante metalico 5 niveles','Estanteria para almacen y cochera',189.90,18,4,(SELECT id_categoria FROM categorias WHERE nombre='Organizacion' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Stanley' LIMIT 1),TRUE),
('FER058','Maletin portaherramientas 16 pulgadas','Caja resistente para herramientas',59.90,34,7,(SELECT id_categoria FROM categorias WHERE nombre='Organizacion' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Stanley' LIMIT 1),TRUE),
('FER059','Organizador de tornillos','Caja con divisiones transparentes',22.90,50,10,(SELECT id_categoria FROM categorias WHERE nombre='Organizacion' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Truper' LIMIT 1),TRUE),
('FER060','Gata hidraulica 2 toneladas','Gata para mantenimiento vehicular',139.90,14,3,(SELECT id_categoria FROM categorias WHERE nombre='Automotriz' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Stanley' LIMIT 1),TRUE),
('FER061','Juego de dados 40 piezas','Kit de dados y rachet para mecanica',119.90,22,5,(SELECT id_categoria FROM categorias WHERE nombre='Automotriz' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Stanley' LIMIT 1),TRUE),
('FER062','Aceite multiuso 120 ml','Lubricante para bisagras y herramientas',10.90,85,20,(SELECT id_categoria FROM categorias WHERE nombre='Automotriz' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Tekno' LIMIT 1),TRUE),
('FER063','Cargador de bateria 12V','Cargador compacto para auto',159.90,12,3,(SELECT id_categoria FROM categorias WHERE nombre='Automotriz' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Black+Decker' LIMIT 1),TRUE),
('FER064','Hidrolavadora compacta 1400W','Equipo de lavado a presion',329.90,10,2,(SELECT id_categoria FROM categorias WHERE nombre='Limpieza' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Black+Decker' LIMIT 1),TRUE),
('FER065','Escoba industrial','Escoba de cerdas duras',19.90,70,15,(SELECT id_categoria FROM categorias WHERE nombre='Limpieza' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Truper' LIMIT 1),TRUE),
('FER066','Recogedor metalico','Recogedor resistente para taller',16.90,65,12,(SELECT id_categoria FROM categorias WHERE nombre='Limpieza' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Truper' LIMIT 1),TRUE),
('FER067','Baldes plastico 20 L','Balde reforzado para obra y limpieza',14.90,90,20,(SELECT id_categoria FROM categorias WHERE nombre='Limpieza' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='CPP' LIMIT 1),TRUE),
('FER068','Escalera aluminio 6 pasos','Escalera plegable para hogar',219.90,16,4,(SELECT id_categoria FROM categorias WHERE nombre='Herramientas Manuales' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Stanley' LIMIT 1),TRUE),
('FER069','Carretilla reforzada 80 L','Carretilla para obra y jardin',249.90,12,3,(SELECT id_categoria FROM categorias WHERE nombre='Construccion' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Truper' LIMIT 1),TRUE),
('FER070','Malla raschel verde 80%','Malla sombra por metro',8.90,180,40,(SELECT id_categoria FROM categorias WHERE nombre='Jardineria' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='CPP' LIMIT 1),TRUE),
('FER071','Tarugo plastico 6 mm bolsa','Bolsa de tarugos para pared',6.90,160,35,(SELECT id_categoria FROM categorias WHERE nombre='Herramientas Manuales' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Truper' LIMIT 1),TRUE),
('FER072','Tornillo drywall 1 pulgada caja','Caja de tornillos para drywall',18.90,75,15,(SELECT id_categoria FROM categorias WHERE nombre='Construccion' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Truper' LIMIT 1),TRUE),
('FER073','Plancha drywall 1/2 pulgada','Plancha para tabiqueria interior',39.90,44,8,(SELECT id_categoria FROM categorias WHERE nombre='Construccion' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='CPP' LIMIT 1),TRUE),
('FER074','Canaleta electrica 20x10 mm','Canaleta adhesiva para cables',9.90,120,25,(SELECT id_categoria FROM categorias WHERE nombre='Electricidad' LIMIT 1),(SELECT id_marca FROM marcas WHERE nombre='Indeco' LIMIT 1),TRUE)
ON DUPLICATE KEY UPDATE
nombre=VALUES(nombre), descripcion=VALUES(descripcion), precio=VALUES(precio), stock_actual=VALUES(stock_actual), stock_minimo=VALUES(stock_minimo), id_categoria=VALUES(id_categoria), id_marca=VALUES(id_marca), activo=TRUE;

INSERT INTO producto_imagenes(id_producto,url_imagen)
SELECT p.id_producto,
CASE
	WHEN c.nombre IN ('Pinturas','Adhesivos y Selladores') THEN 'https://images.unsplash.com/photo-1562259949-e8e7689d7828?auto=format&fit=crop&w=900&q=80'
	WHEN c.nombre IN ('Herramientas Manuales','Herramientas Eléctricas','Automotriz') THEN 'https://images.unsplash.com/photo-1581092918056-0c4c3acd3789?auto=format&fit=crop&w=900&q=80'
	WHEN c.nombre IN ('Construccion','Organizacion') THEN 'https://images.unsplash.com/photo-1504307651254-35680f356dfd?auto=format&fit=crop&w=900&q=80'
	WHEN c.nombre IN ('Electricidad','Seguridad') THEN 'https://images.unsplash.com/photo-1581092160562-40aa08e78837?auto=format&fit=crop&w=900&q=80'
	ELSE 'https://images.unsplash.com/photo-1581244277943-fe4a9c777189?auto=format&fit=crop&w=900&q=80'
END
FROM productos p
LEFT JOIN categorias c ON c.id_categoria = p.id_categoria
WHERE p.codigo BETWEEN 'FER005' AND 'FER074'
AND NOT EXISTS (SELECT 1 FROM producto_imagenes pi WHERE pi.id_producto = p.id_producto);
