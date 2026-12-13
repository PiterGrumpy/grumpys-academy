---
title: 'Listas'
description: 'Crear, indexar, modificar, recorrer, ordenar y copiar listas, con append, insert, remove, pop y slicing.'
course: python
unit: 'Colecciones de datos'
order: 18
---

# Listas

## Crear una lista

Una **lista** es una colección ordenada de valores. «Ordenada» significa que cada elemento ocupa una posición concreta y que el orden se conserva; «mutable» significa que se puede cambiar después de crearla. Es la estructura más usada para guardar varios datos relacionados: tareas pendientes, notas de un examen o productos de la compra.

Se escribe entre corchetes, con los elementos separados por comas:

```python
tareas = ['Comprar leche', 'Estudiar Python', 'Llamar a Ana']
print(tareas)
print(len(tareas))
print(type(tareas))
```

Salida esperada:

```text
['Comprar leche', 'Estudiar Python', 'Llamar a Ana']
3
<class 'list'>
```

Una lista puede contener cualquier tipo, incluso tipos distintos en la misma lista:

```python
mezcla = [1, 'dos', True, 3.5]
print(mezcla)
```

Salida esperada:

```text
[1, 'dos', True, 3.5]
```

Python lo permite, pero en la práctica conviene que una lista guarde datos del mismo tipo o del mismo «tema». Una lista de tareas con números sueltos dentro se vuelve difícil de recorrer y de explicar.

También se puede crear una lista a partir de otro iterable con `list()`:

```python
print(list('sol'))
print(list(range(4)))
print([])
```

Salida esperada:

```text
['s', 'o', 'l']
[0, 1, 2, 3]
[]
```

`[]` es la **lista vacía**. Es el punto de partida habitual cuando los elementos se irán añadiendo durante la ejecución.

## Índices y slicing

Cada elemento tiene un **índice**, como los caracteres de una cadena. El primero es `0` y también se puede contar desde el final con números negativos:

```python
tareas = ['Comprar leche', 'Estudiar Python', 'Llamar a Ana', 'Regar plantas']

print(tareas[0])
print(tareas[-1])
print(tareas[1:3])
print(tareas[:2])
print(tareas[-2:])
```

Salida esperada:

```text
Comprar leche
Regar plantas
['Estudiar Python', 'Llamar a Ana']
['Comprar leche', 'Estudiar Python']
['Llamar a Ana', 'Regar plantas']
```

El **slicing** funciona como en las cadenas: el índice de inicio se incluye y el de fin se excluye. La diferencia es que ahora el resultado es una lista nueva con los elementos seleccionados, no un texto.

El slicing admite un tercer valor, el **paso**:

```python
tareas = ['Comprar leche', 'Estudiar Python', 'Llamar a Ana', 'Regar plantas']

print(tareas[::2])
print(tareas[::-1])
```

Salida esperada:

```text
['Comprar leche', 'Llamar a Ana']
['Regar plantas', 'Llamar a Ana', 'Estudiar Python', 'Comprar leche']
```

`[::-1]` recorre la lista al revés. No modifica la original: devuelve una lista nueva invertida.

Si el índice se sale del rango, el programa se detiene:

```python
tareas = ['Comprar leche', 'Estudiar Python']
print(tareas[5])
```

```text
IndexError: list index out of range
```

> **Consejo:** el último índice válido siempre es `len(lista) - 1`. Si dudas, imprime `len(tareas)` antes de acceder a una posición calculada.

## Modificar una lista

A diferencia de las cadenas, una lista sí permite cambiar uno de sus elementos:

```python
tareas = ['Comprar leche', 'Estudiar Python', 'Llamar a Ana']
tareas[1] = 'Estudiar Python 30 min'
print(tareas)
```

Salida esperada:

```text
['Comprar leche', 'Estudiar Python 30 min', 'Llamar a Ana']
```

Esa capacidad de cambio es la **mutabilidad**. Sobre ella se apoyan los métodos que añaden, quitan o reordenan elementos:

| Método             | Qué hace                                            | Devuelve    |
| ------------------ | --------------------------------------------------- | ----------- |
| `append(valor)`    | Añade un elemento al final                          | `None`      |
| `extend(iterable)` | Añade todos los elementos de otro iterable al final | `None`      |
| `insert(i, valor)` | Inserta un elemento en la posición `i`              | `None`      |
| `remove(valor)`    | Elimina la primera aparición del valor              | `None`      |
| `pop(i)`           | Extrae y devuelve el elemento de la posición `i`    | El elemento |
| `clear()`          | Elimina todos los elementos                         | `None`      |
| `index(valor)`     | Devuelve la posición de la primera aparición        | Un entero   |
| `count(valor)`     | Cuenta cuántas veces aparece un valor               | Un entero   |
| `sort()`           | Ordena la lista en el sitio                         | `None`      |
| `reverse()`        | Invierte el orden en el sitio                       | `None`      |

```python
tareas = ['Comprar leche', 'Estudiar Python']
tareas.append('Llamar a Ana')
tareas.insert(1, 'Regar plantas')
tareas.extend(['Pagar la luz', 'Sacar la basura'])
print(tareas)
```

Salida esperada:

```text
['Comprar leche', 'Regar plantas', 'Estudiar Python', 'Llamar a Ana', 'Pagar la luz', 'Sacar la basura']
```

`append()` añade **un** elemento; `extend()` recorre el argumento y añade **cada uno** de sus elementos. La diferencia importa:

```python
letras = ['a', 'b']
letras.append(['c', 'd'])
print(letras)

numeros = [1, 2]
numeros.extend([3, 4])
print(numeros)
```

Salida esperada:

```text
['a', 'b', ['c', 'd']]
[1, 2, 3, 4]
```

El primer resultado contiene una lista dentro de otra lista. Eso es válido y se estudiará más adelante, pero casi nunca es lo que se busca al añadir varios elementos.

Para extraer elementos están `remove()`, `pop()` y `del`:

```python
tareas = ['Comprar leche', 'Estudiar Python', 'Llamar a Ana']
tareas.remove('Estudiar Python')
ultima = tareas.pop()
primera = tareas.pop(0)
print(tareas)
print(ultima)
print(primera)
```

Salida esperada:

```text
[]
Llamar a Ana
Comprar leche
```

`remove()` busca por **valor** y elimina la primera coincidencia; `pop()` trabaja por **posición** y devuelve el elemento extraído. Sin argumento, `pop()` saca el último. `del` elimina por posición sin devolver nada:

```python
tareas = ['Comprar leche', 'Estudiar Python', 'Llamar a Ana']
del tareas[1]
print(tareas)
```

Salida esperada:

```text
['Comprar leche', 'Llamar a Ana']
```

> **Advertencia:** `remove()` falla con `ValueError: list.remove(x): x not in list` si el valor no existe, y `pop()` falla con `IndexError` si la posición no existe. Compruébalo con `in` o con `len()` antes de eliminar cuando el dato venga del usuario.

## Recorrer una lista

El bucle `for` recorre la lista de principio a fin:

```python
tareas = ['Comprar leche', 'Estudiar Python', 'Llamar a Ana']
for tarea in tareas:
    print(f'- {tarea}')
```

Salida esperada:

```text
- Comprar leche
- Estudiar Python
- Llamar a Ana
```

Si necesitas la posición, `enumerate()` la proporciona sin llevar un contador a mano:

```python
tareas = ['Comprar leche', 'Estudiar Python', 'Llamar a Ana']
for posicion, tarea in enumerate(tareas, start=1):
    print(f'{posicion}. {tarea}')
```

Salida esperada:

```text
1. Comprar leche
2. Estudiar Python
3. Llamar a Ana
```

Un patrón habitual es el **acumulador**: una variable que empieza en un valor neutro y se actualiza en cada vuelta.

```python
notas = [7, 4, 9, 5, 10]
suma = 0
for nota in notas:
    suma = suma + nota
media = suma / len(notas)
print(media)
```

Salida esperada:

```text
7.0
```

