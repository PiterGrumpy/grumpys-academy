---
title: 'Archivos y bases de datos'
description: 'Organizar un proyecto, usar el directorio de trabajo y las rutas, importar y exportar CSV, Excel y archivos de texto, y manejar bases de datos SQLite desde R.'
course: r
order: 7
---

# Archivos y bases de datos

Todo lo que hemos hecho hasta ahora vive en la memoria de R: si cierras RStudio, los objetos desaparecen. Para conservar un dataframe, compartirlo o leerlo desde otro programa hay que **guardarlo en disco**. Esta lección trabaja con tres destinos habituales: archivos CSV, archivos Excel y bases de datos SQLite.

![Esquema de un dataframe que se guarda y se lee desde un CSV, un archivo Excel y una base de datos SQLite](/images/persistencia-datos.svg)

## Directorio de trabajo y rutas

Cuando R lee o escribe un nombre de archivo como `'matriz.csv'`, lo busca o lo crea en el **directorio de trabajo**: la carpeta desde la que está trabajando la sesión. La función `getwd()` —_get working directory_— devuelve su ruta y `setwd()` —_set working directory_— la cambia:

```r
getwd()
setwd('C:/Users/ana/Documentos/curso-r')
getwd()
```

```text
[1] "C:/Users/ana/Documentos"
[1] "C:/Users/ana/Documentos/curso-r"
```

La ruta del ejemplo es ilustrativa: escribe la carpeta real de tu proyecto. En Windows puedes usar barras normales `/` o dobles barras invertidas `\\`; una sola barra invertida `\` se interpreta como carácter de escape. En RStudio también puedes cambiarla desde **Session > Set Working Directory > Choose Directory**. Cambiar el directorio a mano es útil para una prueba, pero en scripts conviene trabajar con proyectos y rutas relativas para que el código funcione en otro equipo.

### Rutas relativas y absolutas

Una ruta **absoluta** indica la ubicación completa desde la raíz del sistema, por ejemplo `'C:/Users/ana/Documentos/curso-r/datos/ventas.csv'` o `'/home/ana/curso-r/datos/ventas.csv'`. Una ruta **relativa** parte del directorio de trabajo: `'datos/ventas.csv'` apunta a la carpeta `datos` que está dentro de él. También puedes subir un nivel con `..`, como `'../datos/ventas.csv'`.

Las rutas relativas son las recomendadas dentro de un proyecto: funcionan en tu equipo y en el de otra persona mientras se mantenga la misma estructura de carpetas. Las absolutas dependen del nombre de usuario y del sistema operativo, y suelen dejar de funcionar al compartir el script.

### Listar archivos con `list.files()`

`list.files()` muestra los archivos y carpetas de un directorio. Sirve para comprobar qué hay antes de leer un archivo o después de guardar resultados:

```r
list.files()
list.files('datos')
list.files('datos', pattern = '\\.csv$')
```

| Llamada                                    | Qué devuelve                                    |
| ------------------------------------------ | ----------------------------------------------- |
| `list.files()`                             | Contenido del directorio de trabajo             |
| `list.files('datos')`                      | Contenido de la subcarpeta `datos`              |
| `list.files('datos', pattern = '\\.csv$')` | Solo los archivos `.csv` de `datos`             |
| `list.files('datos', recursive = TRUE)`    | Contenido de `datos` y de todas sus subcarpetas |
| `list.files('datos', full.names = TRUE)`   | Las mismas entradas con la ruta completa        |

`pattern` es una expresión regular: `'\\.csv$'` significa «un punto literal seguido de `csv` al final del nombre». Si la carpeta no existe, `list.files()` devuelve un vector vacío. Para crear una carpeta se usa `dir.create('resultados')`; con `showWarnings = FALSE` no muestra aviso si ya existía.

## Proyectos de RStudio y organización de carpetas

Un **proyecto de RStudio** agrupa scripts, datos y resultados en una carpeta y fija automáticamente el directorio de trabajo en ella. Para crear uno elige **File > New Project > New Directory > New Project**, indica la carpeta y un nombre. RStudio crea un archivo con extensión `.Rproj`; a partir de ese momento puedes abrir el proyecto haciendo doble clic en ese archivo o desde **File > Open Project**, y `getwd()` apuntará a la carpeta del proyecto sin escribir `setwd()`.

Una organización sencilla y habitual es separar datos originales, scripts y salidas:

```text
libreria/
├── libreria.Rproj
├── datos/
│   └── ventas_libreria.csv
├── scripts/
│   └── analisis.R
└── resultados/
    ├── ventas_limpias.csv
    └── ingresos_por_categoria.png
