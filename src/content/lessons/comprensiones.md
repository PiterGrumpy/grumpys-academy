---
title: 'Comprensiones'
description: 'Comprensiones de listas, diccionarios y conjuntos, filtros con if, transformaciones con if/else y límites de legibilidad.'
course: python
unit: 'Colecciones de datos'
order: 22
---

# Comprensiones

## Comprensión de listas

Una **comprensión** es una forma compacta de crear una colección a partir de otra. En lugar de escribir un bucle que añade elementos a una lista vacía, se describe directamente qué se quiere obtener.

La sintaxis básica es `[expresion for elemento in iterable]`:

```python
cuadrados = [numero * numero for numero in range(1, 6)]
print(cuadrados)
```

Salida esperada:

```text
[1, 4, 9, 16, 25]
```

La misma lista se puede construir con un bucle:

```python
cuadrados = []
for numero in range(1, 6):
    cuadrados.append(numero * numero)
print(cuadrados)
```

Salida esperada:

```text
[1, 4, 9, 16, 25]
```

La comprensión hace en una línea lo que el bucle hace en tres. No es solo brevedad: al leerla de izquierda a derecha se ve primero **qué** se construye (`numero * numero`) y después **de dónde sale** (`for numero in range(1, 6)`). Esa lectura ayuda cuando la transformación es simple.

También funciona con textos y con cualquier iterable:

```python
palabras = ['hola', 'mundo']
mayusculas = [palabra.upper() for palabra in palabras]
print(mayusculas)
```

Salida esperada:

```text
['HOLA', 'MUNDO']
```

La variable `numero` o `palabra` existe solo dentro de la comprensión. Después, no queda definida en el programa, a diferencia de la variable de un `for` normal.

## Filtrar con una condición

Se puede añadir un `if` al final para quedarse solo con los elementos que cumplen una condición:

```python
pares = [numero for numero in range(1, 11) if numero % 2 == 0]
print(pares)
```

Salida esperada:

```text
[2, 4, 6, 8, 10]
```

El orden de lectura es: «toma cada `numero`, comprueba la condición y, si se cumple, añade `numero`». Si no se cumple, el elemento se descarta sin más.

Un ejemplo con textos y una condición sobre la longitud:

```python
palabras = ['sol', 'ventana', 'mar', 'biblioteca']
largas = [palabra for palabra in palabras if len(palabra) > 3]
print(largas)
```

Salida esperada:

```text
['ventana', 'biblioteca']
```

El filtro puede combinar condiciones con `and` y `or`, igual que un `if` normal:

```python
numeros = [4, 7, 10, 13, 16]
seleccion = [n for n in numeros if n > 5 and n % 2 == 0]
print(seleccion)
```

Salida esperada:

```text
[10, 16]
```

> **Consejo:** si la condición es larga, asígnala primero a una variable con un nombre claro o vuelve al bucle. Una comprensión difícil de leer pierde su ventaja.

## Transformar con `if`/`else`

Hay una diferencia importante entre un `if` **al final** y un `if`/`else` **delante del `for`**:

- Al final, el `if` **filtra**: los elementos que no cumplen no aparecen.
- Delante, el `if`/`else` **transforma**: todos los elementos aparecen, pero con un valor u otro.

```python
estados = ['par' if numero % 2 == 0 else 'impar' for numero in range(1, 6)]
print(estados)
```

Salida esperada:

```text
['impar', 'par', 'impar', 'par', 'impar']
```

Aquí no se descarta ningún número: cada uno produce un texto. La expresión condicional `A if condicion else B` debe ir antes del `for` y siempre con su `else`, porque la comprensión necesita un valor para cada elemento.

```python
precios = [12, 5, 20, 8]
etiquetas = ['caro' if precio >= 10 else 'barato' for precio in precios]
print(etiquetas)
```

Salida esperada:

```text
['caro', 'barato', 'caro', 'barato']
```

