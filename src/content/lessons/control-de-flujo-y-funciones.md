---
title: 'Control de flujo y funciones'
description: 'Tomar decisiones con condicionales, repetir tareas con bucles y agrupar código reutilizable en funciones.'
course: r
order: 4
---

# Control de flujo y funciones

Hasta ahora los scripts se ejecutaban de arriba abajo, una línea detrás de otra. La mayoría de los programas reales necesitan algo más: ejecutar un bloque solo si se cumple una condición, repetir una tarea varias veces o reutilizar el mismo código con datos distintos.

Este capítulo presenta las tres herramientas que permiten ese control: los **operadores lógicos**, las **sentencias condicionales**, los **bucles** y las **funciones**. Las usaremos juntas en los ejercicios y en el mini-proyecto.

![Esquema de un condicional que elige entre dos caminos y de un bucle que repite un bloque mientras se cumpla una condición](/images/control-de-flujo.svg)

## Operadores lógicos

Los operadores lógicos combinan o niegan condiciones. Cada condición es una comparación que devuelve `TRUE` o `FALSE`, como vimos con los vectores.

| Operador | Nombre | Resultado                                                        |
| -------- | ------ | ---------------------------------------------------------------- |
| `&`      | AND    | `TRUE` solo si **las dos** condiciones son `TRUE`                |
| `\|`     | OR     | `TRUE` si **al menos una** condición es `TRUE`                   |
| `!`      | NOT    | Invierte el valor: `TRUE` pasa a `FALSE` y `FALSE` pasa a `TRUE` |

```r
edad = 25
edad > 18 & edad < 30
edad < 18 | edad > 60
!(edad == 25)
```

```text
[1] TRUE
[1] FALSE
[1] FALSE
```

La primera expresión es `TRUE` porque se cumplen las dos comparaciones. La segunda es `FALSE` porque ninguna se cumple. La tercera niega una igualdad que era verdadera.

La tabla completa de `&` y `|` ayuda a predecir resultados:

| `a`   | `b`   | `a & b` | `a \| b` |
| ----- | ----- | ------- | -------- |
| TRUE  | TRUE  | TRUE    | TRUE     |
| TRUE  | FALSE | FALSE   | TRUE     |
| FALSE | TRUE  | FALSE   | TRUE     |
| FALSE | FALSE | FALSE   | FALSE    |

Estos operadores funcionan elemento a elemento sobre vectores y son la base para filtrar dataframes. Partimos de `mtcars`, que ya conocemos:

```r
coches = mtcars
subset(coches, mpg > 20 & cyl == 6)
```

```text
                mpg cyl disp  hp drat    wt  qsec vs am gear carb
Mazda RX4      21.0   6  160 110 3.90 2.620 16.46  0  1    4    4
Mazda RX4 Wag  21.0   6  160 110 3.90 2.875 17.02  0  1    4    4
Hornet 4 Drive 21.4   6  258 110 3.08 3.215 19.44  1  0    3    1
```

Solo aparecen las filas en las que se cumplen las dos condiciones. Si cambiamos `&` por `|`, aparecen muchas más filas: basta con que se cumpla una. Si negamos una condición con `!`, obtenemos las filas que no la cumplen:

```r
nrow(subset(coches, !(cyl == 6)))
```

```text
[1] 25
```

De los 32 coches, 7 tienen 6 cilindros, así que quedan 25.

> **Advertencia:** no confundas `&` con `&&`, ni `|` con `||`. Las formas dobles solo miran el primer elemento y se usan para condiciones sueltas dentro de `if`. Para filtrar vectores o dataframes, usa las formas simples.

## Sentencias condicionales

Una **sentencia condicional** ejecuta un bloque de código solo cuando se cumple una condición. Se escribe con `if` —si—, `else` —en caso contrario— y `else if` —si no, comprueba otra condición—:

```r
numero = 7

if (numero > 10) {
  print('El número es mayor que 10')
} else {
  print('El número es 10 o menos')
}
```

```text
[1] "El número es 10 o menos"
```