```

- `datos/` guarda los archivos de entrada; intenta no modificarlos a mano.
- `scripts/` guarda los scripts `.R` que leen, transforman y grafican.
- `resultados/` guarda los archivos generados: CSV, gráficos, bases de datos.

Dentro del proyecto los accesos quedan cortos y portables: `'datos/ventas_libreria.csv'`, `'resultados/ventas_limpias.csv'`. Si una carpeta aún no existe puedes crearla con `dir.create('resultados', showWarnings = FALSE)`. Usa nombres descriptivos en minúsculas y evita espacios o caracteres especiales en archivos y carpetas.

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

## Leer archivos de texto

No todos los archivos de texto están separados por comas. Para leer un archivo plano línea a línea se usa `readLines()`, que devuelve un vector de caracteres con un elemento por línea. Para tablas separadas por otro delimitador se usa `read.table()`, indicando el separador en `sep` y si la primera fila contiene los nombres de columna con `header = TRUE`. `read.delim()` es un atajo para archivos separados por tabulaciones.

Supongamos que `notas.txt` contiene:

```text
nombre;nota
Ana;7
Luis;8
```

```r
lineas = readLines('notas.txt')
lineas

notas = read.table('notas.txt', sep = ';', header = TRUE)
notas
str(notas)
```

```text
[1] "nombre;nota" "Ana;7"       "Luis;8"

  nombre nota
1    Ana    7
2   Luis    8

'data.frame':\t2 obs. of  2 variables:
 $ nombre: chr  "Ana" "Luis"
 $ nota  : int  7 8
```

`readLines()` es útil para archivos de texto libre, registros o para inspeccionar las primeras líneas antes de convertirlas. `read.table()` interpreta cada línea como una fila de una tabla; si olvidas `sep = ';'`, R busca tabulaciones o espacios y lee mal el archivo. Puedes limitar las líneas leídas con `n = 5` en `readLines()` o revisar el archivo con `file.show('notas.txt')`.

> **Consejo:** `read.csv()` es en realidad un caso particular de `read.table()` con coma como separador. Para archivos con otros separadores, como punto y coma o tabulaciones, usa `read.table()` o `read.delim()` en lugar de convertir el archivo a mano.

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

- `getwd()` consulta el directorio de trabajo y `setwd()` lo cambia; las rutas relativas parten de ese directorio y son preferibles a las absolutas.
- `list.files()` lista archivos y admite `pattern`, `recursive` y `full.names`; `dir.create()` crea carpetas.
- Un proyecto de RStudio (`.Rproj`) fija el directorio de trabajo y organiza `datos/`, `scripts/` y `resultados/`.
- `write.csv()` y `read.csv()` guardan y leen tablas de texto; `row.names = FALSE` evita una columna de índices.
- `readLines()` lee líneas de texto y `read.table()` o `read.delim()` leen tablas con otros separadores.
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

### Ejercicio 11. Directorio, listado y archivo de texto (aplicación)

Crea una carpeta llamada `datos_practica` con `dir.create()` —sin que muestre aviso si ya existe— y guarda dentro `notas.txt` con `writeLines()`. El archivo debe contener estas líneas: `nombre;nota`, `Ana;7` y `Luis;8`. Lista la carpeta con `list.files()`, lee el texto con `readLines()` y conviértelo en un dataframe con `read.table()`, indicando el separador `;` y que la primera línea tiene cabeceras. Comprueba su estructura con `str()`.

<details>
<summary>Ver la solución del ejercicio 11</summary>

#### Resolución

```r
dir.create('datos_practica', showWarnings = FALSE)

writeLines(
  c('nombre;nota', 'Ana;7', 'Luis;8'),
  'datos_practica/notas.txt'
)

list.files('datos_practica')

lineas = readLines('datos_practica/notas.txt')
lineas

