---
title: 'Vectores y matrices'
description: 'Agrupar valores en vectores y en matrices, operar con ellos, filtrarlos y crear categorías con factores.'
course: r
order: 2
---

# Vectores y matrices

Hasta ahora cada variable guardaba un solo valor. Para trabajar con datos necesitamos agrupar muchos valores en un mismo objeto. Veremos dos estructuras: el **vector**, una fila de valores del mismo tipo, y la **matriz**, una tabla de filas y columnas.

Todo lo que vimos sobre `class()`, `typeof()` y los tipos básicos sigue aplicando aquí.

![Esquema comparativo de un vector como fila de celdas y una matriz como tabla de filas y columnas](/images/vectores-matrices.svg)

## Vectores

Un **vector** es una secuencia ordenada de valores del mismo tipo. Se crea con la función `c()` —de _combine_, combinar—, que junta los valores que le pasamos entre paréntesis separados por comas:

```r
numeros = c(4, 10, 5, 3)
logicos = c(TRUE, FALSE, TRUE)
palabras = c('enero', 'febrero', 'marzo')

numeros
class(numeros)
class(logicos)
class(palabras)
```

```text
[1]  4 10  5  3
[1] "numeric"
[1] "logical"
[1] "character"
```

La función `length()` devuelve cuántos elementos tiene un vector:

```r
length(numeros)
```

```text
[1] 4
```

> **Advertencia:** dentro de un vector todos los elementos deben ser del mismo tipo. R no avisa: los convierte automáticamente.

### Crear secuencias

Para generar números consecutivos se usa el operador `:`. La función `seq()` permite indicar el inicio, el final y el paso, y `rep()` repite valores:

```r
1:5
5:1
seq(1, 10, by = 2)
seq(0, 1, length.out = 5)
rep(3, times = 4)
rep(c(1, 2), times = 2)
rep(c(1, 2), each = 2)
```

```text
[1] 1 2 3 4 5
[1] 5 4 3 2 1
[1] 1 3 5 7 9
[1] 0.00 0.25 0.50 0.75 1.00
[1] 3 3 3 3
[1] 1 2 1 2
[1] 1 1 2 2
```

`1:5` es una forma abreviada de `seq(1, 5)` y también sirve para índices, como vimos al seleccionar varios elementos. En `rep()`, `times` repite el vector completo y `each` repite cada elemento antes de pasar al siguiente.

### Qué ocurre al mezclar tipos

Si mezclas tipos, R elige un tipo común siguiendo este orden de preferencia: **carácter > numérico > lógico**. El vector resultante se convierte por completo a ese tipo.

```r
class(c(1, TRUE))     # el lógico pasa a numérico: TRUE vale 1
class(c('a', 2))      # el número pasa a carácter: "2"
c(1, TRUE)
c('a', 2)
```

```text
[1] "numeric"
[1] "character"
[1] 1 1
[1] "a" "2"
```

> **Consejo:** comprueba siempre `class()` después de mezclar datos. Una fecha leída como texto o un número convertido en cadena es una fuente habitual de errores.

### Dar nombre a los elementos

La función `names()` asigna o consulta etiquetas para los elementos de un vector. Se usa con `=`, igual que una variable:

```r
ventas = c(120, 140, 90)
meses = c('enero', 'febrero', 'marzo')
names(ventas) = meses
ventas
```

```text
enero febrero  marzo
  120    140     90
```

Los nombres no cambian los valores; solo permiten referirse a ellos por etiqueta.

## Operaciones con vectores

Las operaciones aritméticas se aplican **elemento a elemento** —por eso se dice que son **vectorizadas**—: el primero con el primero, el segundo con el segundo, y así sucesivamente.

```r
ventas = c(120, 140, 90)
ventas * 2
ventas + c(10, 20, 30)
```

```text
[1] 240 280 180
[1] 130 160 120
```

También hay funciones que resumen todo el vector en un solo número:

| Función    | Qué devuelve                             |
| ---------- | ---------------------------------------- |
| `sum()`    | Suma de todos los elementos              |
| `mean()`   | Media aritmética                         |
| `min()`    | Valor mínimo                             |
| `max()`    | Valor máximo                             |
| `median()` | Mediana —el valor central—               |
| `sd()`     | Desviación estándar —dispersion—         |
| `prod()`   | Producto de todos los elementos          |
| `diff()`   | Diferencias entre elementos consecutivos |

