---
title: 'Funciones como valores'
description: 'Tratar las funciones como valores: pasarlas como argumentos, devolverlas desde otras funciones, ordenar con key y usar lambda solo cuando aporta claridad.'
course: python
unit: 'Funciones y diseño modular'
order: 28
---

# Funciones como valores

## Funciones que se guardan y se pasan

Hasta ahora has llamado a las funciones escribiendo su nombre y paréntesis: `saludar('Ana')`. Detrás de esa llamada hay algo importante: en Python una función también es un **valor**, igual que un número o un texto. El nombre de la función apunta a ese valor, y puedes pasarlo de unas variables a otras sin ejecutarla.

```python
def saludar(nombre):
    return f'Hola, {nombre}!'


def despedir(nombre):
    return f'Adiós, {nombre}!'


mensaje = saludar
print(saludar)
print(mensaje('Ana'))
print(mensaje is saludar)
```

Salida esperada:

```text
<function saludar at 0x...>
Hola, Ana!
True
```

La dirección `<function saludar at 0x...>` cambia en cada ejecución: lo relevante es que `print(saludar)` no llama a la función, muestra que el nombre apunta a un objeto de tipo función. La diferencia entre esos dos usos es fundamental:

- `saludar` es el valor: la función en sí.
- `saludar('Ana')` es la llamada: el resultado de ejecutarla.

Cuando escribes `mensaje = saludar` sin paréntesis, guardas una referencia a la misma función. `mensaje('Ana')` ejecuta la función y devuelve un texto. `mensaje is saludar` es `True` porque ambos nombres apuntan al mismo objeto; las dos formas de llamarla son intercambiables.

Esto permite guardar funciones en estructuras de datos. Un diccionario relaciona nombres con funciones, y una lista guarda varias funciones para recorrerlas:

```python
def doblar(numero):
    return numero * 2


def cuadrado(numero):
    return numero * numero


operaciones = {'doble': doblar, 'cuadrado': cuadrado}
print(operaciones['doble'](5))
print(operaciones['cuadrado'](5))
pasos = [doblar, cuadrado]
resultado = 3
for paso in pasos:
    resultado = paso(resultado)
print(resultado)
```

Salida esperada:

```text
10
25
36
```

`pasos` no es una lista de números ni de textos, es una lista de funciones. Se recorre con un `for` normal y cada elemento se llama con `resultado`.

## Pasar una función a otra función

Una función que recibe otra función como argumento o la devuelve se llama **función de orden superior**. Es una idea muy útil porque separa el «qué hacer con cada elemento» del «cómo recorrer la colección».

Una función `aplicar_a_cada` recorre una lista y aplica una operación a cada elemento sin saber cuál es la operación; la operación se pasa como parámetro:

```python
def aplicar_a_cada(valores, funcion):
    resultados = []
    for valor in valores:
        resultados.append(funcion(valor))
    return resultados


def doblar(numero):
    return numero * 2


def es_par(numero):
    return numero % 2 == 0


print(aplicar_a_cada([1, 2, 3, 4], doblar))
print(aplicar_a_cada([1, 2, 3, 4], es_par))
print(aplicar_a_cada(['sol', 'ventana'], len))
```

Salida esperada:

```text
[2, 4, 6, 8]
[False, True, False, True]
[3, 7]
```

La primera llamada pasa `doblar` y obtiene una lista con cada número duplicado; la segunda pasa `es_par` y obtiene booleanos. `aplicar_a_cada` no conoce ninguna de las dos: se limita a llamar a `funcion(valor)`. La tercera pasa la función integrada `len` con textos y obtiene sus longitudes; si se pasara con números, fallaría con `TypeError` porque `len` no acepta enteros. Es un recordatorio de que el parámetro `funcion` debe ser compatible con los elementos de la lista.

Lo mismo ocurre con una función que filtra según una **condición**:

```python
def filtrar(valores, condicion):
    seleccionados = []
    for valor in valores:
        if condicion(valor):
            seleccionados.append(valor)
    return seleccionados


def es_mayor_que_cinco(numero):
    return numero > 5


print(filtrar([2, 8, 3, 10, 6], es_mayor_que_cinco))
print(filtrar(['sol', 'ventana', 'luz'], lambda palabra: len(palabra) > 3))
```

Salida esperada:

```text
[8, 10, 6]
['ventana']
```

`filtrar` llama a `condicion(valor)` en un `if`; el resultado booleano decide si el valor se añade a la lista nueva. La primera prueba usa una función con nombre; la segunda usa una función anónima con `lambda`. Ambas son valores que se pasan como argumento.

La ventaja de este diseño es que `filtrar` se escribe una sola vez y se reutiliza con cualquier criterio. Si mañana necesitas filtrar números pares, títulos que contienen un texto o tareas pendientes, no reescribes el bucle: cambias la función que pasas.

## Devolver una función desde otra función

Una función también puede devolver otra función como resultado. Así se pueden fabricar funciones especializadas a partir de un dato común, como una etiqueta, un prefijo o una longitud máxima.

```python
def crear_filtro_por_etiqueta(etiqueta):
    etiqueta = etiqueta.strip().lower()

    def tiene_etiqueta(tarea):
        return etiqueta in tarea['etiquetas']

    return tiene_etiqueta


tareas = [
    {'titulo': 'Comprar leche', 'etiquetas': {'casa'}},
    {'titulo': 'Estudiar Python', 'etiquetas': {'estudio', 'python'}},
    {'titulo': 'Pagar la luz', 'etiquetas': {'casa', 'pagos'}},
]
de_casa = crear_filtro_por_etiqueta(' Casa ')
de_estudio = crear_filtro_por_etiqueta('estudio')
print(de_casa(tareas[0]))
print(de_estudio(tareas[0]))
print(de_casa(tareas[1]))
```

Salida esperada:

```text
True
False
False
```

`crear_filtro_por_etiqueta` no filtra ninguna lista: devuelve una función que sabe comprobar una tarea concreta. Al llamarla con `' Casa '` se normaliza la etiqueta y se crea una función `tiene_etiqueta` que usa esa etiqueta. Cuando la función externa termina, la variable local `etiqueta` no desaparece mientras la función devuelta siga existiendo: la función interior la recuerda. Ese comportamiento se llama **closure** o cierre. No hace falta dominar todos sus detalles ahora; basta con entender que cada función creada conserva el valor con el que se creó.

Por eso `de_casa` y `de_estudio` son funciones distintas aunque se crearan con el mismo código: cada una capturó su propia etiqueta normalizada. Y fíjate en que `crear_filtro_por_etiqueta` no llama a `tiene_etiqueta`: la devuelve sin paréntesis.

El mismo patrón sirve para fabricar funciones de presentación o de cálculo:

```python
def crear_saludo(prefijo):
    def saludar(nombre):
        return f'{prefijo}, {nombre}'

    return saludar


hola = crear_saludo('Hola')
buenas = crear_saludo('Buenas')
print(hola('Ana'))
print(buenas('Luis'))
print(hola('Marta'))
```

Salida esperada:

```text
Hola, Ana
Buenas, Luis
Hola, Marta
```

`hola` sigue diciendo `'Hola'` y `buenas` sigue diciendo `'Buenas'` aunque las dos se crearon con la misma función `crear_saludo`. Si en lugar de `return saludar` escribieras `return saludar()`, Python intentaría llamar a `saludar` sin argumentos, fallaría con `TypeError` y, si hubiera podido, devolvería el texto en lugar de la función.

## Ordenar con `key` y escribir `lambda`

Una de las aplicaciones más frecuentes de las funciones como valores está en `sorted()`. Ya conoces `sorted(lista)`, que devuelve una lista ordenada. Su parámetro opcional `key` recibe una **función** que transforma cada elemento en el valor que se usará para comparar.

```python
palabras = ['perro', 'sol', 'ventana', 'luz']
print(sorted(palabras, key=len))
print(sorted(palabras, key=lambda palabra: palabra[-1]))
print(sorted(palabras))
```

Salida esperada:

```text
['sol', 'luz', 'perro', 'ventana']
['ventana', 'sol', 'perro', 'luz']
['luz', 'perro', 'sol', 'ventana']
```