notas = read.table('datos_practica/notas.txt', sep = ';', header = TRUE)
notas
str(notas)
```

```text
[1] "notas.txt"
[1] "nombre;nota" "Ana;7"       "Luis;8"

  nombre nota
1    Ana    7
2   Luis    8

'data.frame':\t2 obs. of  2 variables:
 $ nombre: chr  "Ana" "Luis"
 $ nota  : int  7 8
```

#### Por qué funciona

`dir.create()` crea la carpeta dentro del directorio de trabajo y `showWarnings = FALSE` evita el aviso si ya existía. `writeLines()` escribe cada elemento del vector como una línea. `list.files()` confirma que el archivo está ahí. `readLines()` devuelve las tres líneas como texto; `read.table()` las interpreta como tabla, usa `;` para separar columnas y toma la primera línea como nombres de columna. `str()` muestra que `nota` se ha leído como entero.

#### Conceptos utilizados

- `dir.create()` y `list.files()`.
- `writeLines()` y `readLines()`.
- `read.table()` con `sep` y `header`.
- `str()`.

#### Errores habituales

- Olvidar `sep = ';'`: `read.table()` buscaría tabulaciones o espacios y probablemente daría un error.
- Poner `header = FALSE`: `nombre;nota` se leería como una fila de datos y las columnas se llamarían `V1` y `V2`.
- Usar una ruta con barras invertidas simples: `'datos_practica\notas.txt'` puede interpretarse mal; usa `/` o `\\`.

</details>

### Ejercicio 12. Base de datos de una biblioteca (desafío)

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
<summary>Ver la solución del ejercicio 12</summary>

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

## Mini-proyecto: análisis de ventas de una librería

### Enunciado

Una librería quiere un informe reproducible de sus ventas mensuales. Crea un proyecto de RStudio llamado `libreria` con las carpetas `datos/`, `scripts/` y `resultados/`. Después escribe un script `scripts/analisis.R` que cree un pequeño conjunto de datos, lo guarde en CSV, lo vuelva a importar, explore su estructura, trate los valores ausentes, calcule una columna de ingresos, clasifique las ventas con una función propia, obtenga estadísticas descriptivas, elabore al menos dos gráficos con ggplot2 y exporte los resultados. Opcionalmente, guarda también el resumen por categoría en una base de datos SQLite dentro de `resultados/`.

### Dataset de ejemplo

| libro                    | categoria | precio | unidades | canal  |
| ------------------------ | --------- | -----: | -------: | ------ |
| La sombra del viento     | Novela    |  22.90 |       12 | Tienda |
| Rayuela                  | Novela    |  19.50 |       NA | Online |
| El Quijote               | Clásico   |  25.00 |        8 | Tienda |
| Cien años de soledad     | Novela    |  21.00 |       15 | Online |
| La casa de los espíritus | Novela    |  18.90 |       10 | Tienda |
| Pedro Páramo             | Clásico   |  17.50 |       NA | Online |
| Ficciones                | Cuento    |  16.00 |        6 | Online |
| Como agua para chocolate | Novela    |  20.50 |        9 | Tienda |

`precio` está en euros y `unidades` es el número de ejemplares vendidos; en dos libros falta ese dato (`NA`). `canal` indica si la venta fue en tienda u online.

### Objetivos de aprendizaje

- Crear un proyecto con una estructura de carpetas y usar rutas relativas.
- Construir un dataframe, guardarlo en CSV e importarlo de nuevo.
- Explorar la estructura y los tipos de un dataframe con `str()`, `summary()`, `dim()` y `names()`.
- Identificar valores ausentes con `is.na()` y `colSums()`, y tratarlos de forma justificada con `na.rm = TRUE` y una imputación.
- Transformar columnas, filtrar, agrupar y resumir datos con dplyr.
- Definir una función propia con condicionales y aplicarla con `sapply()`.
- Calcular estadísticas descriptivas básicas y crear al menos dos gráficos con ggplot2.
- Exportar tablas y gráficos, guardar opcionalmente resultados en SQLite y comprobar los archivos generados.

### Pasos orientativos

1. Abre un proyecto de RStudio llamado `libreria` y comprueba con `getwd()` que el directorio de trabajo es la carpeta del proyecto. Dentro del script `scripts/analisis.R`, crea si no existen las carpetas `datos/` y `resultados/`.
2. Crea el dataframe `ventas_inicial` con los datos de la tabla usando `data.frame()`. Guarda el dataframe en `datos/ventas_libreria.csv` con `write.csv()` y `row.names = FALSE`.
3. Importa el archivo con `read.csv()` en la variable `ventas` y explora su estructura con `str()`, `summary()`, `dim()` y `names()`.
4. Localiza los valores ausentes con `colSums(is.na(ventas))` y muestra las filas afectadas. Trata las `unidades` ausentes sustituyéndolas por la media redondeada de las unidades disponibles (`na.rm = TRUE`). Comprueba que ya no quedan ausentes.
5. Crea la columna `ingresos = precio * unidades`. Define una función `clasificar_venta(ingreso)` que devuelva `'Alta'` si el ingreso es mayor o igual que 250, `'Media'` si es mayor o igual que 150 y `'Baja'` en el resto de casos. Aplícala a la columna `ingresos` con `sapply()` para crear la columna `nivel`.
6. Con dplyr crea `destacados`: los libros con ingresos mayores o iguales que 200, con las columnas `libro`, `categoria` e `ingresos`, ordenados de mayor a menor ingreso. Crea también `resumen_categoria`: por cada categoría, el número de títulos, las unidades vendidas, los ingresos totales y el ingreso medio, ordenado de mayor a menor ingreso total.
7. Calcula la media, la mediana, la desviación típica y el total de `ingresos`, revisa `summary(ventas$ingresos)` y cuenta los libros de cada nivel con `table(ventas$nivel)`.
8. Crea dos gráficos con `theme_minimal()`: un diagrama de barras de `ingresos_totales` por categoría con `geom_col()` y un diagrama de dispersión de `precio` frente a `ingresos` con los puntos coloreados según `canal` con `geom_point()`. Añade títulos y etiquetas con `labs()` y guárdalos en `resultados/` con `ggsave()`.
9. Exporta `ventas` y `resumen_categoria` a CSV dentro de `resultados/`. Opcionalmente, guarda `resumen_categoria` en una tabla SQLite llamada también `resumen_categoria` en `resultados/libreria.db`, consulta la tabla con SQL y cierra la conexión.
10. Comprueba con `list.files('resultados')` que están todos los archivos exportados.

**Criterios de aceptación:** las dos `unidades` ausentes se sustituyen por 10; no queda ningún `NA`; los ingresos totales suman 1629.3 €; el resumen por categoría da Novela con 5 títulos, 56 unidades y 1158.3 €, Clásico con 2 títulos, 18 unidades y 375 €, y Cuento con 1 título, 6 unidades y 96 €; hay 2 libros de nivel Alto, 5 de nivel Medio y 1 de nivel Bajo; en `resultados/` aparecen al menos `ventas_limpias.csv`, `resumen_categoria.csv`, `ingresos_por_categoria.png` y `precio_ingresos.png`.

### Solución explicada

Intenta resolver el ejercicio completo antes de leer la solución. Puedes abrirla cuando lo hayas intentado o cuando quieras comparar tu enfoque.

<details>
<summary>Ver una posible solución del mini-proyecto</summary>

#### Resolución

```r
library(dplyr)
library(ggplot2)
library(RSQLite)

