---
title: 'Archivos y bases de datos'
description: 'Guardar y leer datos en CSV y Excel, y crear, consultar y modificar bases de datos SQLite desde R.'
course: r
order: 7
---

# Archivos y bases de datos

Todo lo que hemos hecho hasta ahora vive en la memoria de R: si cierras RStudio, los objetos desaparecen. Para conservar un dataframe, compartirlo o leerlo desde otro programa hay que **guardarlo en disco**. Esta lección trabaja con tres destinos habituales: archivos CSV, archivos Excel y bases de datos SQLite.

![Esquema de un dataframe que se guarda y se lee desde un CSV, un archivo Excel y una base de datos SQLite](/images/persistencia-datos.svg)

## Guardar y leer CSV

Un archivo **CSV** —_comma-separated values_, valores separados por comas— es un archivo de texto con una fila por registro y las columnas separadas por un carácter. Es sencillo, ligero y se puede abrir con cualquier editor o hoja de cálculo.

`write.csv()` guarda un objeto; `read.csv()` lo vuelve a leer. Empezamos con una matriz de 4 × 4:

```r
matriz = matrix(1:16, nrow = 4)
matriz
```

```text
     [,1] [,2] [,3] [,4]
[1,]    1    5    9   13
[2,]    2    6   10   14
[3,]    3    7   11   15
[4,]    4    8   12   16
```

```r
write.csv(matriz, 'matriz.csv')
```

En el directorio de trabajo aparece `matriz.csv`. La primera columna contiene los nombres de fila de la matriz; el resto, los valores. Al leerlo con `read.csv()` se convierte en un dataframe:

```r
datos = read.csv('matriz.csv')
datos
```

```text
  X V1 V2 V3 V4
1 1  1  5  9 13
2 2  2  6 10 14
3 3  3  7 11 15
4 4  4  8 12 16
```

La columna `X` es el nombre de fila que se guardó. Si no la necesitas, elimínala asignándole `NULL`:

```r
datos$X = NULL
datos
```

```text
  V1 V2 V3 V4
1  1  5  9 13
2  2  6 10 14
3  3  7 11 15
4  4  8 12 16
```

Ahora puedes operar con las columnas como en cualquier dataframe. Por ejemplo, una columna con la suma de cada fila:

```r
datos$suma = rowSums(datos)
datos
```

```text
  V1 V2 V3 V4 suma
1  1  5  9 13   28
2  2  6 10 14   32
3  3  7 11 15   36
4  4  8 12 16   40
```

Para guardar de nuevo el resultado sin la columna de índices se usa `row.names = FALSE`:

```r
write.csv(datos, 'matriz_con_suma.csv', row.names = FALSE)
```

> **Consejo:** después de leer un CSV, ejecuta `str()`. Así compruebas que los números se han leído como números y no como texto, y que las columnas tienen los nombres esperados.

> **Advertencia:** en algunos países el CSV usa punto y coma como separador y coma decimal. En ese caso, `read.csv2()` y `write.csv2()` aplican esa convención. Si el archivo viene de otro programa, revisa el separador antes de leerlo.

## Leer y escribir Excel

Los archivos Excel son habituales en el trabajo diario. R no los lee con sus funciones base: necesita paquetes. `readxl` lee archivos `.xls` y `.xlsx`; `xlsx` permite escribir.

```r
install.packages('readxl')
install.packages('xlsx')

library(readxl)
library(xlsx)
```

`excel_sheets()` devuelve los nombres de las hojas del libro. El ejemplo supone que `poblacion.xls` está en el directorio de trabajo; sustitúyelo por tu propio archivo:

```r
excel_sheets('poblacion.xls')
```

```text
[1] "Hoja 1"
```

`read_excel()` lee una hoja concreta y devuelve un dataframe:

```r
datos = read_excel('poblacion.xls', sheet = 'Hoja 1')
str(datos)
```