```r
sum(ventas)
mean(ventas)
max(ventas)
diff(ventas)
```

```text
[1] 350
[1] 116.6667
[1] 140
[1] 20 -50
```

> **Advertencia:** al operar vectores de distinta longitud, R repite —**recicla**— el más corto. Si la longitud del largo no es múltiplo del corto, R avisa, pero devuelve un resultado. Conviene comprobar que ambos vectores tienen la longitud esperada.

### Reciclaje de vectores

Cuando dos vectores tienen distinta longitud, R repite el más corto hasta igualar al más largo. A esa repetición se le llama **reciclaje**:

```r
precios = c(10, 20, 30, 40)
descuento = c(1, 0.5)
precios * descuento
```

```text
[1] 10 10 30 20
```

El vector `descuento` se recicla como `1, 0.5, 1, 0.5`, así que el 10 y el 30 se multiplican por 1 y el 20 y el 40 por 0.5. Si la longitud del vector más largo no es múltiplo de la del más corto, R muestra un aviso y aun así devuelve un resultado:

```r
c(1, 2, 3) + c(10, 20)
```

```text
[1] 11 22 13
```

> **Advertencia:** el reciclaje silencioso puede esconder un error cuando esperabas vectores de la misma longitud. Comprueba `length()` o construye los datos con cuidado antes de confiar en el resultado.

## Comparaciones y filtros

Los operadores de comparación son `<`, `<=`, `>`, `>=`, `==` —igual— y `!=` —distinto—. Comparar un vector con un número devuelve un vector lógico con un resultado por elemento:

```r
ventas = c(120, 140, 90)
ventas > 100
ventas == 140
```

```text
[1]  TRUE  TRUE FALSE
[1] FALSE  TRUE FALSE
```

Ten cuidado con la igualdad: `=` asigna, mientras que `==` compara.

Ese vector lógico puede usarse como **filtro** entre corchetes para quedarse solo con los elementos que cumplen la condición:

```r
ventas[ventas > 100]
```

```text
[1] 120 140
```

Al comparar dos vectores, R compara los elementos que ocupan la misma posición.

### Pertenencia con `%in%`

El operador `%in%` comprueba si cada elemento de un vector aparece en otro vector y devuelve un valor lógico por elemento:

```r
numeros = c(4, 10, 5, 3, 8, 2)
numeros %in% c(5, 10)

meses = c('enero', 'febrero', 'marzo')
meses %in% c('enero', 'marzo')
```

```text
[1] FALSE  TRUE  TRUE FALSE FALSE FALSE
[1]  TRUE FALSE  TRUE
```

Es útil cuando quieres quedarte con varios valores a la vez sin encadenar muchos `==` con `|`. Como devuelve valores lógicos, también se puede usar como filtro: `numeros[numeros %in% c(5, 10)]` devuelve `10 5`.

## Acceder a elementos

Los corchetes `[ ]` seleccionan elementos de un vector. **En R el primer elemento es el 1**, no el 0.

```r
numeros = c(4, 10, 5, 3, 8, 2)
numeros[1]           # primero
numeros[c(1, 4)]     # primero y cuarto
numeros[2:5]         # del segundo al quinto
```

```text
[1] 4
[1]  4  3
[1] 10  5  3  8
```

Si el vector tiene nombres, también puedes usarlos entre comillas:

```r
names(numeros) = c('a', 'b', 'c', 'd', 'e', 'f')
numeros['a']
numeros[c('a', 'f')]
```

```text
a
4
a f
4 2
```

Y puedes combinar la selección con una comparación:

```r
numeros[numeros >= 5]
```

```text
 c  e
 5  8
```

### Índices negativos

Un número negativo entre corchetes excluye esa posición en lugar de seleccionarla:

```r
numeros = c(4, 10, 5, 3, 8, 2)
numeros[-1]        # todos menos el primero
numeros[c(-2, -5)] # excluye el segundo y el quinto
```

