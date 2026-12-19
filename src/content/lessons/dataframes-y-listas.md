---
title: 'Dataframes y listas'
description: 'Organizar datos heterogéneos en dataframes, seleccionar y ordenar filas, trabajar con CSV y agrupar objetos en listas.'
course: r
order: 3
---

# Dataframes y listas

Un vector solo admite un tipo de dato y una matriz tampoco permite mezclarlos. Para representar datos reales —por ejemplo, un mes con texto, unas ventas numéricas y un resultado lógico— necesitamos otras estructuras.

Un **dataframe** es una tabla cuyas columnas pueden tener tipos distintos. Una **lista** es un contenedor más general: puede guardar vectores, matrices, dataframes o cualquier otro objeto.

| Estructura | Dimensiones                        | Tipos que admite                      | Acceso principal                  |
| ---------- | ---------------------------------- | ------------------------------------- | --------------------------------- |
| Vector     | Una dimensión                      | Un solo tipo                          | `x[i]`                            |
| Matriz     | Dos dimensiones (filas × columnas) | Un solo tipo                          | `m[i, j]`                         |
| Dataframe  | Dos dimensiones (filas × columnas) | Uno distinto por columna              | `df[i, j]`, `df$col`, `df[[...]]` |
| Lista      | Colección de elementos             | Cualquiera, distinto en cada elemento | `l[[i]]`, `l$nombre`              |

Un dataframe es, en realidad, una lista de columnas de la misma longitud con forma de tabla; esa es la razón por la que comparte con las listas el acceso con `[[ ]]` y `$`.

## Crear un dataframe

Partimos de tres vectores del mismo tamaño. Cada uno será una columna:

```r
meses = c('enero', 'febrero', 'marzo')
ventas = c(120, 140, 90)
objetivos = c(TRUE, TRUE, FALSE)

datos = data.frame(meses, ventas, objetivos)
datos
```

```text
   meses ventas objetivos
1  enero    120      TRUE
2 febrero    140      TRUE
3  marzo     90     FALSE
```

![Tabla de un dataframe con columnas de texto, número y lógico y sus tipos chr, num y logi](/images/dataframe.svg)

Las tres columnas tienen la misma longitud; `data.frame()` las alinea por posición. Cada columna sigue siendo un vector con su propio tipo.

La función `str()` —de _structure_, estructura— muestra el tipo de cada columna y unos cuantos valores:

```r
str(datos)
```

```text
'data.frame':	3 obs. of  3 variables:
 $ meses    : chr  "enero" "febrero" "marzo"
 $ ventas   : num  120 140 90
 $ objetivos: logi  TRUE TRUE FALSE
```

`summary()` ofrece un resumen distinto según el tipo de columna: para el texto resume su longitud y variedad de valores, para los números muestra mínimo, mediana y media, y para los lógicos cuenta cuántos `TRUE` y `FALSE` hay.

```r
summary(datos)
summary(datos$ventas)
```

```text
   Min. 1st Qu.  Median    Mean 3rd Qu.    Max.
   90.0   105.0   120.0   116.7   130.0   140.0
```

`head()` y `tail()` muestran, respectivamente, las seis primeras y las seis últimas filas; puedes indicar cuántas filas quieres con el segundo argumento. Son útiles con tablas grandes. `nrow()`, `ncol()` y `dim()` devuelven el número de filas, de columnas y ambos a la vez, y `names()` devuelve los nombres de las columnas:

```r
head(datos, 2)
tail(datos, 2)
nrow(datos)
ncol(datos)
dim(datos)
names(datos)
```

```text
   meses ventas objetivos
1  enero    120      TRUE
2 febrero    140      TRUE

   meses ventas objetivos
2 febrero    140      TRUE
3  marzo     90     FALSE

[1] 3
[1] 3
[1] 3 3
[1] "meses"     "ventas"    "objetivos"
```

> **Consejo:** usa `str()` siempre que recibas un dataframe nuevo. Es la forma más rápida de saber con qué tipos de datos estás trabajando.

### Comprobar si un objeto es un dataframe

A veces solo queremos responder una pregunta concreta: «¿es este objeto un dataframe?». La función `is.data.frame()` devuelve `TRUE` si lo es y `FALSE` en caso contrario:

```r
is.data.frame(datos)
is.data.frame(ventas)
```

```text
[1] TRUE
[1] FALSE
```

`datos` es el dataframe que acabamos de crear y `ventas` es el vector numérico del principio de la lección. `is.data.frame()` no modifica el objeto: solo comprueba su tipo. `class(datos)` devuelve `"data.frame"` y lo describe en general; esta función se limita a responder la pregunta. Las funciones cuyo nombre empieza por `is.` se llaman **funciones de comprobación**; más adelante veremos `is.na()` para detectar valores ausentes.

## Conjuntos de datos incluidos

R trae consigo varios conjuntos de datos de ejemplo. La función `data()` abre la lista de los disponibles. Dos de los más usados son:

- `AirPassengers`: número mensual de pasajeros de una aerolínea entre 1949 y 1960.
- `mtcars`: características de 32 coches, con 11 columnas numéricas.

Para verlos, basta con escribir su nombre en la consola:

```r
head(AirPassengers)
head(mtcars)
str(mtcars)
```

```text
[1] 112 118 132 129 121 135
```

```text
                   mpg cyl disp  hp drat    wt  qsec vs am gear carb
Mazda RX4         21.0   6  160 110 3.90 2.620 16.46  0  1    4    4
Mazda RX4 Wag     21.0   6  160 110 3.90 2.875 17.02  0  1    4    4
Datsun 710        22.8   4  108  93 3.85 2.320 18.61  1  1    4    1
Hornet 4 Drive    21.4   6  258 110 3.08 3.215 19.44  1  0    3    1
Hornet Sportabout 18.7   8  360 175 3.15 3.440 17.02  0  0    3    2
Valiant           18.1   6  225 105 2.76 3.460 20.22  1  0    3    1
```

> **Advertencia:** en `mtcars` los nombres de las columnas están en minúsculas: `mpg`, `cyl`, `disp`, `hp` y `wt`. Escribirlos en mayúsculas no funciona, porque R distingue entre mayúsculas y minúsculas.

## Seleccionar filas y columnas

La sintaxis es la misma que para las matrices: `datos[fila, columna]`. Si dejamos una posición vacía, se seleccionan todas.

```r
datos[1, ]            # primera fila
datos[, 1]            # primera columna
datos[2, 2]           # fila 2, columna 2
datos[2, 'ventas']    # lo mismo, por nombre
datos[, c('meses', 'objetivos')]  # dos columnas
```

Para seleccionar una columna también están los operadores `$` y `[[ ]]`:

```r
datos$ventas
datos[['ventas']]
class(datos[['ventas']])
datos['ventas']
class(datos['ventas'])
```

```text
[1] 120 140  90
[1] 120 140  90
[1] "numeric"
   ventas
1    120
2    140
3     90
[1] "data.frame"
```

Hay una diferencia importante: `datos$ventas` y `datos[['ventas']]` devuelven un **vector**, mientras que `datos['ventas']` devuelve un **dataframe** de una sola columna. Con un solo corchete conservas el contenedor; con el doble corchete extraes el objeto que hay dentro. `$` es la forma abreviada de `[[ ]]` cuando escribes el nombre de la columna. Usa `$` o `[[ ]]` cuando quieras calcular con los valores.

### Filtrar filas

La función `subset()` devuelve solo las filas que cumplen una condición:

```r
subset(datos, ventas >= 100)
```

```text
   meses ventas objetivos
1  enero    120      TRUE
2 febrero    140      TRUE
```

También puedes filtrar con corchetes y un vector lógico:

```r
datos[datos$ventas >= 100, ]
```

El símbolo `&` significa «y» y permite combinar dos condiciones:

```r
subset(mtcars, cyl == 8 & disp > 400)
```

> **Advertencia:** no confundas `&` con `&&`: la forma doble solo evalúa el primer elemento de cada condición y no sirve para filtrar filas.

### Ordenar filas

La función `order()` devuelve las posiciones que ordenan un vector de menor a mayor. Al usar ese resultado entre corchetes, se ordenan las filas:

```r
datos[order(datos$ventas), ]
```