> **Advertencia:** no se puede usar `if`/`else` al final de la comprensión. `[n if n > 2 for n in numeros]` es un error de sintaxis; para transformar, el condicional va delante y lleva `else`.

## Comprensión de diccionarios

La comprensión de diccionarios usa llaves y la forma `clave: valor`:

```python
palabras = ['sol', 'luna', 'mar']
longitudes = {palabra: len(palabra) for palabra in palabras}
print(longitudes)
```

Salida esperada:

```text
{'sol': 3, 'luna': 4, 'mar': 3}
```

Es muy útil para construir un índice a partir de una lista. Por ejemplo, para pasar de una lista de tuplas a un diccionario:

```python
capitales = [('España', 'Madrid'), ('Francia', 'París'), ('Italia', 'Roma')]
por_pais = {pais: capital for pais, capital in capitales}
print(por_pais)
print(por_pais['Francia'])
```

Salida esperada:

```text
{'España': 'Madrid', 'Francia': 'París', 'Italia': 'Roma'}
París
```

También admite filtros sobre `items()`:

```python
precios = {'pan': 1.2, 'leche': 0.95, 'café': 4.5}
caros = {nombre: precio for nombre, precio in precios.items() if precio > 1}
print(caros)
```

Salida esperada:

```text
{'pan': 1.2, 'café': 4.5}
```

Si dos elementos producen la misma clave, el último sobrescribe al anterior. Esa es la misma regla que al asignar claves en un diccionario normal.

## Comprensión de conjuntos

La comprensión de conjuntos usa llaves, pero sin `clave: valor`. El resultado elimina duplicados automáticamente:

```python
palabras = ['sol', 'luna', 'mar', 'mapa', 'luna']
iniciales = {palabra[0] for palabra in palabras}
print(sorted(iniciales))
```

Salida esperada:

```text
['l', 'm', 's']
```

Como en los conjuntos normales, el orden no está garantizado; por eso se muestra con `sorted()`. La diferencia con la comprensión de diccionarios es la ausencia de dos puntos: `{x for x in ...}` produce un conjunto y `{x: y for ...}` produce un diccionario.

```python
longitudes = {len(palabra) for palabra in ['sol', 'luna', 'mar']}
print(sorted(longitudes))
```

Salida esperada:

```text
[3, 4]
```

## Anidamiento y límites de legibilidad

Una comprensión puede recorrer dos iterables a la vez. El orden de los `for` se lee de izquierda a derecha, igual que si estuvieran anidados:

```python
matriz = [[1, 2], [3, 4]]
planos = [numero for fila in matriz for numero in fila]
print(planos)
```

Salida esperada:

```text
[1, 2, 3, 4]
```

Para entenderlo, léelo como el bucle equivalente:

```python
planos = []
for fila in matriz:
    for numero in fila:
        planos.append(numero)
```

El primer `for` es el externo y el segundo el interno. Cambiar el orden cambia el resultado o provoca un error, así que conviene comprobar el equivalente con bucles cuando la comprensión se complica.

> **Advertencia:** las comprensiones anidadas de tres niveles o con varias condiciones son difíciles de depurar. En ese punto, un bucle normal con nombres claros es mejor código, aunque ocupe más líneas.

## Cuándo usar una comprensión

Una comprensión brilla cuando se cumplen estas tres condiciones:

1. Se construye una colección **nueva** a partir de otra.
2. La transformación o el filtro caben en una expresión corta.
3. No hay efectos secundarios: no se imprime, no se modifica el original, no se pide entrada.

No es el lugar adecuado para imprimir:

```python
[print(numero) for numero in range(3)]
```

Aunque funcione, crea una lista de `None` que nadie usa y oculta que el objetivo era un efecto secundario. Para eso, un `for` normal es más honesto y más claro.

## Ejemplo guiado

**Problema:** a partir de un diccionario de notas, obtener los aprobados, sus nombres y las iniciales de todo el alumnado.