```text
[1] 10  5  3  8  2
[1] 4 5 3 2
```

No se pueden mezclar índices positivos y negativos en la misma selección: `numeros[c(1, -2)]` produce un error. Para quedarte con unas posiciones concretas, usa una selección positiva; para excluir otras, usa solo negativos.

### Modificar y eliminar elementos

Los corchetes también sirven para cambiar valores. Asigna el nuevo valor a la posición o al filtro correspondiente:

```r
numeros = c(4, 10, 5, 3, 8, 2)
numeros[2] = 20
numeros[numeros < 5] = 0
numeros
```

```text
[1]  0 20  5  0  8  0
```

Para eliminar elementos, guarda de nuevo el vector excluyendo las posiciones con un índice negativo:

```r
numeros = numeros[-6]
numeros
```

```text
[1]  0 20  5  0  8
```

### Buscar posiciones con `which()`

`which()` recibe un vector lógico y devuelve las posiciones donde es `TRUE`:

```r
numeros = c(4, 10, 5, 3, 8, 2)
which(numeros > 5)
numeros[which(numeros > 5)]
```

```text
[1] 2 5
[1] 10  8
```

La diferencia con `numeros[numeros > 5]` es que `which()` devuelve los índices (2 y 5) en lugar de los valores (10 y 8).

### Ordenar, invertir y quitar duplicados

Estas funciones devuelven un vector nuevo y no modifican el original:

```r
ventas = c(120, 90, 140, 90)
sort(ventas)
sort(ventas, decreasing = TRUE)
rev(ventas)
unique(ventas)
```

```text
[1]  90  90 120 140
[1] 140 120  90  90
[1]  90 140  90 120
[1] 120  90 140
```

`sort()` ordena de menor a mayor salvo que indiques `decreasing = TRUE`; `rev()` invierte el orden y `unique()` conserva cada valor una sola vez.

## Valores ausentes

Cuando un dato no está disponible, R lo representa con `NA` —_not available_, no disponible—. No es lo mismo que cero: cero es un valor conocido y `NA` significa que falta. Para detectarlos se usa `is.na()`, que devuelve un valor lógico por elemento:

```r
ventas = c(120, NA, 90)
is.na(ventas)
sum(ventas)
sum(ventas, na.rm = TRUE)
ventas[!is.na(ventas)]
```

```text
[1] FALSE  TRUE FALSE
[1] NA
[1] 210
[1] 120  90
```

Muchas funciones propagan el `NA` al resultado: si un solo valor falta, `sum()` devuelve `NA`. El argumento `na.rm = TRUE` indica que se ignoren los ausentes al calcular; `!is.na()` sirve para filtrarlos. En la lección 3 ampliaremos el tratamiento de valores ausentes en dataframes.

## Matrices

Una **matriz** guarda valores en dos dimensiones: filas y columnas. Se crea con `matrix()`, que recibe los datos y el número de filas —`nrow`— o de columnas —`ncol`—.

```r
numeros = 1:10       # los enteros del 1 al 10
matrix(numeros, nrow = 2)
```

```text
     [,1] [,2] [,3] [,4] [,5]
[1,]    1    3    5    7    9
[2,]    2    4    6    8   10
```

Por defecto R rellena **por columnas**: baja por la primera columna y luego pasa a la siguiente. Para rellenar por filas se usa `byrow = TRUE`:

```r
matrix(numeros, nrow = 2, byrow = TRUE)
```

```text
     [,1] [,2] [,3] [,4] [,5]
[1,]    1    2    3    4    5
[2,]    6    7    8    9   10
```

Con dos vectores del mismo tamaño, `rbind()` crea una matriz juntándolos como filas. Después podemos poner nombres a filas y columnas con `rownames()` y `colnames()`:

```r
empresa_1 = c(120, 140, 90)
empresa_2 = c(100, 160, 110)
ventas = rbind(empresa_1, empresa_2)
colnames(ventas) = c('enero', 'febrero', 'marzo')
ventas
```

```text
          enero febrero marzo
empresa_1    120     140    90
empresa_2    100     160   110
```