```text
   meses ventas objetivos
3  marzo     90     FALSE
1  enero    120      TRUE
2 febrero    140      TRUE
```

Para ordenar de mayor a menor, basta con anteponer un signo menos al vector dentro de `order()` —esto funciona con columnas numéricas—:

```r
datos[order(-datos$ventas), ]
```

## Importar y exportar CSV

Un archivo **CSV** es un texto con valores separados por comas, ideal para intercambiar tablas. Con `write.csv()` guardamos un dataframe; con `read.csv()` lo leemos de nuevo.

Los nombres como `'ventas.csv'` son **rutas relativas**: R los busca y los crea en el **directorio de trabajo**, la carpeta desde la que está trabajando. En la lección 7 veremos cómo consultarlo, cambiarlo y fijarlo con un proyecto de RStudio.

```r
write.csv(datos, 'ventas.csv', row.names = FALSE)
datos_leidos = read.csv('ventas.csv')
datos_leidos
```

El argumento `row.names = FALSE` evita que se guarde una columna extra con los números de fila. Si olvidas este argumento, al leer el archivo aparecerá una columna llamada `X`. Puedes eliminarla asignándole `NULL`:

```r
datos_leidos$X = NULL
```

Asignar `NULL` a una columna la elimina del dataframe.

> **Consejo:** después de leer un CSV, ejecuta `str()`. Así confirmas que las columnas numéricas se han leído como números y no como texto.

## Juntar y modificar dataframes

`rbind()` apila dataframes por filas, siempre que tengan las mismas columnas:

```r
fila_nueva = data.frame(
  meses = 'abril',
  ventas = 105,
  objetivos = TRUE
)
datos_completos = rbind(datos, fila_nueva)
```

Para crear una columna nueva, asígnale un vector calculado a través de `$`:

```r
datos$doble = datos$ventas * 2
datos
```

Las funciones `colnames()` y `rownames()` consultan o cambian los nombres de columnas y filas:

```r
colnames(datos)                       # consulta
colnames(datos) = c('mes', 'total', 'logrado', 'doble')  # renombra todos
colnames(datos)[4] = 'ventas_dobles'  # renombra solo la cuarta
```

## Convertir columnas

En la lección 1 convertimos valores individuales con `as.numeric()`, `as.character()`, `as.logical()`, etc. En un dataframe la conversión se aplica a una columna completa y se guarda el resultado en esa misma columna. Por ejemplo, al leer un archivo R puede haber guardado números o valores lógicos como texto:

```r
registro = data.frame(
  id = c('1', '2', '3'),
  unidades = c('10', '20', '30'),
  activo = c('TRUE', 'FALSE', 'TRUE')
)
str(registro)

registro$id = as.numeric(registro$id)
registro$unidades = as.numeric(registro$unidades)
registro$activo = as.logical(registro$activo)
registro$grupo = as.factor(c('control', 'control', 'tratamiento'))
str(registro)
```

```text
'data.frame':	3 obs. of  3 variables:
 $ id      : chr  "1" "2" "3"
 $ unidades: chr  "10" "20" "30"
 $ activo  : chr  "TRUE" "FALSE" "TRUE"
'data.frame':	3 obs. of  4 variables:
 $ id      : num  1 2 3
 $ unidades: num  10 20 30
 $ activo  : logi  TRUE FALSE TRUE
 $ grupo   : Factor w/ 2 levels "control","tratamiento": 1 1 2
```

`as.factor()` convierte la columna en un factor con sus niveles, como los que vimos en la lección 2. Si un texto no se puede convertir al tipo pedido, la función devuelve `NA`, así que conviene revisar `str()` después de convertir.

## Valores ausentes

En la lección 2 vimos que `NA` —_not available_, no disponible— representa un dato que falta. No es lo mismo que cero: cero es un valor conocido y `NA` significa que no hay dato. En un dataframe, `is.na()` devuelve una matriz de valores lógicos y `any()` indica si hay al menos uno:

```r
any(is.na(mtcars))
```

```text
[1] FALSE
```

### `NA`, `NULL`, `NaN`, `Inf` y `-Inf`

R tiene varios valores especiales que representan situaciones distintas:

| Valor  | Significado                                     | Cómo se comprueba               | Ejemplo             |
| ------ | ----------------------------------------------- | ------------------------------- | ------------------- |
| `NA`   | Dato ausente                                    | `is.na()`                       | `c(1, NA)`          |
| `NULL` | Ausencia de objeto o de valor                   | `is.null()`                     | `length(NULL)` es 0 |
| `NaN`  | Resultado numérico no definido (_Not a Number_) | `is.nan()`; `is.na()` da `TRUE` | `0 / 0`             |
| `Inf`  | Infinito positivo                               | `is.infinite()`                 | `1 / 0`             |
| `-Inf` | Infinito negativo                               | `is.infinite()`                 | `-1 / 0`            |

```r
c(1, NA)
length(NULL)
is.null(NULL)
0 / 0
1 / 0
-1 / 0
is.na(NaN)
is.nan(NaN)
is.infinite(Inf)
```

```text
[1]  1 NA
[1] 0
[1] TRUE
[1] NaN
[1] Inf
[1] -Inf
[1] TRUE
[1] TRUE
[1] TRUE
```

`NA` es el ausente general y `NaN` es un tipo especial de ausente numérico: por eso `is.na(NaN)` devuelve `TRUE`, mientras que `is.nan()` solo reconoce `NaN`. `NULL` no es un dato ausente dentro de una tabla, sino la ausencia de un objeto; por eso asignar `NULL` a una columna la elimina. `Inf` y `-Inf` aparecen cuando una operación numérica supera el límite representable o divide por cero.

> **Advertencia:** las comparaciones con `NA` devuelven `NA`, no `TRUE` ni `FALSE`. Por eso no basta con escribir `datos == NA`; usa siempre `is.na()`.

### Tratamiento básico de valores ausentes

Ante un valor ausente hay varias opciones: ignorarlo en un cálculo con `na.rm = TRUE`, eliminar las filas incompletas con `na.omit()` o sustituirlo por un valor. Estas tres posibilidades se ven en un ejemplo pequeño:

```r
pedidos = data.frame(
  producto = c('A', 'B', 'C'),
  unidades = c(10, NA, 6)
)

mean(pedidos$unidades)
mean(pedidos$unidades, na.rm = TRUE)
na.omit(pedidos)

pedidos_reemplazado = pedidos
pedidos_reemplazado$unidades[is.na(pedidos_reemplazado$unidades)] = 0
pedidos_reemplazado
```

```text
[1] NA
[1] 8
  producto unidades
1        A       10
3        C        6
  producto unidades
1        A       10
2        B        0
3        C        6
```

`mean()` devuelve `NA` si no se le pide ignorar los ausentes; con `na.rm = TRUE` calcula la media de 10 y 6. `na.omit()` devuelve una tabla sin las filas que contienen algún `NA` y `pedidos_reemplazado` sustituye solo la posición ausente de `unidades`. Sustituir por 0, por la media o eliminar la fila depende del contexto: un ausente no siempre significa cero. En la práctica conviene elegir la opción y dejar constancia de ella en el script.

## Listas

Una **lista** agrupa objetos distintos en una sola variable. A diferencia del vector, sus elementos pueden tener tipos y formas diferentes:

```r
vector_numeros = c(1, 2, 3)
matriz_datos = matrix(1:6, nrow = 2)
mi_lista = list(vector_numeros, matriz_datos, datos)
mi_lista
```

Para acceder a un elemento se usa el doble corchete `[[ ]]`, que devuelve el objeto original:

```r
mi_lista[[1]]        # el vector
class(mi_lista[[2]]) # "matrix"
class(mi_lista[[3]]) # "data.frame"
```

![Esquema de mi_lista: mi_lista[[2]] devuelve la matriz original, mi_lista$datos devuelve el dataframe y mi_lista[1] devuelve una lista con un solo elemento](/images/extraccion-listas.svg)

> **Advertencia:** `mi_lista[1]` no devuelve el vector, sino una lista que contiene el vector. Para trabajar con el objeto usa `[[ ]]`.

También puedes dar nombre a los elementos y acceder por ese nombre con `$`:

```r
names(mi_lista) = c('numeros', 'matriz', 'datos')
mi_lista$numeros
```

La función `str()` es la mejor forma de ver de qué se compone una lista:

```r
str(mi_lista)
```

También puedes extraer un elemento y guardarlo en otra variable. La nueva variable tendrá el mismo tipo que el elemento extraído:

```r
tabla = mi_lista[[3]]
class(tabla)
```

```text
[1] "data.frame"
```

### Listas anidadas

Una lista puede contener otra lista dentro. Para llegar al elemento interno encadena `$` o `[[ ]]`:

```r
curso = list(
  nombre = 'R básico',
  temas = c('vectores', 'dataframes', 'gráficos'),
  detalles = list(horas = 20, nivel = 'inicial')
)

curso[['nombre']]
curso$detalles$horas
curso[['detalles']][['horas']]
```

```text
[1] "R básico"
[1] 20
[1] 20
```

### Modificar elementos de una lista

Igual que en un dataframe, se asigna un valor nuevo a la posición o al nombre que se quiere cambiar. Puedes modificar un elemento interno, añadir uno nuevo y eliminar uno asignando `NULL`:

```r
curso$detalles$horas = 25
curso$activo = TRUE
curso$detalles$nivel = NULL
str(curso)
```

```text
List of 4
 $ nombre  : chr "R básico"
 $ temas   : chr [1:3] "vectores" "dataframes" "gráficos"
 $ detalles:List of 1
  ..$ horas: num 25
 $ activo  : logi TRUE
```

`curso$activo = TRUE` crea el elemento porque aún no existía. `curso$detalles$nivel = NULL` elimina el elemento `nivel` de la lista interna sin afectar al resto.

## Resumen

- `data.frame()` crea tablas con columnas de tipos distintos; `str()` y `summary()` las describen.
- Un vector, una matriz, un dataframe y una lista se distinguen por sus dimensiones y por si admiten tipos distintos en cada posición o columna.
- `is.data.frame()` comprueba si un objeto es un dataframe y devuelve `TRUE` o `FALSE`.
- `data()` muestra los conjuntos de datos incluidos, como `AirPassengers` y `mtcars`.
- `[fila, columna]`, `$`, `subset()` y `order()` permiten seleccionar, filtrar y ordenar.
- `[[ ]]` extrae el objeto que hay dentro; `[ ]` conserva el contenedor, por ejemplo un dataframe de una sola columna.
- `write.csv()` y `read.csv()` guardan y leen tablas; `row.names = FALSE` evita una columna extra.
- `rbind()` añade filas; asignar a `$` crea o reemplaza columnas, y asignar `NULL` las elimina.
- `as.numeric()`, `as.logical()`, `as.factor()` y las demás funciones `as.*` convierten columnas completas.
- `NA`, `NULL`, `NaN`, `Inf` y `-Inf` representan situaciones distintas; `is.na()` detecta ausentes, `na.rm = TRUE` los ignora en cálculos y `na.omit()` elimina filas incompletas.
- `list()` agrupa objetos distintos; `[[ ]]` y `$` extraen su contenido, también en listas anidadas, y se pueden modificar o eliminar sus elementos.

## Ejercicios

### Ejercicio 1. Crear un dataframe (aplicación)

Crea tres vectores para tres personas —nombre, edad y sexo— y únelos en un dataframe con `data.frame()`. Comprueba su estructura con `str()`.

<details>
<summary>Ver la solución del ejercicio 1</summary>

#### Resolución

```r
nombres = c('Antonio', 'María', 'Juan')
edades = c(40, 30, 35)
sexo = c('M', 'F', 'M')

personas = data.frame(nombres, edades, sexo)
personas
str(personas)
```

```text
  nombres edades sexo
1 Antonio     40    M
2   María     30    F
3    Juan     35    M
```

#### Por qué funciona

Cada vector se convierte en una columna y se alinean por posición: el primer nombre con la primera edad y el primer valor de sexo. R comprueba que los tres vectores tienen la misma longitud.

#### Conceptos utilizados

- Vectores con `c()`.
- Construcción de dataframes.
- Inspección con `str()`.

#### Errores habituales

- Usar vectores de distinta longitud: `data.frame()` solo recicla el vector más corto si su longitud divide exactamente a la del más largo; si no, devuelve un error.
- Olvidar las comillas en los nombres o en el sexo: R los buscaría como objetos.

