---
title: 'Entrada y salida'
description: 'print() con sep y end, input(), conversión de entradas, f-strings, validación elemental y lectura de errores de conversión.'
course: python
unit: 'Primeros Pasos'
order: 10
---

# Entrada y salida

## ¿Cómo se comunica un programa con una persona?

Hasta ahora hemos escrito programas que trabajan con valores definidos directamente en el código. Por ejemplo, podemos guardar un nombre en una variable y mostrarlo. Pero un programa resulta mucho más útil cuando puede **mostrar información** y también **recibir datos de quien lo utiliza**.

En Python distinguimos dos operaciones:

- **Salida:** el programa muestra información. La herramienta más habitual al empezar es `print()`.
- **Entrada:** el programa recibe información escrita por la persona. Para ello utilizamos `input()`.

En esta lección aprenderás a combinar ambas para crear pequeños programas interactivos.

## Mostrar información con print()

La función `print()` muestra en pantalla los valores que le pasamos:

```python
print('Hola')
print(25)
print(3 + 4)
```

Salida:

```text
Hola
25
7
```

Fíjate en que `print()` puede mostrar texto, números y también el resultado de una expresión. Primero Python evalúa lo que hay dentro de los paréntesis y después muestra el resultado.

### Mostrar varios valores

Puedes pasar varios argumentos separados por comas:

```python
nombre = 'Lucía'
edad = 20
print('Nombre:', nombre, 'Edad:', edad)
```

En este ejemplo, `print()` separa los argumentos con un espacio de forma predeterminada.

Salida:

```text
Nombre: Lucía Edad: 20
```

### Los parámetros sep y end

`print()` tiene algunos parámetros útiles:

- `sep` indica qué separador se coloca entre los argumentos. Por defecto es un espacio.
- `end` indica qué se añade al final. Por defecto es un salto de línea.

```python
print('2026', '12', '24', sep='-')
print('Hola', end=' ')
print('de nuevo')
```

Salida:

```text
2026-12-24
Hola de nuevo
```

La primera llamada no baja de línea porque `end=' '` sustituye el salto de línea por un espacio; la segunda continúa justo donde terminó la anterior. Otro ejemplo:

```python
print('Cargando', end='...')
print('listo')
```

Salida:

```text
Cargando...listo
```

No necesitas memorizar todos los parámetros ahora. Quédate con la idea: puedes controlar cómo se presenta la información.

## Recibir información con input()

La función `input()` detiene momentáneamente el programa y espera a que la persona escriba algo y pulse Intro:

```python
nombre = input('¿Cómo te llamas? ')
print('¡Hola,', nombre)
```

Una posible ejecución sería:

```text
¿Cómo te llamas? Alex
¡Hola, Alex
```

El texto que aparece dentro de `input()` es un mensaje o indicación. No es obligatorio, pero ayuda a saber qué dato se espera. El valor que devuelve `input()` se guarda en la variable `nombre`.

> **Idea fundamental:** `input()` siempre devuelve texto (`str`), aunque la persona escriba números. Python no convierte automáticamente esa respuesta en un entero o decimal.

Puedes comprobarlo con `type()`:

```python
edad = input('Edad: ')
print(edad, type(edad))
```

Salida:

```text
Edad: 20
20 <class 'str'>
```

El `20` de la salida es texto, no un número.

## Convertir los datos que recibimos

Imagina que queremos preguntar la edad y calcular cuántos años tendrá la persona el año que viene:

```python
edad = input('¿Cuántos años tienes? ')
edad_siguiente = edad + 1
print('El año que viene tendrás', edad_siguiente)
```

Este programa produce un error. ¿Por qué? Porque `edad` contiene texto, y Python no puede sumar directamente una cadena y un número:

```text
TypeError: can only concatenate str (not "int") to str
```

Tenemos que convertir la respuesta con `int()`:

```python
edad = int(input('¿Cuántos años tienes? '))
edad_siguiente = edad + 1
print('El año que viene tendrás', edad_siguiente)
```

Si la persona escribe `20`, el resultado será:

```text
¿Cuántos años tienes? 20
El año que viene tendrás 21
```

Podemos leer la expresión desde dentro hacia fuera:

1. `input()` recoge lo que se escribe y devuelve un texto.
2. `int()` intenta convertir ese texto en un entero.
3. El resultado se guarda en `edad`.

Para números con decimales utilizamos `float()`:

```python
altura = float(input('¿Cuánto mides en metros? '))
print('Tu altura es', altura, 'metros')
```

Una posible ejecución:

```text
¿Cuánto mides en metros? 1.75
Tu altura es 1.75 metros
```

La conversión se hace justo al recibir el dato, no después de varios cálculos. Así el resto del programa trabaja con el tipo que espera. Usa `int()` para conteos y `float()` para importes o magnitudes; recuerda que el separador decimal es el punto: `12.5`, no `12,5`.

**Importante:** si se intenta convertir un texto que no representa un número válido, Python genera un `ValueError`. Por ejemplo, escribir «veinte» cuando el programa espera un entero no funciona con `int()`:

```python
edad = int(input('Edad: '))
```

```text
Edad: veinte
ValueError: invalid literal for int() with base 10: 'veinte'
```

El programa se detiene y Python muestra el valor que no pudo convertir. Más adelante aprenderemos a gestionar estos errores para que los programas puedan responder de forma más amable.

## Presentar resultados con f-strings

Cuando queremos mezclar texto y variables, una opción muy cómoda son las **f-strings**. Se escribe una `f` delante de las comillas y se colocan las variables entre llaves:

```python
nombre = 'Alex'
edad = 20

print(f'Hola, {nombre}. Tienes {edad} años.')
```

Salida:

```text
Hola, Alex. Tienes 20 años.
```

Las f-strings permiten insertar variables y expresiones:

```python
precio = 12
unidades = 3

print(f'Total: {precio * unidades} euros')
```

Salida:

```text
Total: 36 euros
```

Para empezar, recuerda esta estructura:

```python
print(f'Texto antes {variable} texto después')
```

Es especialmente útil para presentar resultados claros sin tener que unir cadenas con el operador `+`, y en la lección de cadenas aprenderemos además a controlar los decimales.

## Ejemplo guiado: una ficha personal

**Problema:** crear un programa que pregunte el nombre, la edad y la ciudad, y después muestre una pequeña ficha.

**Datos de entrada:** nombre y ciudad como texto; edad como número entero.

**Estrategia:** recoger cada dato con `input()`, convertir la edad con `int()` y presentar la ficha con una f-string.

```python
nombre = input('¿Cómo te llamas? ')
edad = int(input('¿Cuántos años tienes? '))
ciudad = input('¿En qué ciudad vives? ')

print()
print('----- MI FICHA -----')
print(f'Nombre: {nombre}')
print(f'Edad: {edad} años')
print(f'Ciudad: {ciudad}')
print(f'El año que viene tendrás {edad + 1} años.')
```

Una posible ejecución:

```text
¿Cómo te llamas? Alex
¿Cuántos años tienes? 20
¿En qué ciudad vives? Valencia

----- MI FICHA -----
Nombre: Alex
Edad: 20 años
Ciudad: Valencia
El año que viene tendrás 21 años.
```

**Lectura paso a paso:**

- Las dos primeras llamadas a `input()` recogen nombre y edad.
- `int()` convierte la edad para poder hacer cálculos.
- La tercera llamada recoge la ciudad.
- `print()` sin argumentos añade una línea en blanco.
- Las f-strings insertan los valores y permiten calcular `edad + 1` dentro del mensaje.

**Modificación propuesta:** añade una pregunta sobre la comida favorita y una línea nueva en la ficha para mostrar la respuesta.

## Laboratorio práctico

**Objetivo:** practicar entrada, conversión y salida con un programa pequeño.

**Archivo:** `presentacion.py` dentro de tu carpeta de proyecto.