A diferencia de un vector, que tiene una sola dimensión, una matriz tiene filas y columnas y se indexa con dos posiciones. Las funciones `nrow()` y `ncol()` devuelven el número de filas y columnas, y `dim()` devuelve ambas a la vez:

```r
nrow(ventas)
ncol(ventas)
dim(ventas)
```

```text
[1] 2
[1] 3
[1] 2 3
```

La función `t()` transpone la matriz: intercambia filas y columnas.

```r
t(ventas)
```

```text
         empresa_1 empresa_2
enero          120       100
febrero        140       160
marzo           90       110
```

Las matrices, igual que los vectores, solo admiten un tipo de dato: si mezclas números y texto, todos los elementos se convierten a carácter.

## Operar con matrices

Las operaciones aritméticas con matrices también se aplican **elemento a elemento**:

```r
ventas * 2
ventas + ventas
```

```text
          enero febrero marzo
empresa_1    240     280   180
empresa_2    200     320   220

          enero febrero marzo
empresa_1    240     280   180
empresa_2    200     320   220
```

> **Advertencia:** en R, `*` entre matrices **no** es el producto matricial de álgebra lineal, sino la multiplicación elemento a elemento. El producto matricial se escribe `%*%` y no lo usaremos en este curso.

Las comparaciones funcionan igual que con vectores y devuelven una matriz de valores lógicos. Si la usamos como filtro, obtenemos un vector solo con los valores que cumplen la condición:

```r
ventas > 120
ventas[ventas > 120]
```

```text
          enero febrero marzo
empresa_1 FALSE   FALSE FALSE
empresa_2 FALSE    TRUE FALSE

[1] 140 160
```

Para resumir filas o columnas completas están `colSums()`, `rowSums()`, `colMeans()` y `rowMeans()`:

```r
colSums(ventas)
rowSums(ventas)
rowMeans(ventas)
```

```text
   enero febrero  marzo
     220     300    200

empresa_1 empresa_2
      350       370

empresa_1 empresa_2
 116.6667  123.3333
```

Las funciones `rbind()` y `cbind()` permiten añadir filas o columnas. Por ejemplo, una columna con la media de cada empresa:

```r
cbind(ventas, media = rowMeans(ventas))
```

## Seleccionar filas y columnas

La sintaxis es `matriz[fila, columna]`. Si dejamos una de las dos posiciones vacía, se seleccionan todas:

```r
ventas[1, 2]        # fila 1, columna 2
ventas[1, ]         # toda la fila 1
ventas[, 'marzo']   # toda la columna marzo
ventas[, 1:2]       # las dos primeras columnas
```

```text
[1] 140

enero febrero marzo
  120    140    90

empresa_1 empresa_2
       90       110

          enero febrero
empresa_1    120     140
empresa_2    100     160
```

También puedes seleccionar varias filas a la vez con `c()` o con un rango.

## Categorías con factores

Cuando una columna contiene palabras que se repiten —por ejemplo, tipos de animales— conviene tratarlas como **categorías**. Un **factor** es un vector que representa categorías y recuerda cuáles son los posibles valores, llamados **niveles**.

```r
animales = c('gato', 'perro', 'gato', 'mono', 'perro')
categorias = factor(animales)
categorias
```

```text
[1] gato  perro gato  mono  perro
Levels: gato mono perro
```

La función `levels()` devuelve los niveles del factor:

```r
levels(categorias)
```

```text
[1] "gato"  "mono"  "perro"
```

La función `summary()` muestra cuántas veces aparece cada categoría:

```r
summary(categorias)
```

```text
 gato  mono perro
    2     1     2
```

Algunas categorías tienen un orden natural, como la temperatura. El argumento `levels` indica ese orden y `ordered = TRUE` lo conserva:

```r
temperaturas = c('caliente', 'frio', 'templado', 'frio')
temperaturas_ordenadas = factor(
  temperaturas,
  levels = c('frio', 'templado', 'caliente'),
  ordered = TRUE
)
temperaturas_ordenadas
```

```text
[1] caliente frio     templado frio
Levels: frio < templado < caliente
```

```r
levels(temperaturas_ordenadas)
```

```text
[1] "frio"     "templado" "caliente"
```