Para saber si un valor está en la lista no hace falta recorrerla a mano: el operador `in` responde con `True` o `False`, y `index()` devuelve la posición.

```python
tareas = ['Comprar leche', 'Estudiar Python', 'Llamar a Ana']
print('Estudiar Python' in tareas)
print('Pasear' in tareas)
print(tareas.index('Llamar a Ana'))
```

Salida esperada:

```text
True
False
2
```

## Ordenar una lista

`sort()` ordena la lista **en el sitio**, es decir, cambia la propia lista y no devuelve nada:

```python
notas = [7, 4, 9, 5, 10]
notas.sort()
print(notas)
notas.sort(reverse=True)
print(notas)
```

Salida esperada:

```text
[4, 5, 7, 9, 10]
[10, 9, 7, 5, 4]
```

`sorted()` no toca la original y devuelve una lista nueva:

```python
original = ['Carlos', 'ana', 'Luis']
ordenada = sorted(original)
print(original)
print(ordenada)
```

Salida esperada:

```text
['Carlos', 'ana', 'Luis']
['Carlos', 'Luis', 'ana']
```

El orden alfabético de Python distingue mayúsculas de minúsculas: las mayúsculas van antes. Si quieres ignorar esa diferencia, `sorted()` acepta `key=str.lower`:

```python
original = ['Carlos', 'ana', 'Luis']
print(sorted(original, key=str.lower))
```

Salida esperada:

```text
['ana', 'Carlos', 'Luis']
```

`key` recibe una función que transforma cada elemento antes de compararlo. Es un argumento que se entenderá del todo cuando se estudien las funciones; por ahora basta con reconocer este uso concreto.

> **Advertencia:** `lista = lista.sort()` deja `lista` en `None`, porque `sort()` no devuelve la lista ordenada sino que la ordena en el sitio. Usa `lista.sort()` sin asignar, o `lista = sorted(lista)` si quieres una lista nueva.

## Copias y aliasing

Asignar una lista a otra variable **no crea una copia**: crea un segundo nombre para la misma lista. A eso se le llama **aliasing**.

```python
pendientes = ['Comprar leche', 'Estudiar Python']
copia = pendientes
copia.append('Llamar a Ana')
print(pendientes)
```

Salida esperada:

```text
['Comprar leche', 'Estudiar Python', 'Llamar a Ana']
```

El cambio hecho a través de `copia` aparece en `pendientes` porque ambas variables apuntan al mismo objeto. Para obtener una lista independiente hay que copiarla:

```python
pendientes = ['Comprar leche', 'Estudiar Python']
copia = pendientes.copy()
copia.append('Llamar a Ana')
print(pendientes)
print(copia)
```

Salida esperada:

```text
['Comprar leche', 'Estudiar Python']
['Comprar leche', 'Estudiar Python', 'Llamar a Ana']
```

También funcionan `pendientes[:]` y `list(pendientes)`. Las tres formas hacen una **copia superficial**: los elementos simples quedan duplicados, pero si la lista contuviera otras listas, esas listas interiores seguirían compartidas. Esa distinción se verá cuando se estudien las estructuras anidadas.

> **Consejo:** si una función o un bloque de código va a modificar una lista y no quieres afectar a la original, pasa o guarda una copia explícita. El aliasing es una fuente frecuente de cambios «que aparecen solos».

## Ejemplo guiado

**Problema:** preparar una lista de la compra, corregir un producto, eliminar otro y mostrarla numerada y ordenada.

**Datos de entrada:** una lista inicial con `pan`, `leche` y `huevos`.

**Estrategia:** añadir un producto al final con `append()`, sustituir uno por su índice, eliminar otro por valor, ordenar y recorrer con `enumerate()`.

```python
compra = ['pan', 'leche', 'huevos']

compra.append('tomate')
compra[1] = 'leche semidesnatada'
compra.remove('huevos')
compra.sort()

for posicion, producto in enumerate(compra, start=1):
    print(f'{posicion}. {producto}')
```

Salida esperada:

```text
1. leche semidesnatada
2. pan
3. tomate
```

**Lectura paso a paso:**

- `append('tomate')` deja la lista con cuatro elementos, el nuevo al final.
- `compra[1]` apunta al segundo elemento, que era `leche`; la asignación lo sustituye sin cambiar el tamaño.
- `remove('huevos')` busca ese texto y lo elimina. Si no existiera, el programa se detendría con `ValueError`.
- `sort()` ordena alfabéticamente en el sitio: `leche semidesnatada`, `pan`, `tomate`.
- `enumerate(..., start=1)` produce parejas `(1, 'leche semidesnatada')`, `(2, 'pan')` y `(3, 'tomate')`, que el bucle desempaqueta en `posicion` y `producto`.

**Modificación propuesta:** sustituye `compra.append('tomate')` por `compra.insert(0, 'tomate')` y predice en qué posición aparecerá el tomate después de ordenar.

## Laboratorio práctico

**Objetivo:** practicar las operaciones básicas de una lista y comprobar cómo cambia su tamaño.

**Archivo:** `lista_compra.py` en tu carpeta de proyecto.

**Pasos:**

1. Crea el archivo con este contenido:

   ```python
   compra = ['pan', 'leche']
   compra.append('huevos')
   compra.insert(1, 'tomate')
   compra.extend(['arroz', 'pasta'])
   compra.remove('leche')
   compra.sort()

   for posicion, producto in enumerate(compra, start=1):
       print(f'{posicion}. {producto}')

   print(f'Total de productos: {len(compra)}')
   ```

2. Guarda y ejecuta el archivo.

3. Comprueba esta salida:

   ```text
   1. arroz
   2. huevos
   3. pan
   4. pasta
   5. tomate
   Total de productos: 5
   ```

4. Cambia `compra.remove('leche')` por `compra.remove('leche entera')` y observa el error. Después vuelve a la versión correcta.

5. Añade al final `print(compra[-1])` y comprueba que muestra el último producto.

**Resultado esperado:** cinco productos ordenados, el total correcto y un `ValueError` controlado en el paso 4.

**Errores previsibles y pistas:**

- Si la salida tiene seis productos, revisa si usaste `append(['arroz', 'pasta'])` en lugar de `extend(...)`.
- Si `leche` sigue apareciendo, comprueba que la eliminación ocurre antes de imprimir.
- Si el orden no es alfabético, revisa que `sort()` se llama sin asignar el resultado a la lista.

## Errores frecuentes y depuración

| Síntoma                                                | Causa probable                                  | Cómo localizarlo y corregirlo                                       |
| ------------------------------------------------------ | ----------------------------------------------- | ------------------------------------------------------------------- |
| `IndexError: list index out of range`                  | Se accede a una posición que no existe          | Imprime `len(lista)` y recuerda que el último índice es `len - 1`   |
| `ValueError: list.remove(x): x not in list`            | El valor no está o está escrito distinto        | Comprueba con `valor in lista` y normaliza si viene del usuario     |
| La lista queda en `None`                               | Se asignó el resultado de `sort()` o `append()` | Llama al método sin asignar; usa `sorted()` si necesitas el valor   |
| Un cambio en una variable afecta a otra                | Es un alias, no una copia                       | Crea una copia con `.copy()`, `[:]` o `list(...)`                   |
| Al eliminar dentro de un `for` se saltan elementos     | La lista cambia mientras se recorre             | Recorre una copia (`for x in lista[:]`) o construye una lista nueva |
| Se añade una lista dentro de otra sin querer           | Se usó `append()` con una lista                 | Usa `extend()` para añadir los elementos uno a uno                  |
| Los números se ordenan como texto (`10` antes que `2`) | La lista contiene cadenas, no enteros           | Convierte con `int()` antes de guardar                              |

El error más silencioso de la tabla es el último: no lanza ninguna excepción, simplemente produce un resultado equivocado. Cuando una lista se llena desde `input()`, todos los valores son texto hasta que se convierten de forma explícita.

## Buenas prácticas y criterio profesional