1. Crea el archivo y escribe este código:

   ```python
   nombre = input('Escribe tu nombre: ')
   color = input('¿Cuál es tu color favorito? ')
   edad = int(input('¿Cuántos años tienes? '))

   print()
   print(f'Hola, {nombre}.')
   print(f'Tu color favorito es el {color}.')
   print(f'El año que viene tendrás {edad + 1} años.')
   ```

2. Guarda y ejecuta el programa. Responde a las preguntas con tus propios datos.
3. Añade `print(type(edad))` y comprueba que muestra `<class 'int'>`. Después prueba a responder `veinte` en la edad, observa el `ValueError` y vuelve a ejecutar con un número.
4. Cambia la última línea para mostrar también tu edad dentro de cinco años.
5. Sustituye una de las f-strings por una llamada a `print()` con varios argumentos separados por comas.

**Cómo comprobarlo:** con una edad de 20, el programa debe mostrar 21 para el año que viene y 25 para dentro de cinco años; el tipo de `edad` debe ser `<class 'int'>`.

**Errores previsibles y pistas:**

- Si aparece `TypeError` al sumar la edad, revisa que has utilizado `int(input(...))`.
- Si aparece `ValueError`, comprueba que has escrito un número entero en la pregunta de edad.
- Si aparece literalmente `{nombre}` en pantalla, revisa que has puesto la letra `f` antes de las comillas.
- Si las respuestas aparecen pegadas, revisa los argumentos de `print()` y sus parámetros `sep` y `end`.

## Errores frecuentes y depuración

| Síntoma                                                       | Causa probable                                    | Cómo corregirlo                              |
| ------------------------------------------------------------- | ------------------------------------------------- | -------------------------------------------- |
| No puedo sumar la respuesta de `input()` a un número          | `input()` devuelve texto                          | Convierte con `int()` o `float()`            |
| `TypeError: can only concatenate str (not "int") to str`      | Falta convertir la entrada a número               | Usa `int()` o `float()` al recibir el dato   |
| Aparece `ValueError`                                          | El texto no se puede convertir al tipo solicitado | Comprueba qué dato se ha escrito             |
| `ValueError: invalid literal for int() with base 10: '3.5'`   | Se pidió un entero y llegó un decimal             | Usa `float()` o pide un entero en el mensaje |
| Se muestra `{nombre}` literalmente                            | Falta la `f` de la f-string                       | Escribe `f'Hola, {nombre}'`                  |
| `TypeError: print() got an unexpected keyword argument 'sep'` | El argumento se escribió con otro nombre          | Escribe `sep=` con todas sus letras          |
| Los valores aparecen separados de una forma inesperada        | No se ha tenido en cuenta `sep` o `end`           | Revisa los argumentos de `print()`           |
| No aparece el salto de línea entre dos `print()`              | La primera llamada terminó con `end`              | Quita `end` o añade `'\n'` como final        |
| El programa espera y parece que no hace nada                  | Está esperando una respuesta en `input()`         | Escribe el dato y pulsa Intro                |

Cuando algo falle, revisa primero qué tipo de dato contiene cada variable. Puedes mostrarlo con `print(type(variable))`, una herramienta que ya conoces de la lección de tipos primitivos. Los diálogos de consola son una forma de prueba: escribe lo que el usuario pondría y compara la salida con la esperada. Cambia una entrada a propósito para ver cómo reacciona el programa.

## Buenas prácticas y criterio profesional

- **Regla del lenguaje:** `input()` devuelve texto; `print()` separa argumentos con `sep` y termina con `end`; las f-strings insertan valores dentro de un texto.
- **Convención aceptada:** convierte el dato justo al recibirlo con `int()` o `float()` y escribe mensajes de `input()` que indiquen qué formato se espera.
- **Preferencia de estilo:** usa nombres descriptivos (`nombre`, `edad`, `temperatura`) y frases cortas y concretas; presenta los resultados con etiquetas claras y f-strings.
- **Decisión de contexto:** un fallo de conversión al escribir es esperable; en esta unidad basta con reconocer el `ValueError` y leer el valor problemático. No confundas entrada (`input()`) y salida (`print()`).

Pedir datos con claro propósito y comprobar su tipo es más útil que acumular opciones. Más adelante, las condiciones permitirán convertir la detección del error en una corrección automática.