```text
tibble [6 × 6] (S3: tbl_df/tbl/data.frame)
 $ Continente         : chr [1:6] "África" "América" ...
 $ Densidad           : num [1:6] 45 25 ...
 $ Superficie         : num [1:6] 30370000 42549000 ...
 $ Población          : num [1:6] 1.4e+09 1.0e+09 ...
 $ País más poblado   : chr [1:6] "Nigeria" "Brasil" ...
 $ Ciudad más poblada : chr [1:6] "Lagos" "São Paulo" ...
```

Como es un dataframe, puedes acceder a sus columnas con `$` y aplicar las funciones que ya conoces.

Para leer **todas** las hojas de un libro se combinan `excel_sheets()` y `lapply()`. El resultado es una lista con un dataframe por hoja:

```r
hojas = excel_sheets('poblacion.xls')

excel = lapply(hojas, function(hoja) {
  read_excel('poblacion.xls', sheet = hoja)
})

datos = excel[[1]]
```

Para escribir un dataframe en Excel se usa `write.xlsx()`. Conviene añadir una columna con el nombre de cada fila y escribir con `row.names = FALSE` para que no aparezca una columna extra de índices:

```r
datos_coches = head(mtcars)
datos_coches = cbind(modelo = rownames(datos_coches), datos_coches)
write.xlsx(datos_coches, 'coches.xlsx', sheetName = 'coches', row.names = FALSE)
```

> **Advertencia:** `write.xlsx()` guarda los nombres de fila como primera columna si no indicas `row.names = FALSE`. Al releer el archivo, esa columna aparece como una variable más.

> **Consejo:** `readxl` no necesita Java y suele ser la opción más cómoda para leer. Para escribir, el paquete `writexl` es una alternativa ligera a `xlsx` si este da problemas de instalación: `writexl::write_xlsx(datos_coches, 'coches.xlsx')`.

> **Advertencia:** `read_excel()` adivina el tipo de cada columna a partir de las primeras filas. Si una columna mezcla números y texto, puede leerla como carácter. Revisa `str()` y, si hace falta, indica los tipos con `col_types`.

## Bases de datos SQLite

Una **base de datos** organiza la información en tablas relacionadas y permite consultarla con un lenguaje llamado **SQL**. **SQLite** es una base de datos ligera que se guarda en un único archivo, sin instalar un servidor. Es ideal para aprender y para proyectos pequeños.

R se conecta a SQLite con el paquete `RSQLite`:

```r
install.packages('RSQLite')
library(RSQLite)
```

El primer paso es abrir una conexión. Si el archivo no existe, se crea:

```r
con = dbConnect(SQLite(), 'basededatos.db')
dbIsValid(con)
```

```text
[1] TRUE
```

`con` es el objeto de conexión que se pasa a todas las operaciones. `dbIsValid()` comprueba que sigue abierta.

### Crear una tabla desde un dataframe

`dbWriteTable()` guarda un dataframe como tabla:

```r
dbWriteTable(con, 'coches', mtcars)
dbListTables(con)
```

```text
[1] "coches"
```

`dbListTables()` muestra las tablas disponibles. `dbReadTable()` recupera una tabla completa:

```r
datos = dbReadTable(con, 'coches')
head(datos)
```

```text
  mpg cyl disp  hp drat    wt  qsec vs am gear carb
1 21.0   6  160 110 3.90 2.620 16.46  0  1    4    4
2 21.0   6  160 110 3.90 2.875 17.02  0  1    4    4
3 22.8   4  108  93 3.85 2.320 18.61  1  1    4    1
4 21.4   6  258 110 3.08 3.215 19.44  1  0    3    1
5 18.7   8  360 175 3.15 3.440 17.02  0  0    3    2
6 18.1   6  225 105 2.76 3.460 20.22  1  0    3    1
```

`dbWriteTable()` no guarda los nombres de fila del dataframe original, por eso la tabla recuperada numera las filas del 1 al 6. Si la tabla ya existe, la llamada da error; añade `overwrite = TRUE` para reemplazarla.