**Datos de entrada:** cuatro personas con notas de `0` a `10`. Se aprueba con `5` o más.

**Estrategia:** usar una comprensión de diccionario para los aprobados, una de lista para los nombres y una de conjunto para las iniciales.

```python
notas = {'Ana': 8, 'Luis': 4, 'Marta': 9, 'Pedro': 5}

aprobados = {nombre: nota for nombre, nota in notas.items() if nota >= 5}
nombres = [nombre for nombre, nota in notas.items() if nota >= 5]
iniciales = {nombre[0] for nombre in notas}

print(aprobados)
print(nombres)
print(sorted(iniciales))
```

Salida esperada:

```text
{'Ana': 8, 'Marta': 9, 'Pedro': 5}
['Ana', 'Marta', 'Pedro']
['A', 'L', 'M', 'P']
```

**Lectura paso a paso:**

- `notas.items()` produce parejas `(nombre, nota)`, que la comprensión desempaqueta.
- La primera comprensión conserva la pareja completa cuando la nota llega a `5`.
- La segunda se queda solo con el nombre, porque la expresión anterior al `for` es `nombre`.
- La tercera recorre las claves del diccionario, toma el primer carácter y el conjunto elimina repeticiones.
- `sorted()` se usa solo al mostrar las iniciales, porque el conjunto no garantiza orden.

**Modificación propuesta:** cambia el umbral a `7` y predice qué nombres quedan. Después añade `'Sofía': 3` al diccionario y comprueba que no aparece en los aprobados.

## Laboratorio práctico

**Objetivo:** practicar las tres comprensiones y comprobar la diferencia entre filtrar y transformar.

**Archivo:** `comprensiones.py` en tu carpeta de proyecto.

**Pasos:**

1. Crea el archivo con este contenido:

   ```python
   cuadrados = [numero * numero for numero in range(1, 6)]
   pares = [numero for numero in range(1, 11) if numero % 2 == 0]
   longitudes = {palabra: len(palabra) for palabra in ['sol', 'luna']}
   iniciales = {palabra[0] for palabra in ['sol', 'luna', 'mar']}

   print(cuadrados)
   print(pares)
   print(longitudes)
   print(sorted(iniciales))
   ```

2. Ejecuta el archivo y comprueba esta salida:

   ```text
   [1, 4, 9, 16, 25]
   [2, 4, 6, 8, 10]
   {'sol': 3, 'luna': 4}
   ['l', 'm', 's']
   ```

3. Añade `print([numero for numero in range(1, 6) if numero > 3])` y comprueba que muestra `[4, 5]`.

4. Cambia la última comprensión por `[palabra[0] for palabra in ['sol', 'luna', 'mar']]` y observa que ahora es una lista con las tres iniciales, sin eliminar duplicados.

**Resultado esperado:** las cuatro colecciones correctas y la diferencia entre lista y conjunto de iniciales.

**Errores previsibles y pistas:**

- Si aparece `SyntaxError`, revisa los corchetes, las llaves y los dos puntos de la comprensión de diccionario.
- Si el filtro no descarta nada, comprueba que el `if` está al final.
- Si todas las iniciales se repiten, probablemente estás usando una lista en lugar de un conjunto.

## Errores frecuentes y depuración

| Síntoma                                             | Causa probable                                    | Cómo localizarlo y corregirlo                          |
| --------------------------------------------------- | ------------------------------------------------- | ------------------------------------------------------ |
| `SyntaxError` en una comprensión con `if`/`else`    | Falta el `else` o está colocado al final          | La forma correcta es `[A if cond else B for x in ...]` |
| Se obtiene una lista de `None`                      | Se usó una comprensión solo para imprimir         | Usa un `for` normal para efectos secundarios           |
| El resultado tiene más elementos de los esperados   | El `if` de filtro está delante en vez de al final | Coloca el filtro después del `for`                     |
| La comprensión de diccionario falla                 | Faltan los dos puntos entre clave y valor         | Escribe `{clave: valor for ...}`                       |
| Se esperaba un conjunto y se obtiene un diccionario | Se añadieron dos puntos sin querer                | Quita los dos puntos: `{x for ...}`                    |
| El orden de las iniciales cambia                    | El resultado es un conjunto                       | Ordena al mostrar con `sorted()`                       |
| Una comprensión anidada da un resultado inesperado  | Los `for` están en el orden contrario             | Escribe el bucle equivalente y compara el orden        |

