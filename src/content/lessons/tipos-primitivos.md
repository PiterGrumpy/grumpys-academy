---
title: 'Tipos primitivos'
description: 'Qué es un tipo de dato, los cinco tipos primitivos, type(), conversiones explícitas, input() y mezcla de texto y números.'
course: python
unit: 'Primeros Pasos'
order: 8
---

# Tipos primitivos

<div class="lesson-video">
  <iframe
    src="https://www.youtube.com/embed/RpSahaF24-8?si=g2i-u2ArJLHlhZyQ"
    title="Vídeo: Tipos primitivos"
    loading="lazy"
    allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
    referrerpolicy="strict-origin-when-cross-origin"
    allowfullscreen
  ></iframe>
</div>

## ¿Qué es un tipo de dato?

Imagina que estás preparando una receta. No es lo mismo tener **3 manzanas**, **medio litro de leche** o el texto **«sin azúcar»**. Aunque todos sean datos, cada uno representa algo diferente.

En Python ocurre lo mismo: cada valor tiene un **tipo de dato**. El tipo le indica a Python qué clase de información está manejando y qué operaciones puede realizar con ella.

Por ejemplo:

```python
print(25)
print('25')
```

En pantalla aparece `25` en los dos casos, pero no son iguales:

- `25` es un número entero con el que podemos hacer operaciones.
- `'25'` es texto: son los caracteres «2» y «5».

Para descubrir el tipo de un valor usamos `type()`:

```python
print(type(25))
print(type('25'))
```

Resultado:

```text
<class 'int'>
<class 'str'>
```

No te preocupes por la palabra `class`: por ahora quédate con que Python nos está diciendo el tipo de cada valor. Dentro de la salida significa «clase» y es la forma en que Python nombra los tipos; lee `<class 'int'>` como «es un `int`».

## 1. Los cinco tipos primitivos

Vamos a conocer los cinco tipos básicos que utilizaremos constantemente.

| Tipo       | ¿Para qué sirve?                      | Ejemplos                  | Salida de `type()`   |
| ---------- | ------------------------------------- | ------------------------- | -------------------- |
| `int`      | Números enteros, sin decimales.       | `10`, `-3`, `0`           | `<class 'int'>`      |
| `float`    | Números con decimales.                | `3.14`, `2.5`, `-0.8`     | `<class 'float'>`    |
| `str`      | Texto: palabras, frases o caracteres. | `'Hola'`, `"Ana"`, `'25'` | `<class 'str'>`      |
| `bool`     | Valores de verdad: verdadero o falso. | `True`, `False`           | `<class 'bool'>`     |
| `NoneType` | Representa la ausencia de un valor.   | `None`                    | `<class 'NoneType'>` |

### Números enteros: `int`

Los usamos para contar cosas: personas, libros, puntos o unidades.

```python
edad = 28
libros = 5
temperatura = -2

print(type(edad))
```

### Números decimales: `float`

Los usamos cuando necesitamos expresar partes de una unidad: alturas, pesos, distancias o precios.

```python
altura = 1.75
precio = 9.99
temperatura = 18.5

print(type(altura))
```

**Un detalle importante:** `5` y `5.0` representan la misma cantidad, pero tienen tipos diferentes. El primero es `int` y el segundo es `float`. Un `float` se escribe con punto decimal, aunque la parte decimal sea cero: `2.0` es decimal y `2` es entero.

### Texto: `str`

Todo lo que escribimos entre comillas es texto. Podemos utilizar comillas simples o dobles; este curso usa simples por coherencia.

```python
nombre = 'Lucía'
saludo = "¡Hola!"
codigo = '08001'

print(type(nombre))
```

Fíjate en el último ejemplo: un código postal puede contener cifras, pero no queremos hacer operaciones matemáticas con él. Por eso tiene sentido guardarlo como texto.

### Booleanos: `bool`

Un booleano solo puede tener uno de estos dos valores:

- `True`: verdadero.
- `False`: falso.