# 1. Carpetas de trabajo dentro del proyecto
dir.create('datos', showWarnings = FALSE)
dir.create('resultados', showWarnings = FALSE)

# 2. Crear el conjunto de datos y guardarlo en CSV
ventas_inicial = data.frame(
  libro = c(
    'La sombra del viento', 'Rayuela', 'El Quijote', 'Cien años de soledad',
    'La casa de los espíritus', 'Pedro Páramo', 'Ficciones', 'Como agua para chocolate'
  ),
  categoria = c('Novela', 'Novela', 'Clásico', 'Novela', 'Novela', 'Clásico', 'Cuento', 'Novela'),
  precio = c(22.90, 19.50, 25.00, 21.00, 18.90, 17.50, 16.00, 20.50),
  unidades = c(12, NA, 8, 15, 10, NA, 6, 9),
  canal = c('Tienda', 'Online', 'Tienda', 'Online', 'Tienda', 'Online', 'Online', 'Tienda')
)

write.csv(ventas_inicial, 'datos/ventas_libreria.csv', row.names = FALSE)

# 3. Importar y explorar
ventas = read.csv('datos/ventas_libreria.csv')

str(ventas)
summary(ventas$precio)
dim(ventas)
names(ventas)

# 4. Identificar y tratar los valores ausentes
colSums(is.na(ventas))
ventas[is.na(ventas$unidades), c('libro', 'unidades')]