</details>

### Ejercicio 2. Explorar mtcars (aplicación)

Guarda el conjunto `mtcars` en una variable `coches`. Comprueba que es un dataframe con `is.data.frame()` y muestra sus seis primeras filas con `head()`.

**Criterios de éxito:** `is.data.frame(coches)` devuelve `TRUE`.

<details>
<summary>Ver la solución del ejercicio 2</summary>

#### Resolución

```r
coches = mtcars
is.data.frame(coches)
head(coches)
```

```text
[1] TRUE
```

#### Por qué funciona

`is.data.frame()` es una función de comprobación que devuelve un valor lógico. `mtcars` ya es un dataframe incluido en R, así que asignarlo a otra variable conserva su tipo.

#### Conceptos utilizados

- Conjuntos de datos incluidos.
- Funciones de comprobación `is.*`.
- Visualización con `head()`.

#### Errores habituales

- Escribir `is.data.frame(coches)` sin paréntesis: R mostraría la función en lugar de ejecutarla.
- Confundir `head()` con `str()`: una muestra filas, la otra muestra tipos.

</details>

### Ejercicio 3. Consultar valores de coches (integración)

Usando `coches`, calcula la media de `mpg` y consulta el valor de `cyl` para el coche `Mazda RX4` de dos formas: con la notación fila-columna y con `$`.

<details>
<summary>Ver la solución del ejercicio 3</summary>

#### Resolución

```r
mean(coches$mpg)

coches['Mazda RX4', 'cyl']
coches$cyl[rownames(coches) == 'Mazda RX4']
```

```text
[1] 20.09062

[1] 6
[1] 6
```

#### Por qué funciona

`coches$mpg` extrae la columna como vector y `mean()` calcula su media. En la primera consulta, el nombre del coche se usa como nombre de fila y `cyl` como nombre de columna. En la segunda, `rownames(coches) == 'Mazda RX4'` crea un vector lógico que filtra la columna `cyl`.

#### Conceptos utilizados

- Extracción de columnas con `$`.
- Nombres de filas con `rownames()`.
- Filtros lógicos.

#### Errores habituales

- Escribir `coches$MPG`: los nombres de columnas de `mtcars` son minúsculos.
- Usar `coches['Mazda RX4', 'cyl']` con un nombre de fila mal escrito: R devuelve `NA`.

</details>

### Ejercicio 4. Filtrar con dos condiciones (integración)

Selecciona los coches con `cyl` igual a 8 y `disp` mayor que 400. Hazlo primero con `subset()` y después con corchetes y `$`.

<details>
<summary>Ver la solución del ejercicio 4</summary>

#### Resolución

```r
subset(coches, cyl == 8 & disp > 400)
coches[coches$cyl == 8 & coches$disp > 400, ]
```

Ambas formas devuelven tres coches: Cadillac Fleetwood, Lincoln Continental y Chrysler Imperial.

#### Por qué funciona

`&` combina dos comparaciones lógicas elemento a elemento: solo se cumple cuando las dos son `TRUE`. El vector resultante se usa para quedarse con las filas correspondientes. En la forma con corchetes hay que repetir `coches$` en cada condición.

#### Conceptos utilizados

- Comparaciones y operador `&`.
- Filtrado con `subset()` y con corchetes.
- Extracción de columnas con `$`.

#### Errores habituales

- Escribir `cyl = 8` dentro de la condición: `=` asigna o nombra argumentos; para comparar usa `==`.
- Usar `&&` en lugar de `&`: la forma doble solo evalúa el primer elemento y no filtra fila por fila.

</details>

### Ejercicio 5. Crear una columna calculada (resolución)

Añade a `coches` una columna llamada `rendimiento` que sea el resultado de dividir `hp` entre `wt`. Muestra las seis primeras filas con la columna nueva.

<details>
<summary>Ver la solución del ejercicio 5</summary>

#### Resolución

```r
coches$rendimiento = coches$hp / coches$wt
head(coches[, c('mpg', 'hp', 'wt', 'rendimiento')])
```