> **Consejo:** cuando una comprensión no dé el resultado esperado, conviértela mentalmente en un bucle con `append()`. Si el bucle es más fácil de entender, déjalo así en el código.

## Buenas prácticas y criterio profesional

- **Regla del lenguaje:** una comprensión crea una colección nueva y su variable no queda definida fuera.
- **Convención aceptada:** usar comprensiones para transformar o filtrar en una expresión legible, no para acumular efectos secundarios.
- **Preferencia de estilo:** nombres claros para la variable del `for` y condiciones simples; si no caben, usa un bucle.
- **Decisión de contexto:** en código junior, la legibilidad manda. Una comprensión de dos líneas mal formateadas es peor que un bucle de cinco líneas claras.

La comprensión es una herramienta de expresión, no una prueba de virtuosismo. Si al leerla hay que detenerse a reconstruir el orden de los `for`, probablemente no compensa.

## Ejercicios

Intenta cada ejercicio antes de abrir su solución.

### Ejercicio 1. Nivel 1 — Comprensión

Predice las dos salidas y explica la diferencia entre el `if`/`else` y el filtro:

```python
numeros = [1, 2, 3, 4, 5]
resultado = [n * 10 if n % 2 == 0 else n for n in numeros]
print(resultado)
print([n for n in numeros if n > 2])
```

**Criterios de aceptación:** dos listas correctas y una frase que distinga transformar de filtrar.

<details>
<summary>Ver la solución del ejercicio 1</summary>

#### Resolución

```text
[1, 20, 3, 40, 5]
[3, 4, 5]
```

#### Por qué funciona

La primera comprensión recorre **todos** los números: los pares se multiplican por `10` y los impares se quedan igual, porque el condicional está delante del `for` y tiene un `else`. La segunda descarta los números que no superan `2`, porque el `if` está al final y actúa como filtro.

#### Conceptos utilizados

- Comprensión con expresión condicional.
- Filtro con `if` al final.
- Diferencia entre transformar y filtrar.

#### Errores habituales

- Poner el `if`/`else` al final y provocar un `SyntaxError`.
- Creer que la primera lista solo contiene los pares.
- Pensar que el filtro `n > 2` transforma los valores; solo elimina.

</details>

### Ejercicio 2. Nivel 2 — Aplicación

Escribe `descuentos.py` con `precios = {'pan': 2.0, 'leche': 1.0, 'cafe': 12.0}`. Crea con una comprensión un diccionario con un `10 %` de descuento y redondea a dos decimales. Después obtén con otra comprensión solo los productos que siguen costando más de `5`.

**Criterios de aceptación:** el diccionario rebajado muestra `1.8`, `0.9` y `10.8`; la selección final contiene solo `cafe`.

<details>
<summary>Ver la solución del ejercicio 2</summary>

#### Resolución

```python
precios = {'pan': 2.0, 'leche': 1.0, 'cafe': 12.0}

rebajados = {producto: round(precio * 0.9, 2) for producto, precio in precios.items()}
caros = {producto: precio for producto, precio in rebajados.items() if precio > 5}

print(rebajados)
print(caros)
```

Salida esperada:

```text
{'pan': 1.8, 'leche': 0.9, 'cafe': 10.8}
{'cafe': 10.8}
```

#### Por qué funciona

