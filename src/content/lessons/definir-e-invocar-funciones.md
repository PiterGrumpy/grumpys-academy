---
title: 'Definir e invocar funciones'
description: 'Funciones propias con def: llamada, cuerpo, parámetros básicos, return y diferencia entre print y return.'
course: python
unit: 'Funciones y diseño modular'
order: 24
---

# Definir e invocar funciones

## Por qué existen las funciones

Ya has usado muchas funciones que vienen con Python: `print()`, `len()`, `input()`, `sorted()`, `int()` o `round()`. Cada una tiene un nombre y hace una tarea concreta cuando la llamas. A partir de ahora puedes crear las tuyas.

Mira un programa que calcula el precio rebajado de tres productos y repite la misma operación tres veces:

```python
precio_libro = 20
precio_final_libro = precio_libro - precio_libro * 0.10
print(f'Libro: {precio_final_libro:.2f} €')

precio_cuaderno = 5
precio_final_cuaderno = precio_cuaderno - precio_cuaderno * 0.10
print(f'Cuaderno: {precio_final_cuaderno:.2f} €')

precio_mochila = 40
precio_final_mochila = precio_mochila - precio_mochila * 0.10
print(f'Mochila: {precio_final_mochila:.2f} €')
```

Salida esperada:

```text
Libro: 18.00 €
Cuaderno: 4.50 €
Mochila: 36.00 €
```

El cálculo se copia tres veces. Si el descuento cambia del 10 % al 15 %, hay que corregir tres líneas y existe el riesgo de olvidar una. La misma idea se puede escribir una sola vez y darle un nombre:

```python
def precio_con_descuento(precio):
    return precio - precio * 0.10


print(f'Libro: {precio_con_descuento(20):.2f} €')
print(f'Cuaderno: {precio_con_descuento(5):.2f} €')
print(f'Mochila: {precio_con_descuento(40):.2f} €')
```

Salida esperada:

```text
Libro: 18.00 €
Cuaderno: 4.50 €
Mochila: 36.00 €
```

El resultado es el mismo, pero ahora el cálculo tiene nombre, se escribe una vez y se usa tres. Eso es una **función**: un bloque de código con nombre que realiza una tarea concreta y se puede ejecutar tantas veces como haga falta. Las funciones aportan tres ventajas:

- **Evitan repetir código:** si algo cambia, se modifica en un solo sitio.
- **Dan nombre a una idea:** `precio_con_descuento(20)` se lee mejor que una fórmula suelta.
- **Separan el problema en partes:** cada función se puede entender, corregir y reutilizar por separado.

Las líneas `def` y `return` que aparecen en el ejemplo son nuevas; en los próximos apartados se explican pieza a pieza.

## Definir una función con `def`

Para crear una función se escribe la palabra reservada `def`, seguida del nombre, unos paréntesis, dos puntos y un bloque de código indentado:

```python
def nombre_de_la_funcion():
    instrucciones del cuerpo
```

Cada elemento tiene una función:

- `def` indica a Python que empieza la definición de una función.
- `saludar` es el nombre que se le da. Se escribe en `snake_case`, en minúsculas y sin tildes ni eñes, y suele empezar por un verbo que describe lo que hace.
- Los paréntesis `()` guardan las entradas que recibe la función. Si no recibe ninguna, quedan vacíos.
- Los dos puntos `:` cierran la cabecera de la definición.
- El **cuerpo** es el conjunto de instrucciones indentadas con cuatro espacios que están debajo. Es el código que se ejecutará cuando se llame a la función.

Un ejemplo completo:

```python
def saludar():
    print('Hola, bienvenido a Python')


print('Antes de llamar')
saludar()
print('Después de llamar')
```

Salida esperada:

```text
Antes de llamar
Hola, bienvenido a Python
Después de llamar
```

La salida demuestra lo más importante de este apartado: **definir una función no ejecuta su cuerpo**. Python lee la definición, crea la función y la asocia al nombre `saludar`, pero el `print()` interno no se muestra hasta que aparece la llamada `saludar()`. Podrías definir la función y nunca llamarla: el programa terminaría sin mostrar nada.

> **Consejo:** deja dos líneas en blanco entre una función y la siguiente, y también entre las funciones y el código que las usa. Es la convención de estilo de Python para que las definiciones se distingan a simple vista.

## Llamar a una función

Una **llamada** es la instrucción que ejecuta una función. Se escribe con su nombre y paréntesis: `saludar()`. Los paréntesis son obligatorios incluso cuando la función no recibe nada.

Cuando Python encuentra una llamada, salta al cuerpo de la función, ejecuta sus líneas de arriba abajo y, al terminar, vuelve a la línea siguiente a la llamada, justo donde estaba. Por eso entre `Antes de llamar` y `Después de llamar` aparece el saludo.

Las funciones deben **definirse antes** de la primera llamada. Este programa falla:

```python
saludar()


def saludar():
    print('Hola')
```

Al ejecutarlo, Python se detiene en la primera línea con un error que termina así:

```text
NameError: name 'saludar' is not defined
```

El mensaje dice que el nombre `saludar` no está definido porque la línea `def` todavía no se había ejecutado. La solución es colocar las funciones al principio del archivo y después el código que las llama.

Una misma función se puede llamar todas las veces que quieras. Cada llamada ejecuta el cuerpo completo de nuevo, desde la primera línea hasta la última.

## Parámetros: las entradas de la función

Una función que siempre hace lo mismo con los mismos datos es poco útil. Para que reciba información, se escriben nombres de variables entre los paréntesis de la definición:

```python
def saludar_a(nombre):
    print(f'Hola, {nombre}!')


saludar_a('Ana')
saludar_a('Luis')
```

Salida esperada:

```text
Hola, Ana!
Hola, Luis!
```

Aquí aparecen dos palabras que conviene no confundir:

- Un **parámetro** es la variable que figura en la definición, en este caso `nombre`. Recibe un valor cada vez que se llama a la función.
- Un **argumento** es el valor concreto que se pasa en la llamada: `'Ana'` en la primera y `'Luis'` en la segunda. Python asigna ese valor al parámetro `nombre` antes de ejecutar el cuerpo.

Cada llamada es independiente: en la primera, `nombre` vale `'Ana'`; en la segunda, `'Luis'`. La función no recuerda el valor de una llamada para la siguiente.

Si la función necesita varios datos, los parámetros se separan con comas y los argumentos se pasan en el mismo orden:

```python
def mostrar_compra(producto, cantidad):
    print(f'{cantidad} x {producto}')


mostrar_compra('cuaderno', 3)
mostrar_compra('regla', 1)
mostrar_compra(3, 'cuaderno')
```

Salida esperada:

```text
3 x cuaderno
1 x regla
cuaderno x 3
```

Las dos primeras llamadas tienen sentido. La tercera también funciona, pero produce `cuaderno x 3` porque Python asigna los argumentos por su posición: el primer argumento `3` ocupa el parámetro `producto` y el segundo `'cuaderno'` ocupa `cantidad`. El orden importa.

En esta lección los argumentos se pasan siempre en la posición que marca la definición. Los argumentos con nombre, los valores por defecto y otros detalles de los parámetros se estudian en la lección «Parámetros y argumentos».

## Devolver un resultado con `return`

Hasta ahora las funciones muestran texto en pantalla, pero un cálculo útil debe poder guardarse, compararse o combinarse con otros. Para eso existe `return`: devuelve un valor a quien llamó a la función y termina su ejecución en ese mismo instante.

```python
def doble(numero):
    return numero * 2


resultado = doble(7)
print(resultado)
print(doble(10) + doble(3))
```

Salida esperada:

```text
14
26
```

Lo que ocurre paso a paso:

- En `resultado = doble(7)`, Python llama a la función con `numero = 7`, calcula `7 * 2` y `return` entrega `14`. La llamada completa se sustituye por ese valor, así que la variable `resultado` recibe `14`.
- En `print(doble(10) + doble(3))`, primero se evalúan las dos llamadas (`doble(10)` devuelve `20` y `doble(3)` devuelve `6`) y después se suma `20 + 6 = 26`.

El valor devuelto puede ser cualquier dato de Python: un número, un texto, un booleano, una lista o un diccionario. Por ejemplo:

```python
def es_mayor_de_edad(edad):
    return edad >= 18


def crear_tarea(titulo):
    return {'titulo': titulo, 'hecha': False}


print(es_mayor_de_edad(20))
print(crear_tarea('Estudiar funciones'))
```

Salida esperada:

```text
True
{'titulo': 'Estudiar funciones', 'hecha': False}
```

`es_mayor_de_edad` devuelve el resultado de una comparación, que es un booleano, y `crear_tarea` devuelve un diccionario listo para usarse.

`return` también puede aparecer dentro de un `if`. En ese caso, la función termina en cuanto se ejecuta el primer `return` y las ramas que no lo ejecutan deben devolver algo por su cuenta. Las líneas que quedan después de un `return` dentro del mismo camino nunca se ejecutan:

```python
def saludar_con_aviso(nombre):
    return f'Hola, {nombre}'
    print('Esta línea no se ejecuta')


print(saludar_con_aviso('Ana'))
```

Salida esperada:

```text
Hola, Ana
```

La línea del `print` no da error de sintaxis, pero es código inalcanzable: nunca se ejecuta. Escríbela solo si de verdad no existe otra forma de organizar la función; en la práctica indica que el `return` está antes de tiempo o que sobra código.

Si una función no tiene `return`, o tiene un `return` sin ningún valor, la llamada devuelve `None`:

```python
def saludar(nombre):
    print(f'Hola, {nombre}')


resultado = saludar('Ana')
print('Valor recibido:', resultado)
```

Salida esperada:

```text
Hola, Ana
Valor recibido: None
```

El saludo se mostró porque `saludar` imprimió, pero la función no devolvió nada, así que `resultado` recibió `None`. `None` es el valor que representa «no hay ningún valor» y ya lo conociste con los diccionarios.

## `print` no es lo mismo que `return`

Esta es la confusión más importante de la lección. `print()` **muestra** un valor en la consola; `return` **entrega** un valor al código que llamó a la función. Son acciones distintas y una función puede usar una sin usar la otra.

Compara estas dos funciones:

```python
def doble_imprimiendo(numero):
    print(numero * 2)


def doble(numero):
    return numero * 2


doble_imprimiendo(5)
resultado = doble(5)
print(resultado)
print(resultado + 1)
```

Salida esperada:

```text
10
10
11
```

La primera llamada muestra `10` y no deja nada más: el valor se pierde. La segunda devuelve `10`, que se guarda en `resultado`, se imprime y además se usa en la suma `resultado + 1`.

Si se intenta guardar el resultado de la función que imprime, aparece `None`:

```python
valor = doble_imprimiendo(5)
print(valor)
```

Salida esperada:

```text
10
None
```

La primera línea es el `10` que mostró la función interna; la segunda es el valor que devolvió la llamada: `None`. Y si se intenta operar con ese `None`, Python detiene el programa:

```python
print(valor + 1)
```

El error termina así:

```text
TypeError: unsupported operand type(s) for +: 'NoneType' and 'int'
```

`NoneType` es el tipo de `None`. El mensaje suele desconcertar porque la función «sí había calculado el 10», pero no lo devolvió. La causa real está en el `print()` interno y la solución es cambiar ese `print()` por `return`.

