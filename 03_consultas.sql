USE PracticaDB;

--¿cuánto vale cada pedido y de qué cliente es?
SELECT dp.IdPedido, CONCAT(cl.ApellidoPaterno, ' ', cl.ApellidoMaterno, ', ', cl.Nombres) AS NombreCliente,
                    SUM(dp.Cantidad*dp.PrecioUnitario) AS Total
FROM DetallePedido dp
INNER JOIN Pedido pe ON dp.IdPedido = pe.IdPedido 
INNER JOIN Cliente cl ON pe.IdCliente = cl.IdCliente
GROUP BY dp.IdPedido, cl.ApellidoPaterno, cl.ApellidoMaterno, cl.Nombres
ORDER BY dp.IdPedido;

--¿Cuánto ha gastado cada cliente? 
SELECT 
     cl.IdCliente,
     CONCAT(cl.ApellidoPaterno, ' ', cl.ApellidoMaterno, ', ', cl.Nombres) AS NombreCliente,
	 ISNULL(SUM(dp.Cantidad*dp.PrecioUnitario), 0) AS MontoGastado
FROM Cliente cl
LEFT JOIN Pedido pe ON cl.IdCliente = pe.IdCliente AND pe.Estado <> 'Cancelado'
LEFT JOIN DetallePedido dp ON pe.IdPedido = dp.IdPedido 
GROUP BY cl.ApellidoPaterno, cl.ApellidoMaterno, cl.Nombres, cl.IdCliente
ORDER BY cl.IdCliente;

--¿Cuántas unidades se vendieron de cada producto?
SELECT pr.IdProducto, pr.Nombre, SUM(dp.Cantidad) AS UnidadesVendidas
FROM Producto pr
INNER JOIN DetallePedido dp ON pr.IdProducto = dp.IdProducto 
INNER JOIN Pedido pe ON dp.IdPedido = pe.IdPedido
WHERE pe.Estado <> 'Cancelado'
GROUP BY pr.Nombre, pr.IdProducto
ORDER BY pr.IdProducto;

--¿Cuánto se facturó en total, sin contar los pedidos cancelados?
SELECT SUM(dp.Cantidad*dp.PrecioUnitario) AS FacturaTotal
FROM Pedido pe
INNER JOIN DetallePedido dp ON pe.IdPedido = dp.IdPedido AND pe.Estado <> 'Cancelado';

--¿Qué líneas se vendieron con descuento sobre el precio de catálogo?
SELECT dp.IdPedido,
       dp.IdProducto,
	   pr.Nombre,
       pr.PrecioUnitario AS PrecioCatalogo,  
	   dp.PrecioUnitario AS PrecioDescuento,
	   CONCAT(ROUND(((pr.PrecioUnitario - dp.PrecioUnitario)/pr.PrecioUnitario)*100, 2), '%') AS PorcentajeDescuento
FROM Producto pr
INNER JOIN DetallePedido dp ON pr.IdProducto = dp.IdProducto
WHERE pr.PrecioUnitario > dp.PrecioUnitario
ORDER BY pr.IdProducto;