Son muy útiles para representar estados o respuestas de sí/no.

```python
es_mayor_de_edad = True
tarea_terminada = False

print(type(es_mayor_de_edad))
```

Recuerda escribirlos con la primera letra en mayúscula. `true` y `false` no son los valores booleanos de Python.

### Ausencia de valor: `None`

A veces una variable existe, pero todavía no tiene un dato. Para expresarlo usamos `None`.

```python
fecha_entrega = None
```

Por ejemplo, si aún no sabemos cuándo se entregará un trabajo, podemos dejar su fecha como `None`.

No debemos confundirlo con:

- `0`: un número.
- `False`: un valor booleano.
- `''`: un texto vacío.

Aunque todos puedan representar situaciones en las que «no hay algo», significan cosas distintas.

### Comprueba lo aprendido

Ejecuta este pequeño programa y observa los tipos que devuelve Python:

```python
print(type(12))
print(type(4.5))
print(type('Python'))
print(type(True))
print(type(None))
```

Resultado:

```text
<class 'int'>
<class 'float'>
<class 'str'>
<class 'bool'>
<class 'NoneType'>
```

## 2. Convertir un tipo en otro

En ocasiones recibimos un dato como texto, pero necesitamos utilizarlo como número. Python nos permite **convertir** un valor de un tipo a otro.

Piensa en ello como cambiar la forma en la que interpretamos un dato: el texto `'20'` puede convertirse en el número `20`.

Estas son las funciones de conversión más habituales:

| Función   | ¿Qué hace?            | Ejemplo                |
| --------- | --------------------- | ---------------------- |
| `int()`   | Convierte a entero.   | `int('20')` → `20`     |
| `float()` | Convierte a decimal.  | `float('2.5')` → `2.5` |
| `str()`   | Convierte a texto.    | `str(20)` → `'20'`     |
| `bool()`  | Convierte a booleano. | `bool(0)` → `False`    |

Probemos las conversiones:

```python
edad = int('20')
altura = float('1.75')
numero_como_texto = str(8)

print(edad + 1)
print(altura)
print(numero_como_texto)
```

Resultado:

```text
21
1.75
8
```

La conversión no modifica automáticamente el valor original. Crea un valor convertido que podemos guardar en otra variable o utilizar directamente. El separador decimal es el punto, no la coma: `float('2.5')` funciona, mientras que `float('2,5')` produce un `ValueError`.

### ¿Qué ocurre si la conversión no es posible?

No todos los textos se pueden convertir a cualquier tipo.

Por ejemplo:

```python
int('hola')
```

Python no puede convertir la palabra `'hola'` en un número entero, así que muestra un error llamado `ValueError`.

También hay que tener cuidado con los decimales:

```python
int('3.5')   # Produce ValueError
float('3.5') # Funciona: devuelve 3.5
```

Y recuerda: `int(3.9)` devuelve `3`. Elimina la parte decimal, no redondea el número.

### Un caso muy habitual: `input()`

Cuando pedimos información al usuario con `input()`, Python recibe siempre texto, aunque la persona escriba un número.

```python
edad = input('¿Cuántos años tienes? ')
print(type(edad))
```

Si escribimos `28`, el tipo seguirá siendo `str`.

Para poder hacer cálculos, debemos convertir ese texto:

```python
edad = int(input('¿Cuántos años tienes? '))
print(edad + 1)
```

Así, si la persona escribe `28`, el programa mostrará `29`.

**Idea clave:** cuando un dato viene de `input()`, pregúntate si necesitas texto o un número. Si necesitas calcular, tendrás que convertirlo.

## 3. Mezclar texto y números

Una confusión muy común al empezar es intentar unir texto y números con el operador `+`.

Observa:

```python
nombre = 'Marta'
edad = 25

print('Hola, ' + nombre)
print('Edad: ' + str(edad))
```

¿Por qué usamos `str(edad)`? Porque `edad` es un número y, para unirlo a una cadena con `+`, primero debemos convertirlo en texto.