- `key=len` pasa la función integrada `len` sin paréntesis. `sorted` la llama con cada palabra y ordena por longitud: primero las de 3 letras, luego 4, 5 y 7.
- `key=lambda palabra: palabra[-1]` ordena por la última letra: `a` (ventana), `l` (sol), `o` (perro), `z` (luz).
- Sin `key`, ordena alfabéticamente por el texto completo.

`lambda` es una forma corta de escribir una función anónima de una sola expresión. Su sintaxis es `lambda parámetros: expresión`, y esa expresión es el valor que devuelve. Es equivalente a esto:

```python
def ultima_letra(palabra):
    return palabra[-1]


palabras = ['perro', 'sol', 'ventana', 'luz']
print(sorted(palabras, key=ultima_letra))
print(sorted(palabras, key=lambda palabra: palabra[-1]))
```

Salida esperada:

```text
['ventana', 'sol', 'perro', 'luz']
['ventana', 'sol', 'perro', 'luz']
```

Las dos versiones producen el mismo resultado. ¿Por qué usar `lambda` entonces? Porque cuando la función solo sirve para ese argumento `key` o para ese filtro y su lógica cabe en una expresión, escribir el `def` aparte obliga a saltar la vista a otro sitio y a inventar un nombre. La `lambda` mantiene la intención junto a la llamada.

Sin embargo, `lambda` tiene límites: solo puede contener una expresión, no admite bloques `if`/`else` con sentencias ni asignaciones. Si necesitas varias líneas, condiciones complejas o vas a reutilizar la función en varios sitios, escribe un `def` con nombre. Además, PEP 8 recomienda no asignar una `lambda` a una variable (`cuadrado = lambda x: x * x`); en ese caso se usa `def cuadrado(x): return x * x`.

También puedes ordenar por varios criterios devolviendo una **tupla** desde la función `key`. Python compara las tuplas en orden: primero el primer elemento, y si empatan, el segundo.

```python
tareas = [
    {'titulo': 'Pagar la luz', 'hecha': False, 'prioridad': 2},
    {'titulo': 'Comprar leche', 'hecha': False, 'prioridad': 3},
    {'titulo': 'Estudiar Python', 'hecha': True, 'prioridad': 2},
    {'titulo': 'Llamar al banco', 'hecha': False, 'prioridad': 2},
]
ordenadas = sorted(tareas, key=lambda tarea: (tarea['hecha'], -tarea['prioridad'], tarea['titulo'].lower()))
for tarea in ordenadas:
    print(f"{tarea['titulo']} - prioridad {tarea['prioridad']} - {'hecha' if tarea['hecha'] else 'pendiente'}")
```

Salida esperada:

```text
Comprar leche - prioridad 3 - pendiente
Llamar al banco - prioridad 2 - pendiente
Pagar la luz - prioridad 2 - pendiente
Estudiar Python - prioridad 2 - hecha
```

Primero se ordenan las pendientes (`False` va antes que `True`), después las de mayor prioridad gracias al signo menos (`-3` va antes que `-2`) y, si empatan, por título alfabético. Esa `lambda` ya es larga; con una regla más compleja convendría extraer una función `clave_tarea(tarea)` con `def` y pasar `key=clave_tarea`.

## Cuándo usar lambda y cuándo usar def

| Situación                                            | Mejor opción                   | Motivo                                                           |
| ---------------------------------------------------- | ------------------------------ | ---------------------------------------------------------------- |
| Ordenar por una clave simple, como `len` o `precio`  | `key=len` o `def`              | Si ya existe o se repite, el nombre documenta                    |
| Criterio breve que solo se usa en esa llamada        | `lambda`                       | Se lee en el mismo sitio y no contamina el espacio de nombres    |
| Función que se reutiliza en varias llamadas          | `def`                          | Tiene nombre, documentación y se puede probar por separado       |
| Lógica con varias condiciones o cálculos intermedios | `def`                          | La `lambda` quedaría ilegible o directamente no puede            |
| Función que se guarda en una variable o diccionario  | `def`                          | PEP 8 prefiere un nombre descriptivo y una pila de llamada clara |
| Decorar, fabricar o combinar funciones               | `def` que devuelve una función | Los closures suelen tener un nombre propio y un contrato claro   |

Como criterio práctico en un proyecto junior: usa `lambda` cuando su cuerpo sea tan corto que se entiende de un vistazo; en cuanto necesites explicar qué hace con una frase, pásala a `def`.

## Ejemplo guiado

**Problema:** un tablero de tareas necesita filtrar por estado o por etiqueta, ordenar por prioridad o por título y mostrar los resultados. Los filtros deben poder construirse por partes y combinarse. Los datos no deben modificarse.

**Datos de entrada:**

```python
tareas = [
    {'titulo': 'Comprar leche', 'hecha': False, 'prioridad': 3, 'etiquetas': {'casa'}},
    {'titulo': 'Estudiar Python', 'hecha': True, 'prioridad': 2, 'etiquetas': {'estudio', 'python'}},
    {'titulo': 'Pagar la luz', 'hecha': False, 'prioridad': 1, 'etiquetas': {'casa', 'pagos'}},
    {'titulo': 'Preparar entrevista', 'hecha': False, 'prioridad': 2, 'etiquetas': {'trabajo'}},
]
```

**Estrategia:** crear `filtrar` y `ordenar_por` como funciones de orden superior; construir el filtro de etiqueta con un closure; usar `lambda` solo para los criterios breves que se usan una vez.

```python
def filtrar(tareas, condicion):
    resultado = []
    for tarea in tareas:
        if condicion(tarea):
            resultado.append(tarea)
    return resultado


def ordenar_por(tareas, clave, descendente=False):
    return sorted(tareas, key=clave, reverse=descendente)


def crear_filtro_por_etiqueta(etiqueta):
    etiqueta = etiqueta.strip().lower()

    def es_de_etiqueta(tarea):
        return etiqueta in tarea['etiquetas']

    return es_de_etiqueta


tareas = [
    {'titulo': 'Comprar leche', 'hecha': False, 'prioridad': 3, 'etiquetas': {'casa'}},
    {'titulo': 'Estudiar Python', 'hecha': True, 'prioridad': 2, 'etiquetas': {'estudio', 'python'}},
    {'titulo': 'Pagar la luz', 'hecha': False, 'prioridad': 1, 'etiquetas': {'casa', 'pagos'}},
    {'titulo': 'Preparar entrevista', 'hecha': False, 'prioridad': 2, 'etiquetas': {'trabajo'}},
]
pendientes = filtrar(tareas, lambda tarea: not tarea['hecha'])
print([tarea['titulo'] for tarea in pendientes])
por_prioridad = ordenar_por(tareas, lambda tarea: tarea['prioridad'], descendente=True)
print([tarea['titulo'] for tarea in por_prioridad])
de_casa = filtrar(tareas, crear_filtro_por_etiqueta('Casa'))
print([tarea['titulo'] for tarea in de_casa])
print([tarea['titulo'] for tarea in ordenar_por(pendientes, lambda tarea: tarea['titulo'].lower())])
```

Salida esperada:

```text
['Comprar leche', 'Pagar la luz', 'Preparar entrevista']
['Comprar leche', 'Estudiar Python', 'Preparar entrevista', 'Pagar la luz']
['Comprar leche', 'Pagar la luz']
['Comprar leche', 'Pagar la luz', 'Preparar entrevista']
```

**Lectura paso a paso:**

- `filtrar` recorre las tareas y añade a una lista nueva las que cumplen la condición. No modifica `tareas`.
- `ordenar_por` delega el orden en `sorted`, que también devuelve una lista nueva. `descendente=False` por defecto ordena de menor a mayor; con `descendente=True` invierte el criterio.
- `crear_filtro_por_etiqueta('Casa')` normaliza a `'casa'` y devuelve una función que comprueba si esa etiqueta está en el conjunto de la tarea. El closure guarda la etiqueta ya normalizada.
- La primera llamada usa una `lambda` breve para quedarse solo con las pendientes.
- La segunda ordena por prioridad de mayor a menor. Como `sorted` es estable, las tareas con la misma prioridad (`Estudiar Python` y `Preparar entrevista`, ambas de prioridad 2) conservan su orden original.
- La tercera aplica el filtro fabricado por etiqueta.
- La cuarta ordena solo las pendientes por título en minúsculas. Se usa una función con nombre para el criterio porque es más largo, pero una `lambda` de una línea también sería aceptable.