## Ejercicios

Intenta resolver cada ejercicio antes de consultar la solución.

### Ejercicio 1. Nivel 1 — Comprensión

Sin ejecutar el código, indica qué muestra y qué tipo de dato tiene cada variable:

```python
nombre = input('Nombre: ')
edad = input('Edad: ')

print(type(nombre))
print(type(edad))
```

**Criterios de aceptación:** identificar que ambas variables contienen cadenas de texto, incluso si se escribe una edad formada por números.

<details>
<summary>Ver la solución del ejercicio 1</summary>

#### Resolución

Las dos llamadas a `type()` muestran `<class 'str'>`:

```text
<class 'str'>
<class 'str'>
```

#### Por qué funciona

`input()` devuelve siempre una cadena de texto. No realiza conversiones automáticas: escribir dígitos no convierte la respuesta en un entero.

#### Conceptos utilizados

- Entrada de datos como texto.
- Tipos primitivos y `type()`.

#### Errores habituales

- Pensar que escribir dígitos convierte automáticamente la respuesta en un entero.

</details>

### Ejercicio 2. Nivel 2 — Aplicación

Crea un archivo llamado `suma.py` que pregunte dos números enteros, calcule su suma y muestre el resultado con un mensaje como «La suma es: 15».

**Criterios de aceptación:** si se introducen 7 y 8, el resultado debe ser 15, no el texto «78».

<details>
<summary>Ver la solución del ejercicio 2</summary>

#### Resolución

```python
numero1 = int(input('Primer número: '))
numero2 = int(input('Segundo número: '))

suma = numero1 + numero2
print(f'La suma es: {suma}')
```

Diálogo de consola:

```text
Primer número: 7
Segundo número: 8
La suma es: 15
```

#### Por qué funciona

Cada respuesta se convierte a entero antes de realizar la suma. Sin `int()`, el operador `+` concatenaría los textos y mostraría `78`.

#### Conceptos utilizados

- `input()`, `int()`, suma y f-strings.

#### Errores habituales

- Omitir `int()` y obtener `78` en lugar de `15`.
- Convertir solo una de las dos respuestas.

</details>

### Ejercicio 3. Nivel 3 — Transferencia

Crea un programa que pregunte el precio de un producto y cuántas unidades se quieren comprar. Calcula el coste total y muéstralo con una frase clara.

**Criterios de aceptación:** con un precio de 2.5 y 4 unidades, el total debe ser 10.0.

<details>
<summary>Ver la solución del ejercicio 3</summary>

#### Resolución

```python
precio = float(input('Precio por unidad: '))
unidades = int(input('Número de unidades: '))

total = precio * unidades
print(f'El coste total es: {total} euros')
```

Diálogo de consola:

```text
Precio por unidad: 2.5
Número de unidades: 4
El coste total es: 10.0 euros
```

#### Por qué funciona

El precio puede tener decimales, por eso se convierte con `float()`; las unidades se convierten con `int()`. La multiplicación se hace entre números y la f-string presenta el resultado.

#### Conceptos utilizados

- Entrada, conversión, multiplicación y salida.

#### Errores habituales

- Convertir el precio con `int()`, lo que impediría introducir importes con decimales.
- Olvidar convertir alguna de las dos entradas y obtener un `TypeError` o un texto inesperado.

</details>

### Reto opcional 1. Minutos a horas y minutos

Crea un programa que pregunte una cantidad de minutos y muestre cuántas horas completas representa y cuántos minutos sobran. Utiliza `//` y `%` para hacer el cálculo.

**Criterio de aceptación:** si se introducen 135 minutos, debe mostrar 2 horas y 15 minutos.

<details>
<summary>Ver una posible solución del reto opcional 1</summary>

#### Resolución

```python
minutos_totales = int(input('Introduce los minutos: '))

horas = minutos_totales // 60
minutos = minutos_totales % 60

print(f'{minutos_totales} minutos son {horas} horas y {minutos} minutos.')
```

Diálogo de consola:

```text
Introduce los minutos: 135
135 minutos son 2 horas y 15 minutos.
```

#### Por qué funciona

La división entera calcula las horas completas y el módulo obtiene los minutos restantes. La f-string inserta los tres valores en una frase legible.

#### Conceptos utilizados

- `input()`, `int()`, `//`, `%` y f-strings.

#### Errores habituales

- Usar `/` en lugar de `//` para las horas y obtener `2.25`.
- Intercambiar `//` y `%`.

</details>

### Reto opcional 2. Dos palabras sin `sep`

Pide dos palabras y muéstralas en una sola línea separadas por `|`, sin usar `sep`.

**Criterio de aceptación:** con `casa` y `azul`, la salida es `casa | azul`.

<details>
<summary>Ver una posible solución del reto opcional 2</summary>

#### Resolución

```python
primera = input('Primera palabra: ')
segunda = input('Segunda palabra: ')

print(primera + ' | ' + segunda)
```

Diálogo de consola:

```text
Primera palabra: casa
Segunda palabra: azul
casa | azul
```

#### Por qué funciona

Ambas variables son texto, así que `+` concatena sin problema. Es una alternativa a `print(primera, segunda, sep=' | ')`.

#### Conceptos utilizados

- Entrada como texto.
- Concatenación de cadenas.
- `sep` como alternativa.

#### Errores habituales

- Escribir espacios de más dentro del literal `' | '`.
- Intentar concatenar si alguna entrada se ha convertido a número.

</details>

### Reto de integración. Calculadora de propinas

Crea `propinas.py`. Debe pedir el importe de la cuenta y el porcentaje de propina, convertir ambos a `float`, calcular la propina y el total, y mostrar un pequeño resumen en tres líneas usando etiquetas.

1. Pide `Importe de la cuenta:` y guárdalo en una variable decimal.
2. Pide `Porcentaje de propina:` y guárdalo en otra variable decimal.
3. Calcula `propina = importe * porcentaje / 100` y `total = importe + propina`.
4. Muestra el importe, la propina y el total con `print()` y etiquetas.
5. Prueba con `80` y `10`; después prueba con una entrada no numérica y observa el error.

**Criterios de aceptación:** con `80` y `10`, la propina es `8.0` y el total `88.0`; la salida tiene tres líneas; el error de la última prueba se identifica como `ValueError`.

<details>
<summary>Ver una posible solución del reto de integración</summary>

#### Resolución

```python
importe = float(input('Importe de la cuenta: '))
porcentaje = float(input('Porcentaje de propina: '))

propina = importe * porcentaje / 100
total = importe + propina

print('Importe:', importe)
print('Propina:', propina)
print('Total:', total)
```

Diálogo de consola:

```text
Importe de la cuenta: 80
Porcentaje de propina: 10
Importe: 80.0
Propina: 8.0
Total: 88.0
```

Si se escribe `diez` en el porcentaje, aparece:

```text
ValueError: could not convert string to float: 'diez'
```

#### Por qué funciona

Ambas entradas se convierten en cuanto llegan, así que `importe * porcentaje / 100` es una operación aritmética válida. La división `/` devuelve decimal, por lo que los importes se muestran con punto.

#### Conceptos utilizados

- `input()` y conversión con `float()`.
- Operadores aritméticos y precedencia.
- `print()` con etiquetas.
- Lectura de un `ValueError`.

#### Errores habituales

- Escribir `10%` en la entrada: `float()` no acepta el símbolo `%`.
- Dividir por `100` después de sumar: el orden correcto es `importe * porcentaje / 100`.
- Olvidar convertir y obtener un `TypeError` al calcular.

</details>

## Integración con el proyecto longitudinal

Todavía no corresponde abrir el gestor de tareas: sus menús necesitan condicionales. Esta lección aporta la frontera de entrada del futuro programa: el título y la prioridad de una tarea llegarán por `input()` y se convertirán antes de guardarse. También aprenderás a mostrar un resumen de las tareas registradas.

Por ahora, practica recogiendo datos y mostrándolos. En próximas unidades aprenderemos a tomar decisiones según las respuestas y a repetir operaciones.