La primera comprensión transforma cada valor multiplicándolo por `0.9` y redondea el resultado para evitar decimales largos. La segunda recorre el diccionario ya rebajado y filtra por el precio final, no por el original. Ambas conservan las claves y el orden de inserción.

#### Conceptos utilizados

- Comprensión de diccionarios.
- `items()` para recorrer pares.
- `round()` para redondear.
- Filtro con `if`.

#### Errores habituales

- Filtrar sobre `precios` en lugar de `rebajados` y comparar el precio antiguo.
- Multiplicar por `0.1` en lugar de `0.9`.
- Crear una lista en vez de un diccionario y perder los nombres de producto.

</details>

### Ejercicio 3. Nivel 3 — Transferencia

Escribe `tareas_comp.py` con una lista de diccionarios de tareas (`id`, `titulo`, `hecha`, `etiquetas`). Obtén con comprensiones la lista de títulos pendientes, un diccionario `id → título` y el conjunto de todas las etiquetas.

**Criterios de aceptación:** los pendientes conservan el orden; el diccionario permite consultar por `id`; las etiquetas no se repiten y se muestran ordenadas.

<details>
<summary>Ver la solución del ejercicio 3</summary>

#### Resolución

```python
tareas = [
    {'id': 1, 'titulo': 'Comprar leche', 'hecha': False, 'etiquetas': {'casa'}},
    {'id': 2, 'titulo': 'Estudiar Python', 'hecha': True, 'etiquetas': {'estudio', 'python'}},
    {'id': 3, 'titulo': 'Llamar a Ana', 'hecha': False, 'etiquetas': {'casa', 'personal'}},
]

pendientes = [tarea['titulo'] for tarea in tareas if not tarea['hecha']]
por_id = {tarea['id']: tarea['titulo'] for tarea in tareas}
etiquetas = {etiqueta for tarea in tareas for etiqueta in tarea['etiquetas']}

print(pendientes)
print(por_id)
print(sorted(etiquetas))
```

Salida esperada:

```text
['Comprar leche', 'Llamar a Ana']
{1: 'Comprar leche', 2: 'Estudiar Python', 3: 'Llamar a Ana'}
['casa', 'estudio', 'personal', 'python']
```

#### Por qué funciona

La primera comprensión filtra por `not tarea['hecha']` y extrae el título. La segunda recorre todas las tareas y usa el `id` como clave. La tercera tiene dos `for`: el primero recorre las tareas y el segundo, sus etiquetas; el conjunto elimina las repetidas. `sorted()` ordena solo para mostrar.

#### Conceptos utilizados

- Comprensión de listas con filtro.
- Comprensión de diccionarios.
- Comprensión de conjuntos con dos `for` anidados.
- Acceso a campos de diccionarios.

#### Errores habituales

- Usar `tarea['hecha'] == False` cuando `not tarea['hecha']` es más directo.
- Invertir el orden de los `for` anidados y recorrer etiquetas antes que tareas.
- Esperar que el conjunto de etiquetas conserve el orden de aparición.

</details>

### Reto opcional

Escribe `frecuencias_comp.py` para contar las palabras de `'python es simple y python es claro'`. Muestra el conteo, un diccionario solo con las palabras repetidas, una lista de palabras de más de cinco letras y las iniciales únicas.

**Criterio de aceptación:** las repetidas son `python` y `es`; las largas, `python` y `simple`; las iniciales, `c`, `e`, `p`, `s`, `y`.

<details>
<summary>Ver la solución del reto opcional</summary>

#### Resolución

```python
texto = 'python es simple y python es claro'
conteo = {}
for palabra in texto.split():
    conteo[palabra] = conteo.get(palabra, 0) + 1

repetidas = {palabra: veces for palabra, veces in conteo.items() if veces > 1}
largas = [palabra for palabra in conteo if len(palabra) > 5]
iniciales = {palabra[0] for palabra in conteo}

print(conteo)
print(repetidas)
print(largas)
print(sorted(iniciales))
```

Salida esperada:

```text
{'python': 2, 'es': 2, 'simple': 1, 'y': 1, 'claro': 1}
{'python': 2, 'es': 2}
['python', 'simple']
['c', 'e', 'p', 's', 'y']
```

#### Por qué funciona

El bucle construye el conteo porque necesita leer y actualizar la misma clave, algo que una comprensión no puede hacer por sí sola. Las tres comprensiones posteriores solo leen ese diccionario: una filtra pares, otra filtra claves por longitud y la última extrae iniciales a un conjunto.

#### Conceptos utilizados

- Diccionario como contador.
- Comprensión de diccionarios con filtro.
- Comprensión de listas.
- Comprensión de conjuntos.

#### Errores habituales

- Intentar contar con una comprensión sin un diccionario previo.
- Usar `len(palabra) >= 5` y incluir `claro`, que tiene cinco letras.
- Contar caracteres en lugar de palabras: falta `split()`.

</details>

## Integración con el proyecto longitudinal

Con las comprensiones, el gestor de tareas gana consultas cortas y expresivas. Para obtener los títulos pendientes:

```python
pendientes = [tarea['titulo'] for tarea in tareas if not tarea['hecha']]
```

Para construir un índice por identificador y buscar sin recorrer la lista:

```python
por_id = {tarea['id']: tarea for tarea in tareas}
tarea = por_id.get(4)
if tarea is None:
    print('Tarea no encontrada')
else:
    print(tarea['titulo'])
```

Para reunir todas las etiquetas y filtrar por una:

```python
etiquetas = {etiqueta for tarea in tareas for etiqueta in tarea['etiquetas']}
de_casa = [tarea['titulo'] for tarea in tareas if 'casa' in tarea['etiquetas']]
```

Y para un resumen por estado:

```python
resumen = {
    'hechas': len([tarea for tarea in tareas if tarea['hecha']]),
    'pendientes': len([tarea for tarea in tareas if not tarea['hecha']]),
}
```

Estas expresiones sustituyen bucles de acumulación que antes ocupaban varias líneas. La próxima lección integrará todo en una versión completa del gestor y justificará cuándo conviene una lista, un diccionario o un conjunto.

## Resumen

Ideas clave:

- Una comprensión crea una lista, un diccionario o un conjunto a partir de un iterable.
- `[expr for x in ...]` transforma; `[x for x in ... if cond]` filtra.
- `[A if cond else B for x in ...]` transforma todos los elementos y exige `else`.
- `{clave: valor for ...}` crea un diccionario; `{valor for ...}` crea un conjunto.
- Los `for` anidados se leen de izquierda a derecha, como bucles externo e interno.
- Las comprensiones no sustituyen a los bucles con efectos secundarios ni a estructuras complejas.

Comprueba que puedes:

- Convertir un bucle de acumulación sencillo en una comprensión.
- Elegir entre filtro, transformación condicional y comprensión de diccionario.
- Construir un índice `id → tarea` con una comprensión.
- Decidir cuándo una comprensión es menos legible que un bucle.

## Mini-proyecto: análisis de frecuencias

Crea `frecuencias.py` para analizar el texto `'python es un lenguaje claro y python es un lenguaje versatil'`. El programa debe:

1. Contar las palabras con un diccionario y `get()`, sin distinguir mayúsculas.
2. Mostrar el conteo ordenado alfabéticamente.
3. Construir con una comprensión un diccionario solo con las palabras que aparecen más de una vez.
4. Construir con una comprensión una lista ordenada de palabras de más de cuatro letras.
5. Construir con una comprensión un conjunto de iniciales y mostrarlo ordenado.
6. Encontrar la palabra más frecuente; si hay empate, la primera que alcanzó el máximo.

**Criterios de aceptación:**

