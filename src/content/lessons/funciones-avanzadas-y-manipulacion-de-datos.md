---
title: 'Funciones avanzadas y manipulación de datos'
description: 'Aplicar funciones a colecciones, trabajar con texto y fechas, y transformar tablas con dplyr, el operador pipe y tidyr.'
course: r
order: 5
---

# Funciones avanzadas y manipulación de datos

R incluye cientos de funciones preparadas y una colección de paquetes que amplían sus capacidades. En esta lección veremos cómo aplicar una función a todos los elementos de un vector o una lista, cómo trabajar con texto y fechas y cómo transformar dataframes con dos paquetes muy habituales: **dplyr** y **tidyr**.

El hilo conductor será un pequeño dataframe de empleados, que usaremos para comprobar cada resultado:

```r
empleados = data.frame(
  nombre = c('Ana', 'Luis', 'Carlos', 'Sofía', 'Pedro'),
  departamento = c('Ventas', 'IT', 'Ventas', 'RRHH', 'Ventas'),
  salario = c(60000, 45000, 52000, 48000, 70000)
)

empleados
```

```text
   nombre departamento salario
1     Ana       Ventas   60000
2    Luis           IT   45000
3  Carlos       Ventas   52000
4   Sofía         RRHH   48000
5   Pedro       Ventas   70000
```

## Funciones predefinidas

Además de las que ya conocemos, R trae funciones para crear secuencias, ordenar, invertir, unir y convertir objetos. Estas son algunas de las más útiles:

| Función     | Qué hace                                                   |
| ----------- | ---------------------------------------------------------- |
| `seq()`     | Crea una secuencia de números                              |
| `sort()`    | Ordena los elementos de un vector                          |
| `rev()`     | Invierte el orden de los elementos                         |
| `str()`     | Muestra la estructura y el tipo de un objeto               |
| `summary()` | Resume cada columna o vector                               |
| `append()`  | Une dos vectores en uno                                    |
| `is.*()`    | Comprueba el tipo de un objeto y devuelve `TRUE` o `FALSE` |
| `as.*()`    | Convierte un objeto en otro tipo                           |

```r
seq(1, 10)
seq(1, 10, by = 2)
sort(c(4, 1, 3, 2))
rev(1:5)
```

```text
 [1]  1  2  3  4  5  6  7  8  9 10
[1] 1 3 5 7 9
[1] 1 2 3 4
[1] 5 4 3 2 1
```

La función `seq()` admite el argumento `by` para indicar el paso entre un número y el siguiente. `sort()` ordena de menor a mayor y `rev()` invierte el orden.

`str()` y `summary()` describen objetos. Con un dataframe muestran información distinta:

```r
str(empleados)
summary(empleados$salario)
```

```text
'data.frame':	5 obs. of  3 variables:
 $ nombre      : chr  "Ana" "Luis" "Carlos" "Sofía" ...
 $ departamento: chr  "Ventas" "IT" "Ventas" "RRHH" ...
 $ salario     : num  60000 45000 52000 48000 70000

   Min. 1st Qu.  Median    Mean 3rd Qu.    Max.
  45000   48000   52000   55000   60000   70000
```

`str()` muestra el tipo de cada columna y algunos valores; `summary()` calcula el mínimo, los cuartiles, la mediana, la media y el máximo de una columna numérica. Aplicado al dataframe completo, repite ese resumen en cada columna y cuenta las categorías del texto.

`append()` une dos vectores. Las funciones `is.*()` comprueban el tipo y las `as.*()` lo convierten:

```r
append(c(1, 2, 3), c(8, 9, 10))
is.vector(1:3)
is.matrix(1:3)
is.list(as.list(1:3))
```

```text
[1]  1  2  3  8  9 10
[1] TRUE
[1] FALSE
[1] TRUE
```

```r
matriz = as.matrix(1:4)
class(matriz)
dim(matriz)
```

```text
[1] "matrix" "array"
[1] 4 1
```

`as.matrix()` convierte el vector en una matriz de cuatro filas y una columna. `dim()` confirma sus dimensiones.

> **Consejo:** cuando dudes de qué hace una función, escribe `?nombre_funcion` en la consola. La ayuda muestra los argumentos, los valores que devuelve y ejemplos que puedes ejecutar.

## Aplicar funciones a vectores y listas

Muchas veces queremos aplicar la misma operación a cada elemento de una colección. Se podría escribir un bucle `for`, pero R ofrece `sapply()` y `lapply()` para hacerlo en una sola línea.