| Pregunta                           | `print(...)`                   | `return ...`                                |
| ---------------------------------- | ------------------------------ | ------------------------------------------- |
| ¿Qué hace?                         | Muestra el valor en la consola | Entrega el valor a quien llamó a la función |
| ¿Termina la función?               | No                             | Sí, en ese mismo instante                   |
| ¿Se puede guardar en una variable? | El valor calculado, no         | Sí, la variable recibe el valor devuelto    |
| ¿Se puede reutilizar en cálculos?  | No                             | Sí, la llamada se sustituye por el valor    |
| ¿Cuándo conviene?                  | Para enseñar algo al usuario   | Para calcular y devolver un resultado       |

Se llama **efecto secundario** a lo que una función hace además de devolver un valor: mostrar en pantalla, pedir datos o modificar una colección. Mostrar un resultado es un efecto útil cuando el programa habla con el usuario, pero no sustituye al valor de vuelta. Una función de cálculo debe devolver el resultado y dejar que el programa decida qué hacer con él:

```python
def precio_con_descuento(precio):
    return precio - precio * 0.10


precio_final = precio_con_descuento(20)
print(f'El libro cuesta {precio_final:.2f} €')
```

Salida esperada:

```text
El libro cuesta 18.00 €
```

> **Consejo:** calcula y devuelve dentro de la función; imprime fuera, en el lugar donde tiene sentido enseñar el resultado. Así la misma función sirve para mostrar un recibo, para sumar un total o para comprobar un dato sin cambiar una sola línea.

No es una regla absoluta: una función que muestra un menú o que saluda al usuario puede imprimir directamente porque su propósito es comunicarse con la persona. Lo importante es decidir a conciencia si la función produce un valor o realiza una acción.

## Ejemplo guiado

**Problema:** una papelería cobra las fotocopias a 0,05 € cada una y aplica un 10 % de descuento cuando el pedido llega a 100 copias. Hay que calcular el precio base, el descuento y el total de un pedido a partir de la cantidad de copias.

**Datos de entrada:** pedidos de `40`, `100` y `250` copias.

**Estrategia:** dividir el cálculo en funciones pequeñas con una responsabilidad cada una. Una calcula el precio sin descuento, otra decide el porcentaje y una tercera compone el importe del descuento y el total. El bucle final solo pide los cálculos y muestra el resultado.

```python
def precio_sin_descuento(copias):
    return copias * 0.05


def porcentaje_descuento(copias):
    if copias >= 100:
        return 10
    return 0


def importe_descuento(copias):
    precio = precio_sin_descuento(copias)
    return precio * porcentaje_descuento(copias) / 100


def total_a_pagar(copias):
    return precio_sin_descuento(copias) - importe_descuento(copias)


for cantidad in [40, 100, 250]:
    base = precio_sin_descuento(cantidad)
    rebaja = importe_descuento(cantidad)
    total = total_a_pagar(cantidad)
    print(f'{cantidad} copias: base {base:.2f} €, descuento {rebaja:.2f} €')
    print(f'  Total a pagar: {total:.2f} €')
```

Salida esperada:

```text
40 copias: base 2.00 €, descuento 0.00 €
  Total a pagar: 2.00 €
100 copias: base 5.00 €, descuento 0.50 €
  Total a pagar: 4.50 €
250 copias: base 12.50 €, descuento 1.25 €
  Total a pagar: 11.25 €
```

**Lectura paso a paso:**

- `precio_sin_descuento(copias)` multiplica la cantidad por el precio unitario y devuelve el importe. No imprime nada.
- `porcentaje_descuento(copias)` decide con un `if` entre `10` y `0` y devuelve el porcentaje. Tiene dos `return`, uno por cada camino posible.
- `importe_descuento(copias)` llama a las dos funciones anteriores: obtiene el precio, lo multiplica por el porcentaje y lo divide entre `100`. El resultado es el descuento en euros.
- `total_a_pagar(copias)` vuelve a usar las funciones ya escritas: resta el descuento al precio base. No repite ninguna fórmula.
- El bucle `for` externo recibe los tres pedidos, guarda cada cálculo en una variable y los imprime con formato. Las funciones no saben nada de la consola; solo calculan y devuelven.

**Modificación propuesta:** cambia el umbral de descuento de `100` a `200` copias en `porcentaje_descuento` y predice qué pedidos cambian: solo el de 100 pierde el descuento y su total pasa a `5.00 €`. Después, volviendo al umbral de 100, cambia el precio de `0.05` a `0.06` y comprueba que 100 copias pasan a costar `5.40 €`.

## Laboratorio práctico

**Objetivo:** distinguir en la consola una función que imprime de una función que devuelve, y comprobar qué pasa cuando se anidan.

**Archivo:** `funciones.py` en tu carpeta `python-curso`.

**Pasos:**

1. Crea el archivo con este contenido:

   ```python
   def saludar(nombre):
       print(f'Hola, {nombre}!')


   def doble(numero):
       return numero * 2


   def presentar(numero):
       return f'El doble de {numero} es {doble(numero)}'


   saludar('Ana')
   print(doble(7))
   print(presentar(7))
   ```

2. Ejecuta el archivo y comprueba esta salida:

   ```text
   Hola, Ana!
   14
   El doble de 7 es 14
   ```

3. Añade al final la línea `print(saludar('Luis'))` y vuelve a ejecutar. Aparecen dos líneas nuevas: `Hola, Luis!` y `None`. La primera la imprime `saludar`; la segunda la imprime el `print` exterior porque `saludar` no devuelve nada.

4. Cambia `saludar` para que devuelva el saludo con `return` en lugar de imprimirlo, y cambia la primera llamada `saludar('Ana')` por `print(saludar('Ana'))`. El archivo debe quedar así:

   ```python
   def saludar(nombre):
       return f'Hola, {nombre}!'


   def doble(numero):
       return numero * 2


   def presentar(numero):
       return f'El doble de {numero} es {doble(numero)}'


   print(saludar('Ana'))
   print(doble(7))
   print(presentar(7))
   print(saludar('Luis'))
   ```

   Salida esperada:

   ```text
   Hola, Ana!
   14
   El doble de 7 es 14
   Hola, Luis!
   ```