Si escribimos esto:

```python
print('Edad: ' + edad)
```

Python muestra un `TypeError`: no puede concatenar directamente una cadena y un entero. La operación `+` entre textos se llama **concatenación** y exige que ambos operandos sean texto.

Hay dos formas sencillas de evitarlo.

**Opción 1: usar varios elementos en `print()`**

```python
print('Edad:', edad)
```

**Opción 2: utilizar una f-string**

```python
print(f'Hola, {nombre}. Tienes {edad} años.')
```

Las f-strings permiten insertar variables dentro de un texto escribiéndolas entre llaves `{}`. Son muy prácticas y las utilizaremos a menudo.

## 4. Ejemplo paso a paso: nuestra ficha de lectura

Vamos a crear una pequeña ficha para guardar información sobre un libro. Así veremos cómo se combinan los distintos tipos.

```python
titulo = 'El principito'
paginas = 96
horas_lectura = 2.5
terminado = True
valoracion = None

print(f'Título: {titulo}')
print(f'Páginas: {paginas}')
print(f'Horas de lectura: {horas_lectura}')
print(f'¿Lo he terminado?: {terminado}')
print(f'Valoración: {valoracion}')
```

Resultado:

```text
Título: El principito
Páginas: 96
Horas de lectura: 2.5
¿Lo he terminado?: True
Valoración: None
```

Cada variable utiliza el tipo que mejor representa su información:

- `titulo` es `str`, porque guarda texto.
- `paginas` es `int`, porque contamos páginas enteras.
- `horas_lectura` es `float`, porque puede incluir decimales.
- `terminado` es `bool`, porque solo puede ser verdadero o falso.
- `valoracion` es `NoneType`, porque todavía no hemos dado una valoración.

**Prueba a cambiarlo:** sustituye `valoracion = None` por `valoracion = 9`. ¿Qué tipo tiene ahora esa variable?

## 5. Practica en tu ordenador

Crea un archivo llamado `tipos.py` y realiza estas actividades. No hace falta que las hagas todas de memoria: consulta los ejemplos anteriores cuando lo necesites.

1. Crea una variable `nombre` con tu nombre y otra `edad` con tu edad.
2. Crea una variable `altura` con un número decimal.
3. Crea una variable `estudia_python` con el valor `True`.
4. Crea una variable `proxima_clase` con el valor `None`.
5. Muestra cada variable con `print()` y comprueba su tipo con `type()`.
6. Convierte tu edad a texto con `str()` y guarda el resultado en `edad_texto`.
7. Convierte el texto `'42'` a entero y súmale `8`.
8. Cambia `'42'` por `'42.0'` en la conversión a `int()` del paso anterior, ejecuta para ver el `ValueError` y corrige la línea usando `float('42.0')`.

**Resultado esperado:** en el paso 7 se muestra `50`. En el paso 8 aparece un error como:

```text
ValueError: invalid literal for int() with base 10: '42.0'
```

Tras corregir con `float('42.0')`, la suma muestra `50.0`.

**Cómo comprobarlo:** el tipo de `edad_texto` debe ser `<class 'str'>` aunque su contenido sea un número.

**Errores previsibles y pistas:**

- Si `float('42.0')` muestra `42.0`, es correcto: los decimales se imprimen con punto.
- Si aparece `NameError`, revisa que la variable se haya creado antes de pasarla a `type()`.
- Si el error de conversión señala otra línea, busca otro `int()` con texto decimal.

## 6. Errores habituales