```r
sumar_diez = function(x) {
  return(x + 10)
}

sapply(c(1, 2, 3), sumar_diez)
lapply(c(1, 2, 3), sumar_diez)
```

```text
[1] 11 12 13

[[1]]
[1] 11

[[2]]
[1] 12

[[3]]
[1] 13
```

`sapply()` —_simplify apply_— devuelve un vector cuando puede simplificar el resultado. `lapply()` —_list apply_— devuelve siempre una lista, aunque cada elemento sea un número.

La diferencia importa cuando el resultado de la función no es un valor único:

```r
sapply(empleados$salario, function(x) x * 1.1)
```

```text
[1] 66000 49500 57200 52800 77000
```

La misma idea sirve para listas heterogéneas. `lapply()` aplica la función a cada objeto y conserva la estructura de lista.

> **Advertencia:** no confundas `sapply()` con `apply()`. `apply()` se usa sobre matrices o dataframes para recorrer filas o columnas; `sapply()` recorre los elementos de un vector o una lista.

## Funciones anónimas

Una **función anónima** es una función sin nombre. Se define en el mismo lugar donde se usa y sirve para operaciones cortas que no necesitan reutilizarse:

```r
sapply(c(1, 2, 3, 4), function(x) x + 2)
```

```text
[1] 3 4 5 6
```

La función `function(x) x + 2` no tiene nombre; solo existe durante esa llamada. Si el cuerpo necesita varias instrucciones, se usan llaves:

```r
sapply(c(1, 2, 3), function(x) {
  doble = x * 2
  return(doble + 1)
})
```

```text
[1] 3 5 7
```

> **Consejo:** si la función anónima ocupa más de tres o cuatro líneas, dale un nombre. El código será más fácil de leer y podrás reutilizarla.

## Funciones matemáticas

R incorpora las operaciones matemáticas habituales. Muchas funcionan igual con un número, con un vector o con una matriz:

| Función   | Qué calcula                       |
| --------- | --------------------------------- |
| `abs()`   | Valor absoluto                    |
| `sum()`   | Suma de todos los elementos       |
| `mean()`  | Media aritmética                  |
| `min()`   | Valor mínimo                      |
| `max()`   | Valor máximo                      |
| `round()` | Redondeo a un número de decimales |

```r
abs(-7)
abs(c(-3, 4, -5))
sum(1, 2, 3)
mean(c(1, 2, 3, 4, 5))
round(3.14159, 2)
```

```text
[1] 7
[1] 3 4 5
[1] 6
[1] 3
[1] 3.14
```

`sum()` también suma los elementos de un vector o una matriz. `mean()`, `min()` y `max()` recorren todos los valores:

```r
matriz = matrix(1:12, nrow = 3)

mean(matriz)
min(matriz)
max(matriz)
```

```text
[1] 6.5
[1] 1
[1] 12
```

La media de la matriz es 6.5 porque suma sus doce valores, 78, y divide entre 12.

> **Advertencia:** si un vector contiene `NA`, `mean()` devuelve `NA`. Añade `na.rm = TRUE` para ignorar los valores ausentes: `mean(empleados$salario, na.rm = TRUE)`.

## Expresiones regulares

Una **expresión regular** es un patrón que describe un conjunto de textos. Se usa para buscar coincidencias dentro de cadenas de caracteres.

- `grepl(patron, texto)` devuelve `TRUE` o `FALSE` por cada elemento.
- `grep(patron, texto)` devuelve las posiciones donde aparece el patrón.

```r
frutas = c('manzana', 'pera', 'banana')

grepl('ana', frutas)
grep('ana', frutas)
```

```text
[1]  TRUE FALSE  TRUE
[1] 1 3
```

`grepl()` indica que el patrón aparece en la primera y la tercera fruta. `grep()` devuelve sus posiciones.

También se puede buscar dentro de un vector numérico. R convierte los números a texto para compararlos:

```r
numeros = c(1, 3, 4, 5, 8)

grep(3, numeros)
grepl(3, numeros)
```

```text
[1] 2
[1] FALSE  TRUE FALSE FALSE FALSE
```

El 3 está en la posición 2, así que `grepl()` devuelve `TRUE` solo en esa posición.

> **Advertencia:** en una expresión regular, el punto `.` significa «cualquier carácter». Para buscar un punto literal hay que escaparlo con `\\.`. Por ejemplo, `grep('\\.', c('A.10', 'B20'))` encuentra el primero.

## Fechas y horas

R tiene un tipo de dato específico para las fechas, `Date`, y otro para fecha y hora, `POSIXlt` o `POSIXct`. No es lo mismo que una cadena de texto.