5. Llama a `doble()` sin argumentos, observa el error y explica por qué se produce. Después restaura la llamada correcta.

**Resultado esperado:** los saludos y los resultados se muestran una sola vez, sin `None`, y la llamada sin argumentos produce un `TypeError` que entiendes.

**Errores previsibles y pistas:**

- Si al cambiar `saludar` desaparece `Hola, Ana!`, falta el `print(...)` alrededor de la llamada: una función que devuelve no muestra nada por sí misma.
- Si aparece `None`, alguna función que se imprime por fuera sigue usando `print` en lugar de `return`.
- Si `presentar(7)` muestra `El doble de 7 es None`, `doble` no está devolviendo el resultado con `return`.
- Si aparece `TypeError: doble() missing 1 required positional argument: 'numero'`, es el error esperado del paso 5: `doble` exige un argumento.

## Errores frecuentes y depuración

| Síntoma                                                                  | Causa probable                                                         | Cómo localizarlo y corregirlo                                                   |
| ------------------------------------------------------------------------ | ---------------------------------------------------------------------- | ------------------------------------------------------------------------------- |
| `NameError: name 'saludar' is not defined`                               | La función se llama antes de definirse o el nombre no coincide         | Define antes de la primera llamada y revisa mayúsculas y tildes en ambos sitios |
| No aparece nada al ejecutar                                              | Solo se definió la función y no se llamó                               | Añade una llamada con paréntesis donde corresponda                              |
| Se muestra `<function doble at 0x...>`                                   | Se escribió `doble` sin paréntesis                                     | Escribe `doble(7)`: los paréntesis ejecutan la función                          |
| `TypeError: doble() missing 1 required positional argument: 'numero'`    | La llamada no pasa un argumento para algún parámetro                   | Pasa un argumento por cada parámetro que espera la función                      |
| `TypeError: doble() takes 1 positional argument but 2 were given`        | La llamada pasa más argumentos que parámetros                          | Cuenta los parámetros de `def` y ajusta la llamada                              |
| `IndentationError: expected an indented block after function definition` | El cuerpo no está indentado con cuatro espacios                        | Indenta todas las líneas del cuerpo y no mezcles tabuladores con espacios       |
| `SyntaxError: expected ':'`                                              | Faltan los dos puntos al final de la línea de `def`                    | Añade `:` después del paréntesis de cierre                                      |
| Aparece `None` al imprimir el resultado                                  | La función usa `print` pero no `return`, o tiene un `return` sin valor | Devuelve con `return` el valor que necesitas usar                               |
| `TypeError: unsupported operand type(s) for +: 'NoneType' and 'int'`     | Se opera con el resultado de una función que no devolvió nada          | Comprueba que la función tenga `return` y usa el valor que devuelve             |

> **Advertencia:** si una función devuelve un valor dentro de un `if`, comprueba qué devuelve cuando la condición no se cumple. Si una rama tiene `return` y otra no, la llamada puede devolver `None` en el camino olvidado.

## Buenas prácticas y criterio profesional

- **Regla del lenguaje:** `def` crea la función, los paréntesis la llaman y `return` entrega el valor y termina la función. Sin `return`, el resultado de la llamada es `None`.
- **Convención aceptada:** nombres en `snake_case`, normalmente con un verbo (`calcular_total`, `formatear_tarea`, `es_valido`); dos líneas en blanco entre funciones a nivel superior; una frase breve al principio del cuerpo, entre triples comillas, que describa qué hace.
- **Preferencia de estilo:** una función, una tarea clara. Si para describirla necesitas un «y» («calcula el descuento y lo imprime y además guarda»), probablemente son dos funciones.
- **Decisión de contexto:** las funciones de cálculo devuelven el valor; las que hablan con el usuario, como un menú o un saludo, pueden imprimir directamente. En un proyecto junior, separar cálculo y presentación hace que la lógica se pueda reutilizar y comprobar sin depender de la consola.

La frase entre triples comillas se llama **docstring**. No se muestra al ejecutar el programa, pero documenta la función para quien la lee y para las herramientas del editor:

```python
def precio_con_iva(precio):
    """Devuelve el precio con el 21 % de IVA."""
    return precio * 1.21


print(f'{precio_con_iva(100):.2f} €')
```

Salida esperada:

```text
121.00 €
```

No conviertas cada línea del programa en una función. Extrae a una función las tareas que tienen sentido propio, que se repiten o que quieres poder nombrar y comprobar por separado. Las operaciones que se usan una sola vez y se entienden de un vistazo pueden quedarse en su sitio.

## Ejercicios

Intenta cada ejercicio antes de abrir su solución.

### Ejercicio 1. Nivel 1 — Comprensión

Predice la salida exacta de este programa y explica por qué aparece `None` al final:

```python
def cuadrado(numero):
    return numero * numero


def mostrar_resultado(numero):
    print(f'{numero} al cuadrado es {cuadrado(numero)}')


resultado = cuadrado(5)
print(resultado)
mostrar_resultado(3)
print(mostrar_resultado(4))
```

Después reescribe `mostrar_resultado` para que devuelva el texto en lugar de imprimirlo y comprueba que `print(mostrar_resultado(4))` ya no muestra `None`.

**Criterios de aceptación:** cuatro líneas de salida en el orden correcto, una explicación que distinga `print` de `return` y una versión de `mostrar_resultado` que devuelva una cadena.

<details>
<summary>Ver la solución del ejercicio 1</summary>

#### Resolución

Salida esperada:

```text
25
3 al cuadrado es 9
4 al cuadrado es 16
None
```

La última línea es `None` porque `mostrar_resultado` no tiene `return`: imprime el texto, pero su llamada devuelve `None`, y el `print` exterior muestra ese `None`.