**Modificación propuesta:** crea un filtro `con_prioridad(minima)` que devuelva una función que compruebe `tarea['prioridad'] >= minima` y pásalo a `filtrar` con `tareas`. Después crea una lista `filtros = [lambda tarea: not tarea['hecha'], crear_filtro_por_etiqueta('casa')]` y escribe una función `cumple_todos(tarea, filtros)` que devuelva `True` solo si todos los filtros se cumplen; aplícala a `filtrar`. El resultado para el ejemplo debe ser `['Comprar leche', 'Pagar la luz']`.

## Laboratorio práctico

**Objetivo:** guardar funciones en un diccionario, pasarlas como argumento, devolver funciones desde otras funciones y ordenar con una `key` escrita con `lambda`.

**Archivo:** `calculadora.py` en tu carpeta `python-curso`.

**Pasos:**

1. Escribe las operaciones como funciones con nombre y una función `calcular` que reciba la operación como valor:

   ```python
   def sumar(a, b):
       return a + b


   def restar(a, b):
       return a - b


   def multiplicar(a, b):
       return a * b


   def dividir(a, b):
       if b == 0:
           return None
       return a / b


   def calcular(a, b, operacion):
       return operacion(a, b)


   print(calcular(6, 3, sumar))
   print(calcular(10, 4, restar))
   ```

   Salida esperada:

   ```text
   9
   6
   ```

2. Añade una función `elegir_operacion(nombre)` que use un diccionario de funciones y devuelva la función correspondiente o `None` si el nombre no existe. Prueba a llamarla:

   ```python
   def elegir_operacion(nombre):
       operaciones = {
           'sumar': sumar,
           'restar': restar,
           'multiplicar': multiplicar,
           'dividir': dividir,
       }
       return operaciones.get(nombre.strip().lower())


   operacion = elegir_operacion('Multiplicar')
   print(operacion(6, 3))
   print(calcular(6, 0, dividir))
   print(elegir_operacion('potencia'))
   ```

   Salida esperada:

   ```text
   18
   None
   None
   ```

3. Añade una función de orden superior `aplicar_cadena(valor, operaciones)` que reciba un valor inicial y una lista de funciones de un argumento, y devuelva el resultado de aplicarlas en orden:

   ```python
   def doblar(numero):
       return numero * 2


   def restar_uno(numero):
       return numero - 1


   def aplicar_cadena(valor, operaciones):
       resultado = valor
       for operacion in operaciones:
           resultado = operacion(resultado)
       return resultado


   print(aplicar_cadena(5, [doblar, restar_uno, doblar]))
   print(aplicar_cadena(5, []))
   ```

   Salida esperada:

   ```text
   18
   5
   ```

   Con `5`: `doblar` da `10`, `restar_uno` da `9` y `doblar` da `18`. Con una lista vacía de operaciones se devuelve el valor inicial.

4. Ordena una lista de resultados por su valor numérico con una `lambda` y después crea un fabricante de funciones:

   ```python
   resultados = [('restar', 3), ('sumar', 9), ('dividir', 2.0)]
   ordenados = sorted(resultados, key=lambda par: par[1])
   print(ordenados)


   def crear_multiplicador(factor):
       def multiplicar_por(numero):
           return numero * factor

       return multiplicar_por


   triple = crear_multiplicador(3)
   print(triple(7))
   print(triple(0))
   ```

   Salida esperada:

   ```text
   [('dividir', 2.0), ('restar', 3), ('sumar', 9)]
   21
   0
   ```

**Resultado esperado:** entiendes que una función se puede guardar en una variable o estructura, pasar como argumento, devolver desde otra función y usar como clave de ordenación sin ejecutarla hasta el momento adecuado.

**Errores previsibles y pistas:**

- Si `elegir_operacion('Multiplicar')` devuelve `None`, revisa que normalizas el nombre con `.strip().lower()` y que la clave del diccionario está en minúsculas.
- Si `calcular(6, 3, sumar())` lanza `TypeError`, estás llamando a `sumar` sin argumentos en lugar de pasar la función. Escribe `calcular(6, 3, sumar)`.
- Si obtener la operación y llamarla se hace en dos pasos, comprueba que compruebas si es `None` antes de llamarla cuando el nombre pueda ser desconocido; en el laboratorio se llama directamente solo con nombres válidos.
- Si `aplicar_cadena(5, [])` devuelve `None`, falta inicializar `resultado = valor` antes del bucle.

## Errores frecuentes y depuración

| Síntoma                                                              | Causa probable                                                                   | Cómo localizarlo y corregirlo                                                             |
| -------------------------------------------------------------------- | -------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------- |
| `TypeError: ... takes 0 positional arguments but 1 was given`        | Se llamó a la función al pasarla, por ejemplo `filtrar(tareas, es_urgente())`    | Pasa el nombre sin paréntesis: `filtrar(tareas, es_urgente)`                              |
| `TypeError: ... is not callable`                                     | Se pasó el resultado de una llamada o un valor que no es una función             | Comprueba qué objeto recibe el parámetro; un texto o un número no se pueden llamar        |
| `TypeError: <lambda>() takes 1 positional argument but 2 were given` | La `lambda` recibe un argumento y `sorted` le pasa uno por elemento              | Con `key` la función recibe un solo elemento; con `filtrar`, también uno                  |
| `SyntaxError` en una `lambda` con `if` o con asignaciones            | Una `lambda` solo admite una expresión, no sentencias                            | Extrae la lógica a una función `def` con nombre y varias líneas                           |
| `TypeError` al llamar a la función devuelta                          | Se escribió `return funcion()` en lugar de `return funcion`                      | Devuelve la función sin ejecutarla y llama después a la variable que la recibe            |
| Una función fabricada no recuerda el valor con el que se creó        | Se reutilizó una variable global mutable en lugar de capturar un parámetro local | Normaliza y guarda el dato en una variable local de la función externa antes del `return` |
| `NameError` al usar una función antes de definirla                   | Se ordenó pasar una función que aún no existe en ese punto del módulo            | Define las funciones antes de usarlas o muévelas a un módulo anterior                     |
| El orden de una lista cambia sin querer                              | Se usó `.sort()` en lugar de `sorted()`                                          | Usa `sorted(...)`, que devuelve una lista nueva, y revisa si el contrato pide no mutar    |
| `key=lambda tarea: tarea['titulo']` ordena mal con mayúsculas        | Las mayúsculas van antes que las minúsculas en el orden de códigos               | Ordena por `tarea['titulo'].lower()` si quieres un orden alfabético sin distinguir caja   |
| Una `lambda` ocupa varias líneas o cuesta leerla                     | Se está usando `lambda` para lógica que merece un nombre                         | Pásala a una función `def` con nombre expresivo y pásala con `key=nombre_funcion`         |

> **Advertencia:** una función pasada como argumento no se ejecuta en el momento de pasarla, sino cuando la función que la recibe la llama. Si `filtrar` no llama a la condición o si nunca se usa la función devuelta, el código dentro no se ejecuta. Revisa siempre quién llama y con qué argumentos.

## Buenas prácticas y criterio profesional

- **Regla del lenguaje:** las funciones son valores de primera clase: se asignan, se guardan en colecciones, se pasan y se devuelven. `lambda parámetros: expresión` crea una función anónima de una sola expresión. `sorted(iterable, key=funcion, reverse=...)` usa la función `key` para obtener el valor de comparación de cada elemento sin modificar la lista original.
- **Convención aceptada:** usa `snake_case` para nombrar funciones; no asignes una `lambda` directamente a un nombre (PEP 8 recomienda `def` para eso). Los parámetros que reciben funciones suelen llamarse `funcion`, `clave`, `condicion` o `criterio`, según lo que representen.
- **Preferencia de estilo:** usa `lambda` solo cuando el cuerpo sea una expresión corta y evidente en el contexto de la llamada (`key=len`, `key=lambda tarea: tarea['prioridad']`, `lambda tarea: not tarea['hecha']`). Si la operación se repite, ocupa varias líneas o necesita nombre para entenderse, usa `def`. Las funciones como valores son una forma de eliminar duplicación y de configurar comportamiento sin ramas `if` encadenadas.
- **Decisión de contexto:** en un proyecto junior es habitual recibir en un parámetro una función que no tiene nombre por sí sola (por ejemplo, una clave de ordenación) y también pasar funciones de módulo como `len`, `str.lower` o una función propia. Si una función de orden superior se vuelve difícil de leer porque recibe, devuelve o combina demasiadas funciones, suele ser señal de que conviene dividirla en pasos con nombre o usar una estructura más sencilla.

