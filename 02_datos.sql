USE PracticaDB;

INSERT INTO Cliente (Dni, Nombres, ApellidoPaterno, ApellidoMaterno, correo, FechaRegistro, Activo)
            VALUES  ('11112222', 'Luis Fabian', 'Alcantara', 'Ruiz', 'cliente1@example.com', '2026-01-07', 1),
			        ('33334444', 'Elmer Fabrizzio', 'Montes', 'Garcia', 'cliente2@example.com', '2026-02-23', 1),
					('55556666', 'Ricardo Rodrigo', 'Urbano', 'Lopez', 'cliente3@example.com', '2026-03-14', 1),
					('77778888', 'Marcos William', 'Quispe', 'Ramos', 'cliente4@example.com', '2026-04-04', 1),
					('99990000', 'Sebastian Alonso', 'La Rosa', 'Rojas', 'cliente5@example.com', '2025-11-25', 1),
					('00001111', 'Ana Miriam', 'Rojas', 'Medina', null, '2025-08-05', 0);

--SELECT * FROM Cliente;

INSERT INTO Producto (Nombre, Descripcion, PrecioUnitario, Stock) 
            VALUES   ('Memoria USB 3.2 (128GB)', 'Pendrive compacto de alta velocidad de transferencia con conector Tipo-A', 70.00, 4),
			         ('Kit de Limpieza de Pantalla', 'Spray liquido sin alcohol y trapo de microfibra antiestatico', 25.00, 10),
					 ('Cooler', 'Soporte inclinado con 5 ventiladores silenciosos alimentados por USB', 85.00, 0),
					 ('Fuente de Poder Certificada(650W-750W)', 'Fuente ATX con certificacion 80 plus Bronze', 380.00, 2),
					 ('Laptop Gamer (Gama media)', 'Procesador Core i7 serie HX o Ryzen 7, 16 GB RAM, GPU dedicada RTX 4050/5050', 5000.00, 3),
					 ('Monitor Gamer 27" 144Hz+', 'Panel IPS de alta tasa de refresco y 1 ms de tiempo de respuesta', 800.00, 1),
					 ('WebCam Full HD 1080p', 'Camara USB con microfono integrado', 150.00, 6),
					 ('Memoria RAM DDR4/DDR5 (16GB)', 'Modulo de Expansion SODIMM', 250.00, 8);

--SELECT * FROM Producto;

INSERT INTO Pedido (IdCliente, FechaPedido, Estado)
            VALUES  (1, '2026-08-27', DEFAULT),
			        (2, '2026-06-18', 'Entregado'),
					(3, '2026-11-23', 'Cancelado'),
					(4, '2026-05-16', 'Pagado'),
					(4, '2026-05-30', 'Pagado');

--SELECT * FROM Pedido;

INSERT INTO DetallePedido (IdPedido, IdProducto, Cantidad, PrecioUnitario)
                          --PEDIDO 1
            VALUES        (1, 2, 1, 20.00), --PRECIO DE KIT CON DESCUENTO
			              (1, 4, 1, 380.00),
						  (1, 7, 1, 150.00),
						  --PEDIDO 2
                          (2, 5, 1, 5000.00),
						  (2, 8, 2, 250.00),
						  (2, 1, 1, 70.00),
						  --PEDIDO 3
						  (3, 3, 1, 85.00),
						  (3, 6, 1, 800.00),
						  (3, 7, 1, 150.00),
						  --PEDIDO 4
						  (4, 5, 1, 5000.00),
						  --PEDIDO 5
						  (5, 8, 1, 250.00),
						  (5, 7, 1, 150.00);

--SELECT * FROM DetallePedido;