> **Consejo:** los factores evitan errores al escribir una categoría de dos formas distintas, por ejemplo `gato` y `Gato`.

## Obtener ayuda

R incluye documentación de todas sus funciones. Desde la consola:

- `help(matrix)` o `?matrix` abre la ayuda de esa función.
- `example(mean)` ejecuta los ejemplos que incluye la documentación de esa función.
- `help.search('media')` o `??media` busca páginas relacionadas con una palabra.
- La pestaña **Help** de RStudio permite la misma búsqueda con un buscador.

```r
help(matrix)
?mean
example(mean)
```

## Resumen

- `c()` crea vectores; todos sus elementos se convierten a un mismo tipo.
- `:`, `seq()` y `rep()` generan secuencias y repeticiones.
- Las operaciones vectorizadas se aplican elemento a elemento y reciclan el vector más corto si las longitudes no coinciden.
- `[ ]` selecciona elementos por posición, por nombre o con un filtro lógico; los índices negativos excluyen posiciones y `%in%` comprueba pertenencia.
- `which()`, `sort()`, `rev()` y `unique()` localizan posiciones, ordenan, invierten y quitan duplicados.
- `NA` representa un dato ausente; `is.na()` lo detecta y `na.rm = TRUE` permite ignorarlo en algunos cálculos.
- `matrix()`, `rbind()`, `cbind()` y `t()` construyen y transforman matrices; `nrow()`, `ncol()`, `dim()`, `colSums()` y `rowMeans()` las resumen.
- `factor()` crea categorías y `levels()` muestra sus niveles.
- `?funcion`, `help()` y `example()` abren la ayuda de R.

## Ejercicios

### Ejercicio 1. Tipos y conversión (comprensión)

Sin ejecutarlo, indica el tipo y el contenido de `c(1, TRUE)` y de `c('a', 2)`.

<details>
<summary>Ver la solución del ejercicio 1</summary>

#### Resolución

```r
c(1, TRUE)
class(c(1, TRUE))

c('a', 2)
class(c('a', 2))
```

```text
[1] 1 1
[1] "numeric"

[1] "a" "2"
[1] "character"
```

#### Por qué funciona

R elige un tipo común para todo el vector. El orden de preferencia es carácter, después numérico y por último lógico. En el primer caso gana el numérico y `TRUE` se convierte en `1`; en el segundo gana el carácter y el número `2` se convierte en `"2"`.

#### Conceptos utilizados

- Vectores de tipo homogéneo.
- Conversión automática de tipos.
- Función `class()`.

#### Errores habituales

- Pensar que el vector conserva tipos mixtos: R lo convierte todo.
- Creer que `TRUE` se transforma en la cadena `"TRUE"` en el primer caso; solo ocurre si ya hay texto en el vector.

</details>

### Ejercicio 2. Ventas con nombres (aplicación)

Crea un vector `ventas` con los valores `120`, `140` y `90`. Asigna como nombres `enero`, `febrero` y `marzo`. Calcula la media de los tres meses.

**Criterios de éxito:** el vector muestra los nombres y `mean()` devuelve `116.6667`.

<details>
<summary>Ver la solución del ejercicio 2</summary>

#### Resolución

```r
ventas = c(120, 140, 90)
names(ventas) = c('enero', 'febrero', 'marzo')
ventas
mean(ventas)
```

```text
enero febrero  marzo
  120    140     90

[1] 116.6667
```

#### Por qué funciona

`names()` asigna una etiqueta a cada posición, en el mismo orden en que se escribieron los valores. `mean()` suma los tres números, `350`, y divide entre tres.

#### Conceptos utilizados

- Creación de vectores con `c()`.
- Etiquetas con `names()`.
- Función `mean()`.

#### Errores habituales

- Asignar los nombres en otro orden: las etiquetas quedarían mal emparejadas sin que R avise.
- Escribir `names(ventas) == meses`: `==` compara y no asigna etiquetas.

</details>

### Ejercicio 3. El mes con más ventas (integración)

Usando el vector `ventas` del ejercicio anterior, crea un vector solo con los meses que superan 100 y muestra el nombre del mes con mayores ventas.

**Pista:** `max()` devuelve el mayor valor; compara el vector con ese valor para obtener un filtro lógico.