- **Regla del lenguaje:** las listas son mutables y mantienen el orden; los métodos que modifican no devuelven la lista, sino `None`.
- **Convención aceptada:** nombrar la lista en plural (`tareas`, `notas`, `productos`) y usar `snake_case`.
- **Preferencia de estilo:** recorrer con `for elemento in lista` cuando no hace falta la posición, y con `enumerate()` cuando sí.
- **Decisión de contexto:** usar `sorted()` si la lista original debe conservarse y `sort()` si no importa reordenarla.

En un proyecto junior, la claridad de los nombres y la ausencia de índices «mágicos» importan más que la brevedad. `tareas[1]` dice poco; `tareas[indice_buscado]` o una variable con nombre explícito se lee mucho mejor.

## Ejercicios

Intenta cada ejercicio antes de abrir su solución.

### Ejercicio 1. Nivel 1 — Comprensión

Predice la salida de este fragmento y explica qué elemento elimina `pop(1)`:

```python
colores = ['rojo', 'verde', 'azul']
colores.append('amarillo')
colores.pop(1)
colores[0] = 'granate'
print(colores)
```

**Criterios de aceptación:** una lista con tres elementos y una frase que identifique el valor eliminado.

<details>
<summary>Ver la solución del ejercicio 1</summary>

#### Resolución

```text
['granate', 'azul', 'amarillo']
```

#### Por qué funciona

`append('amarillo')` deja la lista como `['rojo', 'verde', 'azul', 'amarillo']`. `pop(1)` extrae el elemento de la posición `1`, que es `verde`, y la lista queda `['rojo', 'azul', 'amarillo']`. Después, `colores[0] = 'granate'` sustituye `rojo` sin cambiar el tamaño.

#### Conceptos utilizados

- Índices que empiezan en `0`.
- `append()` para añadir al final.
- `pop()` para extraer por posición.
- Asignación a un índice.

#### Errores habituales

- Creer que `pop(1)` elimina `rojo`: la posición `0` es la primera.
- Pensar que `pop()` deja un hueco en la lista; los elementos se desplazan.
- Asignar el resultado de `pop()` a la lista en lugar de a una variable.

</details>

### Ejercicio 2. Nivel 2 — Aplicación

Escribe `notas.py` con las notas `[6, 4, 9, 7, 3]`. Calcula la media con un bucle, cuenta cuántas llegan a `5` y muestra la nota más alta sin usar `max()`.

**Criterios de aceptación:** la salida muestra `Media: 5.8`, `Aprobados: 3` y `Máxima: 9`.

<details>
<summary>Ver la solución del ejercicio 2</summary>

#### Resolución

```python
notas = [6, 4, 9, 7, 3]

suma = 0
aprobados = 0
maxima = notas[0]

for nota in notas:
    suma = suma + nota
    if nota >= 5:
        aprobados = aprobados + 1
    if nota > maxima:
        maxima = nota

media = suma / len(notas)
print(f'Media: {media}')
print(f'Aprobados: {aprobados}')
print(f'Máxima: {maxima}')
```

Salida esperada:

```text
Media: 5.8
Aprobados: 3
Máxima: 9
```

#### Por qué funciona

El bucle recorre cada nota una sola vez y actualiza tres acumuladores. `suma` empieza en `0` porque es el elemento neutro de la suma; `aprobados` también. `maxima` empieza en el primer elemento para tener un valor con el que comparar. Al final, `len(notas)` da el número de notas y la división produce `5.8`.

#### Conceptos utilizados

- Recorrido de una lista con `for`.
- Acumulador y contador.
- Búsqueda del máximo con una comparación.
- `len()` y división.

#### Errores habituales

- Inicializar `maxima = 0`: con notas negativas daría un resultado falso.
- Dividir entre un número escrito a mano en lugar de `len(notas)`.
- Contar los aprobados con `nota > 5` y excluir el `5`, que sí aprueba.

</details>

### Ejercicio 3. Nivel 3 — Transferencia