### Consultar con SQL

`dbSendQuery()` envía una consulta y devuelve un resultado pendiente. `dbFetch()` lo trae a R y `dbClearResult()` libera la memoria:

```r
resultado = dbSendQuery(con, 'SELECT * FROM coches WHERE cyl = 8')
datos = dbFetch(resultado)
nrow(datos)
dbClearResult(resultado)
```

```text
[1] 14
```

`dbGetQuery()` hace las tres operaciones en una sola llamada cuando la consulta es pequeña:

```r
dbGetQuery(con, 'SELECT COUNT(*) AS total FROM coches WHERE cyl = 8')
```

```text
  total
1    14
```

Para modificar datos —insertar, actualizar o borrar— se usa `dbExecute()`, que no devuelve filas sino el número de filas afectadas:

```r
dbExecute(con, 'UPDATE coches SET mpg = mpg + 1 WHERE cyl = 8')
```

```text
[1] 14
```

Las palabras clave de SQL que usaremos son:

| Palabra           | Para qué sirve                |
| ----------------- | ----------------------------- |
| `SELECT`          | Elegir columnas               |
| `FROM`            | Indicar la tabla              |
| `WHERE`           | Filtrar filas                 |
| `ORDER BY`        | Ordenar resultados            |
| `LIMIT`           | Limitar el número de filas    |
| `COUNT(*)`        | Contar filas                  |
| `MAX()` / `MIN()` | Obtener el máximo o el mínimo |
| `INSERT INTO`     | Insertar filas                |
| `UPDATE`          | Modificar filas existentes    |
| `DELETE FROM`     | Borrar filas                  |
| `CREATE TABLE`    | Crear una tabla               |

> **Advertencia:** en SQL los textos van entre comillas simples: `WHERE nombre = 'Laptop'`. Las comillas dobles se reservan para nombres de columnas o tablas. Además, `UPDATE` y `DELETE` sin `WHERE` afectan a **todas** las filas de la tabla.

Al terminar, cierra la conexión:

```r
dbDisconnect(con)
```

> **Consejo:** si vas a ejecutar varias consultas seguidas, mantén la conexión abierta y ciérrala al final. Si el script falla, la conexión puede quedar abierta; vuelve a ejecutar `dbDisconnect(con)` antes de abrir otra.

> **Advertencia:** no construyas consultas pegando texto que venga del usuario. Para valores variables usa parámetros: `dbExecute(con, 'DELETE FROM productos WHERE nombre = ?', params = list(nombre))`. Así evitas inyecciones de SQL.

## Resumen

- `write.csv()` y `read.csv()` guardan y leen tablas de texto; `row.names = FALSE` evita una columna de índices.
- `readxl` lee archivos Excel con `read_excel()` y `excel_sheets()`; `xlsx` o `writexl` los escriben.
- `lapply()` permite leer todas las hojas de un libro en una lista.
- `RSQLite` conecta R con una base de datos SQLite mediante `dbConnect()`.
- `dbWriteTable()` y `dbReadTable()` guardan y recuperan tablas completas.
- `dbGetQuery()` consulta y `dbExecute()` modifica datos con SQL.
- `dbDisconnect()` cierra la conexión y libera recursos.

## Ejercicios

### Ejercicio 1. Crear una base de datos (aplicación)

Crea una base de datos SQLite llamada `tienda.db` y comprueba que la conexión es válida.

<details>
<summary>Ver la solución del ejercicio 1</summary>

#### Resolución

```r
library(RSQLite)

con = dbConnect(SQLite(), 'tienda.db')
dbIsValid(con)
```

```text
[1] TRUE
```

#### Por qué funciona

`dbConnect()` abre una conexión con el controlador `SQLite()` y el archivo indicado. Si `tienda.db` no existe, SQLite lo crea vacío. `dbIsValid()` devuelve `TRUE` mientras la conexión esté abierta.

#### Conceptos utilizados

- Paquete `RSQLite`.
- Conexión con `dbConnect()`.
- Comprobación con `dbIsValid()`.