media_unidades = round(mean(ventas$unidades, na.rm = TRUE))
media_unidades

ventas$unidades[is.na(ventas$unidades)] = media_unidades
colSums(is.na(ventas))

# 5. Transformar y aplicar una función propia
ventas$ingresos = ventas$precio * ventas$unidades

clasificar_venta = function(ingreso) {
  if (ingreso >= 250) {
    return('Alta')
  } else if (ingreso >= 150) {
    return('Media')
  } else {
    return('Baja')
  }
}

ventas$nivel = sapply(ventas$ingresos, clasificar_venta)
ventas

# 6. Filtrar, agrupar y resumir con dplyr
destacados = ventas %>%
  filter(ingresos >= 200) %>%
  arrange(desc(ingresos)) %>%
  select(libro, categoria, ingresos)

destacados

resumen_categoria = ventas %>%
  group_by(categoria) %>%
  summarise(
    titulos = n(),
    unidades_vendidas = sum(unidades),
    ingresos_totales = sum(ingresos),
    ingreso_medio = mean(ingresos)
  ) %>%
  arrange(desc(ingresos_totales))

resumen_categoria

# 7. Estadísticas descriptivas
mean(ventas$ingresos)
median(ventas$ingresos)
sd(ventas$ingresos)
sum(ventas$ingresos)
summary(ventas$ingresos)
table(ventas$nivel)

# 8. Gráficos con ggplot2
grafico_barras = ggplot(resumen_categoria, aes(x = categoria, y = ingresos_totales)) +
  geom_col(fill = '#6d28d9') +
  labs(
    title = 'Ingresos por categoría',
    x = 'Categoría',
    y = 'Ingresos (euros)'
  ) +
  theme_minimal()

grafico_dispersion = ggplot(ventas, aes(x = precio, y = ingresos, color = canal)) +
  geom_point(size = 3) +
  labs(
    title = 'Precio e ingresos por libro',
    x = 'Precio (euros)',
    y = 'Ingresos (euros)',
    color = 'Canal'
  ) +
  theme_minimal()

grafico_barras
grafico_dispersion

ggsave(
  'resultados/ingresos_por_categoria.png',
  plot = grafico_barras,
  width = 6,
  height = 4,
  dpi = 300
)
ggsave(
  'resultados/precio_ingresos.png',
  plot = grafico_dispersion,
  width = 6,
  height = 4,
  dpi = 300
)

# 9. Exportar tablas y guardar el resumen en SQLite
write.csv(ventas, 'resultados/ventas_limpias.csv', row.names = FALSE)
write.csv(resumen_categoria, 'resultados/resumen_categoria.csv', row.names = FALSE)

con = dbConnect(SQLite(), 'resultados/libreria.db')
dbWriteTable(con, 'resumen_categoria', as.data.frame(resumen_categoria), overwrite = TRUE)
dbGetQuery(con, 'SELECT categoria, ingresos_totales FROM resumen_categoria ORDER BY ingresos_totales DESC')
dbDisconnect(con)

# 10. Comprobar los archivos generados
list.files('resultados')
```

Resultados clave:

```text
dim(ventas): 8 5
Tipos: libro chr, categoria chr, precio num, unidades int, canal chr

colSums(is.na(ventas))$unidades: 2
Filas con unidades ausentes: Rayuela y Pedro Páramo
media_unidades: 10
NA en unidades tras el tratamiento: 0

Ingresos totales: 1629.3 €
Media de ingresos: 203.6625 €
Mediana: 192 €
Desviación típica: 66.0519 €
Niveles: Alta 2, Baja 1, Media 5

Resumen por categoría:
Novela: 5 títulos, 56 unidades, 1158.3 €
Clásico: 2 títulos, 18 unidades, 375 €
Cuento: 1 títulos, 6 unidades, 96 €