> **Consejo:** si dudas entre `lambda` y `def`, pregúntate si otra persona entendería la `lambda` en dos segundos al leer la llamada. Si la respuesta es no, escribe un `def`.

## Ejercicios

Intenta cada ejercicio antes de abrir su solución.

### Ejercicio 1. Nivel 1 — Comprensión

Predice la salida exacta de este programa y explica por qué `hola` y `buenas` recuerdan prefijos distintos:

```python
def aplicar(funcion, valor):
    return funcion(valor)


def crear_saludo(prefijo):
    def saludar(nombre):
        return f'{prefijo}, {nombre}'

    return saludar


hola = crear_saludo('Hola')
buenas = crear_saludo('Buenas')
print(hola('Ana'))
print(buenas('Luis'))
print(aplicar(hola, 'Marta'))
print(aplicar(lambda texto: texto.upper(), 'hola'))
print([aplicar(lambda numero: numero * 2, numero) for numero in [1, 2, 3]])
funciones = [hola, buenas]
print([funcion('Eva') for funcion in funciones])
```

**Criterios de aceptación:** seis líneas de salida exactas y una explicación de por qué `aplicar(hola, 'Marta')` no necesita paréntesis al pasar `hola`.

<details>
<summary>Ver la solución del ejercicio 1</summary>

#### Resolución

Salida esperada:

```text
Hola, Ana
Buenas, Luis
Hola, Marta
HOLA
[2, 4, 6]
['Hola, Eva', 'Buenas, Eva']
```

- `hola` es una función devuelta por `crear_saludo('Hola')`; su closure guarda el prefijo `'Hola'`.
- `buenas` es otra función creada por `crear_saludo('Buenas')`; su closure guarda `'Buenas'`. Por eso dos llamadas con la misma función externa producen prefijos diferentes.
- `aplicar(hola, 'Marta')` pasa la función `hola` sin llamarla; `aplicar` la ejecuta con `'Marta'` y devuelve `'Hola, Marta'`.
- La `lambda` recibe `'hola'`, le aplica `.upper()` y produce `'HOLA'`.
- La comprensión de listas llama a `aplicar` con una `lambda` que duplica cada número: `[2, 4, 6]`.
- `funciones` guarda las dos funciones en una lista y la comprensión final las llama con `'Eva'`, produciendo una lista con los dos saludos.

#### Por qué funciona

Una función es un valor: `hola` y `buenas` son referencias a objetos función. Al pasarlas a `aplicar`, el parámetro `funcion` recibe el objeto y lo invoca con el argumento `valor`. Al devolver una función desde `crear_saludo`, cada función interior conserva su propio parámetro `prefijo` en un closure, de modo que las dos instancias son independientes y recuerdan el valor con el que se crearon.

#### Conceptos utilizados

- Funciones como valores y parámetros de tipo función.
- Funciones de orden superior: `aplicar` recibe y llama a una función.
- Closures y funciones que devuelven funciones.
- `lambda` y comprensiones de listas.

#### Errores habituales

- Pensar que `hola('Ana')` ejecuta `crear_saludo` cada vez: solo ejecuta la función `saludar` que se devolvió.
- Escribir `aplicar(hola('Marta'))` o `aplicar(hola(), 'Marta')`: la primera pasa un texto y la segunda llama a `hola` sin el argumento requerido.
- Creer que `hola` y `buenas` son la misma función porque comparten código: son dos funciones creadas en llamadas distintas, con closures distintos.
- Poner paréntesis a la `lambda` al pasarla como argumento: se pasa el valor de la función, no su resultado.

</details>

### Ejercicio 2. Nivel 2 — Aplicación

Crea `catalogo.py` con esta lista de productos:

```python
catalogo = [
    {'nombre': 'Cuaderno', 'precio': 4.5, 'stock': 12},
    {'nombre': 'Mochila', 'precio': 40, 'stock': 3},
    {'nombre': 'Bolígrafo', 'precio': 1.2, 'stock': 30},
    {'nombre': 'Regla', 'precio': 2, 'stock': 0},
]
```

Implementa dos funciones de orden superior:

1. `filtrar(productos, condicion)`: devuelve una lista nueva con los productos para los que `condicion(producto)` es verdadero.
2. `ordenar_por(productos, clave, descendente=False)`: devuelve una lista nueva ordenada según `clave(producto)`, ascendente o descendente.

Prueba con:

```python
disponibles = filtrar(catalogo, lambda producto: producto['stock'] > 0)
print([producto['nombre'] for producto in disponibles])
baratos = filtrar(catalogo, lambda producto: producto['precio'] < 5)
print(sorted([producto['nombre'] for producto in baratos]))
por_precio = ordenar_por(catalogo, lambda producto: producto['precio'], descendente=True)
print([producto['nombre'] for producto in por_precio])
por_nombre = ordenar_por(catalogo, lambda producto: producto['nombre'].lower())
print([producto['nombre'] for producto in por_nombre])
print([producto['nombre'] for producto in catalogo])
```

**Criterios de aceptación:** las salidas son, en orden:

```text
['Cuaderno', 'Mochila', 'Bolígrafo']
['Bolígrafo', 'Cuaderno', 'Regla']
['Mochila', 'Cuaderno', 'Regla', 'Bolígrafo']
['Bolígrafo', 'Cuaderno', 'Mochila', 'Regla']
['Cuaderno', 'Mochila', 'Bolígrafo', 'Regla']
```

Las funciones no modifican la lista original ni imprimen por sí mismas.

<details>
<summary>Ver la solución del ejercicio 2</summary>

#### Resolución

```python
def filtrar(productos, condicion):
    resultado = []
    for producto in productos:
        if condicion(producto):
            resultado.append(producto)
    return resultado


def ordenar_por(productos, clave, descendente=False):
    return sorted(productos, key=clave, reverse=descendente)


catalogo = [
    {'nombre': 'Cuaderno', 'precio': 4.5, 'stock': 12},
    {'nombre': 'Mochila', 'precio': 40, 'stock': 3},
    {'nombre': 'Bolígrafo', 'precio': 1.2, 'stock': 30},
    {'nombre': 'Regla', 'precio': 2, 'stock': 0},
]
disponibles = filtrar(catalogo, lambda producto: producto['stock'] > 0)
print([producto['nombre'] for producto in disponibles])
baratos = filtrar(catalogo, lambda producto: producto['precio'] < 5)
print(sorted([producto['nombre'] for producto in baratos]))
por_precio = ordenar_por(catalogo, lambda producto: producto['precio'], descendente=True)
print([producto['nombre'] for producto in por_precio])
por_nombre = ordenar_por(catalogo, lambda producto: producto['nombre'].lower())
print([producto['nombre'] for producto in por_nombre])
print([producto['nombre'] for producto in catalogo])
```

Salida esperada:

```text
['Cuaderno', 'Mochila', 'Bolígrafo']
['Bolígrafo', 'Cuaderno', 'Regla']
['Mochila', 'Cuaderno', 'Regla', 'Bolígrafo']
['Bolígrafo', 'Cuaderno', 'Mochila', 'Regla']
['Cuaderno', 'Mochila', 'Bolígrafo', 'Regla']
```

#### Por qué funciona

`filtrar` crea una lista vacía y añade solo los productos para los que la `lambda` devuelve `True`; al iterar sobre la lista original sin modificarla, `catalogo` conserva su orden. `ordenar_por` delega en `sorted`, que devuelve una lista nueva y usa `clave(producto)` para calcular el valor de comparación. Con `descendente=True` se pasa `reverse=True` a `sorted`. La última línea demuestra que ninguna de las dos funciones ha alterado la lista original.

#### Conceptos utilizados

- Funciones de orden superior que reciben una función de condición o de clave.
- `lambda` para criterios breves de una sola llamada.
- Argumentos con nombre y valores por defecto (`descendente=False`).
- `sorted()` y listas nuevas frente a modificación en el sitio.

#### Errores habituales