| Si ocurre esto...                                                                       | Probablemente pasa esto...                             | Puedes solucionarlo así...                                                         |
| --------------------------------------------------------------------------------------- | ------------------------------------------------------ | ---------------------------------------------------------------------------------- |
| No puedes sumar `'5'` y `3`.                                                            | Uno es texto y el otro es número.                      | Convierte el texto con `int()` o `float()`.                                        |
| Aparece `ValueError: invalid literal for int() with base 10: '3.5'` (o con otro texto). | El contenido no se puede convertir al tipo solicitado. | Comprueba qué texto estás intentando convertir y usa `float()` si tiene decimales. |
| Aparece `TypeError` al unir texto y número.                                             | Estás mezclando tipos incompatibles con `+`.           | Utiliza `str()`, varios argumentos de `print()` o una f-string.                    |
| `input()` no permite hacer una suma numérica.                                           | `input()` devuelve texto.                              | Convierte el resultado con `int()` o `float()`.                                    |
| Escribes `none` y Python no lo reconoce.                                                | Python distingue mayúsculas y minúsculas.              | Escribe `None`, con N mayúscula.                                                   |

Un buen hábito cuando algo no funciona es comprobar el tipo con `type()`. Muchas veces el problema está ahí. Cuando una conversión falla, lee el valor entre comillas del mensaje: es exactamente el texto que Python intentó convertir.

## Buenas prácticas y criterio profesional

- **Regla del lenguaje:** cada valor tiene un tipo; las conversiones devuelven valores nuevos.
- **Convención aceptada:** usar `float` para magnitudes con decimales y `int` para conteos.
- **Preferencia de estilo:** pasar varios argumentos a `print()` o usar f-strings antes que concatenar textos y números.
- **Decisión de contexto:** `None` es una opción honrada para «todavía no hay dato»; no lo sustituyas por `0` o `''` si esos valores tienen significado.

Un error de tipo suele aparecer en la frontera entre datos externos —lo que escribes en la terminal— y datos internos —lo que tu programa calcula—. Conviene convertir una sola vez, justo al recibir el dato.

## 7. Ejercicios

Intenta resolver cada ejercicio por tu cuenta antes de abrir la solución.

### Ejercicio 1. Reconoce los tipos

Indica qué tipo tiene cada uno de estos valores y qué mostraría `type()` para cada uno:

1. `15`
2. `15.0`
3. `'Quince'`
4. `False`
5. `None`

**Criterios de aceptación:** cinco tipos correctos y cinco salidas de `type()` correctas.

<details>
<summary>Ver la solución del ejercicio 1</summary>

#### Resolución

1. `15` → `int` (`<class 'int'>`), porque es un número entero.
2. `15.0` → `float` (`<class 'float'>`), porque tiene parte decimal.
3. `'Quince'` → `str` (`<class 'str'>`), porque es texto entre comillas.
4. `False` → `bool` (`<class 'bool'>`), porque es un valor verdadero/falso.
5. `None` → `NoneType` (`<class 'NoneType'>`), porque representa la ausencia de valor.

#### Por qué funciona

El tipo se decide al crear el valor: las comillas hacen texto, el punto hace decimal, y `False` y `None` son valores especiales con sus propios tipos.

#### Conceptos utilizados

- Tipos primitivos.
- Función `type()`.

#### Errores habituales

- Creer que `15.0` es entero por «valer lo mismo» que `15`.
- Escribir `none` o `false` en minúsculas.

</details>

### Ejercicio 2. Convierte los datos

Crea tres variables:

- `edad`: convierte el texto `'32'` a entero.
- `precio`: convierte el texto `'12.50'` a decimal.
- `codigo`: convierte el número `1234` a texto.

Muestra los valores y sus tipos.

**Criterios de aceptación:** tres conversiones correctas y tres líneas de salida con sus tipos.

<details>
<summary>Ver la solución del ejercicio 2</summary>

#### Resolución

```python
edad = int('32')
precio = float('12.50')
codigo = str(1234)

print(edad, type(edad))
print(precio, type(precio))
print(codigo, type(codigo))
```

Salida esperada:

```text
32 <class 'int'>
12.5 <class 'float'>
1234 <class 'str'>
```

Fíjate en que `codigo` es texto, aunque solo contenga cifras.

#### Por qué funciona

Cada función de conversión devuelve un valor nuevo del tipo pedido. `float('12.50')` muestra `12.5`: el valor es el mismo, la representación no conserva el cero final.