<details>
<summary>Ver la solución del ejercicio 3</summary>

#### Resolución

```r
ventas = c(120, 140, 90)
names(ventas) = c('enero', 'febrero', 'marzo')

altas = ventas[ventas > 100]
altas

mes_maximo = names(ventas)[ventas == max(ventas)]
mes_maximo
```

```text
enero febrero
  120    140

[1] "febrero"
```

#### Por qué funciona

`ventas > 100` produce `TRUE TRUE FALSE`; al usarlo entre corchetes conserva solo las dos primeras posiciones. Para el mes, `ventas == max(ventas)` es `FALSE TRUE FALSE` y se aplica sobre `names(ventas)`, por lo que devuelve la etiqueta de esa posición.

#### Conceptos utilizados

- Comparaciones elemento a elemento.
- Filtros lógicos entre corchetes.
- Nombres de vector y función `max()`.

#### Errores habituales

- Usar `=` en lugar de `==` en la comparación: `=` asigna o nombra argumentos, pero no compara, así que el filtro no funciona.
- Quedarse con el valor máximo en vez de su nombre: `max(ventas)` devuelve `140`, no `febrero`.

</details>

### Ejercicio 4. Crear una matriz con rbind (aplicación)

Crea una matriz de dos filas y cuatro columnas a partir de estos vectores: `c(4, 10, 5, 3)` y `c(2, 8, 25, 14)`.

<details>
<summary>Ver la solución del ejercicio 4</summary>

#### Resolución

```r
fila_1 = c(4, 10, 5, 3)
fila_2 = c(2, 8, 25, 14)
matriz = rbind(fila_1, fila_2)
matriz
```

```text
      [,1] [,2] [,3] [,4]
fila_1    4   10    5    3
fila_2    2    8   25   14
```

#### Por qué funciona

`rbind()` apila los vectores como filas, en el orden en que se los pasamos. Los nombres de las filas se toman de los nombres de los vectores.

#### Conceptos utilizados

- Vectores con `c()`.
- Construcción de matrices con `rbind()`.

#### Errores habituales

- Usar `cbind()` en lugar de `rbind()`: crearía dos columnas y cuatro filas.
- Pasar vectores de distinta longitud: R los recicla y avisa.

</details>

### Ejercicio 5. Seleccionar en una matriz (integración)

Crea una matriz con los números del 1 al 24 en 6 filas, rellena por filas. Obtén el valor de la fila 3, columna 4 y una submatriz con las tres primeras filas y las dos primeras columnas.

<details>
<summary>Ver la solución del ejercicio 5</summary>

#### Resolución

```r
matriz = matrix(1:24, nrow = 6, byrow = TRUE)
matriz[3, 4]
matriz[1:3, 1:2]
```

```text
[1] 16

     [,1] [,2]
[1,]    1    2
[2,]    5    6
[3,]    9   10
```

#### Por qué funciona

Con `byrow = TRUE`, la fila 1 contiene del 1 al 4, la 2 del 5 al 8 y la 3 del 9 al 12; la columna 4 de esa tercera fila es el 16. La selección `matriz[1:3, 1:2]` cruza las filas y columnas indicadas y devuelve una matriz nueva.

#### Conceptos utilizados

- Secuencias con `:`.
- `matrix()` con `nrow` y `byrow`.
- Selección con corchetes y rangos.

#### Errores habituales

- Olvidar `byrow = TRUE`: al rellenar por columnas, `matriz[3, 4]` sería 15.
- Escribir `matriz[3, 4, ]`: una matriz tiene dos dimensiones, no tres.

</details>

### Ejercicio 6. Añadir totales por fila (desafío)

Partiendo de la matriz del ejercicio 5, añade una columna nueva con la suma de los valores de cada fila.

**Pista:** la función `rowSums()` devuelve un vector con una suma por fila; `cbind()` añade columnas.

<details>
<summary>Ver la solución del ejercicio 6</summary>

#### Resolución

```r
matriz = matrix(1:24, nrow = 6, byrow = TRUE)
totales = rowSums(matriz)
matriz_con_totales = cbind(matriz, total = totales)
matriz_con_totales
```