La condición va entre paréntesis y el bloque entre llaves `{ }`. Si la condición es `TRUE`, se ejecuta el primer bloque; si es `FALSE`, se ejecuta el bloque de `else`.

Cuando hay más de dos posibilidades, se encadenan condiciones con `else if`. R las comprueba **en orden** y se detiene en la primera que sea verdadera:

```r
numero = 7

if (numero > 10) {
  print('Es mayor que 10')
} else if (numero > 5) {
  print('Está entre 6 y 10')
} else {
  print('Es 5 o menos')
}
```

```text
[1] "Está entre 6 y 10"
```

El orden importa. Si la primera condición fuera `numero > 5`, también sería verdadera para 7 y el programa nunca llegaría a comprobar `numero > 10`. Escribe primero las condiciones más restrictivas.

> **Consejo:** deja el `else` en la misma línea que la llave de cierre del bloque anterior. Es el estilo más habitual en R y evita errores al copiar código.

## Bucle while

Un **bucle** repite un bloque de código. El bucle `while` —mientras— lo repite **mientras** una condición sea verdadera:

```r
numero = 1

while (numero <= 5) {
  print(numero)
  numero = numero + 1
}
```

```text
[1] 1
[1] 2
[1] 3
[1] 4
[1] 5
```

Cada vuelta se llama **iteración**. La variable `numero` empieza en 1 y se incrementa en cada iteración. Cuando llega a 6, la condición `numero <= 5` deja de cumplirse y el bucle termina.

Si olvidas incrementar la variable, la condición nunca cambia y el bucle no termina. Es el temido **bucle infinito**:

```r
numero = 1

while (numero <= 5) {
  print(numero)
  # Falta numero = numero + 1: el bucle no termina nunca
}
```

> **Advertencia:** si ejecutas un bucle infinito en RStudio, pulsa el botón de parada —el octágono rojo— o la tecla `Esc`. Antes de escribir un `while`, comprueba siempre qué hace que la condición deje de cumplirse.

La instrucción `break` —romper— permite salir del bucle antes de que la condición sea falsa:

```r
numero = 1

while (numero <= 10) {
  if (numero == 4) {
    break
  }
  print(numero)
  numero = numero + 1
}
```

```text
[1] 1
[1] 2
[1] 3
```

Cuando `numero` vale 4, `break` interrumpe el bucle y el programa continúa después del `while`.

## Bucle for

El bucle `for` recorre los elementos de una estructura y ejecuta el bloque una vez por elemento. Es la opción natural cuando ya sabes qué colección quieres recorrer:

```r
frutas = c('manzana', 'pera', 'plátano')

for (fruta in frutas) {
  print(fruta)
}
```

```text
[1] "manzana"
[1] "pera"
[1] "plátano"
```

En cada vuelta, `fruta` toma el valor del elemento correspondiente. El bucle termina solo cuando se acaban los elementos.

También puede recorrer una lista, cuyos elementos pueden tener tipos distintos:

```r
datos = list(1:3, c('a', 'b'), mtcars[1:2, 1:3])

for (elemento in datos) {
  print(class(elemento))
}
```

```text
[1] "integer"
[1] "character"
[1] "data.frame"
```

Con una matriz, el `for` la recorre **por columnas**, igual que la función `matrix()` rellena los datos por defecto:

```r
matriz = matrix(1:9, nrow = 3)

for (valor in matriz) {
  print(valor)
}
```

```text
[1] 1
[1] 2
[1] 3
[1] 4
[1] 5
[1] 6
[1] 7
[1] 8
[1] 9
```

> **Consejo:** si necesitas la posición de cada elemento, puedes recorrer `1:length(vector)` o `seq_along(vector)` y usar el índice con corchetes. `seq_along()` es más seguro porque se adapta bien a vectores vacíos.

## Funciones

Una **función** es un bloque de código con un nombre que puedes ejecutar tantas veces como quieras. Las funciones que hemos usado —`sum()`, `mean()`, `data.frame()`— ya venían con R. También puedes crear las tuyas con la palabra `function`:

```r
saludar = function() {
  print('Hola, buenos días')
}

saludar()
```

```text
[1] "Hola, buenos días"
```

Los **parámetros** son los datos que recibe la función. Se escriben entre paréntesis y actúan como variables dentro del cuerpo:

```r
saludar = function(nombre) {
  print(paste('Hola, buenos días', nombre))
}

saludar('Antonio')
```

```text
[1] "Hola, buenos días Antonio"
```

`paste()` une los valores que recibe separados por un espacio y devuelve texto. Es la forma habitual de construir mensajes con variables.

Una función puede devolver un resultado con `return()`. Ese resultado puede guardarse en otra variable y usarse después:

```r
sumar = function(a, b) {
  return(a + b)
}

resultado = sumar(4, 5)
resultado
```

```text
[1] 9
```

Los parámetros pueden tener **valores por defecto**, que se usan cuando no se pasa nada en la llamada:

```r
potencia = function(base, exponente = 2) {
  return(base ^ exponente)
}

potencia(5)
potencia(2, 3)
potencia(exponente = 3, base = 2)
```

```text
[1] 25
[1] 8
[1] 8
```

La última llamada usa **argumentos nombrados**: no importa el orden porque indicamos a qué parámetro corresponde cada valor.

Para aceptar un número indefinido de argumentos se usan los tres puntos `...`. Dentro de la función, `c(...)` los reúne en un vector:

```r
producto = function(...) {
  valores = c(...)
  resultado = 1

  for (valor in valores) {
    resultado = resultado * valor
  }

  return(resultado)
}

producto(2, 3, 4)
```

```text
[1] 24
```

> **Consejo:** las variables creadas dentro de una función son **locales**: existen mientras la función se ejecuta y no modifican variables del exterior con el mismo nombre. Esto evita efectos secundarios inesperados.

> **Advertencia:** `return()` no es obligatorio —R devuelve el último valor calculado—, pero escribirlo deja clara la intención y evita depender del orden de las líneas.

## Resumen

- `&`, `|` y `!` combinan y niegan condiciones lógicas.
- `if`, `else if` y `else` ejecutan un bloque según se cumplan las condiciones, en orden.
- `while` repite mientras la condición sea verdadera; `break` permite salir antes.
- `for` recorre los elementos de un vector, una lista o una matriz.
- `function()` crea funciones con parámetros, valores por defecto y `return()`.
- `...` permite recibir un número variable de argumentos.

## Ejercicios

### Ejercicio 1. Par o impar (aplicación)

Escribe una función `es_par()` que reciba un número y muestre por pantalla si es par o impar. Compruébala con 5 y con 6.

**Pista:** un número es par cuando el resto de dividirlo entre 2 es cero.

<details>
<summary>Ver la solución del ejercicio 1</summary>

#### Resolución

```r
es_par = function(numero) {
  if (numero %% 2 == 0) {
    print(paste(numero, 'es par'))
  } else {
    print(paste(numero, 'es impar'))
  }
}

es_par(5)
es_par(6)
```

```text
[1] "5 es impar"
[1] "6 es par"
```

#### Por qué funciona

`numero %% 2` calcula el resto de dividir entre 2. Si el resto es 0, el número es par; en cualquier otro caso es impar. `paste()` construye el mensaje y `print()` lo muestra.

#### Conceptos utilizados

- Función propia con un parámetro.
- Condicional `if` / `else`.
- Operador de resto `%%`.
- Construcción de mensajes con `paste()`.

#### Errores habituales

- Escribir `if (numero %% 2 = 0)`: `=` asigna o nombra argumentos; para comparar se usa `==`.
- Olvidar las comillas en el texto: R buscaría objetos llamados `es`, `par`, etc.
- No llamar a la función: definirla no ejecuta su cuerpo.

</details>

### Ejercicio 2. Número o carácter (aplicación)

Crea una función que reciba un valor y distinga si es un número o un carácter. Pruébala con `2` y con `'Hola'`.