Versión corregida:

```python
def cuadrado(numero):
    return numero * numero


def mostrar_resultado(numero):
    return f'{numero} al cuadrado es {cuadrado(numero)}'


print(mostrar_resultado(3))
print(mostrar_resultado(4))
```

Salida esperada:

```text
3 al cuadrado es 9
4 al cuadrado es 16
```

#### Por qué funciona

`cuadrado` devuelve el número multiplicado por sí mismo, así que su llamada se puede guardar en `resultado` o interpolar dentro de una f-string. `mostrar_resultado` en la primera versión solo imprime; por eso su valor de retorno es `None`. Al cambiarla por un `return`, la función entrega el texto y el `print` exterior es quien lo muestra una sola vez.

#### Conceptos utilizados

- Definición y llamada de funciones.
- `return` frente a `print`.
- Funciones que llaman a otras funciones.
- F-strings con llamadas dentro de las llaves.

#### Errores habituales

- Pensar que la cuarta línea imprime `4 al cuadrado es 16` dos veces: solo se muestra una vez y luego `None`.
- Cambiar el `print` interno de `mostrar_resultado` por `return` y olvidar el `print` exterior: entonces no se ve nada.
- Dejar el `print` y añadir además un `return`: se mostraría el texto y después el valor devuelto, con líneas duplicadas.

</details>

### Ejercicio 2. Nivel 2 — Aplicación

Crea `duraciones.py` con tres funciones:

1. `horas_completas(minutos)`: devuelve cuántas horas enteras hay en esa cantidad de minutos.
2. `minutos_sobrantes(minutos)`: devuelve los minutos que sobran después de quitar las horas completas.
3. `formatear_duracion(minutos)`: usa las dos anteriores y devuelve un texto con el formato `2 h 15 min`.

Prueba con `135`, `59` y `120` minutos e imprime cada resultado con `print`.

**Pista:** los operadores `//` y `%` obtienen las horas completas y los minutos que sobran.

**Criterios de aceptación:** `formatear_duracion(135)` devuelve `'2 h 15 min'`, `formatear_duracion(59)` devuelve `'0 h 59 min'` y `formatear_duracion(120)` devuelve `'2 h 0 min'`. Ninguna de las tres funciones imprime; solo el bloque final muestra los resultados.

<details>
<summary>Ver la solución del ejercicio 2</summary>

#### Resolución

```python
def horas_completas(minutos):
    return minutos // 60


def minutos_sobrantes(minutos):
    return minutos % 60


def formatear_duracion(minutos):
    horas = horas_completas(minutos)
    sobrantes = minutos_sobrantes(minutos)
    return f'{horas} h {sobrantes} min'


for minutos in [135, 59, 120]:
    print(formatear_duracion(minutos))
```

Salida esperada:

```text
2 h 15 min
0 h 59 min
2 h 0 min
```

#### Por qué funciona

`//` divide y se queda con el cociente entero: `135 // 60` es `2`, las horas completas. `%` devuelve el resto de la división: `135 % 60` es `15`, los minutos que no completan otra hora. `formatear_duracion` llama a las dos funciones anteriores, guarda sus resultados en variables y construye el texto con una f-string. Como las tres devuelven un valor, el `print` del bucle final es el único que muestra algo.

#### Conceptos utilizados

- Funciones con un parámetro y un valor de retorno.
- Funciones que llaman a otras funciones.
- División entera `//` y módulo `%`.
- Composición de texto con f-strings.

#### Errores habituales

- Usar `/` en lugar de `//` y obtener `2.25 h`: la división normal devuelve un número decimal.
- Imprimir dentro de las funciones auxiliares y devolver `None` sin querer.
- Olvidar `print` en el bucle final y no ver ningún resultado.
- Invertir `//` y `%`: `135 % 60` son 15 minutos, no horas.

</details>

### Ejercicio 3. Nivel 3 — Transferencia

El siguiente script repite el cálculo del descuento de una tienda:

```python
descuento = 0.15

precio_a = 80
total_a = precio_a - precio_a * descuento
print(f'Camisa: {total_a:.2f} €')

precio_b = 45
total_b = precio_b - precio_b * descuento
print(f'Pantalón: {total_b:.2f} €')

precio_c = 120
total_c = precio_c - precio_c * descuento
print(f'Abrigo: {total_c:.2f} €')
```

Reorganízalo en `tienda.py` con dos funciones:

1. `precio_final(precio)`: devuelve el precio con el 15 % de descuento.
2. `linea_recibo(nombre, precio)`: devuelve una línea con el formato `Camisa: 68.00 €`.

Después imprime las tres líneas y muestra un total con la suma de los tres precios finales.

**Pista:** `linea_recibo` puede llamar a `precio_final`; no necesita repetir la fórmula.

**Criterios de aceptación:** la salida muestra `Camisa: 68.00 €`, `Pantalón: 38.25 €`, `Abrigo: 102.00 €` y `Total: 208.25 €`; el descuento `0.15` aparece una sola vez en el código; las funciones no imprimen.

<details>
<summary>Ver la solución del ejercicio 3</summary>

#### Resolución

```python
def precio_final(precio):
    return precio - precio * 0.15


def linea_recibo(nombre, precio):
    return f'{nombre}: {precio_final(precio):.2f} €'


print(linea_recibo('Camisa', 80))
print(linea_recibo('Pantalón', 45))
print(linea_recibo('Abrigo', 120))

total = 0
for precio in [80, 45, 120]:
    total = total + precio_final(precio)
print(f'Total: {total:.2f} €')
```

Salida esperada:

```text
Camisa: 68.00 €
Pantalón: 38.25 €
Abrigo: 102.00 €
Total: 208.25 €
```

#### Por qué funciona