```text
     [,1] [,2] [,3] [,4] total
[1,]    1    2    3    4    10
[2,]    5    6    7    8    26
[3,]    9   10   11   12    42
[4,]   13   14   15   16    58
[5,]   17   18   19   20    74
[6,]   21   22   23   24    90
```

#### Por qué funciona

`rowSums()` recorre cada fila y devuelve seis valores, uno por fila. `cbind()` los coloca como una columna adicional porque la longitud coincide con el número de filas de la matriz.

#### Conceptos utilizados

- Resumen de filas con `rowSums()`.
- Incorporación de columnas con `cbind()`.
- Coherencia entre longitudes y dimensiones.

#### Errores habituales

- Usar `colSums()`: añadiría cuatro valores en lugar de seis y R reciclaría el resultado.
- Modificar la matriz original sin guardar el resultado: `cbind()` devuelve una matriz nueva.

</details>

### Ejercicio 7. Secuencias y filtros (integración)

Crea un vector `edades = c(15, 22, 17, 30, 22, 40)`. Genera con `rep()` el vector `c('par', 'impar')` repetido tres veces. Obtén las edades mayores o iguales que 18 con un filtro lógico y después sus posiciones con `which()`. Elimina el primer elemento, obtén los valores únicos ordenados de mayor a menor y comprueba con `%in%` qué edades son 15 o 30.

<details>
<summary>Ver la solución del ejercicio 7</summary>

#### Resolución

```r
edades = c(15, 22, 17, 30, 22, 40)
etiquetas = rep(c('par', 'impar'), times = 3)
mayores = edades[edades >= 18]
posiciones = which(edades >= 18)
edades_sin_primera = edades[-1]
edades_unicas = sort(unique(edades), decreasing = TRUE)
pertenecen = edades %in% c(15, 30)

etiquetas
mayores
posiciones
edades_sin_primera
edades_unicas
pertenecen
```

```text
[1] "par"   "impar" "par"   "impar" "par"   "impar"
[1] 22 30 22 40
[1] 2 4 5 6
[1] 22 17 30 22 40
[1] 40 30 22 17 15
[1]  TRUE FALSE FALSE  TRUE FALSE FALSE
```

#### Por qué funciona

`rep(..., times = 3)` repite el vector completo tres veces. `edades >= 18` produce un vector lógico que, usado entre corchetes, conserva las edades que cumplen la condición; `which()` devuelve las posiciones de esos `TRUE`. El índice `-1` excluye el primer elemento. `unique()` quita el 22 duplicado y `sort(..., decreasing = TRUE)` ordena el resultado de mayor a menor. `%in%` devuelve `TRUE` solo en las posiciones que contienen 15 o 30.

#### Conceptos utilizados

- `rep()` para repetir valores.
- Filtros lógicos y `which()`.
- Índices negativos.
- `sort()`, `unique()` y `%in%`.

#### Errores habituales

- Escribir `rep(c('par', 'impar'), each = 3)` cuando se pide repetir el vector completo: con `each` saldría `par par par impar impar impar`.
- Usar `edades[-1]` y esperar que modifique `edades`: el resultado hay que asignarlo para conservarlo.
- Confundir `sort(unique(edades))` con cambiar el vector original: ambas funciones devuelven un vector nuevo.

</details>

### Ejercicio 8. Matriz transpuesta y ausentes (integración)

Crea una matriz de 2 filas con `matrix(1:6, nrow = 2)`. Transpónla con `t()` y comprueba con `dim()` las dimensiones de ambas. Después crea `gastos = c(50, NA, 80, 60)`, calcula su suma y su media ignorando el ausente, y obtén los valores no ausentes con `!is.na()`.

<details>
<summary>Ver la solución del ejercicio 8</summary>

#### Resolución

```r
matriz = matrix(1:6, nrow = 2)
matriz
dim(matriz)

transpuesta = t(matriz)
transpuesta
dim(transpuesta)

gastos = c(50, NA, 80, 60)
sum(gastos, na.rm = TRUE)
mean(gastos, na.rm = TRUE)
gastos[!is.na(gastos)]
```