**Pista:** las funciones de comprobación `is.numeric()` e `is.character()` devuelven `TRUE` o `FALSE`.

<details>
<summary>Ver la solución del ejercicio 2</summary>

#### Resolución

```r
tipo_valor = function(valor) {
  if (is.character(valor)) {
    print(paste(valor, 'es un carácter'))
  } else if (is.numeric(valor)) {
    print(paste(valor, 'es un número'))
  } else {
    print('es de otro tipo')
  }
}

tipo_valor(2)
tipo_valor('Hola')
```

```text
[1] "2 es un número"
[1] "Hola es un carácter"
```

#### Por qué funciona

`is.character()` comprueba si el valor es texto e `is.numeric()` si es un número. La primera condición se evalúa antes; si no se cumple, se prueba la segunda. El `else` final cubre los tipos que no son ninguno de los dos, como los lógicos.

#### Conceptos utilizados

- Funciones de comprobación `is.*`.
- Cadena `if` / `else if` / `else`.
- Parámetros y llamadas a funciones.

#### Errores habituales

- Usar `typeof(valor) == 'double'`: en R los números escritos como `2` son de tipo `double`, pero otros valores numéricos pueden ser `integer`.
- Comparar con `=` en lugar de `==`.
- No contemplar un caso final: si el valor no es número ni carácter, la función no mostraría nada.

</details>

### Ejercicio 3. El mayor de tres números (integración)

Dados tres números, calcula el mayor usando `if`, `else if` y `else`, sin utilizar `max()`. Prueba con `(2, 4, 7)`, `(9, 4, 7)` y `(2, 8, 3)`.

<details>
<summary>Ver la solución del ejercicio 3</summary>

#### Resolución

```r
mayor_de_tres = function(a, b, c) {
  if (a >= b & a >= c) {
    return(a)
  } else if (b >= a & b >= c) {
    return(b)
  } else {
    return(c)
  }
}

mayor_de_tres(2, 4, 7)
mayor_de_tres(9, 4, 7)
mayor_de_tres(2, 8, 3)
```

```text
[1] 7
[1] 9
[1] 8
```

#### Por qué funciona

La primera condición comprueba si `a` es mayor o igual que los otros dos. Si no lo es, la segunda comprueba si `b` lo es. Si ninguna se cumple, el mayor tiene que ser `c`, así que el `else` lo devuelve sin necesidad de comparar.

#### Conceptos utilizados

- Parámetros múltiples.
- Operador `&` para combinar condiciones.
- Cadena `if` / `else if` / `else`.
- `return()` para devolver un valor.

#### Errores habituales

- Usar `>` en lugar de `>=`: con valores repetidos, como `(5, 5, 2)`, ninguna condición se cumpliría y se devolvería `c` por error.
- Usar `&&` en lugar de `&` dentro de una función que podría recibir vectores.
- Olvidar que la segunda condición también debe comparar con `a`.

</details>

### Ejercicio 4. Media de dos números (aplicación)

Crea una función que reciba dos números y devuelva su media. Compruébala con 4 y 8.

<details>
<summary>Ver la solución del ejercicio 4</summary>

#### Resolución

```r
media_dos = function(a, b) {
  return((a + b) / 2)
}

media_dos(4, 8)
```

```text
[1] 6
```

También se puede escribir con `mean()`:

```r
media_dos = function(a, b) {
  return(mean(c(a, b)))
}
```

#### Por qué funciona

La media de dos números es su suma dividida entre dos. Los paréntesis son imprescindibles: `(a + b) / 2` suma primero y divide después. La segunda versión reúne los dos valores en un vector y deja que `mean()` haga el cálculo.

#### Conceptos utilizados

- Función con dos parámetros.
- Operadores aritméticos y precedencia.
- `return()`.
- Uso de `c()` y `mean()`.

#### Errores habituales

- Escribir `a + b / 2`: la división se resuelve antes y el resultado es distinto.
- Dividir entre el número de parámetros escritos en lugar de entre 2 cuando se usa `mean()`.

</details>

### Ejercicio 5. Suma de una matriz (aplicación)