`precio_final` concentra la fórmula del descuento: si el porcentaje cambia, se edita en un único lugar. `linea_recibo` recibe el nombre y el precio, llama a `precio_final` para obtener el importe rebajado y devuelve la línea ya formateada. El código principal solo imprime las líneas y recorre los precios con un acumulador para sumar los totales usando la misma función.

#### Conceptos utilizados

- Funciones con uno y con dos parámetros.
- Llamadas dentro de otras llamadas y dentro de f-strings.
- `return` de textos ya formateados.
- Acumulador con un bucle `for`.

#### Errores habituales

- Calcular el total sumando los precios originales en lugar de llamar a `precio_final`.
- Escribir la fórmula del descuento otra vez dentro de `linea_recibo` y duplicar el `0.15`.
- Imprimir dentro de `linea_recibo` y devolver `None`, con lo que el `print` exterior mostraría `None`.
- Formatear con `.2f` antes de tiempo en `precio_final`: el redondeo debe hacerse solo al presentar el texto.

</details>

### Ejercicio 4. Nivel 4 — Resolución

Crea `calificaciones.py` con tres funciones:

1. `media(notas)`: recibe una lista de notas y devuelve su media.
2. `calificacion_cualitativa(valor)`: devuelve `'Suspenso'` si la nota es menor que 5, `'Aprobado'` si es menor que 7, `'Notable'` si es menor que 9 y `'Sobresaliente'` en el resto.
3. `resumen(nombre, notas)`: devuelve un texto como `Ana: 7.67 — Notable` usando las dos funciones anteriores.

Pruébalo con Ana `[6, 8, 9]`, Luis `[4, 5, 6]` y Marta `[9, 10, 8]`, e imprime un resumen por alumno.

**Pista:** clasifica con la media sin redondear y redondea solo al construir el texto.

**Criterios de aceptación:** las salidas son `Ana: 7.67 — Notable`, `Luis: 5.00 — Aprobado` y `Marta: 9.00 — Sobresaliente`; las notas límite 5, 7 y 9 caen en la categoría superior; las funciones devuelven su resultado sin imprimir.

<details>
<summary>Ver la solución del ejercicio 4</summary>

#### Resolución

```python
def media(notas):
    total = 0
    for nota in notas:
        total = total + nota
    return total / len(notas)


def calificacion_cualitativa(valor):
    if valor < 5:
        return 'Suspenso'
    if valor < 7:
        return 'Aprobado'
    if valor < 9:
        return 'Notable'
    return 'Sobresaliente'


def resumen(nombre, notas):
    valor = media(notas)
    return f'{nombre}: {valor:.2f} — {calificacion_cualitativa(valor)}'


alumnos = [
    ('Ana', [6, 8, 9]),
    ('Luis', [4, 5, 6]),
    ('Marta', [9, 10, 8]),
]
for nombre, notas in alumnos:
    print(resumen(nombre, notas))
```

Salida esperada:

```text
Ana: 7.67 — Notable
Luis: 5.00 — Aprobado
Marta: 9.00 — Sobresaliente
```

#### Por qué funciona

`media` recorre la lista con un acumulador y divide entre `len(notas)`, que es el número de elementos. `calificacion_cualitativa` usa varios `if` seguidos con `return`: como cada `return` termina la función, los `if` posteriores solo se evalúan si los anteriores no se cumplieron; el último `return` atiende todos los valores de 9 en adelante. `resumen` calcula la media, la formatea con dos decimales y le añade la categoría llamando a la otra función. Cada función tiene una tarea y devuelve un valor.

#### Conceptos utilizados

- Funciones con listas como parámetros.
- Recorrido con bucle y acumulador.
- Varios `return` condicionales.
- Funciones que llaman a otras y f-strings con formato.

#### Errores habituales

- Formatear la media a dos decimales antes de clasificarla y cambiar el límite de alguna categoría por un redondeo.
- Imprimir dentro de `resumen` y devolver `None`.
- Usar `<=` en los límites: `valor < 5` deja el `5` en Aprobado, pero `valor <= 5` lo enviaría a Suspenso.
- Dividir entre cero si la lista está vacía: en este ejercicio no se pide, pero conviene recordar que `media([])` fallaría.

</details>

### Reto opcional

Escribe `primos.py` con dos funciones:

1. `es_divisible(numero, divisor)`: devuelve `True` si `numero` es divisible entre `divisor` y `False` en caso contrario.
2. `es_primo(numero)`: devuelve `True` si el número es primo y `False` si no lo es. Un número es primo cuando es mayor que 1 y solo tiene dos divisores: 1 y él mismo. Usa `es_divisible` para comprobar posibles divisores entre 2 y `numero - 1`.

Muestra con `print` si son primos `1`, `2`, `9` y `13`.

**Pista:** supón que el número es primo, recorre los posibles divisores y devuelve `False` en cuanto encuentres uno que lo divida. Si el bucle termina sin encontrarlo, devuelve `True`.

**Criterio de aceptación:** las salidas son `1: False`, `2: True`, `9: False` y `13: True`; `es_primo` llama a `es_divisible` y ambas funciones devuelven un booleano sin imprimir.

<details>
<summary>Ver la solución del reto opcional</summary>

#### Resolución

```python
def es_divisible(numero, divisor):
    return numero % divisor == 0


def es_primo(numero):
    if numero < 2:
        return False
    for divisor in range(2, numero):
        if es_divisible(numero, divisor):
            return False
    return True


for numero in [1, 2, 9, 13]:
    print(f'{numero}: {es_primo(numero)}')
```

Salida esperada:

```text
1: False
2: True
9: False
13: True
```

#### Por qué funciona

`es_divisible` devuelve el resultado de comparar el resto con cero. `es_primo` empieza descartando los números menores que 2. Después prueba todos los divisores posibles con `range(2, numero)` y, en cuanto `es_divisible` encuentra uno, devuelve `False` y sale de la función sin seguir recorriendo. Si el bucle completo termina sin encontrar divisores, la única salida posible es `return True`. Para `2`, el rango `range(2, 2)` está vacío y por eso devuelve `True` directamente.