```text
                   mpg  hp    wt rendimiento
Mazda RX4         21.0 110 2.620    41.98473
Mazda RX4 Wag     21.0 110 2.875    38.26087
Datsun 710        22.8  93 2.320    40.08621
Hornet 4 Drive    21.4 110 3.215    34.21462
Hornet Sportabout 18.7 175 3.440    50.87209
Valiant           18.1 105 3.460    30.34682
```

#### Por qué funciona

La división se aplica elemento a elemento entre las dos columnas, que tienen la misma longitud. Asignar el resultado a `coches$rendimiento` crea la columna si no existía. La selección final muestra solo algunas columnas para facilitar la lectura.

#### Conceptos utilizados

- Operaciones entre columnas.
- Creación de columnas con `$`.
- Selección de varias columnas con `c()`.

#### Errores habituales

- Dividir entre la columna equivocada: `wt` es el peso y `hp` la potencia.
- Crear un vector suelto sin asignarlo al dataframe: no aparecerá en `coches`.

</details>

### Ejercicio 6. Construir y explorar una lista (desafío)

Crea una lista que contenga un vector numérico del 1 al 5, un vector con tres nombres de frutas y el valor lógico `TRUE`. Ponle nombres a los elementos, muestra su estructura con `str()` y extrae el vector de frutas de dos formas: por posición con `[[ ]]` y por nombre con `$`.

<details>
<summary>Ver la solución del ejercicio 6</summary>

#### Resolución

```r
numeros = 1:5
frutas = c('manzana', 'pera', 'plátano')
mi_lista = list(numeros, frutas, TRUE)
names(mi_lista) = c('numeros', 'frutas', 'logico')

str(mi_lista)
mi_lista[[2]]
mi_lista$frutas
```

```text
List of 3
 $ numeros: int [1:5] 1 2 3 4 5
 $ frutas : chr [1:3] "manzana" "pera" "plátano"
 $ logico : logi TRUE

[1] "manzana" "pera"     "plátano"
[1] "manzana" "pera"     "plátano"
```

#### Por qué funciona

`list()` guarda los tres objetos sin forzarlos a un tipo común, algo que no conseguiríamos con `c()`. `names()` etiqueta cada posición en orden. Tanto `[[2]]` como `$frutas` devuelven el vector original; la diferencia está en cómo se identifica el elemento.

#### Conceptos utilizados

- Listas con elementos de tipos distintos.
- Nombres de elementos con `names()`.
- Extracción con `[[ ]]` y `$`.
- Inspección con `str()`.

#### Errores habituales

- Usar `c()` en lugar de `list()`: todos los valores se convertirían en texto.
- Usar `[ ]` en vez de `[[ ]]`: el resultado sería una lista, no el vector.

</details>

### Ejercicio 7. Lista anidada y modificación (integración)

Crea una lista `curso` con `nombre = 'R básico'`, `temas = c('vectores', 'dataframes', 'gráficos')` y una lista interna `detalles = list(horas = 20, nivel = 'inicial')`. Muestra el nombre y las horas accediendo por nombre. Después cambia las horas a 25, añade `activo = TRUE`, elimina `nivel` asignando `NULL`, revisa la estructura con `str()` y muestra los nombres con `names()`.

<details>
<summary>Ver la solución del ejercicio 7</summary>

#### Resolución

```r
curso = list(
  nombre = 'R básico',
  temas = c('vectores', 'dataframes', 'gráficos'),
  detalles = list(horas = 20, nivel = 'inicial')
)

curso[['nombre']]
curso$detalles$horas

curso$detalles$horas = 25
curso$activo = TRUE
curso$detalles$nivel = NULL

str(curso)
names(curso)
```

```text
[1] "R básico"
[1] 20
List of 4
 $ nombre  : chr "R básico"
 $ temas   : chr [1:3] "vectores" "dataframes" "gráficos"
 $ detalles:List of 1
  ..$ horas: num 25
 $ activo  : logi TRUE
[1] "nombre"   "temas"    "detalles" "activo"
```

#### Por qué funciona

`list()` admite otro `list()` como elemento, por eso `curso$detalles$horas` encadena dos accesos `$` hasta la horas internas. Al asignar un valor nuevo en esa misma ruta se modifica solo ese elemento. `curso$activo = TRUE` añade una clave que no existía y `curso$detalles$nivel = NULL` elimina la clave `nivel` de la lista anidada. `str()` confirma la nueva estructura y `names()` los nombres de primer nivel.