Crea una función que reciba una matriz y devuelva la suma de todos sus elementos. Pruébala con una matriz de 3 filas formada por los números del 1 al 9.

<details>
<summary>Ver la solución del ejercicio 5</summary>

#### Resolución

```r
suma_matriz = function(matriz) {
  return(sum(matriz))
}

matriz = matrix(1:9, nrow = 3)
suma_matriz(matriz)
```

```text
[1] 45
```

#### Por qué funciona

`sum()` recorre todos los elementos de la matriz y los suma, sin importar su forma. La función solo envuelve esa operación para darle un nombre y poder reutilizarla.

#### Conceptos utilizados

- Función con un parámetro.
- Creación de matrices con `matrix()`.
- Función de resumen `sum()`.

#### Errores habituales

- Usar `sum(nrow(matriz))`: suma el número de filas, no los valores.
- Usar `rowSums()` y devolver un vector en lugar de un único total.
- Crear la matriz con `nrow = 9`, que daría una sola columna.

</details>

### Ejercicio 6. Área de un rectángulo (aplicación)

Crea una función que calcule el área de un rectángulo. Si no se proporcionan el alto y el ancho, debe usar 5 para ambos. Comprueba `area_rectangulo()`, `area_rectangulo(3, 6)` y `area_rectangulo(ancho = 10)`.

<details>
<summary>Ver la solución del ejercicio 6</summary>

#### Resolución

```r
area_rectangulo = function(alto = 5, ancho = 5) {
  return(alto * ancho)
}

area_rectangulo()
area_rectangulo(3, 6)
area_rectangulo(ancho = 10)
```

```text
[1] 25
[1] 18
[1] 50
```

#### Por qué funciona

Los valores por defecto se usan cuando la llamada no proporciona ese argumento. En la primera llamada se usan los dos valores 5. En la segunda se pasan `alto = 3` y `ancho = 6` por posición. En la tercera solo se cambia el ancho y el alto conserva su valor por defecto.

#### Conceptos utilizados

- Parámetros con valores por defecto.
- Argumentos posicionales y nombrados.
- Multiplicación.

#### Errores habituales

- Confundir el orden de los argumentos: `area_rectangulo(3)` asigna 3 al alto y deja el ancho en 5.
- Escribir los valores por defecto entre comillas: serían texto y la multiplicación fallaría.
- Olvidar que los argumentos nombrados pueden ir en cualquier orden.

</details>

### Ejercicio 7. Aprobado o suspendido (aplicación)

Crea una función que reciba una nota y devuelva `'Aprobado'` si es mayor o igual que 5 y `'Suspendido'` en caso contrario. Pruébala con 6 y con 4.

<details>
<summary>Ver la solución del ejercicio 7</summary>

#### Resolución

```r
estado_nota = function(nota) {
  if (nota >= 5) {
    return('Aprobado')
  } else {
    return('Suspendido')
  }
}

estado_nota(6)
estado_nota(4)
```

```text
[1] "Aprobado"
[1] "Suspendido"
```

#### Por qué funciona

La condición `nota >= 5` incluye el 5, tal y como pide el enunciado. Si se cumple, la función devuelve el texto `'Aprobado'` y termina; si no, devuelve `'Suspendido'`.

#### Conceptos utilizados

- Condicional `if` / `else`.
- Operador de comparación `>=`.
- Devolución de texto con `return()`.

#### Errores habituales

- Usar `>` en lugar de `>=`: un 5 quedaría suspendido.
- Devolver `TRUE` o `FALSE` cuando se pide un texto.
- Escribir el texto sin comillas: R buscaría un objeto llamado `Aprobado`.

</details>

### Ejercicio 8. Factorial con un bucle (resolución)

Crea una función que calcule el factorial de un número entero positivo usando un bucle `while`. El factorial de 5 es `5 * 4 * 3 * 2 * 1 = 120`.

<details>
<summary>Ver la solución del ejercicio 8</summary>

#### Resolución