- Llamar a la `lambda` al pasarla, como `filtrar(catalogo, lambda producto: producto['precio'] < 5())`, que es un `SyntaxError` o un `TypeError` según el caso.
- Usar `catalogo.sort(...)` dentro de `ordenar_por` y modificar la lista original; además de romper el contrato, la última salida ya no sería la misma.
- Olvidar devolver la lista nueva en `filtrar` o devolver `None`.
- Escribir `key=clave()` en `sorted`: así se llama a `clave` sin argumentos; debe pasarse `key=clave`.
- Ordenar por `producto['nombre']` sin `.lower()` y obtener un orden distinto si hubiera nombres con mayúsculas y minúsculas mezcladas.

</details>

### Ejercicio 3. Nivel 3 — Transferencia

Crea `descuentos.py` para aplicar distintos tipos de descuento usando un diccionario de funciones:

- Escribe funciones con nombre `sin_descuento(precio)`, `descuento_estudiante(precio)` (15 %), `descuento_socio(precio)` (25 %) y `descuento_empleado(precio)` (40 %). Todas devuelven el precio final sin redondear.
- Crea el diccionario `DESCUENTOS` con claves `'ninguno'`, `'estudiante'`, `'socio'` y `'empleado'`, cuyos valores sean las funciones anteriores.
- `aplicar_descuento(precio, tipo='ninguno')`: normaliza `tipo` con `.strip().lower()`; si no está en `DESCUENTOS`, usa `'ninguno'`; busca la función y la llama con `precio`.
- `aplicar_a_lista(valores, funcion)`: devuelve una lista nueva con el resultado de aplicar `funcion` a cada valor.
- `total_con_descuento(precios, tipo='ninguno')`: devuelve la suma de los precios con el descuento indicado, usando `aplicar_a_lista` y una `lambda` o una función auxiliar.

Prueba con:

```python
precios = [10, 25, 30]
print(f'{aplicar_descuento(100):.2f}')
print(f'{aplicar_descuento(100, "Estudiante"):.2f}')
print(f'{aplicar_descuento(100, "socio"):.2f}')
print(f'{aplicar_descuento(100, "empleado"):.2f}')
print(f'{aplicar_descuento(100, "desconocido"):.2f}')
print(f'{total_con_descuento(precios):.2f}')
print(f'{total_con_descuento(precios, "socio"):.2f}')
print(aplicar_a_lista([1, 2, 3], lambda numero: numero * 10))
print(precios)
```

**Criterios de aceptación:** las salidas son, en orden:

```text
100.00
85.00
75.00
60.00
100.00
65.00
48.75
[10, 20, 30]
[10, 25, 30]
```

El diccionario relaciona cada nombre con una función (sin paréntesis), los descuentos desconocidos no fallan y la lista `precios` no se modifica.

<details>
<summary>Ver la solución del ejercicio 3</summary>

#### Resolución

```python
def sin_descuento(precio):
    return precio


def descuento_estudiante(precio):
    return precio - precio * 15 / 100


def descuento_socio(precio):
    return precio - precio * 25 / 100


def descuento_empleado(precio):
    return precio - precio * 40 / 100


DESCUENTOS = {
    'ninguno': sin_descuento,
    'estudiante': descuento_estudiante,
    'socio': descuento_socio,
    'empleado': descuento_empleado,
}


def aplicar_descuento(precio, tipo='ninguno'):
    tipo = tipo.strip().lower()
    if tipo not in DESCUENTOS:
        tipo = 'ninguno'
    return DESCUENTOS[tipo](precio)


def aplicar_a_lista(valores, funcion):
    resultados = []
    for valor in valores:
        resultados.append(funcion(valor))
    return resultados


def total_con_descuento(precios, tipo='ninguno'):
    aplicados = aplicar_a_lista(precios, lambda precio: aplicar_descuento(precio, tipo))
    total = 0
    for importe in aplicados:
        total = total + importe
    return total


precios = [10, 25, 30]
print(f'{aplicar_descuento(100):.2f}')
print(f'{aplicar_descuento(100, "Estudiante"):.2f}')
print(f'{aplicar_descuento(100, "socio"):.2f}')
print(f'{aplicar_descuento(100, "empleado"):.2f}')
print(f'{aplicar_descuento(100, "desconocido"):.2f}')
print(f'{total_con_descuento(precios):.2f}')
print(f'{total_con_descuento(precios, "socio"):.2f}')
print(aplicar_a_lista([1, 2, 3], lambda numero: numero * 10))
print(precios)
```

Salida esperada:

```text
100.00
85.00
75.00
60.00
100.00
65.00
48.75
[10, 20, 30]
[10, 25, 30]
```

#### Por qué funciona

Las funciones de descuento tienen el mismo contrato —reciben un número y devuelven el precio final—, así que se pueden guardar en el diccionario `DESCUENTOS` como estrategias intercambiables. `aplicar_descuento` normaliza el tipo, elige la función con `DESCUENTOS[tipo]` y la llama con `precio`; si el tipo no existe, cae en `'ninguno'`. `aplicar_a_lista` es una función de orden superior que aplica cualquier función de un argumento a cada valor y devuelve una lista nueva. `total_con_descuento` combina ambas: la `lambda` captura `tipo` y delega en `aplicar_descuento`, de modo que el descuento se aplica a cada precio antes de sumar. La lista original nunca se modifica.

#### Conceptos utilizados

- Funciones como valores en un diccionario de estrategias.
- Funciones de orden superior (`aplicar_a_lista`) y `lambda` que captura un parámetro.
- Valores por defecto y normalización de texto.
- Acumulador y listas nuevas.

#### Errores habituales

- Escribir `'ninguno': sin_descuento()` en el diccionario: almacena el resultado de llamar a la función con cero argumentos y falla con `TypeError`, además de no guardar la función.
- Usar `DESCUENTOS['socio']` sin comprobar el tipo normalizado y provocar `KeyError` con `'Socio'` o `' desconocido '`.
- Modificar `precios` con `precios[i] = aplicar_descuento(...)`; el contrato pide devolver una lista nueva.
- Aplicar el descuento dos veces (una al crear `aplicados` y otra al sumar).
- Formatear con `round(precio, 2)` y perder los ceros finales en los textos; el formato con `:.2f` se hace al imprimir.

</details>

### Ejercicio 4. Nivel 4 — Resolución

Crea `biblioteca.py` con una lista de libros y tres funciones de orden superior:

```python
libros = [
    {'titulo': 'El principito', 'paginas': 96, 'anyo': 1943, 'disponible': True},
    {'titulo': 'Python para todos', 'paginas': 300, 'anyo': 2016, 'disponible': False},
    {'titulo': 'Breves respuestas', 'paginas': 250, 'anyo': 2021, 'disponible': True},
    {'titulo': 'Cien años de soledad', 'paginas': 471, 'anyo': 1967, 'disponible': True},
]
```

1. `filtrar(libros, condicion)`: devuelve una lista nueva con los libros que cumplen `condicion`.
2. `ordenar_por(libros, clave, descendente=False)`: devuelve una lista nueva ordenada con `clave`.
3. `transformar(libros, funcion)`: devuelve una lista nueva con el resultado de aplicar `funcion` a cada libro.

Prueba con:

```python
print([libro['titulo'] for libro in ordenar_por(libros, lambda libro: libro['paginas'], descendente=True)])
print([libro['titulo'] for libro in filtrar(libros, lambda libro: libro['disponible'] and libro['anyo'] < 2000)])
print([libro['titulo'] for libro in ordenar_por(libros, lambda libro: (libro['disponible'], libro['paginas']))])
print(transformar(libros, lambda libro: f"{libro['titulo']} ({libro['paginas']} pág.)"))
print([libro['titulo'] for libro in libros])
```

**Criterios de aceptación:** las salidas son, en orden:

```text
['Cien años de soledad', 'Python para todos', 'Breves respuestas', 'El principito']
['El principito', 'Cien años de soledad']
['Python para todos', 'El principito', 'Breves respuestas', 'Cien años de soledad']
['El principito (96 pág.)', 'Python para todos (300 pág.)', 'Breves respuestas (250 pág.)', 'Cien años de soledad (471 pág.)']
['El principito', 'Python para todos', 'Breves respuestas', 'Cien años de soledad']
```

Explica en un comentario por qué el tercer orden coloca primero el libro no disponible y qué criterio usa como desempate. Las funciones no imprimen ni modifican la lista original.

<details>
<summary>Ver la solución del ejercicio 4</summary>