#### Conceptos utilizados

- Listas anidadas.
- Acceso con `$` y `[[ ]]`.
- Modificación, adición y eliminación de elementos con `NULL`.
- Inspección con `str()` y `names()`.

#### Errores habituales

- Escribir `curso$detalles$horas = 25` y después consultar `curso$horas`: las horas viven dentro de `detalles`, no en el primer nivel.
- Intentar borrar un elemento con `curso$activo = NA`: eso guarda un ausente en lugar de eliminar la clave; para eliminarla se usa `NULL`.
- Usar `[['detalles']]$horas` sin encadenar correctamente los corchetes: primero se extrae la lista interna y después se accede a su elemento con `$`.

</details>

## Mini-proyecto: ficha de equipo

Construye una ficha con dataframe, `NA`, filtros, ordenación, CSV y lista en un solo script. Crea `equipo` con columnas `nombre`, `horas` y `nota` para Ana (10, 7), Bruno (12, `NA`) y Carla (8, 9). Añade una fila para Diego (11, 6) con `rbind()`. Calcula `promedio_horas`, filtra con `subset()` a quienes tienen nota igual o superior a 6 sin contar `NA`, ordena por `nota`, guarda y lee `equipo.csv`, y reúne el dataframe, el promedio y los datos leídos en una lista `informe`. Extrae el promedio por posición y el dataframe por nombre.

**Criterios de aceptación:** `promedio_horas` vale 10.25; `aprobados` contiene a Ana, Carla y Diego; `ordenados` empieza por Diego y termina por Bruno; `informe[[2]]` devuelve el promedio e `informe$equipo` devuelve las cuatro filas.

<details>
<summary>Ver una posible solución del mini-proyecto</summary>

#### Resolución

```r
equipo = data.frame(
  nombre = c('Ana', 'Bruno', 'Carla'),
  horas = c(10, 12, 8),
  nota = c(7, NA, 9)
)
equipo = rbind(equipo, data.frame(nombre = 'Diego', horas = 11, nota = 6))

promedio_horas = mean(equipo$horas)
aprobados = subset(equipo, !is.na(nota) & nota >= 6)
ordenados = equipo[order(equipo$nota), ]

write.csv(equipo, 'equipo.csv', row.names = FALSE)
datos_leidos = read.csv('equipo.csv')

informe = list(
  equipo = equipo,
  promedio_horas = promedio_horas,
  datos_leidos = datos_leidos
)

informe[[2]]
informe$equipo
```

Resultados clave:

```text
promedio_horas: 10.25
aprobados: Ana, Carla, Diego
ordenados: Diego (6), Ana (7), Carla (9), Bruno (NA)
informe[[2]]: 10.25
```

#### Por qué funciona

Las horas no tienen valores ausentes, así que `mean()` promedia las cuatro: `(10 + 12 + 8 + 11) / 4 = 10.25`. En el filtro, `!is.na(nota)` descarta a Bruno y `nota >= 6` se queda con los demás; `&` combina ambas condiciones fila a fila. `order(equipo$nota)` coloca los valores de menor a mayor y deja el `NA` al final. `write.csv()` guarda la tabla sin nombres de fila y `read.csv()` la recupera. La lista agrupa tres objetos distintos: por eso `[[2]]` devuelve el promedio y `$equipo` devuelve el dataframe completo.

#### Conceptos utilizados

- Dataframes, `rbind()` y columnas con `$`.
- Valores ausentes con `NA` e `is.na()`.
- Filtrado con `subset()` y ordenación con `order()`.
- Persistencia con `write.csv()` y `read.csv()`.
- Listas con nombres y extracción con `[[ ]]` y `$`.

#### Errores habituales

- Comparar `nota >= 6` sin descartar antes `NA`: el filtro produciría un resultado indeterminado para Bruno.
- Olvidar `row.names = FALSE`: `read.csv()` añadiría una columna extra.
- Usar `[ ]` en lugar de `[[ ]]` para extraer el promedio: devolvería una lista con un solo elemento.

</details>
