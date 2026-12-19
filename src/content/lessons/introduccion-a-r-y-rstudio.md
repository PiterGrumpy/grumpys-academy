---
title: 'Introducción a R y RStudio'
description: 'Instalar R y RStudio, usar la consola y dar los primeros pasos con operaciones, variables y tipos de datos.'
course: r
order: 1
---

# Introducción a R y RStudio

**R** es un lenguaje de programación pensado para trabajar con datos y estadística. Se usa sobre todo para analizar datos, calcular resúmenes estadísticos, crear gráficos y automatizar tareas repetitivas. **RStudio** es un entorno de desarrollo —un programa que reúne herramientas para escribir, ejecutar y revisar código— que se apoya en R para funcionar.

Una forma de recordar la diferencia: R es el motor y RStudio es el panel de control. Necesitas ambos y se instalan por separado.

## Instalar R y RStudio

1. Descarga **R** desde [CRAN](https://cloud.r-project.org/). Elige el instalador de tu sistema operativo y acepta las opciones por defecto.
2. Descarga **RStudio Desktop** desde [Posit](https://posit.co/downloads/). Instálalo después de R, porque RStudio lo necesita para ejecutar código.

> **Consejo:** instala primero R y comprueba que RStudio se abre sin errores. Si RStudio no encuentra R, reinicia el ordenador antes de buscar otras soluciones.

Al abrir RStudio verás varias zonas. Las que usaremos al principio son:

| Zona                  | Para qué sirve                                                         |
| --------------------- | ---------------------------------------------------------------------- |
| **Console**           | Ejecuta una expresión al pulsar `Enter` y muestra el resultado.        |
| **Environment**       | Lista los objetos —variables— que has creado y su valor.               |
| **History**           | Guarda las órdenes ejecutadas; haz doble clic en una para repetirla.   |
| **Editor de scripts** | Zona donde escribes y guardas archivos `.R` para volver a ejecutarlos. |
| **Files / Help**      | Explora archivos y consulta la documentación.                          |

![Ventana de RStudio con la consola mostrando una suma y la creación de un vector, y el panel Environment con las variables](/images/r-consola.svg)

Puedes escribir directamente en la consola para probar ideas, pero guarda el código importante en un **script**: un archivo de texto con instrucciones que puedes volver a ejecutar. Así tu trabajo es **reproducible**, es decir, otra persona —o tú dentro de un mes— puede obtener el mismo resultado.

Para crear, guardar y ejecutar un script en RStudio:

1. Abre un archivo nuevo con **File > New File > R Script**.
2. Escribe el código y guárdalo con **File > Save** (`Ctrl+S`) con la extensión `.R`, por ejemplo `primeros_pasos.R`.
3. Ejecuta una línea o la selección con `Ctrl+Enter` (`Cmd+Enter` en macOS). Para ejecutar el archivo completo pulsa **Source** en el editor o escribe `source('primeros_pasos.R')` en la consola.

> **Consejo:** guarda el script en una carpeta dedicada al proyecto y ejecútalo de principio a fin antes de darlo por terminado. Así compruebas que no depende de valores que quedaron en la consola de una sesión anterior.

Para limpiar la consola usa `Ctrl+L` (`Cmd+L` en macOS). Para escribir una nota en el código, usa `#`: R ignora todo lo que aparece detrás de la almohadilla en esa línea.

```r
# Esto es un comentario: R no lo ejecuta
print('Hola desde R')
```

```text
[1] "Hola desde R"
```

`print()` muestra un valor por pantalla. En la consola también puedes escribir solo el valor y pulsar `Enter`: R muestra el resultado automáticamente.

## La consola como calculadora

Antes de crear variables, conviene probar R como una calculadora. Los operadores básicos son `+` (suma), `-` (resta), `*` (multiplicación) y `/` (división). Los paréntesis agrupan operaciones y se resuelven primero.

```r
2 + 3
10 - 4
(2 + 3) * 4
7 / 2
```

```text
[1] 5
[1] 6
[1] 20
[1] 3.5
```

La división `/` devuelve un número con decimales, aunque el resultado sea entero.

También puedes usar la potencia `^` y el resto de una división entera `%%`:

```r
2 ^ 3    # 2 elevado a 3
7 %% 3   # resto de dividir 7 entre 3
7 %/% 3  # cuántas veces cabe el 3 en el 7
```

```text
[1] 8
[1] 1
[1] 2
```

> **Consejo:** R también acepta `**` como alias de `^`, pero en la documentación y en este curso usamos `^` porque se distingue mejor de la multiplicación `*`.

## Variables

Una **variable** es un nombre que guarda un valor para usarlo después. En R se crea asignándole un valor con `=`:

```r
numero = 10
numero
```

```text
[1] 10
```

Puedes asignar texto, números y resultados de operaciones:

```r
nombre = 'Ana'
numero = 10
suma = 4 + 5
nombre
numero
suma
```

```text
[1] "Ana"
[1] 10
[1] 9
```

R también admite el operador `<-`, que se lee «recibe» y hace exactamente lo mismo: `numero <- 10` y `numero = 10` son equivalentes. Es la forma tradicional y aparece en gran parte de la documentación de R, así que conviene reconocerla aunque en este curso usemos `=` por comodidad.

> **Advertencia:** dentro de los paréntesis de una función, `=` no crea una variable: nombra un argumento, como en `print(x = 'Hola')`. Para comparar dos valores usa `==`, nunca `=`.

Si asignas un valor nuevo a una variable que ya existía, su contenido cambia. El lado derecho se calcula antes de guardarse, así que puedes usar el valor anterior:

```r
numero = 10
numero = numero + 5
numero
```

```text
[1] 15
```

### Nombres de variables

Los nombres pueden usar letras, números, punto (`.`) y guion bajo (`_`), pero no empiezan por un número ni contienen espacios. Para nombres con varias palabras, usa guiones bajos o puntos en minúsculas; elige uno y mantén el mismo estilo. En este curso usaremos guion bajo:

```r
ventas_totales = 1200
precio.unitario = 15  # también es válido
```

> **Consejo:** un nombre descriptivo evita tener que recordar qué guarda una variable. `ventas_totales` es mejor que `x`.

## Tipos de datos

Todo valor en R tiene un **tipo**. La función `class()` indica la clase del objeto y `typeof()` el tipo interno con el que R lo almacena:

| Tipo             | Qué contiene                 | Ejemplo          | `class()`     | `typeof()`    |
| ---------------- | ---------------------------- | ---------------- | ------------- | ------------- |
| Numérico o doble | Números, con o sin decimales | `10`, `3.5`      | `"numeric"`   | `"double"`    |
| Entero           | Números enteros              | `10L`, `3L`      | `"integer"`   | `"integer"`   |
| Carácter         | Texto entre comillas         | `'Ana'`, `"Ana"` | `"character"` | `"character"` |
| Lógico           | Verdadero o falso            | `TRUE`, `FALSE`  | `"logical"`   | `"logical"`   |
| Complejo         | Números con parte imaginaria | `1 + 2i`         | `"complex"`   | `"complex"`   |

```r
class(10)
typeof(10)
class(10L)
typeof(10L)
class(TRUE)
class('Ana')
class(1 + 2i)
```

```text
[1] "numeric"
[1] "double"
[1] "integer"
[1] "integer"
[1] "logical"
[1] "character"
[1] "complex"
```

Aunque `10` parezca un entero, R lo guarda por defecto como número decimal (`double`); para pedir un entero se añade la letra `L`: `10L`. La diferencia importa cuando una función distingue entre ambos tipos. El tipo complejo se usa en cálculos matemáticos con números imaginarios y no suele aparecer en tablas de datos cotidianas.

Los valores lógicos se escriben `TRUE` y `FALSE` —o `T` y `F` como abreviatura—. Usaremos las palabras completas: son más claras y no dependen de que recuerdes la abreviatura. Los valores lógicos son la base de las condiciones que veremos a continuación.

El texto puede ir entre comillas simples o dobles; ambas son equivalentes. Sí importa que haya comillas: sin ellas R buscaría un objeto con ese nombre.

> **Advertencia:** `'10'` y `10` no son lo mismo. El primero es texto y el segundo es un número; `class()` lo confirma.

En objetos más elaborados, `class()` puede devolver una clase con nombre propio —por ejemplo, una fecha o un factor—, mientras que `typeof()` sigue mostrando el tipo básico con el que R guarda los datos.

## Convertir tipos

Para pasar un valor de un tipo a otro se usan funciones que empiezan por `as.`. La conversión no cambia el valor original: devuelve uno nuevo que puedes guardar en una variable:

```r
as.numeric('42')
as.integer(3.9)
as.character(10)
as.logical('TRUE')
as.numeric(TRUE)
```

```text
[1] 42
[1] 3
[1] "10"
[1] TRUE
[1] 1
```

`as.numeric('42')` interpreta el texto como número; `as.integer(3.9)` trunca los decimales; `as.character(10)` convierte el número en texto; `as.logical('TRUE')` devuelve el lógico correspondiente y `as.numeric(TRUE)` convierte `TRUE` en 1. En la lección 3 veremos cómo aplicar estas conversiones a columnas completas de un dataframe.

> **Advertencia:** si el texto no se puede interpretar como número, `as.numeric('hola')` devuelve `NA` y muestra un aviso. Comprueba siempre el resultado después de convertir.

## Operadores de comparación

Los operadores de comparación comparan dos valores y devuelven `TRUE` o `FALSE`:

| Operador | Significado       |
| -------- | ----------------- |
| `==`     | igual a           |
| `!=`     | distinto de       |
| `>`      | mayor que         |
| `<`      | menor que         |
| `>=`     | mayor o igual que |
| `<=`     | menor o igual que |

```r
5 == 5
5 != 3
7 > 4
3 < 2
6 >= 6
4 <= 2
'Ana' == 'Ana'
```

```text
[1] TRUE
[1] TRUE
[1] TRUE
[1] FALSE
[1] TRUE
[1] FALSE
[1] TRUE
```

La igualdad se escribe siempre con dos signos iguales, `==`. Un solo `=` se usa para asignar variables o nombrar argumentos dentro de una función, no para comparar. En la lección 2 usaremos estas comparaciones para filtrar elementos.

## Operadores lógicos

Los operadores lógicos combinan o niegan condiciones. R tiene dos versiones de «y» y «o»:

| Operador | Nombre      | Qué hace                                                                   |
| -------- | ----------- | -------------------------------------------------------------------------- |
| `&`      | Y vectorial | `TRUE` solo si las dos condiciones son `TRUE`; trabaja elemento a elemento |
| `\|`     | O vectorial | `TRUE` si al menos una condición es `TRUE`; trabaja elemento a elemento    |
| `!`      | Negación    | Invierte el valor: `TRUE` pasa a `FALSE` y `FALSE` pasa a `TRUE`           |
| `&&`     | Y escalar   | Como `&`, pero para un único valor lógico                                  |
| `\|\|`   | O escalar   | Como `\|`, pero para un único valor lógico                                 |

```r
edad = 25
edad > 18 & edad < 30
edad < 18 | edad > 60
!(edad == 25)
edad >= 18 && edad < 65
edad < 18 || edad > 60
```

```text
[1] TRUE
[1] FALSE
[1] FALSE
[1] TRUE
[1] FALSE
```

`&` y `|` se usan cuando el resultado debe tener un valor lógico por cada elemento de un vector o de una columna; por eso serán la base de los filtros en las próximas lecciones. `&&` y `||` devuelven un único `TRUE` o `FALSE`: solo miran el primer elemento de cada condición y se reservan para condiciones sueltas, como las que aparecerán dentro de `if` en la lección 4. Además, `&&` y `||` son **perezosos**: si el primer operando ya decide el resultado, no evalúan el segundo. Si los aplicas a un vector de más de un elemento, R dará un error.

## Mostrar y consultar valores

Ya conoces `print()` para mostrar un valor. Estas funciones complementan la salida y la inspección:

- `cat()` muestra valores seguidos, sin comillas ni el índice `[1]`; es práctica para construir mensajes.
- `typeof()` devuelve el tipo interno de un objeto.
- `str()` —de _structure_— muestra de forma compacta la estructura y el tipo de un objeto.
- `class()` devuelve la clase del objeto, como ya vimos.

```r
print('Hola')
cat('Hola', 'mundo', '\n')
cat('Edad:', 30, '\n')
typeof(10)
str(10)
str('Ana')
```

```text
[1] "Hola"
Hola mundo
Edad: 30
[1] "double"
 num 10
 chr "Ana"
```

El `\n` dentro de `cat()` es un salto de línea. En los ejemplos usamos `str()` con valores sueltos; en la lección 3 verás que es la forma más rápida de revisar las columnas y tipos de un dataframe.

## Resumen

- R es el lenguaje y RStudio el entorno donde escribimos y ejecutamos código.
- La consola ejecuta expresiones; un script `.R` permite guardarlas y repetirlas.
- `=` asigna valores a variables y `#` introduce comentarios.
- `+`, `-`, `*`, `/`, `^`, `%%` y `%/%` realizan operaciones aritméticas.
- `==`, `!=`, `>`, `<`, `>=` y `<=` comparan valores; `&`, `|`, `!`, `&&` y `||` combinan o niegan condiciones.
- `class()` revela la clase y `typeof()` el tipo interno: numérico, entero, carácter, lógico o complejo.
- `as.numeric()`, `as.integer()`, `as.character()` y `as.logical()` convierten entre tipos.
- `print()`, `cat()`, `class()`, `typeof()` y `str()` muestran o consultan valores.

## Ejercicios

### Ejercicio 1. Predice el resultado (comprensión)

Sin ejecutarlos, escribe qué muestra cada expresión:

```r
(3 + 2) * 2
2 ^ 4
9 %% 4
```

<details>
<summary>Ver la solución del ejercicio 1</summary>

#### Resolución

Se resuelve primero lo que está entre paréntesis, después la potencia y por último el resto.

```r
(3 + 2) * 2  # 10
2 ^ 4        # 16
9 %% 4       # 1
```

#### Por qué funciona

`3 + 2` vale 5 y `5 * 2` vale 10. La potencia `2 ^ 4` es `2 * 2 * 2 * 2 = 16`. El operador `%%` devuelve el resto de la división entera: 4 cabe una vez en 9 y sobra 1.

#### Conceptos utilizados

- Precedencia de operadores y uso de paréntesis.
- Potencia y resto de división entera.

#### Errores habituales

- Escribir `2 * 4` cuando se quiere calcular `2 ^ 4`: la potencia se escribe con `^`.
- Confundir `%%` (resto) con `%/%` (cociente entero).

</details>

### Ejercicio 2. Crea tus primeras variables (aplicación)

Crea una variable `edad` con un número entero y otra `nombre` con tu nombre. Muestra ambas y comprueba sus tipos con `class()`.

**Pista:** guarda el texto entre comillas; el número, sin ellas.

<details>
<summary>Ver la solución del ejercicio 2</summary>

#### Resolución

```r
edad = 30
nombre = 'Ana'
edad
nombre
class(edad)
class(nombre)
```

```text
[1] 30
[1] "Ana"
[1] "numeric"
[1] "character"
```

#### Por qué funciona

`=` guarda cada valor bajo su nombre. `class()` no modifica nada: solo devuelve el tipo del objeto que recibe. Como `30` se escribió sin comillas es numérico, y `'Ana'` es carácter.

#### Conceptos utilizados

- Asignación con `=`.
- Diferencia entre texto y número.
- Función `class()`.

#### Errores habituales

- Escribir `nombre = Ana`: R busca un objeto llamado `Ana` y avisa de que no existe.
- Escribir `edad = '30'`: la edad sería texto y `class()` devolvería `"character"`.

</details>

### Ejercicio 3. Calcular un presupuesto (integración)

Un cuaderno cuesta 3.5 y necesitas 4. Además, el envío cuesta 2. Calcula el total con variables y comprueba que el resultado es 16.

**Criterios de éxito:** usar al menos tres variables y una sola expresión final que combine precio, cantidad y envío.

<details>
<summary>Ver la solución del ejercicio 3</summary>

#### Resolución

```r
precio_cuaderno = 3.5
cantidad = 4
envio = 2
total = precio_cuaderno * cantidad + envio
total
```

```text
[1] 16
```

#### Por qué funciona

La multiplicación se resuelve antes que la suma, así que `3.5 * 4 = 14` y después `14 + 2 = 16`. Guardar cada dato en su propia variable hace que el cambio de uno de ellos —por ejemplo, otro precio— no obligue a reescribir toda la cuenta.

#### Conceptos utilizados

- Variables con nombres descriptivos.
- Precedencia de operadores.
- Reutilización de variables en una expresión.

#### Errores habituales

- Sumar antes de multiplicar escribiendo `precio_cuaderno * (cantidad + envio)`: el resultado sería 21.
- Repetir los números en la expresión final en lugar de usar las variables.

</details>

### Ejercicio 4. Actualizar un valor (resolución)

Una cuenta empieza con 50 unidades. Se retiran 12 y después se añade el doble de lo que queda. ¿Con cuántas unidades termina? Resuélvelo con variables, sin escribir el resultado final a mano.

<details>
<summary>Ver la solución del ejercicio 4</summary>

#### Resolución

```r
saldo = 50
saldo = saldo - 12
saldo = saldo + saldo * 2
saldo
```

```text
[1] 114
```

#### Por qué funciona

Tras la retirada quedan `50 - 12 = 38`. En la última línea, el lado derecho se calcula con el valor actual: `38 + 38 * 2 = 38 + 76 = 114`. Solo después se guarda el resultado en `saldo`.

#### Conceptos utilizados

- Reasignación de variables.
- Evaluación del lado derecho antes de guardar.
- Precedencia de la multiplicación sobre la suma.

#### Errores habituales

- Calcular el doble del saldo inicial en vez del actual: daría 138.
- Crear una variable nueva en cada paso y perder la pista de cuál es el saldo vigente.

</details>

### Ejercicio 5. Predecir condiciones (comprensión)

Sin ejecutarlo, indica qué muestra cada expresión y por qué:

```r
edad = 20
edad >= 18 && edad < 65
edad < 18 || edad > 65
!FALSE
typeof('20')
```

<details>
<summary>Ver la solución del ejercicio 5</summary>

#### Resolución

```r
edad = 20
edad >= 18 && edad < 65
edad < 18 || edad > 65
!FALSE
typeof('20')
```

```text
[1] TRUE
[1] FALSE
[1] TRUE
[1] "character"
```

#### Por qué funciona

`edad >= 18` es `TRUE` y `edad < 65` también, así que la conjunción con `&&` es `TRUE`. En la segunda expresión ninguna de las dos comparaciones se cumple, por eso el resultado con `||` es `FALSE`. `!FALSE` invierte el valor lógico y devuelve `TRUE`. `'20'` está entre comillas, así que es texto y su tipo interno es `"character"`.

#### Conceptos utilizados

- Operadores de comparación.
- Operadores lógicos `&&`, `||` y `!`.
- Valores lógicos y `typeof()`.

#### Errores habituales

- Escribir `edad = 18` en lugar de `edad == 18` al comparar.
- Pensar que `'20'` es numérico solo porque contiene cifras: las comillas lo convierten en texto.

</details>

### Ejercicio 6. Convertir y mostrar valores (aplicación)

Convierte el texto `'25'` a número y súmale 5; convierte `30.9` a entero; convierte `TRUE` a carácter. Muestra cada resultado con `cat()` y comprueba con `typeof()` el tipo final de cada uno.

<details>
<summary>Ver la solución del ejercicio 6</summary>

#### Resolución

```r
edad = as.numeric('25')
edad_final = edad + 5
entero = as.integer(30.9)
texto = as.character(TRUE)

cat('Edad final:', edad_final, '\n')
cat('Entero:', entero, '\n')
cat('Texto:', texto, '\n')

typeof(edad_final)
typeof(entero)
typeof(texto)
```

```text
Edad final: 30
Entero: 30
Texto: TRUE
[1] "double"
[1] "integer"
[1] "character"
```

#### Por qué funciona

`as.numeric('25')` transforma el texto en el número 25 y después se le suma 5. `as.integer(30.9)` trunca los decimales y devuelve el entero 30. `as.character(TRUE)` transforma el valor lógico en el texto `"TRUE"`. `typeof()` confirma el tipo interno de cada resultado.

#### Conceptos utilizados

- Conversión con `as.numeric()`, `as.integer()` y `as.character()`.
- Operadores aritméticos.
- `cat()` para mostrar mensajes y `typeof()` para consultar tipos.

#### Errores habituales

- Intentar sumar `'25' + 5` sin convertir: R interpreta las comillas como texto y la operación falla.
- Creer que `as.integer(30.9)` redondea a 31: los decimales se descartan, no se redondean.
- Confundir `as.character(TRUE)` con el valor lógico `TRUE`: el resultado lleva comillas al mostrarse con `print()`, aunque `cat()` las oculte.

</details>

## Mini-proyecto: presupuesto de material

Reúne variables, operaciones y tipos en un script que calcule el coste de unos materiales. Crea `presupuesto.R` con variables para `cuadernos`, `precio_cuaderno`, `boligrafos`, `precio_boligrafo` y `envio`. Calcula `subtotal` y `total` en dos expresiones separadas, muestra `total` y comprueba su tipo con `class(total)`. Añade un comentario que explique por qué el envío se suma al final.

Usa estos datos: cuatro cuadernos a 3.5, cinco bolígrafos a 1.2 y un envío de 2.5.

**Criterios de aceptación:** el total es 22.5; `class(total)` devuelve `"numeric"`; el script usa al menos cinco variables y un comentario; `total` se calcula a partir de variables, no escribiendo el resultado a mano.

<details>
<summary>Ver una posible solución del mini-proyecto</summary>

#### Resolución

```r
# El envío es un coste único, por eso se suma después del subtotal
cuadernos = 4
precio_cuaderno = 3.5
boligrafos = 5
precio_boligrafo = 1.2
envio = 2.5

subtotal = cuadernos * precio_cuaderno + boligrafos * precio_boligrafo
total = subtotal + envio

total
class(total)
```

```text
[1] 22.5
[1] "numeric"
```

#### Por qué funciona

Las multiplicaciones se resuelven antes que las sumas: `4 * 3.5 = 14` y `5 * 1.2 = 6`, así que `subtotal = 20`. Después se añade el envío una sola vez: `20 + 2.5 = 22.5`. Guardar cada dato en su variable permite cambiar un precio sin reescribir toda la cuenta. Como el resultado es un número, `class(total)` devuelve `"numeric"`.

#### Conceptos utilizados

- Asignación con `=` y nombres descriptivos.
- Precedencia de operadores.
- Comentarios con `#`.
- Comprobación de tipo con `class()`.

#### Errores habituales

- Sumar el envío dentro del subtotal y volver a sumarlo después.
- Escribir los precios entre comillas: serían texto y la multiplicación fallaría.
- Calcular `total` a mano en lugar de usar las variables.

</details>