#### Conceptos utilizados

- Funciones con dos parámetros y retorno booleano.
- Llamada a una función dentro de otra.
- Retorno anticipado dentro de un bucle.
- `range()` y operador `%`.

#### Errores habituales

- Devolver `True` dentro del bucle en la primera comprobación y declarar primos a números como 9.
- Olvidar el caso `numero < 2` y aceptar 1 como primo.
- Imprimir dentro de `es_primo` en lugar de devolver el booleano.
- Usar `range(2, numero + 1)` e incluir el propio número como divisor, con lo que nada sería primo.

</details>

## Integración con el proyecto longitudinal

El gestor de tareas de la lección anterior concentra todas las operaciones dentro del menú. En esta primera aproximación a las funciones no se reescribe el programa entero: se extraen solo las operaciones que se repiten y se comprueba que el comportamiento no cambia. Añade estas tres funciones al principio de `gestor.py`:

```python
def texto_etiquetas(etiquetas):
    if len(etiquetas) == 0:
        return 'sin etiquetas'
    return ', '.join(sorted(etiquetas))


def formatear_tarea(tarea):
    estado = 'hecha' if tarea['hecha'] else 'pendiente'
    return f"{tarea['id']}. {tarea['titulo']} — {estado} [{texto_etiquetas(tarea['etiquetas'])}]"


def buscar_por_texto(tareas, texto):
    buscado = texto.strip().lower()
    return [tarea for tarea in tareas if buscado in tarea['titulo'].lower()]
```

- `texto_etiquetas` recibe un conjunto de etiquetas y devuelve su representación para mostrar, o `'sin etiquetas'` si está vacío.
- `formatear_tarea` recibe una tarea y devuelve la línea completa del listado. Usa `texto_etiquetas` para no repetir el formato de las etiquetas.
- `buscar_por_texto` recibe la lista de tareas y el texto tal como lo escribió la persona, normaliza el texto dentro de la función y devuelve una lista nueva con las coincidencias.

Ahora sustituye el cuerpo de las opciones 2 y 3 del menú para que usen esas funciones. La opción 2 queda así:

```python
    elif opcion == '2':
        if len(tareas) == 0:
            print('No hay tareas.')
        else:
            for tarea in tareas:
                print(formatear_tarea(tarea))
```

Y la opción 3 queda así:

```python
    elif opcion == '3':
        texto = input('Texto a buscar: ')
        encontradas = buscar_por_texto(tareas, texto)
        if len(encontradas) == 0:
            print('Sin resultados.')
        else:
            for tarea in encontradas:
                print(f"{tarea['id']}. {tarea['titulo']}")
```

Con las dos tareas iniciales, el listado sigue mostrando exactamente lo mismo que antes:

```text
1. Comprar leche — pendiente [casa]
2. Estudiar Python — hecha [estudio, python]
```

Y buscar ` LUZ` (con espacios y mayúsculas) sigue encontrando las tareas cuyo título contiene ese texto, porque la normalización se hace dentro de `buscar_por_texto`. Prueba también a añadir una tarea sin etiquetas y comprueba que el listado muestra `[sin etiquetas]`.

El resto de operaciones sigue dentro del menú. Las próximas lecciones de la unidad extraerán el alta, la edición, el borrado y el resumen a sus propias funciones, y más adelante separarán la interfaz, la lógica y el almacenamiento en módulos. La deuda técnica pendiente es la ausencia de persistencia y la concentración de lógica en el menú.

## Resumen

Ideas clave:

- Una función es un bloque de código con nombre que se define con `def` y se ejecuta cuando se llama con paréntesis.
- Definir una función no ejecuta su cuerpo; la llamada es la que lo ejecuta, y la función debe definirse antes de la primera llamada.
- Los parámetros son las variables de la definición; los argumentos son los valores que se pasan en la llamada y se asignan por posición.
- `return` devuelve un valor al código que llamó y termina la función en ese instante; sin `return`, la llamada devuelve `None`.
- `print` solo muestra en la consola y no entrega nada; `return` entrega un valor que se puede guardar, imprimir o combinar.
- Las funciones de cálculo devuelven el resultado y dejan que el programa decida si lo imprime; las funciones pueden llamarse entre sí para componer tareas.

Comprueba que puedes:

- Definir una función con `def`, llamarla y predecir qué muestra.
- Explicar la diferencia entre parámetro y argumento con un ejemplo propio.
- Decidir si una función debe usar `print`, `return` o ambas cosas según su propósito.
- Detectar y corregir el caso en que una función devuelve `None` sin querer.
- Dividir un cálculo en varias funciones que se llaman entre sí.

## Mini-proyecto: cajero de billetes

Un cajero automático entrega los importes con billetes de 50, 20, 10 y 5 € y usa siempre la menor cantidad de billetes posible. Crea `cajero.py` con estas cuatro funciones, que deben devolver su resultado y no imprimir nada:

1. `es_importe_valido(importe)`: devuelve `True` si el importe es mayor que 0 y múltiplo de 5, y `False` en caso contrario.
2. `calcular_billetes(importe)`: recorre `[50, 20, 10, 5]` de mayor a menor y devuelve un diccionario `{valor: cantidad}` solo con los billetes que se usan. Puedes suponer que el importe ya es válido.
3. `describir_billetes(billetes)`: devuelve un texto como `1 x 50 €, 1 x 10 €, 1 x 5 €` a partir del diccionario.
4. `resumen_retirada(importe)`: devuelve el texto completo de la retirada. Si el importe no es válido, devuelve por ejemplo `7 €: importe no válido (debe ser múltiplo de 5 y mayor que 0)`; si es válido, devuelve `65 €: 1 x 50 €, 1 x 10 €, 1 x 5 €`.