Escribe `cola.py` para gestionar la cola de una panadería. Parte de `['Ana', 'Luis', 'Marta']`, atiende al primero, añade a `Pedro` al final y muestra la cola y el número de personas que quedan.

**Criterios de aceptación:** la salida debe indicar `Atendido: Ana`, `Cola: ['Luis', 'Marta', 'Pedro']` y `Quedan: 3`.

<details>
<summary>Ver la solución del ejercicio 3</summary>

#### Resolución

```python
cola = ['Ana', 'Luis', 'Marta']

atendido = cola.pop(0)
cola.append('Pedro')

print(f'Atendido: {atendido}')
print(f'Cola: {cola}')
print(f'Quedan: {len(cola)}')
```

Salida esperada:

```text
Atendido: Ana
Cola: ['Luis', 'Marta', 'Pedro']
Quedan: 3
```

#### Por qué funciona

`pop(0)` extrae el primer elemento y desplaza el resto a la izquierda: eso es exactamente atender al primero de una cola. `append('Pedro')` añade al final, que es el último en llegar. La lista mantiene el orden de llegada y `len()` cuenta los que siguen esperando.

#### Conceptos utilizados

- `pop(0)` para extraer el primer elemento.
- `append()` para añadir al final.
- Listas como colas (FIFO: primero en entrar, primero en salir).
- `len()`.

#### Errores habituales

- Usar `pop()` sin argumento y atender al último en llegar.
- Reasignar `cola = cola.pop(0)`: la lista desaparece y solo queda el nombre.
- Añadir con `insert(0, 'Pedro')`, que lo coloca el primero en lugar del último.

</details>

### Reto opcional

Escribe `rotar.py` con la lista `[1, 2, 3, 4, 5]`. Muestra la lista rotada una posición a la izquierda y, después, una versión sin elementos repetidos de `[3, 1, 3, 2, 1, 4]` conservando el orden de la primera aparición.

**Criterio de aceptación:** la rotación produce `[2, 3, 4, 5, 1]` y la lista sin repetidos, `[3, 1, 2, 4]`.

<details>
<summary>Ver la solución del reto opcional</summary>

#### Resolución

```python
numeros = [1, 2, 3, 4, 5]
rotada = numeros[1:] + numeros[:1]
print(rotada)

repetidos = [3, 1, 3, 2, 1, 4]
sin_repetidos = []
for numero in repetidos:
    if numero not in sin_repetidos:
        sin_repetidos.append(numero)
print(sin_repetidos)
```

Salida esperada:

```text
[2, 3, 4, 5, 1]
[3, 1, 2, 4]
```

#### Por qué funciona

`numeros[1:]` toma desde el segundo elemento hasta el final y `numeros[:1]` toma solo el primero; al sumarlas con `+` se obtiene la lista rotada. En el segundo caso, el bucle comprueba con `in` si el número ya está en la lista de resultados antes de añadirlo, de modo que se conserva el orden original y se descartan las repeticiones posteriores.

#### Conceptos utilizados

- Slicing con inicio y fin.
- Concatenación de listas con `+`.
- Pertenencia con `in`.
- Construcción incremental de una lista.

#### Errores habituales

- Escribir `numeros[1] + numeros[0]` y sumar dos números en lugar de dos listas.
- Usar `remove()` dentro del recorrido y saltarse elementos.
- Ordenar antes de eliminar repetidos, con lo que se pierde el orden original.

</details>

## Integración con el proyecto longitudinal

El gestor de tareas deja atrás las tres variables sueltas. Ahora las tareas viven en una lista y las banderas en otra lista paralela:

```python
tareas = ['Comprar leche', 'Estudiar Python', 'Llamar a Ana']
hechas = [False, False, False]
```

Con esa estructura, las operaciones que antes exigían una cadena de `if`/`elif` se vuelven recorridos:

```python
for posicion, tarea in enumerate(tareas, start=1):
    estado = 'hecha' if hechas[posicion - 1] else 'pendiente'
    print(f'{posicion}. {tarea} — {estado}')
```