```r
factorial_numero = function(numero) {
  resultado = 1

  while (numero > 1) {
    resultado = resultado * numero
    numero = numero - 1
  }

  return(resultado)
}

factorial_numero(5)
```

```text
[1] 120
```

#### Por qué funciona

`resultado` empieza en 1, el elemento neutro de la multiplicación. En cada iteración se multiplica por el número actual y después se reduce el número en 1. Cuando llega a 1, la condición `numero > 1` deja de cumplirse y el bucle termina.

#### Conceptos utilizados

- Bucle `while`.
- Acumulador.
- Decremento de una variable.
- Función con parámetro y `return()`.

#### Errores habituales

- Olvidar `numero = numero - 1`: el bucle no termina nunca.
- Empezar el acumulador en 0: cualquier multiplicación daría 0.
- Multiplicar antes de decrementar o al revés puede repetir o saltar un factor; sigue el orden del ejemplo.

</details>

### Ejercicio 9. Producto con argumentos indefinidos (integración)

Crea una función que reciba cualquier cantidad de números y devuelva su producto. Comprueba `producto(2, 3)` y `producto(2, 3, 4)`.

<details>
<summary>Ver la solución del ejercicio 9</summary>

#### Resolución

```r
producto = function(...) {
  valores = c(...)
  resultado = 1

  for (valor in valores) {
    resultado = resultado * valor
  }

  return(resultado)
}

producto(2, 3)
producto(2, 3, 4)
```

```text
[1] 6
[1] 24
```

#### Por qué funciona

`...` recoge todos los argumentos en una lista especial. `c(...)` los convierte en un vector numérico, que el bucle recorre multiplicando cada valor por el acumulador. Con dos argumentos devuelve 6; con tres, 24.

#### Conceptos utilizados

- Argumentos variables con `...`.
- Conversión de argumentos en vector con `c(...)`.
- Bucle `for` y acumulador.

#### Errores habituales

- Olvidar `c(...)` y tratar `...` como si fuera un vector: no se puede recorrer directamente con `for`.
- Pasar valores no numéricos: la multiplicación falla.
- Inicializar el acumulador en 0.

</details>

### Ejercicio 10. Números primos (desafío)

Crea una función `es_primo()` que reciba un número entero y devuelva `TRUE` si es primo o `FALSE` si no lo es. Después, con un bucle, genera un vector `primos` con todos los números primos entre 1 y 100.

**Pista:** un número es primo si solo es divisible entre 1 y entre sí mismo. Para comprobarlo basta con probar los divisores desde 2 hasta la raíz cuadrada del número.

<details>
<summary>Ver la solución del ejercicio 10</summary>

#### Resolución

```r
es_primo = function(numero) {
  if (numero < 2) {
    return(FALSE)
  }

  if (numero %% 1 != 0) {
    return(FALSE)
  }

  if (numero == 2 | numero == 3) {
    return(TRUE)
  }

  for (divisor in 2:floor(sqrt(numero))) {
    if (numero %% divisor == 0) {
      return(FALSE)
    }
  }

  return(TRUE)
}

primos = c()

for (numero in 1:100) {
  if (es_primo(numero)) {
    primos = c(primos, numero)
  }
}

primos
```

```text
  [1]  2  3  5  7 11 13 17 19 23 29 31 37 41 43 47 53 59 61 67 71 73 79 83 89 97
```

#### Por qué funciona

`numero < 2` descarta el 0, el 1 y los negativos. `numero %% 1 != 0` descarta los decimales. El 2 y el 3 son primos y se devuelven directamente para evitar que el rango `2:floor(sqrt(numero))` quede invertido. Para el resto, se prueban los divisores desde 2 hasta la raíz cuadrada: si alguno divide exactamente al número, no es primo. Si el bucle termina sin encontrar ninguno, el número es primo.

El segundo bucle recorre del 1 al 100 y añade al vector `primos` cada número que pasa la comprobación.

#### Conceptos utilizados

- Funciones con `return()` temprano.
- Bucle `for`.
- Operador de resto `%%`.
- `sqrt()` y `floor()`.
- Acumulación de valores con `c()`.