```r
hoy = Sys.Date()
class(hoy)
```

```text
[1] "Date"
```

`Sys.Date()` devuelve la fecha actual. Para convertir texto en fecha se usa `as.Date()`:

```r
fecha_texto = '2025-01-01'
class(fecha_texto)

fecha = as.Date(fecha_texto)
fecha
class(fecha)
```

```text
[1] "character"
[1] "2025-01-01"
[1] "Date"
```

El texto y la fecha se imprimen parecido, pero solo la fecha se puede restar, comparar y formatear como tal.

Si la fecha viene en otro formato, se indica con `format`:

```r
format(fecha, '%d/%m/%Y')
as.Date('01/02/2025', format = '%d/%m/%Y')
```

```text
[1] "01/01/2025"
[1] "2025-02-01"
```

Los códigos más usados son:

| Código | Significado           |
| ------ | --------------------- |
| `%Y`   | Año con cuatro cifras |
| `%m`   | Mes con dos cifras    |
| `%d`   | Día con dos cifras    |
| `%H`   | Hora en formato 24 h  |
| `%M`   | Minutos               |
| `%S`   | Segundos              |

Para fecha y hora se usa `strptime()`:

```r
momento = strptime('2025-01-01 14:30:00', format = '%Y-%m-%d %H:%M:%S')
class(momento)
format(momento, '%Y-%m-%d %H:%M')
format(momento, '%H:%M')
```

```text
[1] "POSIXlt" "POSIXt"
[1] "2025-01-01 14:30"
[1] "14:30"
```

`Sys.time()` devuelve la fecha y la hora actuales. `format()` permite mostrar solo la parte que interesa.

> **Advertencia:** no compares fechas guardadas como texto. `'2025-10-01' > '2025-9-30'` compara carácter a carácter y puede dar un resultado engañoso. Convierte primero con `as.Date()`.

## Manipulación de datos con dplyr

**dplyr** es un paquete que ofrece funciones sencillas para filtrar, seleccionar, ordenar, agrupar y resumir dataframes. Se instala una sola vez y se carga en cada sesión:

```r
install.packages('dplyr')
library(dplyr)
```

Los **verbos** principales de dplyr son:

| Función       | Qué hace                                   |
| ------------- | ------------------------------------------ |
| `filter()`    | Selecciona filas que cumplen una condición |
| `select()`    | Selecciona columnas                        |
| `slice()`     | Selecciona filas por posición              |
| `arrange()`   | Ordena filas por una o varias columnas     |
| `rename()`    | Cambia el nombre de una columna            |
| `distinct()`  | Obtiene los valores únicos                 |
| `mutate()`    | Crea o modifica columnas                   |
| `summarise()` | Calcula resúmenes                          |
| `group_by()`  | Agrupa filas para resumirlas por grupos    |

```r
filter(empleados, salario > 50000)
```

```text
   nombre departamento salario
1     Ana       Ventas   60000
2  Carlos       Ventas   52000
3   Pedro       Ventas   70000
```

Se pueden combinar condiciones separándolas por comas; todas deben cumplirse:

```r
filter(empleados, departamento == 'Ventas', salario < 70000)
```

```text
   nombre departamento salario
1     Ana       Ventas   60000
2  Carlos       Ventas   52000
```

`select()` se queda con las columnas indicadas:

```r
select(empleados, nombre, salario)
```

```text
   nombre salario
1     Ana   60000
2    Luis   45000
3  Carlos   52000
4   Sofía   48000
5   Pedro   70000
```

`slice()` selecciona por posición y `arrange()` ordena:

```r
slice(empleados, 2:4)
arrange(empleados, salario)
arrange(empleados, desc(salario))
```

```text
   nombre departamento salario
1    Luis           IT   45000
2  Carlos       Ventas   52000
3   Sofía         RRHH   48000

   nombre departamento salario
1    Luis           IT   45000
2   Sofía         RRHH   48000
3  Carlos       Ventas   52000
4     Ana       Ventas   60000
5   Pedro       Ventas   70000

   nombre departamento salario
1   Pedro       Ventas   70000
2     Ana       Ventas   60000
3  Carlos       Ventas   52000
4   Sofía         RRHH   48000
5    Luis           IT   45000
```

`desc()` invierte el orden de una columna dentro de `arrange()`.

`rename()` cambia el nombre de una columna y `distinct()` elimina duplicados:

```r
rename(empleados, area = departamento)
```