#### Resolución

```python
def filtrar(libros, condicion):
    seleccionados = []
    for libro in libros:
        if condicion(libro):
            seleccionados.append(libro)
    return seleccionados


def ordenar_por(libros, clave, descendente=False):
    return sorted(libros, key=clave, reverse=descendente)


def transformar(libros, funcion):
    resultados = []
    for libro in libros:
        resultados.append(funcion(libro))
    return resultados


libros = [
    {'titulo': 'El principito', 'paginas': 96, 'anyo': 1943, 'disponible': True},
    {'titulo': 'Python para todos', 'paginas': 300, 'anyo': 2016, 'disponible': False},
    {'titulo': 'Breves respuestas', 'paginas': 250, 'anyo': 2021, 'disponible': True},
    {'titulo': 'Cien años de soledad', 'paginas': 471, 'anyo': 1967, 'disponible': True},
]
# El tercer orden usa la tupla (disponible, paginas): False va antes que True,
# así que los no disponibles salen primero; dentro de cada grupo, por páginas.
print([libro['titulo'] for libro in ordenar_por(libros, lambda libro: libro['paginas'], descendente=True)])
print([libro['titulo'] for libro in filtrar(libros, lambda libro: libro['disponible'] and libro['anyo'] < 2000)])
print([libro['titulo'] for libro in ordenar_por(libros, lambda libro: (libro['disponible'], libro['paginas']))])
print(transformar(libros, lambda libro: f"{libro['titulo']} ({libro['paginas']} pág.)"))
print([libro['titulo'] for libro in libros])
```

Salida esperada:

```text
['Cien años de soledad', 'Python para todos', 'Breves respuestas', 'El principito']
['El principito', 'Cien años de soledad']
['Python para todos', 'El principito', 'Breves respuestas', 'Cien años de soledad']
['El principito (96 pág.)', 'Python para todos (300 pág.)', 'Breves respuestas (250 pág.)', 'Cien años de soledad (471 pág.)']
['El principito', 'Python para todos', 'Breves respuestas', 'Cien años de soledad']
```

#### Por qué funciona

Las tres funciones aceptan una función como argumento y la aplican dentro de un bucle o la delegan en `sorted`. `filtrar` evalúa la condición y conserva los libros que cumplen; la condición combinada con `and` exige que el libro esté disponible y sea anterior a 2000. `ordenar_por` usa `key` para obtener el valor de comparación; cuando la clave devuelve una tupla `(disponible, paginas)`, Python compara primero el booleano (`False` < `True`) y después el número de páginas. `transformar` produce una lista nueva de textos sin tocar los diccionarios. La última línea comprueba que la lista original mantiene su orden.

#### Conceptos utilizados

- Funciones de orden superior que reciben condiciones, claves o transformaciones.
- `sorted` con `key` y `reverse`; orden por tuplas.
- `lambda` con condiciones combinadas y f-strings.
- Estabilidad de `sorted` y preservación de los datos originales.

#### Errores habituales

- Olvidar paréntesis en la expresión de la `lambda` o escribir una `lambda` con `if` de varias ramas sin expresión; en ese caso usa una función `def` con nombre.
- Pensar que `disponible` ordena con `True` primero: el booleano `False` es `0` y `True` es `1`, así que `False` va antes.
- Usar `libro['disponible'] == True` cuando basta `libro['disponible']`; no es un error, pero es más ruidoso.
- Modificar los diccionarios de libros para añadir la clave del texto transformado dentro de `transformar`.
- Ordenar `libros` con `.sort()` y cambiar la lista original; rompe la última salida esperada.

</details>

### Reto opcional

Crea `pipeline.py` para procesar textos aplicando una cadena de funciones:

- `limpiar(texto)`: elimina espacios sobrantes a los lados y colapsa espacios internos repetidos usando `' '.join(texto.strip().split())`.
- `a_mayusculas(texto)`: devuelve el texto en mayúsculas.
- `crear_reemplazador(viejo, nuevo)`: devuelve una función que recibe un texto y devuelve una copia con `viejo` sustituido por `nuevo` mediante `.replace()`.
- `crear_recortador(longitud)`: devuelve una función que recibe un texto y lo devuelve recortado a `longitud` caracteres como máximo usando segmentos.
- `aplicar_cadena(texto, pasos)`: recibe un texto inicial y una lista de funciones; aplica cada paso al resultado del anterior y devuelve el resultado final. Con una lista vacía devuelve el texto sin cambios.

Prueba con:

```python
pasos = [
    limpiar,
    a_mayusculas,
    crear_reemplazador('PYTHON', 'PYTHON 3.14'),
    crear_recortador(25),
]
print(aplicar_cadena('   hola python   ', pasos))
pasos_cortos = [limpiar, a_mayusculas, crear_recortador(10)]
print(aplicar_cadena('   hola python   ', pasos_cortos))
print(repr(aplicar_cadena('', pasos)))
reemplazar = crear_reemplazador('hola', 'adiós')
print(reemplazar('hola mundo'))
print(reemplazar('Hola mundo'))
print(crear_recortador(3)('abcdef'))
print(crear_recortador(10)('abc'))
```

**Criterios de aceptación:** las salidas son, en orden:

```text
HOLA PYTHON 3.14
HOLA PYTHO
''
adiós mundo
Hola mundo
abc
abc
```

Fíjate en que `crear_reemplazador('hola', 'adiós')` distingue mayúsculas (`Hola` no cambia), que `crear_recortador(10)` deja intacto un texto de 3 caracteres y que cada función creada recuerda sus propios datos.

<details>
<summary>Ver la solución del reto opcional</summary>

#### Resolución

```python
def limpiar(texto):
    return ' '.join(texto.strip().split())


def a_mayusculas(texto):
    return texto.upper()


def crear_reemplazador(viejo, nuevo):
    def reemplazar(texto):
        return texto.replace(viejo, nuevo)

    return reemplazar


def crear_recortador(longitud):
    def recortar(texto):
        if len(texto) <= longitud:
            return texto
        return texto[:longitud]

    return recortar


def aplicar_cadena(texto, pasos):
    resultado = texto
    for paso in pasos:
        resultado = paso(resultado)
    return resultado


pasos = [
    limpiar,
    a_mayusculas,
    crear_reemplazador('PYTHON', 'PYTHON 3.14'),
    crear_recortador(25),
]
print(aplicar_cadena('   hola python   ', pasos))
pasos_cortos = [limpiar, a_mayusculas, crear_recortador(10)]
print(aplicar_cadena('   hola python   ', pasos_cortos))
print(repr(aplicar_cadena('', pasos)))
reemplazar = crear_reemplazador('hola', 'adiós')
print(reemplazar('hola mundo'))
print(reemplazar('Hola mundo'))
print(crear_recortador(3)('abcdef'))
print(crear_recortador(10)('abc'))
```

Salida esperada:

```text
HOLA PYTHON 3.14
HOLA PYTHO
''
adiós mundo
Hola mundo
abc
abc
```

#### Por qué funciona

`limpiar` usa `split()` sin argumentos, que separa por cualquier espacio en blanco y descarta fragmentos vacíos; luego `' '.join(...)` recompone el texto con un solo espacio. `crear_reemplazador` y `crear_recortador` devuelven funciones que capturan `viejo`, `nuevo` o `longitud` en closures independientes; por eso `reemplazar` recuerda `'hola'` y `'adiós'` aunque ya hayan terminado `crear_reemplazador`. `recortar` comprueba primero si el texto cabe y solo usa el segmento `texto[:longitud]` cuando hay que cortar, evitando resultados inesperados. `aplicar_cadena` inicializa `resultado` con el texto original y sustituye `resultado` por `paso(resultado)` en cada iteración; si la lista está vacía, el bucle no se ejecuta y devuelve el texto tal cual.

#### Conceptos utilizados

- Funciones de orden superior y listas de pasos.
- Closures que capturan parámetros de la función externa.
- Funciones que devuelven funciones.
- Métodos de cadena (`strip`, `split`, `join`, `upper`, `replace`) y segmentos.

#### Errores habituales