```text
     [,1] [,2] [,3]
[1,]    1    3    5
[2,]    2    4    6

[1] 2 3

     [,1] [,2]
[1,]    1    2
[2,]    3    4
[3,]    5    6

[1] 3 2

[1] 190
[1] 63.33333
[1] 50 80 60
```

#### Por qué funciona

`matrix(1:6, nrow = 2)` rellena la matriz por columnas, así que tiene 2 filas y 3 columnas. `t()` devuelve una matriz nueva con las filas y columnas intercambiadas: 3 filas y 2 columnas. En `gastos`, `na.rm = TRUE` hace que `sum()` y `mean()` calculen el resultado con los tres valores disponibles; `!is.na(gastos)` invierte el vector lógico de `is.na()` para quedarse con los no ausentes.

#### Conceptos utilizados

- `matrix()` y `t()`.
- `dim()` para consultar dimensiones.
- `NA`, `is.na()` y `na.rm = TRUE`.
- Negación con `!`.

#### Errores habituales

- Olvidar que `matrix()` rellena por columnas y esperar una matriz con las filas `1 2 3` y `4 5 6`.
- Calcular `sum(gastos)` sin `na.rm = TRUE`: el resultado sería `NA`.
- Escribir `gastos[is.na(gastos)]` para obtener los valores presentes: eso selecciona precisamente los ausentes.

</details>

## Mini-proyecto: informe de ventas

Combina vectores con nombre, comparaciones, matrices, totales y factores en un solo informe. Crea `ventas` con los valores 120, 140 y 90 para enero, febrero y marzo; crea `gastos` con 70, 80 y 60 con los mismos nombres. Calcula `ganancia` restando los vectores, guarda en `mes_mayor` el nombre del mes con mayor ganancia, construye `balance` con `rbind()`, añade una columna `total` con `rowSums()` y crea un factor ordenado `tamano` con los niveles `bajo`, `medio` y `alto`.

**Criterios de aceptación:** `ganancia` conserva los nombres de los meses; `mes_mayor` vale `"febrero"`; `balance` tiene dos filas y cuatro columnas; `tamano` muestra sus niveles en orden.

<details>
<summary>Ver una posible solución del mini-proyecto</summary>

#### Resolución

```r
ventas = c(enero = 120, febrero = 140, marzo = 90)
gastos = c(enero = 70, febrero = 80, marzo = 60)

ganancia = ventas - gastos
mes_mayor = names(ganancia)[ganancia == max(ganancia)]

balance = rbind(ventas, gastos)
balance_con_total = cbind(balance, total = rowSums(balance))

tamano = factor(
  c('medio', 'alto', 'bajo'),
  levels = c('bajo', 'medio', 'alto'),
  ordered = TRUE
)

ganancia
mes_mayor
balance_con_total
tamano
```

Resultados esperados, con el formato de impresión abreviado de R:

```text
enero febrero marzo
   50      60    30

[1] "febrero"

       enero febrero marzo total
ventas   120     140    90   350
gastos    70      80    60   210

[1] medio alto  bajo
Levels: bajo < medio < alto
```

#### Por qué funciona

La resta de vectores se aplica elemento a elemento y conserva los nombres: enero `120 - 70 = 50`, febrero `140 - 80 = 60` y marzo `90 - 60 = 30`. La comparación `ganancia == max(ganancia)` produce un filtro lógico que, aplicado a `names(ganancia)`, devuelve `"febrero"`. `rbind()` apila los vectores como filas y `rowSums()` genera un total por fila, por lo que `cbind()` puede añadirlo como cuarta columna. El factor ordenado recuerda el orden declarado en `levels`, aunque los valores se escriban en otro orden.

#### Conceptos utilizados

- Vectores con nombres y operaciones elemento a elemento.
- Filtros lógicos y `names()`.
- Matrices con `rbind()`, `rowSums()` y `cbind()`.
- Factores ordenados con `factor()`.

#### Errores habituales

- Restar los vectores en orden inverso: la ganancia sería negativa.
- Usar `colSums()` en lugar de `rowSums()`: la longitud no coincidiría con las dos filas.
- Declarar los niveles del factor en el orden en que aparecen los datos en lugar del orden deseado.

</details>