#### Errores habituales

- Olvidar `library(RSQLite)`: las funciones no estarían disponibles.
- Usar una ruta a una carpeta que no existe: SQLite no crea carpetas intermedias.
- Cerrar la conexión y seguir usándola en los ejercicios siguientes.

</details>

### Ejercicio 2. Crear la tabla de productos (aplicación)

Crea una tabla `productos` con las columnas `id`, `nombre`, `precio` y `stock`. `id` debe ser la clave principal y asignarse automáticamente.

<details>
<summary>Ver la solución del ejercicio 2</summary>

#### Resolución

```r
dbExecute(con, "CREATE TABLE IF NOT EXISTS productos (
  id INTEGER PRIMARY KEY,
  nombre TEXT,
  precio REAL,
  stock INTEGER
)")

dbListTables(con)
```

```text
[1] "productos"
```

#### Por qué funciona

`CREATE TABLE` define la estructura. `INTEGER PRIMARY KEY` identifica cada fila y, en SQLite, se rellena solo con un número consecutivo si no se indica. `TEXT` guarda texto, `REAL` números con decimales y `INTEGER` números enteros. `IF NOT EXISTS` evita un error si la tabla ya estaba creada.

#### Conceptos utilizados

- Creación de tablas con SQL.
- Tipos de datos de SQLite.
- Clave principal.
- `dbExecute()` para instrucciones que no devuelven filas.

#### Errores habituales

- Escribir `VARCHAR` o `NUMBER` por costumbre de otros motores: SQLite acepta varios tipos, pero `TEXT`, `REAL` e `INTEGER` son los más claros.
- Olvidar la coma entre columnas.
- Ejecutar `CREATE TABLE` dos veces sin `IF NOT EXISTS`: la segunda da error.

</details>

### Ejercicio 3. Insertar productos (aplicación)

Inserta tres productos: Laptop a 1200.50 con 10 unidades, Mouse a 25.99 con 50 unidades y Teclado a 45.00 con 30 unidades. Después muestra la tabla.

<details>
<summary>Ver la solución del ejercicio 3</summary>

#### Resolución

```r
dbExecute(con, "INSERT INTO productos (nombre, precio, stock)
  VALUES ('Laptop', 1200.50, 10)")

dbExecute(con, "INSERT INTO productos (nombre, precio, stock)
  VALUES ('Mouse', 25.99, 50)")

dbExecute(con, "INSERT INTO productos (nombre, precio, stock)
  VALUES ('Teclado', 45.00, 30)")

dbReadTable(con, 'productos')
```

```text
  id  nombre  precio stock
1  1  Laptop 1200.50    10
2  2   Mouse   25.99    50
3  3 Teclado   45.00    30
```

#### Por qué funciona

`INSERT INTO` indica la tabla y las columnas que reciben valores. `VALUES` proporciona los valores en el mismo orden. No se incluye `id` porque la clave principal se genera sola. `dbReadTable()` recupera la tabla completa para comprobar el resultado.

#### Conceptos utilizados

- `INSERT INTO` con columnas y valores.
- Texto entre comillas simples.
- Clave principal automática.
- `dbReadTable()`.

#### Errores habituales

- Poner comillas alrededor de los números: se guardarían como texto.
- Olvidar las comillas en `Laptop`, `Mouse` o `Teclado`: SQL los interpretaría como nombres de columna.
- Repetir los `INSERT` sin borrar la tabla: se duplicarían las filas.

</details>

### Ejercicio 4. Consultar todos los productos (aplicación)

Obtén todos los registros de la tabla `productos` con una consulta SQL.

<details>
<summary>Ver la solución del ejercicio 4</summary>

#### Resolución

```r
dbGetQuery(con, 'SELECT * FROM productos')
```

```text
  id  nombre  precio stock
1  1  Laptop 1200.50    10
2  2   Mouse   25.99    50
3  3 Teclado   45.00    30
```