- Escribir `resultado = paso` en lugar de `resultado = paso(resultado)` dentro del bucle y devolver una función en vez de un texto.
- Llamar a los fabricantes al construir la lista de pasos (`crear_recortador(10)` está bien porque devuelve una función; `crear_recortador` sin argumentos daría `TypeError`).
- Olvidar `return` en la función interior y hacer que todas las transformaciones devuelvan `None`.
- Recortar siempre con `texto[:longitud]` sin comprobar la longitud: en este caso el segmento funciona igual, pero comprobar el contrato deja claro el caso límite y facilita añadir un aviso más adelante.
- Hacer `limpiar('')` y esperar que falle: `''.split()` devuelve `[]` y `' '.join([])` devuelve `''`, que es el comportamiento correcto.

</details>

## Integración con el proyecto longitudinal

El gestor de tareas ya tiene las operaciones de lógica separadas en funciones. Ahora añade dos funciones de orden superior que harán más flexible el listado y la búsqueda:

```python
def filtrar_tareas(tareas, criterio):
    resultado = []
    for tarea in tareas:
        if criterio(tarea):
            resultado.append(tarea)
    return resultado


def ordenar_tareas(tareas, clave, descendente=False):
    return sorted(tareas, key=clave, reverse=descendente)


def buscar_por_texto(tareas, texto, ignorar_mayusculas=True):
    if ignorar_mayusculas:
        buscado = texto.strip().lower()
        return filtrar_tareas(tareas, lambda tarea: buscado in tarea['titulo'].lower())
    buscado = texto.strip()
    return filtrar_tareas(tareas, lambda tarea: buscado in tarea['titulo'])
```

`buscar_por_texto` mantiene su contrato original —recibe la lista, el texto y si ignora mayúsculas— pero ahora delega el recorrido en `filtrar_tareas`. Las dos `lambda` capturan la variable local `buscado`, que ya está normalizada, así que la comparación no repite `.lower()` ni `.strip()` dentro de la condición.

En la opción `2` de `iniciar()`, que antes recorría `tareas` directamente, ordena por título antes de mostrar:

```python
        elif opcion == '2':
            if len(tareas) == 0:
                print('No hay tareas.')
            else:
                ordenadas = ordenar_tareas(tareas, lambda tarea: tarea['titulo'].lower())
                for tarea in ordenadas:
                    print(formatear_tarea(tarea))
```

Con las dos tareas iniciales del gestor, la opción `2` sigue mostrando:

```text
1. Comprar leche - pendiente [casa]
2. Estudiar Python - hecha [estudio, python]
```

Puedes probar las funciones nuevas con este fragmento:

```python
tareas = [
    {'id': 1, 'titulo': 'Comprar leche', 'hecha': False, 'etiquetas': {'casa'}},
    {'id': 2, 'titulo': 'Estudiar Python', 'hecha': True, 'etiquetas': {'estudio', 'python'}},
    {'id': 3, 'titulo': 'Pagar la luz', 'hecha': False, 'etiquetas': {'casa', 'pagos'}},
]
print([tarea['titulo'] for tarea in ordenar_tareas(tareas, lambda tarea: tarea['titulo'].lower())])
print([tarea['id'] for tarea in filtrar_tareas(tareas, lambda tarea: not tarea['hecha'])])
print([tarea['titulo'] for tarea in buscar_por_texto(tareas, 'PYTHON')])
print([tarea['titulo'] for tarea in buscar_por_texto(tareas, 'pagar', ignorar_mayusculas=False)])
print([tarea['id'] for tarea in ordenar_tareas(tareas, lambda tarea: tarea['id'], descendente=True)])
```

Salida esperada:

```text
['Comprar leche', 'Estudiar Python', 'Pagar la luz']
[1, 3]
['Estudiar Python']
[]
[3, 2, 1]
```

El listado del menú no cambia su salida para los datos iniciales porque ya estaban en orden alfabético, pero ahora el orden está garantizado aunque las tareas se añadan en otro orden. En la siguiente lección verás cómo repartir estas funciones en módulos que `gestor.py` pueda importar; `filtrar_tareas` y `ordenar_tareas` aceptan ya cualquier criterio sin necesitar cambios.

## Resumen

Ideas clave:

- En Python una función es un valor: puedes guardarla en una variable, en una lista o en un diccionario y pasarla sin llamarla.
- Escribir `funcion` (sin paréntesis) pasa la función; escribir `funcion(args)` pasa el resultado de llamarla.
- Una función de orden superior recibe una función como argumento o devuelve una función.
- Una función puede devolver otra función; la función interior conserva las variables locales que usaba (closure).
- `sorted(lista, key=funcion)` ordena según el valor que devuelve `funcion` para cada elemento y no modifica la lista original.
- `lambda parámetros: expresión` crea una función anónima de una sola expresión; úsala solo cuando el criterio sea corto y claro. Si se repite o es complejo, escribe un `def` con nombre.

Comprueba que puedes:

- Explicar la diferencia entre `saludar` y `saludar('Ana')`.
- Escribir una función `filtrar` o `aplicar` que reciba otra función y llamarla correctamente.
- Crear un fabricante de funciones que devuelva una función que recuerde un parámetro (por ejemplo, `crear_filtro_por_etiqueta`).
- Ordenar una lista de diccionarios con `sorted` y `key`, usando una `lambda` o una función con nombre según convenga.

## Mini-proyecto: panel de tareas con filtros y orden

Crea `panel.py` para construir un panel de tareas que combine filtros y presente las tareas en un orden útil. Cada tarea es un diccionario con `'id'`, `'titulo'`, `'hecha'` (booleano) y `'etiquetas'` (conjunto). Las funciones no deben modificar la lista original ni imprimir.

1. `filtrar(tareas, condicion)`: devuelve una lista nueva con las tareas para las que `condicion(tarea)` es verdadera.
2. `ordenar_por(tareas, clave, descendente=False)`: devuelve una lista nueva ordenada según `clave(tarea)`.
3. `crear_filtro_por_etiqueta(etiqueta)`: devuelve una función que comprueba si una tarea tiene una etiqueta, normalizando espacios y mayúsculas. La función devuelta recibe una tarea y devuelve un booleano.
4. `crear_filtro_por_estado(hecha)`: devuelve una función que comprueba si `tarea['hecha']` coincide con el booleano recibido.
5. `combinar_filtros(filtros)`: recibe una lista de funciones de filtro y devuelve una función nueva que acepta una tarea y devuelve `True` solo si **todos** los filtros devuelven `True` para esa tarea. Si la lista de filtros está vacía, la función resultante devuelve `True` para cualquier tarea.
6. `ordenar_panel(tareas)`: devuelve una lista nueva ordenada por el criterio `(tarea['hecha'], tarea['titulo'].lower())`: primero las pendientes, después las hechas y, dentro de cada grupo, por título alfabético.
7. `formatear_panel(tareas)`: devuelve un texto con una línea por tarea en el formato `[ ] Comprar leche [casa]` para pendientes o `[x] Estudiar Python [estudio, python]` para hechas. Las etiquetas se muestran ordenadas alfabéticamente separadas por `, `, y una tarea sin etiquetas muestra `[sin etiquetas]`. Si la lista está vacía, devuelve `'Sin tareas'`.

Prueba con:

```python
tareas = [
    {'id': 1, 'titulo': 'Comprar leche', 'hecha': False, 'etiquetas': {'casa'}},
    {'id': 2, 'titulo': 'Estudiar Python', 'hecha': True, 'etiquetas': {'estudio', 'python'}},
    {'id': 3, 'titulo': 'Pagar la luz', 'hecha': False, 'etiquetas': {'casa', 'pagos'}},
    {'id': 4, 'titulo': 'Preparar entrevista', 'hecha': False, 'etiquetas': {'trabajo'}},
    {'id': 5, 'titulo': 'Organizar apuntes', 'hecha': True, 'etiquetas': {'estudio'}},
]
casa_pendientes = combinar_filtros([crear_filtro_por_estado(False), crear_filtro_por_etiqueta('Casa')])
seleccion = filtrar(tareas, casa_pendientes)
print([tarea['titulo'] for tarea in seleccion])
print([tarea['titulo'] for tarea in ordenar_panel(tareas)])
print(formatear_panel(ordenar_panel(tareas)))
print(formatear_panel([]))
print(formatear_panel([{'titulo': 'Revisar correo', 'hecha': False, 'etiquetas': set()}]))
print(len(filtrar(tareas, combinar_filtros([]))))
print(len(tareas))
```

**Criterios de aceptación:**