```text
   nombre       area salario
1     Ana     Ventas   60000
2    Luis         IT   45000
3  Carlos     Ventas   52000
4   Sofía       RRHH   48000
5   Pedro     Ventas   70000
```

```r
distinct(empleados, departamento)
```

```text
  departamento
1       Ventas
2           IT
3         RRHH
```

`mutate()` crea columnas nuevas a partir de las existentes:

```r
mutate(empleados, bonus = salario * 0.1)
```

```text
   nombre departamento salario bonus
1     Ana       Ventas   60000  6000
2    Luis           IT   45000  4500
3  Carlos       Ventas   52000  5200
4   Sofía         RRHH   48000  4800
5   Pedro       Ventas   70000  7000
```

`summarise()` reduce toda la tabla a un resumen. `n()` cuenta las filas:

```r
summarise(empleados, media = mean(salario), personas = n())
```

```text
  media personas
1 55000        5
```

Para resumir por grupos se combinan `group_by()` y `summarise()`:

```r
empleados %>%
  group_by(departamento) %>%
  summarise(salario_promedio = mean(salario))
```

```text
# A tibble: 3 × 2
  departamento salario_promedio
  <chr>                   <dbl>
1 IT                     45000
2 RRHH                   48000
3 Ventas                 60667.
```

El resultado es un **tibble**, una variante de dataframe que se imprime con la cabecera `# A tibble` y el tipo de cada columna.

> **Consejo:** dplyr escribe los nombres de las columnas sin comillas dentro de sus funciones: `filter(empleados, salario > 50000)`, no `filter(empleados, 'salario' > 50000)`.

> **Advertencia:** dplyr tiene funciones que se llaman igual que otras de R, como `filter()`. Si un paquete posterior las sobrescribe, puedes escribir `dplyr::filter()` para indicar explícitamente cuál quieres.

Para ver una muestra aleatoria de filas están `sample_n()` y `slice_sample()`. El resultado cambia en cada ejecución; si necesitas reproducirlo, fija la semilla con `set.seed()`.

## Operador pipe

El operador **pipe** `%>%` encadena operaciones: toma el resultado de la izquierda y lo pasa como primer argumento de la función de la derecha. Así se lee la secuencia de transformaciones de arriba abajo.

![Esquema de un pipe que pasa un dataframe por filter, arrange y mutate hasta el resultado final](/images/dplyr-pipe.svg)

```r
empleados %>%
  filter(salario > 50000) %>%
  arrange(desc(salario)) %>%
  select(nombre, departamento, salario)
```

```text
   nombre departamento salario
1   Pedro       Ventas   70000
2     Ana       Ventas   60000
3  Carlos       Ventas   52000
```

Sin pipe, la misma consulta obliga a leer las funciones de dentro hacia fuera:

```r
select(arrange(filter(empleados, salario > 50000), desc(salario)), nombre, departamento, salario)
```

El pipe no cambia el resultado: solo mejora la legibilidad. Cada paso recibe el dataframe que devolvió el anterior, por eso no hay que repetir `empleados` en cada función.

> **Consejo:** coloca cada paso en una línea y alinea el `%>%` al final de la línea anterior. Así la consulta se lee como una lista de instrucciones.

> **Advertencia:** `%>%` lo proporciona el paquete magrittr y dplyr lo reexporta, así que debe estar cargado con `library(dplyr)`. R moderno incorpora además el pipe nativo `|>`, que funciona de forma parecida sin cargar ningún paquete.

## Limpieza de datos con tidyr

**tidyr** es un paquete del mismo ecosistema que dplyr. Sirve para reorganizar tablas entre formato **ancho** —una columna por cada variable— y formato **largo** —una fila por cada observación—, y para separar o unir columnas.

```r
install.packages('tidyr')
library(tidyr)
```

Partimos de una tabla ancha con un producto por fila y un mes por columna:

```r
ventas_anuales = data.frame(
  producto = c('Manzanas', 'Bananas'),
  enero = c(100, 150),
  febrero = c(110, 140)
)

ventas_anuales
```

```text
  producto enero febrero
1 Manzanas   100     110
2  Bananas   150     140
```

`gather()` reúne varias columnas en dos: una con el nombre de la columna original y otra con su valor.

```r
ventas_largas = gather(ventas_anuales, mes, ventas, enero:febrero)
ventas_largas
```

```text
  producto     mes ventas
1 Manzanas   enero    100
2  Bananas   enero    150
3 Manzanas febrero    110
4  Bananas febrero    140
```

`spread()` hace lo contrario: reparte una columna de claves en varias columnas.

```r
spread(ventas_largas, mes, ventas)
```