Para buscar una tarea se recorre la lista y se guarda su índice con una bandera. No se usa `index()` directamente porque lanza `ValueError` cuando el valor no existe, y el tratamiento de excepciones se estudia más adelante:

```python
buscada = input('Tarea a buscar: ').strip()
indice = -1
for posicion, tarea in enumerate(tareas):
    if tarea == buscada:
        indice = posicion
        break

if indice == -1:
    print('Tarea no encontrada')
else:
    print(f'Encontrada en la posición {indice + 1}')
```

Añadir es `tareas.append(nueva)` con `hechas.append(False)`; eliminar es `posicion = ...` seguido de `tareas.pop(posicion)` y `hechas.pop(posicion)`. Las dos listas deben mantenerse siempre con la misma longitud: esa es la **invariante** de esta versión y su principal debilidad. En las dos lecciones siguientes, las tuplas y los diccionarios eliminarán la necesidad de sincronizarlas a mano.

## Resumen

Ideas clave:

- Una lista es una colección ordenada y mutable; se crea con `[]` o con `list()`.
- Los índices empiezan en `0`; los negativos cuentan desde el final y el slicing devuelve una lista nueva.
- `append()`, `insert()` y `extend()` añaden; `remove()`, `pop()` y `del` eliminan.
- `sort()` ordena en el sitio y devuelve `None`; `sorted()` devuelve una lista nueva.
- Asignar una lista a otra variable crea un alias; para copiar se usa `.copy()`, `[:]` o `list(...)`.
- Recorrer con `for` y `enumerate()` evita manejar índices a mano.

Comprueba que puedes:

- Crear una lista, añadir y quitar elementos y explicar qué devuelve cada método.
- Predecir el resultado de un slicing con inicio, fin y paso.
- Detectar un aliasing y corregirlo con una copia.
- Recorrer una lista y calcular un total o un máximo con un acumulador.

## Mini-proyecto: inventario en memoria

Crea `inventario.py` para gestionar un pequeño inventario con dos listas paralelas: `productos` y `cantidades`. Debe empezar con `cuaderno` (12), `bolígrafo` (30) y `regla` (5), y ofrecer un menú con estas opciones:

1. Añadir un producto pidiendo nombre y cantidad.
2. Buscar un producto y mostrar sus unidades.
3. Actualizar la cantidad de un producto existente.
4. Eliminar un producto.
5. Salir con el centinela `fin`.

**Criterios de aceptación:**

- No se admiten nombres vacíos ni productos duplicados.
- La cantidad debe ser un entero no negativo; usa `isdigit()` para validar el texto antes de convertirlo.
- Al eliminar o añadir, las dos listas conservan la misma longitud.
- El listado muestra cada producto con su cantidad y el total de referencias.

<details>
<summary>Ver una posible solución del mini-proyecto</summary>

#### Resolución

```python
productos = ['cuaderno', 'bolígrafo', 'regla']
cantidades = [12, 30, 5]

opcion = ''
while opcion != 'fin':
    print('--- Inventario ---')
    for posicion in range(len(productos)):
        print(f'{posicion + 1}. {productos[posicion]}: {cantidades[posicion]}')
    print('1. Añadir | 2. Buscar | 3. Actualizar | 4. Eliminar | fin. Salir')
    opcion = input('Opción: ').strip().lower()

    if opcion == '1':
        nombre = input('Producto: ').strip().lower()
        if nombre == '':
            print('El nombre no puede estar vacío.')
        elif nombre in productos:
            print('Ese producto ya existe.')
        else:
            texto = input('Cantidad: ').strip()
            if not texto.isdigit():
                print('La cantidad debe ser un número entero.')
            else:
                productos.append(nombre)
                cantidades.append(int(texto))
                print(f'Añadido: {nombre}')
    elif opcion == '2':
        nombre = input('Producto a buscar: ').strip().lower()
        if nombre in productos:
            posicion = productos.index(nombre)
            print(f'{nombre}: {cantidades[posicion]} unidades')
        else:
            print('Producto no encontrado.')
    elif opcion == '3':
        nombre = input('Producto a actualizar: ').strip().lower()
        if nombre in productos:
            texto = input('Nueva cantidad: ').strip()
            if texto.isdigit():
                cantidades[productos.index(nombre)] = int(texto)
                print('Cantidad actualizada.')
            else:
                print('La cantidad debe ser un número entero.')
        else:
            print('Producto no encontrado.')
    elif opcion == '4':
        nombre = input('Producto a eliminar: ').strip().lower()
        if nombre in productos:
            posicion = productos.index(nombre)
            productos.pop(posicion)
            cantidades.pop(posicion)
            print(f'Eliminado: {nombre}')
        else:
            print('Producto no encontrado.')
    elif opcion == 'fin':
        print('Inventario cerrado.')
    else:
        print('Opción no válida.')
```