- La salida es exactamente:

  ```text
  ['Comprar leche', 'Pagar la luz']
  ['Comprar leche', 'Pagar la luz', 'Preparar entrevista', 'Estudiar Python', 'Organizar apuntes']
  [ ] Comprar leche [casa]
  [ ] Pagar la luz [casa, pagos]
  [ ] Preparar entrevista [trabajo]
  [x] Estudiar Python [estudio, python]
  [x] Organizar apuntes [estudio]
  Sin tareas
  [ ] Revisar correo [sin etiquetas]
  5
  5
  ```

- `combinar_filtros` funciona con cero, uno o varios filtros.
- `crear_filtro_por_etiqueta` y `crear_filtro_por_estado` devuelven funciones que recuerdan el dato con el que se crearon.
- Usa `lambda` solo para criterios breves; las funciones con nombre propio conservan su nombre.
- La lista original y sus diccionarios no se modifican.
- El código no usa variables globales mutables ni `global`.

<details>
<summary>Ver una posible solución del mini-proyecto</summary>

#### Resolución

```python
def filtrar(tareas, condicion):
    resultado = []
    for tarea in tareas:
        if condicion(tarea):
            resultado.append(tarea)
    return resultado


def ordenar_por(tareas, clave, descendente=False):
    return sorted(tareas, key=clave, reverse=descendente)


def crear_filtro_por_etiqueta(etiqueta):
    etiqueta = etiqueta.strip().lower()

    def tiene_etiqueta(tarea):
        return etiqueta in tarea['etiquetas']

    return tiene_etiqueta


def crear_filtro_por_estado(hecha):
    def tiene_estado(tarea):
        return tarea['hecha'] == hecha

    return tiene_estado


def combinar_filtros(filtros):
    def cumple_todos(tarea):
        for filtro in filtros:
            if not filtro(tarea):
                return False
        return True

    return cumple_todos


def ordenar_panel(tareas):
    return ordenar_por(tareas, lambda tarea: (tarea['hecha'], tarea['titulo'].lower()))


def formatear_panel(tareas):
    if len(tareas) == 0:
        return 'Sin tareas'
    lineas = []
    for tarea in tareas:
        marca = 'x' if tarea['hecha'] else ' '
        if len(tarea['etiquetas']) == 0:
            texto_etiquetas = 'sin etiquetas'
        else:
            texto_etiquetas = ', '.join(sorted(tarea['etiquetas']))
        lineas.append(f"[{marca}] {tarea['titulo']} [{texto_etiquetas}]")
    return '\n'.join(lineas)


tareas = [
    {'id': 1, 'titulo': 'Comprar leche', 'hecha': False, 'etiquetas': {'casa'}},
    {'id': 2, 'titulo': 'Estudiar Python', 'hecha': True, 'etiquetas': {'estudio', 'python'}},
    {'id': 3, 'titulo': 'Pagar la luz', 'hecha': False, 'etiquetas': {'casa', 'pagos'}},
    {'id': 4, 'titulo': 'Preparar entrevista', 'hecha': False, 'etiquetas': {'trabajo'}},
    {'id': 5, 'titulo': 'Organizar apuntes', 'hecha': True, 'etiquetas': {'estudio'}},
]
casa_pendientes = combinar_filtros([crear_filtro_por_estado(False), crear_filtro_por_etiqueta('Casa')])
seleccion = filtrar(tareas, casa_pendientes)
print([tarea['titulo'] for tarea in seleccion])
print([tarea['titulo'] for tarea in ordenar_panel(tareas)])
print(formatear_panel(ordenar_panel(tareas)))
print(formatear_panel([]))
print(formatear_panel([{'titulo': 'Revisar correo', 'hecha': False, 'etiquetas': set()}]))
print(len(filtrar(tareas, combinar_filtros([]))))
print(len(tareas))
```

Salida esperada:

```text
['Comprar leche', 'Pagar la luz']
['Comprar leche', 'Pagar la luz', 'Preparar entrevista', 'Estudiar Python', 'Organizar apuntes']
[ ] Comprar leche [casa]
[ ] Pagar la luz [casa, pagos]
[ ] Preparar entrevista [trabajo]
[x] Estudiar Python [estudio, python]
[x] Organizar apuntes [estudio]
Sin tareas
[ ] Revisar correo [sin etiquetas]
5
5
```

#### Por qué funciona

`filtrar` y `ordenar_por` son funciones de orden superior que reciben la condición o la clave y devuelven listas nuevas. Los fabricantes `crear_filtro_por_etiqueta` y `crear_filtro_por_estado` devuelven closures que recuerdan la etiqueta normalizada o el estado pedido. `combinar_filtros` devuelve otra función `cumple_todos` que recorre la lista de filtros y sale con `False` en cuanto uno falla; si la lista está vacía, el bucle termina y devuelve `True`, por lo que todos los elementos pasan. `ordenar_panel` utiliza una `lambda` breve que devuelve una tupla: primero `hecha` (pendientes `False` antes que hechas `True`) y después el título en minúsculas para un orden alfabético estable. `formatear_panel` compone cada línea sin modificar las tareas y usa `sorted()` para mostrar las etiquetas en orden. Los datos originales permanecen intactos, como comprueba la última línea con `len(tareas)`.

#### Conceptos utilizados

- Funciones como valores y funciones de orden superior.
- Closures para fabricar filtros reutilizables.
- `lambda` breve para una clave de ordenación compuesta.
- `sorted()` con `key`, conjuntos y `join()`.
- Composición de funciones y listas nuevas sin efectos secundarios.

#### Errores habituales

- Llamar a los filtros al pasarlos a `combinar_filtros`: `[crear_filtro_por_estado(False)(), ...]` falla porque la función devuelta espera una tarea.
- Escribir `crear_filtro_por_etiqueta('Casa')` y olvidar normalizar dentro del fabricante; entonces `'Casa'` no coincidiría con `'casa'`.
- Hacer que `combinar_filtros([])` devuelva `False` o falle por no ejecutar el bucle: el contrato pide `True` para no descartar nada.
- Ordenar el panel por `(tarea['hecha'], tarea['titulo'])` sin `.lower()` y obtener un orden distinto con títulos que empiezan por mayúscula y minúscula mezcladas.
- Usar `.sort()` sobre la lista recibida en `ordenar_panel` y modificar `tareas`; debe usarse `sorted`.
- Imprimir dentro de `formatear_panel` y devolver `None`; la función devuelve el texto y el bloque de prueba decide mostrarlo.
- Escribir un bucle anidado para combinar filtros que no corte al primer `False`, con lo que una tarea podría acabar aceptada tras un filtro fallido.

</details>

## Tu entrega o autoevaluación

1. Ejecuta `panel.py` y las versiones finales de los ejercicios; comprueba que cada salida coincide con la esperada.
2. Explica con tus palabras la diferencia entre `funcion` y `funcion(valor)`, y en qué situación usarías un closure en lugar de una variable global.
3. Compara tu solución del mini-proyecto con la oculta y anota si alguna `lambda` era demasiado larga, si repetiste un bucle que podías delegar o si modificaste la lista original.

Criterios de revisión: uso correcto de funciones como valores, `lambda` solo para criterios breves, closures que conservan sus datos, `sorted` con `key` sin mutar la lista original y salidas idénticas a las esperadas.

**Estado:** lección «Funciones como valores», pendiente de autoevaluación. Unidad «Funciones y diseño modular» avanzando; siguiente lección: «Módulos e imports».

## Recursos

- [Lambda Expressions](https://docs.python.org/3/tutorial/controlflow.html#lambda-expressions): explicación oficial de las funciones anónimas y de su uso como argumento de ordenación.
- [Sorting HOW TO](https://docs.python.org/3/howto/sorting.html): guía oficial de `sorted`, `key`, `reverse` y ordenación por varios criterios.
- [Built-in Functions — sorted](https://docs.python.org/3/library/functions.html#sorted): firma y comportamiento de `sorted`, que devuelve una lista nueva.
- [PEP 8 — Programming Recommendations](https://peps.python.org/pep-0008/#programming-recommendations): recomienda usar `def` en lugar de asignar una `lambda` a un identificador y otras convenciones de estilo.
- [Glossary — first-class object](https://docs.python.org/3/glossary.html#term-first-class-object): definición de objeto de primera clase, que explica por qué las funciones se pueden pasar y devolver.