```text
  producto enero febrero
1  Bananas   150     140
2 Manzanas   100     110
```

`separate()` divide una columna en varias usando un separador:

```r
codigos = data.frame(codigo = c('A.10', 'B.20'))

codigos_separados = separate(
  codigos,
  codigo,
  into = c('letra', 'numero'),
  sep = '\\.',
  convert = TRUE
)

codigos_separados
```

```text
  letra numero
1     A     10
2     B     20
```

El argumento `convert = TRUE` convierte los números de texto a numéricos. Sin él, la columna `numero` sería de tipo carácter.

`unite()` vuelve a juntar dos columnas con un separador:

```r
unite(codigos_separados, codigo, letra, numero, sep = '.')
```

```text
  codigo
1  A.10
2  B.20
```

> **Advertencia:** `sep` se interpreta como una expresión regular. Un punto sin escapar, `sep = '.'`, coincide con cualquier carácter. Para separar por un punto literal hay que escribir `sep = '\\.'`.

> **Consejo:** las versiones modernas de tidyr recomiendan `pivot_longer()` y `pivot_wider()` en lugar de `gather()` y `spread()`. Las funciones antiguas siguen funcionando, pero la documentación actual las considera supersedidas y propone las nuevas para las tablas nuevas. La misma tabla larga se obtiene con `pivot_longer(ventas_anuales, cols = c(enero, febrero), names_to = 'mes', values_to = 'ventas')`.

## Resumen

- `seq()`, `sort()`, `rev()`, `append()`, `is.*()` y `as.*()` amplían las operaciones básicas sobre objetos.
- `sapply()` devuelve un resultado simplificado; `lapply()` devuelve siempre una lista.
- Las funciones anónimas se definen en la misma llamada y no tienen nombre.
- `abs()`, `sum()`, `mean()`, `min()`, `max()` y `round()` son funciones matemáticas vectorizadas.
- `grepl()` y `grep()` buscan patrones dentro de texto.
- `as.Date()` y `strptime()` convierten texto en fechas y horas; `format()` las presenta.
- dplyr transforma dataframes con `filter()`, `select()`, `arrange()`, `mutate()`, `group_by()` y `summarise()`.
- El pipe `%>%` encadena pasos y hace legible la secuencia.
- tidyr reorganiza tablas con `gather()`, `spread()`, `separate()` y `unite()`.

## Ejercicios

### Ejercicio 1. Separar calificaciones (aplicación)

Parte de este dataframe con las notas de tres estudiantes. Las columnas `matematicas_fisica` e `historia_literatura` contienen dos notas separadas por una coma. Sepáralas en cuatro columnas numéricas.

```r
datos = data.frame(
  estudiantes = c('Ana', 'Luis', 'Carlos'),
  matematicas_fisica = c('80,85', '75,90', '95,88'),
  historia_literatura = c('78,92', '85,87', '90,80')
)
```

<details>
<summary>Ver la solución del ejercicio 1</summary>

#### Resolución

```r
library(tidyr)

datos2 = separate(
  datos,
  matematicas_fisica,
  into = c('matematicas', 'fisica'),
  sep = ',',
  convert = TRUE
)

datos_final = separate(
  datos2,
  historia_literatura,
  into = c('historia', 'literatura'),
  sep = ',',
  convert = TRUE
)

datos_final
```

```text
  estudiantes matematicas fisica historia literatura
1         Ana          80     85       78         92
2        Luis          75     90       85         87
3      Carlos          95     88       90         80
```

#### Por qué funciona

`separate()` recibe el dataframe, la columna que se va a dividir, los nombres de las nuevas columnas y el separador. La primera llamada crea `matematicas` y `fisica`; la segunda trabaja sobre el resultado y crea `historia` y `literatura`. `convert = TRUE` transforma las notas de texto a números.

#### Conceptos utilizados

- `separate()` de tidyr.
- Separación por un carácter concreto.
- Conversión de texto a número con `convert = TRUE`.
- Encadenamiento de transformaciones sobre un dataframe.

#### Errores habituales

- Olvidar `convert = TRUE`: las notas quedarían como texto y no se podrían promediar.
- Usar `sep = ''`: separaría cada carácter, no cada nota.
- Aplicar la segunda separación sobre el dataframe original en lugar del que ya contiene las dos primeras columnas.

</details>

### Ejercicio 2. Separar con pipes (integración)

Resuelve el ejercicio anterior con un único pipe, sin crear `datos2`.

<details>
<summary>Ver la solución del ejercicio 2</summary>

#### Resolución