#### Conceptos utilizados

- `int()`, `float()` y `str()`.
- Dato frente a representación textual.

#### Errores habituales

- Usar `int('12.50')`, que provoca un `ValueError`.
- Esperar que `str(1234)` añada comillas a la salida: las comillas delimitan el texto en el código, no se imprimen.

</details>

### Ejercicio 3. Arregla el error

Este programa da error. ¿Por qué? Corrígelo.

```python
edad = 25
print('Tengo ' + edad + ' años')
```

**Criterios de aceptación:** error identificado como `TypeError` y dos correcciones que muestren `Tengo 25 años` o un mensaje equivalente sin error.

<details>
<summary>Ver la solución del ejercicio 3</summary>

#### Resolución

El problema es que intentamos unir cadenas de texto con un número usando `+`. Python muestra un `TypeError` porque no puede concatenar directamente una cadena y un entero.

Podemos convertir la edad a texto:

```python
edad = 25
print('Tengo ' + str(edad) + ' años')
```

O, de forma más cómoda, utilizar una f-string:

```python
edad = 25
print(f'Tengo {edad} años')
```

Ambas soluciones muestran:

```text
Tengo 25 años
```

#### Por qué funciona

`+` entre cadenas concatena y exige texto en ambos lados. En la primera corrección convertimos el número con `str()`; en la segunda evitamos la concatenación y dejamos que la f-string inserte el número en el texto.

#### Conceptos utilizados

- Concatenación de textos.
- Conversión con `str()`.
- f-strings.

#### Errores habituales

- Escribir `'Tengo ' + '25' + ' años'` y creer que se ha calculado algo: es texto desde el principio.
- Cambiar las comillas por paréntesis sin convertir el número.

</details>

### Reto opcional. ¿Qué devuelve `bool()`?

Prueba estas instrucciones:

```python
print(bool(0))
print(bool(1))
print(bool(''))
print(bool('hola'))
```

Antes de ejecutarlas, intenta adivinar qué aparecerá.

**Criterio de aceptación:** cuatro resultados correctos y una regla que distinga 0 de 1 y texto vacío de texto con contenido.

<details>
<summary>Ver la solución del reto opcional</summary>

#### Resolución

```text
False
True
False
True
```

Como primera regla, puedes recordar que el número `0` y el texto vacío se consideran falsos. Los números distintos de cero y los textos que contienen algo se consideran verdaderos.

¡Ojo! `bool('False')` devuelve `True`: aunque el texto diga «False», sigue siendo una cadena no vacía.

#### Por qué funciona

`bool()` clasifica los valores según tengan contenido o no. La regla general —los llamados valores verdaderos y falsos— se estudiará en la unidad de control de flujo.

#### Conceptos utilizados

- Conversión a `bool`.
- Valores booleanos.

#### Errores habituales

- Pensar que `bool('False')` es `False`: el texto `'False'` tiene contenido, así que da `True`.
- Generalizar la regla sin comprobar otros valores.

</details>

## Integración con el proyecto longitudinal

Todavía no corresponde. Cuando empiece el gestor de tareas, cada tarea guardará un título (`str`), una prioridad (`int`), un estado (`bool`) y, quizá, una fecha todavía no asignada (`None`). Esta lección fija esos cuatro tipos antes de escribir la aplicación.

## 8. Qué debes recordar

- Un tipo de dato indica qué clase de información guarda un valor.
- Los cinco tipos básicos son `int`, `float`, `str`, `bool` y `NoneType`.
- `type()` nos permite averiguar el tipo de un valor.
- Podemos convertir valores con `int()`, `float()`, `str()` y `bool()`.
- `input()` siempre devuelve texto. Si queremos hacer cálculos, debemos convertirlo.
- Para mostrar texto junto con números podemos usar varios argumentos de `print()` o f-strings.
- `None` significa que todavía no tenemos un valor.
- Imprimir un dato no revela su tipo: `42` y `'42'` se ven igual.
- Una conversión falla si el texto no tiene el formato esperado.

