# Estandarización de Reportes de RRHH

Este repositorio contiene la solución al reto de procesamiento y transformación de datos para la visualización estandarizada de información personal de empleados.

## Estructura del Repositorio

El proyecto está organizado siguiendo el estándar de separación de responsabilidades del ciclo de vida de los datos:

* `01_ddl.sql`: Script de definición de datos. Contiene la creación de la base de datos `rrhh_agencia` y la estructura de la tabla `empleados`.
* `02_dml.sql`: Script de manipulación de datos. Contiene la limpieza e inserción de los registros iniciales de prueba.
* `03_dql.sql`: Script de consulta de datos. Contiene la sentencia SELECT con las transformaciones requeridas para el reporte.

## Funciones SQL Implementadas

Para cumplir con los requerimientos del reporte interno, la consulta principal hace uso de las siguientes funciones nativas de MySQL:

1. `CONCAT()`: Utilizada para unificar los campos de nombre y apellido en una sola cadena de texto (`nombre_completo`).
2. `LENGTH()`: Utilizada para calcular la longitud total en caracteres del nombre completo, incluyendo espacios (`longitud_nombre`).
3. `UPPER()`: Utilizada para estandarizar el nombre del empleado completamente a mayúsculas (`nombre_mayusculas`).
4. `SUBSTRING_INDEX()`: Utilizada para aislar y extraer únicamente el dominio del correo electrónico a partir del carácter delimitador `@` (`dominio_correo`).

## Instrucciones de Ejecución

Para reproducir el entorno y visualizar el reporte correctamente, ejecute los scripts en su gestor de base de datos MySQL en el siguiente orden estricto:

1. Ejecute `01_ddl.sql` para inicializar el contenedor y la tabla.
2. Ejecute `02_dml.sql` para poblar la base de datos con los registros.
3. Ejecute la consulta de `03_dql.sql` para generar la vista final transformada.