```r
library(dplyr)
library(tidyr)

datos_pipe = datos %>%
  separate(
    matematicas_fisica,
    into = c('matematicas', 'fisica'),
    sep = ',',
    convert = TRUE
  ) %>%
  separate(
    historia_literatura,
    into = c('historia', 'literatura'),
    sep = ',',
    convert = TRUE
  )

datos_pipe
```

El resultado es el mismo dataframe de cuatro columnas numéricas del ejercicio 1.

#### Por qué funciona

El pipe pasa el resultado de la primera `separate()` como primer argumento de la segunda. Así no hace falta guardar un objeto intermedio ni repetir el nombre del dataframe. Cada paso recibe una tabla con una columna menos y dos columnas nuevas.

#### Conceptos utilizados

- Operador pipe `%>%`.
- `separate()` encadenada.
- Reutilización del resultado de cada paso.

#### Errores habituales

- Cargar dplyr pero no tidyr: `separate()` no estaría disponible.
- Poner el dataframe como primer argumento dentro del pipe: se duplicaría y la llamada fallaría.
- Olvidar `convert = TRUE` en alguno de los dos pasos.

</details>

### Ejercicio 3. Pasar ventas a formato largo (aplicación)

Transforma este dataframe de productos y meses en una tabla de tres columnas: `producto`, `mes` y `ventas`.

```r
datos = data.frame(
  producto = c('Manzanas', 'Bananas', 'Naranjas'),
  enero = c(100, 150, 130),
  febrero = c(110, 140, 130),
  marzo = c(105, 155, 125)
)
```

<details>
<summary>Ver la solución del ejercicio 3</summary>

#### Resolución

```r
library(tidyr)

datos_largos = gather(datos, mes, ventas, enero:marzo)
datos_largos
```

```text
   producto     mes ventas
1  Manzanas   enero    100
2   Bananas   enero    150
3  Naranjas   enero    130
4  Manzanas febrero    110
5   Bananas febrero    140
6  Naranjas febrero    130
7  Manzanas   marzo    105
8   Bananas   marzo    155
9  Naranjas   marzo    125
```

Con tidyr moderno, la misma operación se escribe así:

```r
pivot_longer(datos, cols = c(enero, febrero, marzo), names_to = 'mes', values_to = 'ventas')
```

#### Por qué funciona

`gather()` recibe las columnas que se van a reunir —`enero:marzo`— y crea dos columnas nuevas: `mes` guarda el nombre de la columna original y `ventas` su valor. Cada combinación de producto y mes produce una fila.

#### Conceptos utilizados

- Formato ancho y formato largo.
- `gather()` de tidyr.
- Selección de un rango de columnas con `:`.

#### Errores habituales

- Invertir el orden de los nombres: el primero recibe las claves —los meses— y el segundo los valores.
- Incluir `producto` en el rango de columnas que se reúnen: se perdería la columna identificadora.
- Usar `spread()` en lugar de `gather()`: haría la operación contraria.

</details>

### Ejercicio 4. Filtrar empleados (aplicación)

Del dataframe `empleados` de la lección, selecciona quienes tienen un salario mayor que 50 000 y trabajan en el departamento de Ventas. Usa `filter()`.

<details>
<summary>Ver la solución del ejercicio 4</summary>

#### Resolución

```r
library(dplyr)

filter(empleados, salario > 50000, departamento == 'Ventas')
```

```text
   nombre departamento salario
1     Ana       Ventas   60000
2  Carlos       Ventas   52000
3   Pedro       Ventas   70000
```

#### Por qué funciona

`filter()` evalúa cada condición fila a fila. Al separar las condiciones con comas, se combinan con AND: solo se conservan las filas que cumplen las dos. Luis y Sofía quedan fuera por el salario o por el departamento.

#### Conceptos utilizados

- `filter()` de dplyr.
- Comparaciones numéricas y de texto.
- Condiciones múltiples con AND.

#### Errores habituales

- Escribir `departamento = 'Ventas'`: `=` asigna o nombra argumentos; para comparar se usa `==`.
- Poner el nombre de la columna entre comillas: dentro de dplyr se escribe sin comillas.
- Usar `&&` en lugar de una coma o `&`: la forma doble no evalúa la columna completa.

</details>

### Ejercicio 5. Filtrar con pipes (integración)

Obtén el mismo resultado del ejercicio 4 usando el operador pipe y dos pasos de filtrado.

<details>
<summary>Ver la solución del ejercicio 5</summary>

#### Resolución

```r
empleados %>%
  filter(salario > 50000) %>%
  filter(departamento == 'Ventas')
```