## Resumen

Ideas clave:

- `print()` muestra información en pantalla.
- `input()` solicita un dato y devuelve siempre un `str`.
- Para operar con números introducidos por teclado, normalmente hay que convertirlos con `int()` o `float()`.
- Las f-strings permiten insertar variables y expresiones dentro de un texto.
- `sep` controla el separador entre argumentos de `print()` y `end` controla qué se añade al final.
- Una conversión fallida produce un `ValueError` con el valor problemático.
- Los mensajes de `input()` deben indicar el formato esperado.

Comprueba que puedes:

- Mostrar varios valores con `print()`.
- Recoger una respuesta con `input()`.
- Explicar por qué una respuesta numérica sigue siendo texto.
- Convertir una entrada a entero o decimal.
- Crear un mensaje con una f-string.
- Leer un `ValueError` de conversión.

## Mini-proyecto: calculadora de edad

Crea `calculadora_edad.py`. El programa preguntará el nombre y el año de nacimiento, calculará una edad aproximada tomando como referencia el año 2026 y mostrará un pequeño resumen.

1. Pregunta el nombre.
2. Pregunta el año de nacimiento y conviértelo a entero.
3. Calcula la edad aproximada restando el año de nacimiento a 2026.
4. Muestra el resultado con una f-string.
5. Prueba con distintos años.

**Criterios de aceptación:** si se introduce el año 2000, el programa debe calcular 26 años como edad aproximada.

> **Nota:** el cálculo es aproximado porque no tiene en cuenta si la persona ya ha cumplido años en la fecha actual.

<details>
<summary>Ver una posible solución del mini-proyecto</summary>

#### Resolución

```python
nombre = input('¿Cómo te llamas? ')
anio_nacimiento = int(input('¿En qué año naciste? '))

edad_aproximada = 2026 - anio_nacimiento

print()
print('----- RESULTADO -----')
print(f'Hola, {nombre}.')
print(f'Tu edad aproximada es de {edad_aproximada} años.')
```

Diálogo de consola:

```text
¿Cómo te llamas? Ana
¿En qué año naciste? 2000

----- RESULTADO -----
Hola, Ana.
Tu edad aproximada es de 26 años.
```

#### Por qué funciona

`input()` recoge el nombre como texto y el año como texto que después convertimos a entero con `int()`. La resta `2026 - anio_nacimiento` produce un número y las f-strings lo insertan en los mensajes. `print()` sin argumentos añade una línea en blanco antes del resultado.

#### Conceptos utilizados

- Entrada con `input()`.
- Conversión a entero con `int()`.
- Resta y salida con f-strings.
- `print()` sin argumentos.

#### Errores habituales

- Olvidar `int()` y obtener un `TypeError` al restar texto y número.
- Escribir un año con decimales y leer un `ValueError`.
- Restar al revés (`anio_nacimiento - 2026`): daría una edad negativa.

</details>

## Tu entrega o autoevaluación

1. Ejecuta `presentacion.py` y comprueba que recoge y muestra tus datos.
2. Completa los tres ejercicios y los retos opcionales.
3. Ejecuta el mini-proyecto con varios años de nacimiento.
4. Explica con tus palabras por qué `input()` devuelve texto y cuándo necesitas convertirlo.
5. Compara tus respuestas con las soluciones ocultas.

Criterios de revisión: conversión en el momento de recibir el dato, uso correcto de f-strings, mensajes claros y comprensión del error de conversión.

**Estado:** lección «Entrada y salida», pendiente de autoevaluación. Siguiente lección: «Cadenas de texto».

## Recursos

- [input() — Python Standard Library](https://docs.python.org/3/library/functions.html#input): referencia oficial de la función de entrada.
- [print() — Python Standard Library](https://docs.python.org/3/library/functions.html#print): referencia oficial de `sep`, `end` y los demás argumentos.
- [Formatted string literals (f-strings)](https://docs.python.org/3/reference/lexical_analysis.html#f-strings): sintaxis oficial de las cadenas formateadas.
