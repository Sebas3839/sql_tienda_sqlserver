# Base de datos de una tienda (SQL Server)
  
  La BD modela una tienda de electrónicos, la cual cubre los aspectos básicos de una tienda, tales como Cliente, Producto, Pedido y DetallePedido, y con unas consultas que resuelven los requerimientos administrativos básicos.

## Modelo de datos
![Diagrama entidad-relación](diagrama.png)

- *Tablas*
   - Cliente: guarda los datos como el IdCliente(PK), DNI, Nombres, ApellidoPaterno, ApellidoMaterno, Correo, FechaRegistro, Activo
   - Pedido: guarda los datos de cada pedido IdPedido(PK), IdCliente(FK), FechaPedido, Estado
   - Producto: guarda los datos de cada producto IdProducto(PK), Nombre, Descripcion, PrecioUnitario, Stock
   - DetallePedido: completa de manera detallada la información de cada pedido: IdProducto(PK, FK), IdPedido(PK, FK), Cantidad, PrecioUnitario

- *Relaciones*
   - Cliente a Pedido: Uno a muchos; un cliente puede tener muchos pedidos asignados.
   - Pedido a DetallePedido: Uno a muchos, cada pedido tiene uno o varios productos en los que detallamos la cantidad y el precio unitario.
   - Producto a DetallePedido: Uno a muchos, un producto puede aparecer en varios pedidos, pero solo una vez en cada pedido(cantidad indica las unidades). También puede no haber sido pedido nunca.
   - Pedido a Producto: Muchos a muchos, se resuelve y se relacionan en la tabla DetallePedido, cuya llave primaria compuesta es (IdPedido, IdProducto).

## Cómo ejecutarlo
   
   El programa a utilizar es SQL Server Management Studio 19, en el archivo se ejecuta en el siguiente orden:
   1. 01_tienda: crea, cierra otras conexiones, borra la base (si existe) y la vuelve a crear.
   2. 02_datos: inserta datos(ficticios) en la BD.
   3. 03_consultas: cada consulta está separada, donde cada una responde a una pregunta referente a la información de la BD, seleccionar la consulta con la pregunta a saber(comentario superior), y ejecutar.

## Decisiones de Diseño

   - **PK compuesta:** impide dos líneas del mismo producto en un pedido. Si el cliente quiere más unidades, se aumenta la cantidad.
   - **Precio guardado en el detalle:** porque a veces el precio de catálogo y de boleta es distinto, descuentos, promociones, etc. Y porque una actualización en el precio del catálogo no debe afectar a boletas pasadas.
   - **Total calculado:** no se guarda porque se puede obtener sumando cantidad × precio de cada línea. Si se guardara y alguien cambiara una cantidad, el total quedaría desactualizado y contradiría al detalle.
   - **Disponibilidad:** se trabajó sin esa columna, porque saber si hay unidades ya lo indica el stock. Si se quisiera marcar productos descontinuados, habría que agregarla.

## Preguntas de negocio
- ¿Cuánto vale cada pedido y de qué cliente es?: El pedido más alto es el N°2 de Montes García, Elmer Fabrizzio: S/5570.00
- ¿Cuánto ha gastado cada cliente?: Quien más ha gastado es Montes García, Elmer Fabrizzio: S/5570.00  .
- ¿Cuántas unidades se vendieron de cada producto?: El más vendido fue la Memoria RAM DDR4/DDR5 (16GB), con 3 unidades (no toma en cuenta pedidos cancelados).
- ¿Cuánto se facturó en total, sin contar los pedidos cancelados?: Se han facturado S/11520.00 en total (no toma en cuenta pedidos cancelados).
- ¿Qué líneas se vendieron con descuento sobre el precio de catálogo?: Una: en el pedido N.° 1, el Kit de Limpieza de Pantalla bajó de S/ 25.00 a S/ 20.00 (20 % de descuento).
- ¿Qué tamaño tiene cada pedido?: Grande desde S/5000.00, Mediano desde S/500.00 y Pequeño por debajo. Los pedidos N°2 y N°4 son grandes, el N°1 mediano y el N°5 pequeño (no toma en cuenta pedidos cancelados).
- ¿Cuántos pedidos hay de cada tamaño?: 2 grandes, 1 mediano y 1 pequeño (no toma en cuenta pedidos cancelados).
- ¿Cuánto se vendió cada mes?: El mejor mes fue junio, con S/5570.00; mayo tuvo S/5400.00 en 2 pedidos y agosto S/550.00 (no toma en cuenta pedidos cancelados).

## Limitaciones y mejoras futuras

  La base permite ingresar una línea de pedido de un producto sin stock y no actualiza el stock al vender o cancelar un pedido. Eso correspondería a una aplicación, a un procedimiento almacenado o a un trigger. Queda como mejora futura.

## Qué aprendí
  - A crear una BD desde cero, creación de tablas, inserción de datos.
  - Poder diferenciar el uso del INNER JOIN y el LEFT JOIN.
  - Aplicar de manera correcta las condiciones en una consulta, WHERE, ORDER BY, etc.
  - Razonar en la asignación de filas y relaciones entre tablas, funcional en la realidad.

## Autor
  La Rosa Rojas Sebastian Alonso