```text
   nombre departamento salario
1     Ana       Ventas   60000
2  Carlos       Ventas   52000
3   Pedro       Ventas   70000
```

#### Por qué funciona

El primer `filter()` conserva las filas con salario alto y devuelve un dataframe. El pipe lo pasa al segundo `filter()`, que se queda con las de Ventas. El resultado final coincide con el del ejercicio 4, pero la consulta se lee como dos pasos independientes.

#### Conceptos utilizados

- Pipe `%>%`.
- `filter()` encadenado.
- Composición de transformaciones.

#### Errores habituales

- Olvidar `library(dplyr)`: el pipe y `filter()` no estarían disponibles.
- Repetir `empleados` dentro del segundo `filter()`: se ignoraría el resultado del primero.
- Colocar el pipe al principio de la línea en lugar del final de la anterior, que rompe la lectura habitual.

</details>

### Ejercicio 6. Seleccionar columnas (aplicación)

Del dataframe `empleados`, selecciona solo las columnas `nombre` y `salario`.

<details>
<summary>Ver la solución del ejercicio 6</summary>

#### Resolución

```r
select(empleados, nombre, salario)
```

```text
   nombre salario
1     Ana   60000
2    Luis   45000
3  Carlos   52000
4   Sofía   48000
5   Pedro   70000
```

#### Por qué funciona

`select()` devuelve un dataframe con las columnas indicadas, en el orden en que se escriben. No modifica el dataframe original: crea uno nuevo.

#### Conceptos utilizados

- `select()` de dplyr.
- Nombres de columnas sin comillas.
- Diferencia entre seleccionar y modificar.

#### Errores habituales

- Escribir `select(empleados, 'nombre', 'salario')`: dplyr espera los nombres sin comillas.
- Usar `$` y esperar un dataframe: `empleados$nombre` devuelve un vector.
- Asignar el resultado a `empleados` si no se quiere perder el resto de columnas.

</details>

### Ejercicio 7. Crear una columna con mutate (aplicación)

Añade al dataframe `empleados` una columna `bonus` que sea el 10 % del salario.

<details>
<summary>Ver la solución del ejercicio 7</summary>

#### Resolución

```r
mutate(empleados, bonus = salario * 0.1)
```

```text
   nombre departamento salario bonus
1     Ana       Ventas   60000  6000
2    Luis           IT   45000  4500
3  Carlos       Ventas   52000  5200
4   Sofía         RRHH   48000  4800
5   Pedro       Ventas   70000  7000
```

#### Por qué funciona

`mutate()` evalúa la expresión `salario * 0.1` para cada fila y guarda el resultado en la columna nueva `bonus`. La operación se aplica a toda la columna de una vez, sin necesidad de un bucle.

#### Conceptos utilizados

- `mutate()` de dplyr.
- Operaciones vectorizadas entre columnas.
- Creación de columnas calculadas.

#### Errores habituales

- Escribir `bonus == salario * 0.1`: `==` compara, no crea una columna.
- Usar `empleados$bonus = ...` dentro de `mutate()`: se duplica la asignación.
- Multiplicar por 10 en lugar de 0.1 si se busca el 10 %.

</details>

### Ejercicio 8. Salario medio por departamento (integración)

Calcula el salario promedio de los empleados agrupando por departamento con `group_by()` y `summarise()`.

<details>
<summary>Ver la solución del ejercicio 8</summary>

#### Resolución

```r
empleados %>%
  group_by(departamento) %>%
  summarise(salario_promedio = mean(salario))
```

```text
# A tibble: 3 × 2
  departamento salario_promedio
  <chr>                   <dbl>
1 IT                     45000
2 RRHH                   48000
3 Ventas                 60667.
```

#### Por qué funciona

`group_by()` divide las filas en grupos según los valores de `departamento`. Después, `summarise()` aplica `mean(salario)` a cada grupo y devuelve una fila por grupo. El resultado es un tibble, la versión de dataframe que usa dplyr.

#### Conceptos utilizados

- `group_by()` y `summarise()`.
- Funciones de resumen dentro de grupos.
- Tibbles.

#### Errores habituales

- Poner `summarise()` antes de `group_by()`: se calcularía una sola media global.
- Usar `mean()` sin indicar la columna: dentro de `summarise()` hay que nombrar la variable.
- Olvidar que un grupo puede tener un solo empleado, como RRHH.

</details>

### Ejercicio 9. Ordenar por salario (aplicación)

Ordena los empleados por salario de mayor a menor con `arrange()`.

<details>
<summary>Ver la solución del ejercicio 9</summary>