#### Errores habituales

- Usar `is.integer(numero)`: en R, `7` es de tipo `double`, así que `is.integer(7)` devuelve `FALSE`. Para comprobar si un número es entero, usa `numero %% 1 == 0`.
- No tratar los casos 2 y 3: el rango `2:floor(sqrt(3))` produce `2:1`, que incluye el 1 y hace que la función devuelva `FALSE`.
- Empezar el bucle en 1: todo número sería divisible entre 1 y se marcaría como no primo.
- Olvidar el caso de los números menores que 2.

</details>

## Mini-proyecto: analizador de calificaciones

Crea un script `analizar.R` que clasifique un conjunto de notas y calcule un pequeño resumen. Parte de este vector:

```r
notas = c(7, 4, 9, 5, 10, 6)
```

1. Define `clasificar(nota)`: menos de 5 es `'Suspenso'`, de 5 a 6 es `'Aprobado'`, de 7 a 8 es `'Notable'` y de 9 a 10 es `'Sobresaliente'`. Si la nota es menor que 0 o mayor que 10, devuelve `'Nota no válida'`.
2. Define `media(valores)`, que sume todos los elementos con un bucle `for` y divida entre su longitud.
3. Define `contar_aprobados(valores)`, que cuente con un bucle y un `if` cuántas notas son mayores o iguales que 5.
4. Recorre `notas` con un `for` y muestra cada nota junto a su clasificación.
5. Muestra al final la media y el número de aprobados.

**Criterios de aceptación:** la media es `6.833333`; hay 5 aprobados; las clasificaciones son Notable, Suspenso, Sobresaliente, Aprobado, Sobresaliente y Aprobado; el código usa al menos tres funciones propias y un bucle `for`.

<details>
<summary>Ver una posible solución del mini-proyecto</summary>

#### Resolución

```r
notas = c(7, 4, 9, 5, 10, 6)

clasificar = function(nota) {
  if (nota < 0 | nota > 10) {
    return('Nota no válida')
  } else if (nota < 5) {
    return('Suspenso')
  } else if (nota < 7) {
    return('Aprobado')
  } else if (nota < 9) {
    return('Notable')
  } else {
    return('Sobresaliente')
  }
}

media = function(valores) {
  suma = 0

  for (valor in valores) {
    suma = suma + valor
  }

  return(suma / length(valores))
}

contar_aprobados = function(valores) {
  contador = 0

  for (valor in valores) {
    if (valor >= 5) {
      contador = contador + 1
    }
  }

  return(contador)
}

for (nota in notas) {
  print(paste(nota, clasificar(nota)))
}

media(notas)
contar_aprobados(notas)
```

```text
[1] "7 Notable"
[1] "4 Suspenso"
[1] "9 Sobresaliente"
[1] "5 Aprobado"
[1] "10 Sobresaliente"
[1] "6 Aprobado"
[1] 6.833333
[1] 5
```

#### Por qué funciona

`clasificar()` comprueba primero los límites y después las franjas de menor a mayor. Como `else if` se evalúa en orden, cada nota entra en la primera franja que cumple. `media()` acumula la suma con un bucle y divide entre `length(valores)`. `contar_aprobados()` incrementa un contador solo cuando la nota llega a 5. El bucle final recorre el vector y combina la función de clasificación con `paste()`.

#### Conceptos utilizados

- Operadores lógicos `|` y comparaciones.
- Cadena `if` / `else if` / `else`.
- Funciones con parámetros y valores de retorno.
- Bucles `for` y acumuladores.
- `length()` y `paste()`.

#### Errores habituales

- Escribir `if (nota < 5)` después de una condición más amplia: el orden de las franjas cambiaría la clasificación.
- Inicializar `suma` o `contador` dentro del bucle: se reiniciarían en cada vuelta.
- Usar `=` en lugar de `==` en las comparaciones.
- Devolver la clasificación con `print()` dentro de la función y luego intentar usarla como texto: `print()` muestra, pero no devuelve el valor.

</details>