#### Por qué funciona

`SELECT *` significa «todas las columnas» y `FROM productos` indica la tabla. `dbGetQuery()` envía la consulta, recoge el resultado y lo devuelve como dataframe.

#### Conceptos utilizados

- `SELECT` y `FROM`.
- Comodín `*`.
- `dbGetQuery()`.

#### Errores habituales

- Escribir `SELECT ALL`: en SQL se usa `*` o la lista de columnas.
- Confundir el nombre de la tabla con el de una columna.
- Usar `dbExecute()` para una consulta que devuelve filas: perderías el resultado.

</details>

### Ejercicio 5. Contar productos (aplicación)

¿Cuántos productos hay en la base de datos? Obtén un único número con una consulta.

<details>
<summary>Ver la solución del ejercicio 5</summary>

#### Resolución

```r
dbGetQuery(con, 'SELECT COUNT(*) AS total FROM productos')
```

```text
  total
1     3
```

#### Por qué funciona

`COUNT(*)` cuenta las filas de la tabla. `AS total` da un nombre legible a la columna del resultado; sin el alias, la columna se llamaría `COUNT(*)`.

#### Conceptos utilizados

- Función de agregación `COUNT(*)`.
- Alias con `AS`.
- Consultas que devuelven una sola fila.

#### Errores habituales

- Usar `COUNT(nombre)` si puede haber valores nulos: cuenta solo los nombres no nulos. `COUNT(*)` cuenta filas.
- Olvidar `FROM productos`: la consulta no sabría dónde contar.
- Intentar leer el resultado como un número suelto: `dbGetQuery()` devuelve un dataframe de una fila.

</details>

### Ejercicio 6. El producto más caro (integración)

Obtén el producto con el precio más alto de la tabla.

<details>
<summary>Ver la solución del ejercicio 6</summary>

#### Resolución

```r
dbGetQuery(con, "SELECT *
  FROM productos
  WHERE precio = (SELECT MAX(precio) FROM productos)")
```

```text
  id nombre  precio stock
1  1 Laptop 1200.5    10
```

También se puede resolver ordenando y limitando el resultado:

```r
dbGetQuery(con, 'SELECT * FROM productos ORDER BY precio DESC LIMIT 1')
```

#### Por qué funciona

La subconsulta `(SELECT MAX(precio) FROM productos)` calcula el precio máximo. La consulta exterior busca la fila cuyo precio coincide con ese máximo. La segunda versión ordena de mayor a menor y toma la primera fila.

#### Conceptos utilizados

- Subconsultas.
- `MAX()`.
- `ORDER BY` y `LIMIT`.

#### Errores habituales

- Escribir `SELECT nombre, MAX(precio) FROM productos`: en SQL estándar el nombre no está agrupado y el resultado no es fiable.
- Ordenar de menor a mayor con `LIMIT 1`: devolvería el más barato.
- Comparar el precio con comillas: `'1200.50'` sería texto.

</details>

### Ejercicio 7. Productos con poco stock (aplicación)

¿Cuántos productos tienen un stock menor que 20?

<details>
<summary>Ver la solución del ejercicio 7</summary>

#### Resolución

```r
dbGetQuery(con, 'SELECT COUNT(*) AS total FROM productos WHERE stock < 20')
```

```text
  total
1     1
```

#### Por qué funciona

`WHERE stock < 20` filtra las filas antes de contar. Solo Laptop cumple la condición, porque tiene 10 unidades.

#### Conceptos utilizados

- Filtro con `WHERE`.
- Operador de comparación `<`.
- `COUNT(*)` sobre el subconjunto.

#### Errores habituales

- Usar `<= 20` si el enunciado pide «menor que 20»: el límite cambiaría.
- Olvidar `WHERE` y contar todos los productos.
- Comparar el stock con un texto entre comillas.

</details>

### Ejercicio 8. Actualizar el stock (resolución)

Decrementa en 1 el stock del producto Laptop y comprueba el resultado.