Después añade un bucle final que imprima `resumen_retirada(importe)` para `65`, `90`, `7` y `300`, y prueba también que `0` y `-10` se rechazan.

**Criterios de aceptación:**

- La salida del bucle es exactamente:

  ```text
  65 €: 1 x 50 €, 1 x 10 €, 1 x 5 €
  90 €: 1 x 50 €, 2 x 20 €
  7 €: importe no válido (debe ser múltiplo de 5 y mayor que 0)
  300 €: 6 x 50 €
  ```

- Solo el bucle final usa `print`; las cuatro funciones devuelven un valor.
- `calcular_billetes` no incluye billetes con cantidad `0` y usa el menor número de billetes posible.
- Los importes `0`, negativos y no múltiplos de 5 se rechazan.
- `resumen_retirada` llama a las otras tres funciones.
- Al añadir `100` al principio de la lista de billetes, `460` € se entrega como `4 x 100 €, 1 x 50 €, 1 x 10 €`.

<details>
<summary>Ver una posible solución del mini-proyecto</summary>

#### Resolución

```python
def es_importe_valido(importe):
    return importe > 0 and importe % 5 == 0


def calcular_billetes(importe):
    billetes = {}
    for valor in [50, 20, 10, 5]:
        cantidad = importe // valor
        if cantidad > 0:
            billetes[valor] = cantidad
        importe = importe % valor
    return billetes


def describir_billetes(billetes):
    partes = []
    for valor, cantidad in billetes.items():
        partes.append(f'{cantidad} x {valor} €')
    return ', '.join(partes)


def resumen_retirada(importe):
    if not es_importe_valido(importe):
        return f'{importe} €: importe no válido (debe ser múltiplo de 5 y mayor que 0)'
    billetes = calcular_billetes(importe)
    return f'{importe} €: {describir_billetes(billetes)}'


for importe in [65, 90, 7, 300]:
    print(resumen_retirada(importe))
```

Salida esperada:

```text
65 €: 1 x 50 €, 1 x 10 €, 1 x 5 €
90 €: 1 x 50 €, 2 x 20 €
7 €: importe no válido (debe ser múltiplo de 5 y mayor que 0)
300 €: 6 x 50 €
```

Con `100` añadido al principio de la lista de `calcular_billetes`, la llamada `print(resumen_retirada(460))` muestra:

```text
460 €: 4 x 100 €, 1 x 50 €, 1 x 10 €
```

#### Por qué funciona

`es_importe_valido` combina dos condiciones con `and` y devuelve directamente el booleano resultante. `calcular_billetes` recorre los valores de mayor a menor: `importe // valor` indica cuántos billetes de ese valor caben y `importe % valor` deja el resto para los billetes siguientes. Solo guarda en el diccionario los billetes cuya cantidad es mayor que 0. `describir_billetes` recorre `items()` y reúne cada texto en una lista que une con `join()`. `resumen_retirada` decide entre el mensaje de error y el resumen, y llama a las otras tres funciones. Ninguna función imprime: todas devuelven un valor, y el bucle final es el único que muestra resultados.

#### Conceptos utilizados

- Funciones con parámetros y valores de retorno de distintos tipos: booleano, diccionario y texto.
- Funciones que llaman a otras funciones encadenadas.
- Retorno anticipado para los importes no válidos.
- División entera `//` y módulo `%`.
- Diccionarios, `items()`, listas y `join()`.
- `and` para combinar condiciones.

#### Errores habituales

- Usar `print` dentro de alguna función y devolver `None`, con lo que el bucle imprimiría `None`.
- Olvidar actualizar `importe = importe % valor` y entregar todos los billetes del primer valor.
- Añadir al diccionario todos los billetes, incluidos los de cantidad `0`.
- Validar solo que el importe sea mayor que 0 y aceptar `7`, que no se puede entregar con billetes de 5 € como mínimo.
- Comprobar solo si el importe es múltiplo de 5 y aceptar `0` o los negativos.
- Devolver el error en el `if` y no devolver nada en el camino válido: la función devolvería `None` para los importes correctos.

</details>

## Tu entrega o autoevaluación

1. Ejecuta `funciones.py`, `cajero.py` y las versiones finales de los ejercicios, y comprueba que cada salida coincide con la esperada.
2. Explica con tus palabras la diferencia entre `print` y `return` usando la función `saludar` del laboratorio.
3. Compara tu solución del mini-proyecto con la oculta y anota si alguna función imprimía en lugar de devolver o si te costó encadenar unas funciones con otras.

Criterios de revisión: definiciones correctas con `def`, llamadas con argumentos en el orden adecuado, `return` en todas las funciones que producen valores, ausencia de `print` dentro de los cálculos y salidas idénticas a las esperadas.

**Estado:** lección «Definir e invocar funciones», pendiente de autoevaluación. Unidad «Funciones y diseño modular» iniciada; siguiente lección: «Parámetros y argumentos».

## Recursos

- [Defining Functions](https://docs.python.org/3/tutorial/controlflow.html#defining-functions): tutorial oficial sobre cómo definir y llamar funciones, con ejemplos de parámetros y valores de retorno.
- [Function definitions](https://docs.python.org/3/reference/compound_stmts.html#function-definitions): referencia del lenguaje con la sintaxis completa de `def`.
- [The return statement](https://docs.python.org/3/reference/simple_stmts.html#the-return-statement): comportamiento exacto de `return`, incluido el valor `None` cuando no se indica ninguno.
- [The Python None constant](https://docs.python.org/3/library/constants.html#None): qué representa `None` y cómo se comprueba.
- [PEP 8 — Function and Variable Names](https://peps.python.org/pep-0008/#function-and-variable-names): convenciones oficiales para nombrar funciones en `snake_case`.
