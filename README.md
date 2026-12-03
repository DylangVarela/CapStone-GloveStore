GloveStore - Proyecto Capstone de Análisis de Datos con PostgreSQL

1. Descripción del proyecto

GloveStore es un negocio ficticio dedicado a la venta online de guantes de arquero y accesorios deportivos.

El objetivo de este proyecto es realizar un análisis exploratorio de datos (EDA) utilizando PostgreSQL para comprender el comportamiento de los clientes, analizar las ventas y evaluar el rendimiento de los productos.

A través de consultas SQL se busca obtener información que permita tomar mejores decisiones comerciales, optimizar el inventario e identificar oportunidades de crecimiento.

2. Problema de negocio

La empresa necesita responder las siguientes preguntas:

¿Quiénes son los clientes que generan mayores ingresos?

¿Cómo evolucionan las ventas a lo largo de los meses?

¿Qué productos tienen menor demanda?

¿Qué productos generan mayores ingresos dentro de cada categoría?

¿Qué categoría comercial tiene mejor rendimiento?

El análisis permitirá identificar los productos más rentables, reconocer a los clientes más importantes y detectar oportunidades para mejorar las ventas.

3. Estructura de la base de datos

Se creó una base de datos llamada capstone_project, compuesta por cuatro tablas:

clientes: contiene información de los compradores.

productos: almacena los modelos de guantes, categorías, precios y stock.

pedidos: registra las compras realizadas y sus fechas.

detalle_pedidos: contiene los productos y cantidades correspondientes a cada pedido.

Las tablas se relacionan mediante claves primarias (PRIMARY KEY) y claves foráneas (FOREIGN KEY).

4. Limpieza y preparación de datos

Antes de realizar el análisis se identificaron valores nulos en columnas importantes.

Se encontraron:

Una fecha de pedido faltante.

Un precio unitario faltante.

Para solucionar estos problemas se utilizó la función COALESCE.

En el caso de las fechas, se utilizó la fecha de registro del pedido como alternativa.

En el caso de los precios, se utilizó el precio del catálogo de productos como referencia.

También se verificaron los tipos de datos:

DATE para las fechas de los pedidos.

TIMESTAMP para las fechas de registro.

NUMERIC(10,2) para los precios.

INTEGER para cantidades e identificadores.

5. Consultas realizadas

Se desarrollaron cinco consultas principales:

Top 5 clientes por gasto total: identifica a los compradores que generan mayores ingresos utilizando JOIN, GROUP BY y SUM.

Ventas totales por mes: analiza la evolución de los ingresos mediante DATE_TRUNC.

Los 3 productos menos vendidos: permite identificar productos con menor demanda utilizando LEFT JOIN y COALESCE.

Ranking de productos por categoría: utiliza RANK() y una CTE para ordenar los productos según los ingresos generados dentro de cada categoría.

Ventas por categoría: compara los ingresos, las unidades vendidas y los precios promedio de cada categoría.

Para los análisis comerciales se excluyeron los pedidos cancelados, ya que no representan ventas concretadas.

6. Principales hallazgos y conclusiones

A partir de los datos ficticios cargados se obtuvieron los siguientes resultados:

Clientes más importantes

Lucas Martinez fue el cliente que generó mayores ingresos, con un gasto total de $426.000.

En segundo lugar se encuentra Santiago Fernandez, con $384.000, seguido por Franco Lopez, con $330.000.

Esto demuestra que una parte importante de los ingresos proviene de clientes recurrentes, por lo que sería conveniente implementar promociones y beneficios para incentivar su fidelización.

Evolución mensual de las ventas

Marzo fue el mes con mayores ingresos, alcanzando $476.000.

Enero registró $424.000, febrero $368.000 y abril $325.000.

Estos resultados muestran diferencias en el comportamiento de las ventas durante el período analizado. La empresa podría estudiar qué promociones o acciones comerciales contribuyeron al mejor rendimiento de marzo.

Productos menos vendidos

El producto Pro Grip Carbon registró solamente 2 unidades vendidas.

Pro Grip Elite y Starter Flex registraron 4 unidades cada uno.

Esto permite identificar productos que podrían necesitar mayor promoción o una revisión de su estrategia comercial.

Rendimiento por categoría

La categoría Intermedio generó los mayores ingresos, con $650.000.

La categoría Profesional alcanzó $530.000, mientras que Principiante registró $413.000.

Esto indica que los productos de gama intermedia tienen un buen desempeño comercial y representan una oportunidad para fortalecer el stock y las campañas de venta.

7. Conclusión general

El análisis realizado permitió obtener información útil sobre el comportamiento comercial de GloveStore.

Se identificaron los clientes que generan mayores ingresos, los meses con mejor rendimiento y los productos con menor demanda.

Uno de los principales hallazgos fue que la categoría Intermedio lidera los ingresos, mientras que algunos productos profesionales presentan una demanda relativamente baja.

Como recomendación comercial, se propone fortalecer la disponibilidad de productos intermedios, desarrollar estrategias de fidelización para los clientes más importantes y realizar promociones específicas para los productos con menor rotación.

Este proyecto demuestra cómo PostgreSQL permite transformar datos de ventas en información útil para la toma de decisiones empresariales.

8. Tecnologías utilizadas

PostgreSQL.

DBeaver.

SQL.

GitHub.

9. Cómo ejecutar el proyecto

Instalar PostgreSQL y DBeaver.

Crear una base de datos llamada capstone_project.

Abrir el Query Tool de la base de datos.

Ejecutar primero el archivo estructura.sql para crear las tablas, insertar los datos y realizar la limpieza.

Ejecutar después el archivo analisis.sql para obtener los resultados de las consultas.

Importante: ejecutar los scripts sobre una base de datos nueva. El script de estructura contiene inserciones de datos de ejemplo y está pensado para ejecutarse una sola vez.

10. Autor

Dylan Gabriel Varela