Diálogo de consola con las opciones `2`, `1`, `fin`:

```text
--- Inventario ---
1. cuaderno: 12
2. bolígrafo: 30
3. regla: 5
1. Añadir | 2. Buscar | 3. Actualizar | 4. Eliminar | fin. Salir
Opción: 2
Producto a buscar: regla
regla: 5 unidades
--- Inventario ---
1. cuaderno: 12
2. bolígrafo: 30
3. regla: 5
1. Añadir | 2. Buscar | 3. Actualizar | 4. Eliminar | fin. Salir
Opción: 1
Producto: goma
Cantidad: 8
Añadido: goma
--- Inventario ---
1. cuaderno: 12
2. bolígrafo: 30
3. regla: 5
4. goma: 8
1. Añadir | 2. Buscar | 3. Actualizar | 4. Eliminar | fin. Salir
Opción: fin
Inventario cerrado.
```

#### Por qué funciona

Las dos listas se tratan como una sola estructura: `productos[i]` y `cantidades[i]` describen el mismo artículo, y por eso toda operación que añade o elimina toca ambas listas en la misma posición. `productos.index(nombre)` devuelve la posición solo después de comprobar con `in` que el nombre existe, así que no se produce `ValueError`. La validación con `isdigit()` evita que `int()` reciba letras y detenga el programa.

#### Conceptos utilizados

- Listas paralelas e invariante de longitud.
- `append()`, `pop()` e `index()`.
- Pertenencia con `in`.
- `enumerate()` y `range(len(...))` para recorrer por posición.
- Validación de entrada con `strip()`, `lower()` e `isdigit()`.
- Menú con centinela.

#### Errores habituales

- Eliminar de una lista y olvidar la otra: las posiciones dejan de corresponderse.
- Llamar a `index()` sin comprobar antes con `in`, lo que provoca `ValueError`.
- Convertir con `int()` antes de validar y romper el programa con una entrada como `muchas`.
- Guardar el nombre sin `lower()`, de modo que `Regla` y `regla` parezcan productos distintos.
- Usar `remove()` con la cantidad en lugar del nombre.

</details>

## Tu entrega o autoevaluación

1. Ejecuta `inventario.py` y prueba a buscar `regla`, añadir `goma` con `8`, actualizarla a `10` y eliminarla.
2. Explica con tus palabras por qué las dos listas deben tener siempre la misma longitud y qué ocurriría si se desincronizaran.
3. Compara tu trabajo con la solución oculta y anota si el aliasing o el `ValueError` de `remove()` te dieron problemas.

Criterios de revisión: lista bien recorrida, métodos usados con el tipo correcto, copias cuando hace falta y mensajes claros para entradas inválidas.

**Estado:** lección «Listas», pendiente de autoevaluación. Siguiente lección: «Tuplas y desempaquetado».

## Recursos

- [More on Lists](https://docs.python.org/3/tutorial/datastructures.html#more-on-lists): referencia de los métodos de lista y ejemplos oficiales.
- [Data Structures](https://docs.python.org/3/tutorial/datastructures.html): recorrido del tutorial sobre listas, tuplas, conjuntos y diccionarios.
- [Sorting Techniques](https://docs.python.org/3/howto/sorting.html): explicación de `sort()`, `sorted()` y el argumento `key`.