<details>
<summary>Ver la solución del ejercicio 8</summary>

#### Resolución

```r
dbExecute(con, "UPDATE productos
  SET stock = stock - 1
  WHERE nombre = 'Laptop'")

dbGetQuery(con, "SELECT nombre, stock FROM productos WHERE nombre = 'Laptop'")
```

```text
  nombre stock
1 Laptop     9
```

#### Por qué funciona

`UPDATE productos` indica la tabla; `SET stock = stock - 1` calcula el nuevo valor a partir del actual; `WHERE nombre = 'Laptop'` limita el cambio a esa fila. `dbExecute()` devuelve el número de filas afectadas.

#### Conceptos utilizados

- `UPDATE` y `SET`.
- `WHERE` para limitar la modificación.
- `dbExecute()` para instrucciones de modificación.
- Verificación con `SELECT`.

#### Errores habituales

- Olvidar `WHERE`: todos los productos perderían una unidad.
- Escribir `SET stock = 1`: asignaría 1 en lugar de restar.
- Usar `==` en SQL: la comparación se escribe con un solo `=`.

</details>

### Ejercicio 9. Eliminar un producto (resolución)

Elimina el producto Mouse y muestra la tabla resultante.

<details>
<summary>Ver la solución del ejercicio 9</summary>

#### Resolución

```r
dbExecute(con, "DELETE FROM productos WHERE nombre = 'Mouse'")
dbReadTable(con, 'productos')
```

```text
  id  nombre  precio stock
1  1  Laptop 1200.5     9
2  3 Teclado   45.0    30
```

#### Por qué funciona

`DELETE FROM productos` indica la tabla y `WHERE nombre = 'Mouse'` selecciona la fila que se borra. El `id` 2 desaparece y los demás conservan su identificador.

#### Conceptos utilizados

- `DELETE FROM` con `WHERE`.
- Comprobación del resultado con `dbReadTable()`.

#### Errores habituales

- Olvidar `WHERE`: se borrarían todos los productos.
- Intentar borrar por `id = 'Mouse'`: `id` es numérico.
- Ejecutar el `DELETE` dos veces: la segunda no encuentra la fila y no cambia nada.

</details>

### Ejercicio 10. Cerrar la conexión (aplicación)

Cierra la conexión con la base de datos y comprueba que ya no está activa.

<details>
<summary>Ver la solución del ejercicio 10</summary>

#### Resolución

```r
dbDisconnect(con)
dbIsValid(con)
```

```text
[1] FALSE
```

#### Por qué funciona

`dbDisconnect()` cierra la conexión y libera los recursos asociados. A partir de ese momento, `dbIsValid()` devuelve `FALSE` y las consultas sobre `con` fallarían.

#### Conceptos utilizados

- `dbDisconnect()`.
- `dbIsValid()`.
- Ciclo de vida de una conexión.

#### Errores habituales

- Dejar la conexión abierta al terminar el script: el archivo puede quedar bloqueado.
- Intentar consultar después de cerrar: R dará un error de conexión inválida.
- Volver a llamar a `dbDisconnect()` sobre una conexión ya cerrada: puede mostrar una advertencia.

</details>

## Mini-proyecto: base de datos de una biblioteca

Crea un script `biblioteca.R` que gestione una pequeña base de datos de libros con SQLite.

1. Abre `biblioteca.db` y crea una tabla `libros` con `id`, `titulo`, `autor`, `anio` y `disponible`. Usa `INTEGER PRIMARY KEY` para `id` y `0` o `1` para `disponible`.
2. Inserta estos libros: «Cien años de soledad» de Gabriel García Márquez (1967, disponible), «El Quijote» de Miguel de Cervantes (1605, disponible), «La sombra del viento» de Carlos Ruiz Zafón (2001, no disponible) y «Rayuela» de Julio Cortázar (1963, disponible).
3. Consulta los libros disponibles.
4. Cuenta cuántos libros hay en total y cuál es el más antiguo.
5. Marca «Rayuela» como no disponible y vuelve a contar los disponibles.
6. Elimina «La sombra del viento» y comprueba el total.
7. Cierra la conexión.