Archivos en resultados/:
ingresos_por_categoria.png
libreria.db
precio_ingresos.png
resumen_categoria.csv
ventas_limpias.csv
```

#### Por qué funciona

El script crea las carpetas y guarda el dataframe en una ruta relativa al proyecto, de modo que `read.csv()` recupera exactamente el archivo escrito. `str()` confirma que `precio` es numérico, `unidades` entero y los textos son carácter. `colSums(is.na(ventas))` cuenta los ausentes por columna y muestra que solo faltan dos `unidades`. La media de las unidades disponibles es `(12 + 8 + 15 + 10 + 6 + 9) / 6 = 10`; se redondea y se asigna a las dos posiciones ausentes. Imputar por la media es una decisión pedagógica: en un análisis real conviene valorar si es razonable o si es mejor eliminar las filas con `na.omit()` y dejar constancia.

La multiplicación `precio * unidades` se aplica elemento a elemento y crea `ingresos`. La función `clasificar_venta()` recibe un ingreso y usa `if`, `else if` y `return()` para devolver una categoría; `sapply()` la aplica a cada valor de la columna. En dplyr, `filter()` y `arrange()` seleccionan y ordenan los libros destacados, y `group_by()` con `summarise()` resume cada categoría en una fila. Las funciones `mean()`, `median()`, `sd()` y `sum()` resumen los ingresos; `table()` cuenta los niveles. En ggplot2, `aes()` asigna columnas a los ejes y al color, `geom_col()` usa alturas ya calculadas y `geom_point()` dibuja cada libro; `ggsave()` guarda cada objeto en un PNG. Por último, `write.csv()` exporta las tablas, `dbWriteTable()` guarda el resumen en SQLite, `dbGetQuery()` lo consulta y `dbDisconnect()` cierra la conexión antes de comprobar los archivos con `list.files()`.

#### Conceptos utilizados

- Proyectos de RStudio, carpetas y rutas relativas con `dir.create()` y `list.files()`.
- `data.frame()`, `write.csv()` y `read.csv()` con `row.names = FALSE`.
- Exploración con `str()`, `summary()`, `dim()` y `names()`.
- Valores ausentes con `NA`, `is.na()`, `colSums()`, `na.rm = TRUE` y sustitución por la media.
- Vectorización de operaciones aritméticas.
- Función propia con `if`, `else if` y `return()`; aplicación con `sapply()`.
- dplyr con `filter()`, `arrange()`, `select()`, `group_by()`, `summarise()` y `n()`.
- Estadísticas descriptivas con `mean()`, `median()`, `sd()`, `sum()`, `summary()` y `table()`.
- ggplot2 con `aes()`, `geom_col()`, `geom_point()`, `labs()`, `theme_minimal()` y `ggsave()`.
- SQLite con `dbConnect()`, `dbWriteTable()`, `dbGetQuery()` y `dbDisconnect()`.

#### Errores habituales

- Ejecutar el script fuera de la carpeta del proyecto: `write.csv()` crearía los datos en otro lugar o `read.csv()` no encontraría el archivo. Comprueba `getwd()` y usa rutas relativas.
- Calcular `mean(ventas$unidades)` sin `na.rm = TRUE`: el resultado sería `NA` en lugar de 10.
- Sustituir los ausentes por cero sin pensar en el contexto: un cero significa «no se vendió ningún ejemplar», que no es lo mismo que «no se registró el dato».
- Olvidar `row.names = FALSE`: el CSV guardaría una columna extra con los índices; si se relee, aparecería como una variable más.
- Ordenar mal las condiciones de `clasificar_venta()`: si se comprobara primero `ingreso >= 150`, un ingreso alto se clasificaría como `'Media'` porque esa condición sería la primera verdadera.
- Escribir `color = canal` fuera de `aes()`: ggplot2 buscaría un objeto llamado `canal`; para mapear una columna a una estética debe ir dentro de `aes(color = canal)`.
- Guardar un gráfico con `ggsave()` sin indicar `plot =`: podría guardarse el último gráfico mostrado en lugar del que se pretendía. Indicar el objeto evita confusiones.
- No cerrar la conexión SQLite al terminar o no usar `overwrite = TRUE` al volver a ejecutar el script, lo que produce un error porque la tabla ya existe.

</details>