- El conteo incluye `python`, `es`, `un` y `lenguaje` con `2`, y el resto con `1`.
- Las repetidas son exactamente esas cuatro palabras.
- Las palabras largas ordenadas son `['claro', 'lenguaje', 'python', 'versatil']`.
- Las iniciales ordenadas son `['c', 'e', 'l', 'p', 'u', 'v', 'y']`.
- La más frecuente es `python`.

<details>
<summary>Ver una posible solución del mini-proyecto</summary>

#### Resolución

```python
texto = 'python es un lenguaje claro y python es un lenguaje versatil'
conteo = {}

for palabra in texto.lower().split():
    conteo[palabra] = conteo.get(palabra, 0) + 1

print('Conteo:')
for palabra in sorted(conteo):
    print(f'{palabra}: {conteo[palabra]}')

repetidas = {palabra: veces for palabra, veces in conteo.items() if veces > 1}
largas = sorted([palabra for palabra in conteo if len(palabra) > 4])
iniciales = {palabra[0] for palabra in conteo}

print(f'Repetidas: {repetidas}')
print(f'Largas: {largas}')
print(f'Iniciales: {sorted(iniciales)}')

mas_frecuente = ''
maximo = 0
for palabra, veces in conteo.items():
    if veces > maximo:
        maximo = veces
        mas_frecuente = palabra

print(f'Más frecuente: {mas_frecuente}')
```

Salida esperada:

```text
Conteo:
claro: 1
es: 2
lenguaje: 2
python: 2
un: 2
versatil: 1
y: 1
Repetidas: {'python': 2, 'es': 2, 'un': 2, 'lenguaje': 2}
Largas: ['claro', 'lenguaje', 'python', 'versatil']
Iniciales: ['c', 'e', 'l', 'p', 'u', 'v', 'y']
Más frecuente: python
```

#### Por qué funciona

El primer bucle cuenta porque necesita actualizar el diccionario en cada palabra. `lower()` unifica mayúsculas y `split()` separa por espacios. Después, cada comprensión se limita a leer el conteo: una filtra pares por frecuencia, otra filtra claves por longitud y la última extrae iniciales a un conjunto. El máximo se busca con una comparación estricta para no reemplazar la primera palabra que alcanzó el empate.

#### Conceptos utilizados

- Diccionario como contador con `get()`.
- Comprensión de diccionarios, listas y conjuntos.
- `sorted()` para ordenar claves y resultados.
- Búsqueda del máximo con dos variables.
- Normalización con `lower()` y `split()`.

#### Errores habituales

- Usar `texto.lower()` solo al imprimir y contar `Python` y `python` por separado.
- Aplicar `len(palabra) > 4` y excluir `claro`, que tiene cinco letras.
- Usar `>=` al buscar el máximo y quedarse con el último empate.
- Intentar contar con una comprensión de diccionario sin haber construido antes el conteo.
- Mostrar el conjunto de iniciales sin `sorted()` y esperar un orden estable.

</details>

## Tu entrega o autoevaluación

1. Ejecuta `frecuencias.py` y comprueba el conteo, las repetidas, las largas y las iniciales.
2. Explica por qué el conteo necesita un bucle y las tres colecciones posteriores pueden usar comprensiones.
3. Compara tu solución con la oculta y anota si confundiste el filtro con la transformación condicional.

Criterios de revisión: comprensiones correctas para cada tipo de colección, filtros bien colocados, resultados ordenados al mostrar y conteo sin duplicados.

**Estado:** lección «Comprensiones», pendiente de autoevaluación. Siguiente lección: «Elegir una estructura».

## Recursos

- [List Comprehensions](https://docs.python.org/3/tutorial/datastructures.html#list-comprehensions): sintaxis oficial y ejemplos de comprensiones de listas.
- [Dictionary Comprehensions](https://docs.python.org/3/tutorial/datastructures.html#dictionaries): construcción de diccionarios a partir de iterables.
- [Set Comprehensions](https://docs.python.org/3/tutorial/datastructures.html#sets): comprensiones de conjuntos y eliminación de duplicados.