**Criterios de aceptación:** la tabla tiene cuatro libros; hay 3 disponibles al principio; el más antiguo es «El Quijote» de 1605; después de actualizar Rayuela quedan 2 disponibles; después de eliminar «La sombra del viento» quedan 3 libros.

<details>
<summary>Ver una posible solución del mini-proyecto</summary>

#### Resolución

```r
library(RSQLite)

con = dbConnect(SQLite(), 'biblioteca.db')

dbExecute(con, 'DROP TABLE IF EXISTS libros')

dbExecute(con, "CREATE TABLE libros (
  id INTEGER PRIMARY KEY,
  titulo TEXT,
  autor TEXT,
  anio INTEGER,
  disponible INTEGER
)")

dbExecute(con, "INSERT INTO libros (titulo, autor, anio, disponible)
  VALUES ('Cien años de soledad', 'Gabriel García Márquez', 1967, 1)")

dbExecute(con, "INSERT INTO libros (titulo, autor, anio, disponible)
  VALUES ('El Quijote', 'Miguel de Cervantes', 1605, 1)")

dbExecute(con, "INSERT INTO libros (titulo, autor, anio, disponible)
  VALUES ('La sombra del viento', 'Carlos Ruiz Zafón', 2001, 0)")

dbExecute(con, "INSERT INTO libros (titulo, autor, anio, disponible)
  VALUES ('Rayuela', 'Julio Cortázar', 1963, 1)")

dbGetQuery(con, 'SELECT titulo, autor FROM libros WHERE disponible = 1')

dbGetQuery(con, 'SELECT COUNT(*) AS total FROM libros')

dbGetQuery(con, 'SELECT titulo, anio FROM libros ORDER BY anio ASC LIMIT 1')

dbExecute(con, "UPDATE libros SET disponible = 0 WHERE titulo = 'Rayuela'")

dbGetQuery(con, 'SELECT COUNT(*) AS disponibles FROM libros WHERE disponible = 1')

dbExecute(con, "DELETE FROM libros WHERE titulo = 'La sombra del viento'")

dbGetQuery(con, 'SELECT COUNT(*) AS total FROM libros')

dbDisconnect(con)
```

```text
               titulo                 autor
1 Cien años de soledad Gabriel García Márquez
2           El Quijote     Miguel de Cervantes
3             Rayuela         Julio Cortázar

  total
1     4

      titulo anio
1 El Quijote 1605

  disponibles
1           2

  total
1     3
```

#### Por qué funciona

`DROP TABLE IF EXISTS` deja la práctica en un estado limpio y permite repetir el script sin duplicar libros. `CREATE TABLE` define la estructura y `INSERT INTO` añade cada fila. La consulta de disponibles filtra por `disponible = 1`; el total usa `COUNT(*)`; el libro más antiguo se obtiene ordenando por `anio` de forma ascendente y tomando la primera fila. `UPDATE` cambia el estado de Rayuela y `DELETE` elimina el libro indicado. Cada operación se comprueba con una consulta antes de cerrar la conexión.

#### Conceptos utilizados

- Conexión a SQLite con `dbConnect()`.
- Creación de tablas y clave principal.
- `INSERT INTO`, `SELECT`, `WHERE`, `COUNT(*)`, `ORDER BY` y `LIMIT`.
- `UPDATE` y `DELETE` con `WHERE`.
- `dbExecute()`, `dbGetQuery()` y `dbDisconnect()`.

#### Errores habituales

- Omitir `WHERE` en `UPDATE` o `DELETE`: se modificarían o borrarían todos los libros.
- Usar `TRUE` y `FALSE` como valores: SQLite no tiene un tipo lógico; se usan 0 y 1.
- Escribir los años entre comillas: se guardarían como texto y la ordenación sería alfabética.
- No cerrar la conexión al terminar.

</details>