#### Resolución

```r
arrange(empleados, desc(salario))
```

```text
   nombre departamento salario
1   Pedro       Ventas   70000
2     Ana       Ventas   60000
3  Carlos       Ventas   52000
4   Sofía         RRHH   48000
5    Luis           IT   45000
```

#### Por qué funciona

`arrange()` ordena de menor a mayor por defecto. `desc()` invierte el criterio de esa columna, así que el salario más alto queda primero. Se pueden indicar varias columnas para desempatar.

#### Conceptos utilizados

- `arrange()` de dplyr.
- `desc()` para orden descendente.
- Ordenación por columnas.

#### Errores habituales

- Usar `order()` de R base dentro de `arrange()`: no es necesario y puede confundir.
- Escribir `desc = salario`: `desc()` es una función que envuelve la columna.
- Ordenar por `nombre` cuando se pide por salario.

</details>

## Mini-proyecto: panel de pedidos

Crea un script `pedidos.R` que prepare un pequeño panel de ventas. Parte de estos datos:

```r
pedidos = data.frame(
  cliente = c('Ana', 'Luis', 'Ana', 'Sofía', 'Luis'),
  fecha = c('2025-01-05', '2025-01-07', '2025-02-01', '2025-02-03', '2025-02-10'),
  importe = c(120, 80, 200, 50, 300)
)
```

1. Convierte `fecha` al tipo `Date` y crea una columna `mes` con el formato `'2025-01'`.
2. Crea `destacados`: los pedidos con importe mayor que 100, con las columnas `cliente`, `fecha` e `importe`, ordenados de mayor a menor importe.
3. Crea `resumen`: el total facturado y el número de pedidos por cliente, ordenado de mayor a menor total.
4. Muestra ambos objetos y comprueba con `class()` que `fecha` es de tipo `Date`.

**Criterios de aceptación:** `fecha` es de tipo `Date`; `destacados` contiene tres filas —Luis 300, Ana 200 y Ana 120—; `resumen` muestra Luis con 380 y 2 pedidos, Ana con 320 y 2 pedidos, y Sofía con 50 y 1 pedido.

<details>
<summary>Ver una posible solución del mini-proyecto</summary>

#### Resolución

```r
library(dplyr)

pedidos = data.frame(
  cliente = c('Ana', 'Luis', 'Ana', 'Sofía', 'Luis'),
  fecha = c('2025-01-05', '2025-01-07', '2025-02-01', '2025-02-03', '2025-02-10'),
  importe = c(120, 80, 200, 50, 300)
)

pedidos = pedidos %>%
  mutate(
    fecha = as.Date(fecha),
    mes = format(fecha, '%Y-%m')
  )

destacados = pedidos %>%
  filter(importe > 100) %>%
  select(cliente, fecha, importe) %>%
  arrange(desc(importe))

resumen = pedidos %>%
  group_by(cliente) %>%
  summarise(total = sum(importe), pedidos = n()) %>%
  arrange(desc(total))

class(pedidos$fecha)
destacados
resumen
```

```text
[1] "Date"

  cliente      fecha importe
1    Luis 2025-02-10     300
2     Ana 2025-02-01     200
3     Ana 2025-01-05     120

# A tibble: 3 × 3
  cliente total pedidos
  <chr>   <dbl>   <int>
1 Luis      380       2
2 Ana       320       2
3 Sofía      50       1
```

#### Por qué funciona

`mutate()` convierte la columna `fecha` con `as.Date()` y, como los pasos se evalúan en orden, `mes` ya recibe la fecha convertida. En `destacados`, `filter()` descarta los importes bajos, `select()` conserva las columnas pedidas y `arrange(desc(importe))` ordena de mayor a menor. En `resumen`, `group_by()` reúne los pedidos de cada cliente, `summarise()` calcula el total y cuenta las filas con `n()`, y el último `arrange()` ordena los grupos por total.

#### Conceptos utilizados

- Conversión de fechas con `as.Date()` y formato con `format()`.
- `mutate()` para crear columnas.
- `filter()`, `select()` y `arrange()`.
- `group_by()`, `summarise()`, `sum()` y `n()`.
- Operador pipe.

#### Errores habituales

- Convertir la fecha después de crear `mes`: el formato se aplicaría sobre texto y no sobre una fecha.
- Filtrar después de agrupar: se perderían pedidos que deben contar en el total.
- Usar `n` sin paréntesis: `n()` es la función que cuenta filas.
- Ordenar `resumen` por `cliente` en lugar de por `total`.

</details>