### Antes de pasar a la siguiente lección...

Comprueba que puedes responder estas preguntas:

- ¿Qué diferencia hay entre `25` y `'25'`?
- ¿Qué tipo devuelve `input()`?
- ¿Cómo convertirías el texto `'3.5'` a decimal?
- ¿Para qué utilizarías `None`?
- ¿Por qué puede aparecer un `TypeError` al unir texto y números?

Si alguna respuesta te cuesta, vuelve al ejemplo correspondiente y ejecútalo. Aprender programación consiste también en probar, equivocarse y observar qué ocurre.

## 9. Mini-proyecto: crea tu ficha de lectura

Vamos a terminar aplicando todo lo aprendido. Crea un archivo llamado `lectura.py` que guarde estos datos:

- Título del libro: `'El principito'`.
- Número de páginas: convierte el texto `'96'` a entero.
- Horas de lectura: `2.5`.
- ¿Lo has terminado?: `False`.
- Valoración: `None`, porque todavía no lo has valorado.

Muestra toda la información con mensajes claros. Puedes utilizar f-strings.

Cuando termines, cambia la valoración por un número y vuelve a ejecutar el programa.

**Criterios de aceptación:** las páginas son `96` y su tipo es `int`; las horas mantienen el punto decimal; `terminado` es `False` sin comillas; el programa termina sin errores antes y después del cambio de la valoración.

<details>
<summary>Ver una posible solución del mini-proyecto</summary>

#### Resolución

```python
titulo = 'El principito'
paginas = int('96')
horas = 2.5
terminado = False
valoracion = None

print(f'Título: {titulo}')
print(f'Páginas: {paginas}')
print(f'Horas de lectura: {horas}')
print(f'¿Terminado?: {terminado}')
print(f'Valoración: {valoracion}')
```

Salida esperada:

```text
Título: El principito
Páginas: 96
Horas de lectura: 2.5
¿Terminado?: False
Valoración: None
```

Si después escribimos `valoracion = 9`, la variable deja de contener `None` y pasa a contener un entero. La línea de la valoración muestra entonces `Valoración: 9`.

#### Por qué funciona

La conversión a entero funciona porque `'96'` no tiene decimales. `None` representa que aún no hay valoración y se sustituye por un número cuando existe. Las f-strings insertan cada variable dentro del texto usando llaves.

#### Conceptos utilizados

- Los cinco tipos de la lección.
- Conversión explícita con `int()`.
- f-strings para mostrar datos.
- Ausencia de valor con `None`.

#### Errores habituales

- Escribir `paginas = int(96)`: ya es entero, la conversión es innecesaria.
- Escribir `horas = 2,5`: la coma no es el separador decimal en Python.
- Poner `terminado = 'False'`: sería texto, no un booleano.
- Escribir `none` o `false` en minúsculas.

</details>

## Tu entrega o autoevaluación

1. Ejecuta `lectura.py` y comprueba las cinco líneas de salida.
2. Cambia `valoracion = None` por `valoracion = 9` y comprueba que ahora se muestra `9` y que su tipo es `int`.
3. Cambia `'96'` por `'96.5'` en `int()`, observa el `ValueError` y vuelve a corregirlo.
4. Compara tus respuestas con las soluciones ocultas.

Criterios de revisión: identificación de tipos, conversiones correctas, explicación del error de conversión y uso de `None`.

## Recursos

- [Standard types — The Python Standard Library](https://docs.python.org/3/library/stdtypes.html): descripción oficial de los tipos numéricos, texto y `None`.
- [Built-in functions — type(), int(), float(), str(), bool(), input()](https://docs.python.org/3/library/functions.html): referencia oficial de las funciones usadas en la lección.
- [Formatted string literals (f-strings)](https://docs.python.org/3/reference/lexical_analysis.html#f-strings): sintaxis oficial de las cadenas formateadas.
