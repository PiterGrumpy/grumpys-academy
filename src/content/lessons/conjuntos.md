---
title: 'Conjuntos'
description: 'Unicidad, pertenencia, operaciones de unión, intersección y diferencia, relaciones entre conjuntos y etiquetas.'
course: python
unit: 'Colecciones de datos'
order: 21
---

# Conjuntos

## Qué es un conjunto

Un **conjunto** es una colección **sin orden** y **sin elementos repetidos**. Se usa cuando lo importante es saber si algo pertenece a un grupo o comparar grupos, no en qué posición está cada elemento.

Se escribe entre llaves, como un diccionario, pero sin pares clave–valor:

```python
frutas = {'manzana', 'pera', 'manzana', 'uva'}
print(len(frutas))
print('manzana' in frutas)
print('plátano' in frutas)
```

Salida esperada:

```text
3
True
False
```

La repetición de `manzana` no crea un elemento nuevo: el conjunto conserva una sola copia. Por eso `len()` devuelve `3` y no `4`.

El conjunto vacío **no** se escribe `{}`. Esa sintaxis crea un diccionario vacío. Para un conjunto vacío hay que usar `set()`:

```python
print(type({}))
print(type(set()))
print(set())
```

Salida esperada:

```text
<class 'dict'>
<class 'set'>
set()
```

> **Advertencia:** los conjuntos no garantizan orden. Al imprimirlos o recorrerlos, los elementos pueden aparecer en un orden distinto cada vez. Si necesitas un orden concreto para mostrar, usa `sorted(conjunto)`, que devuelve una lista ordenada.

Como no hay orden, tampoco hay índices ni slicing:

```python
frutas = {'manzana', 'pera', 'uva'}
print(frutas[0])
```

```text
TypeError: 'set' object is not subscriptable
```

## Crear y modificar un conjunto

Un conjunto es **mutable**: se pueden añadir y quitar elementos, aunque no cambiar uno por otro. Se crea con llaves, con `set()` a partir de otro iterable, o con una comprensión que se estudiará más adelante.

```python
etiquetas = set()
etiquetas.add('python')
etiquetas.add('curso')
etiquetas.add('python')
print(sorted(etiquetas))
print(len(etiquetas))
```

Salida esperada:

```text
['curso', 'python']
2
```

| Método           | Qué hace                         | Si el elemento no existe       |
| ---------------- | -------------------------------- | ------------------------------ |
| `add(valor)`     | Añade un elemento                | Lo crea                        |
| `remove(valor)`  | Elimina un elemento              | Lanza `KeyError`               |
| `discard(valor)` | Elimina un elemento si está      | No hace nada                   |
| `pop()`          | Extrae un elemento arbitrario    | Lanza `KeyError` si está vacío |
| `clear()`        | Vacía el conjunto                | —                              |
| `copy()`         | Devuelve una copia independiente | —                              |

```python
etiquetas = {'python', 'curso', 'principiante'}

etiquetas.remove('curso')
etiquetas.discard('avanzado')
print(sorted(etiquetas))
```

Salida esperada:

```text
['principiante', 'python']
```

`discard()` es la opción segura cuando el elemento puede no estar: no detiene el programa. `remove()` es preferible cuando su ausencia sería un error que conviene detectar.

`pop()` no recibe índice porque no hay orden; extrae un elemento cualquiera. No lo uses si necesitas saber cuál saldrá.

La pertenencia con `in` es la operación estrella de los conjuntos: comprobar si un valor está o no. En una lista, Python recorre los elementos hasta encontrarlo; en un conjunto, localiza el valor directamente. Esa diferencia se nota cuando la colección crece.

## Operaciones entre conjuntos

Los conjuntos permiten combinar grupos de forma muy directa. Las cuatro operaciones básicas son la unión, la intersección, la diferencia y la diferencia simétrica.

```python
python = {'Ana', 'Luis', 'Marta', 'Pedro'}
datos = {'Luis', 'Marta', 'Sofía'}

print(sorted(python | datos))
print(sorted(python & datos))
print(sorted(python - datos))
print(sorted(datos - python))
print(sorted(python ^ datos))
```

Salida esperada:

```text
['Ana', 'Luis', 'Marta', 'Pedro', 'Sofía']
['Luis', 'Marta']
['Ana', 'Pedro']
['Sofía']
['Ana', 'Pedro', 'Sofía']
```

- **Unión** `|`: todos los elementos de ambos conjuntos, sin repetir.
- **Intersección** `&`: solo los que están en los dos.
- **Diferencia** `-`: los del primero que no están en el segundo. No es conmutativa.
- **Diferencia simétrica** `^`: los que están en uno u otro, pero no en ambos.

Cada operador tiene un método equivalente, útil cuando se encadenan o cuando se prefiere un nombre explícito:

```python
print(sorted(python.union(datos)))
print(sorted(python.intersection(datos)))
print(sorted(python.difference(datos)))
print(sorted(python.symmetric_difference(datos)))
```

Los métodos devuelven conjuntos nuevos; no modifican los originales. También existen versiones que modifican el conjunto de la izquierda:

| Método                              | Efecto                                      |
| ----------------------------------- | ------------------------------------------- |
| `update(otro)`                      | Añade todos los elementos de `otro`         |
| `intersection_update(otro)`         | Deja solo los elementos presentes en `otro` |
| `difference_update(otro)`           | Quita los elementos presentes en `otro`     |
| `symmetric_difference_update(otro)` | Deja los elementos que no comparten         |

```python
a = {1, 2, 3}
a.update({3, 4})
print(sorted(a))
```

Salida esperada:

```text
[1, 2, 3, 4]
```

> **Consejo:** si necesitas conservar los conjuntos originales, usa los operadores o los métodos que devuelven un conjunto nuevo. Si solo te interesa el resultado, las versiones `_update` evitan crear un objeto intermedio.

## Relaciones entre conjuntos

Además de combinarlos, se pueden comparar. Un conjunto es **subconjunto** de otro si todos sus elementos están contenidos en él; es **superconjunto** si contiene todos los del otro.

```python
basico = {'Ana', 'Luis'}
todos = {'Ana', 'Luis', 'Marta'}

print(basico <= todos)
print(basico < todos)
print(todos >= basico)
print(basico >= todos)
print(basico.isdisjoint({'Marta', 'Sofía'}))
```

Salida esperada:

```text
True
True
True
False
True
```

- `<=` indica subconjunto, incluida la igualdad; `<` exige que sea estrictamente más pequeño.
- `>=` y `>` funcionan igual en el sentido contrario.
- `isdisjoint()` devuelve `True` cuando no comparten ningún elemento.

Estas relaciones son útiles para validar grupos: por ejemplo, comprobar que todos los alumnos de un taller básico están también en el general.

## Convertir entre listas y conjuntos

`set()` acepta cualquier iterable y elimina los duplicados. Es la forma más rápida de saber qué valores únicos hay:

```python
pedidos = ['pan', 'leche', 'pan', 'huevos', 'leche']
unicos = set(pedidos)

print(len(unicos))
print(sorted(unicos))
```

Salida esperada:

```text
3
['huevos', 'leche', 'pan']
```

El paso contrario es `list(conjunto)`, pero el orden será arbitrario. Si al eliminar duplicados necesitas conservar el orden original, no uses un conjunto: recorre la lista y añade a una lista nueva solo lo que no esté ya, como en el reto de la lección de listas.

```python
print(list({'b', 'a', 'c'}))
```

La salida puede ser `['b', 'a', 'c']`, `['a', 'b', 'c']` u otro orden. No escribas código que dependa de él.

> **Advertencia:** los elementos de un conjunto también deben ser hashables, igual que las claves de un diccionario. Un conjunto de listas falla con `TypeError: unhashable type: 'list'`; un conjunto de tuplas funciona.

## Ejemplo guiado

**Problema:** organizar dos talleres y saber quién está en ambos, quién solo va por la mañana y cuántas personas distintas hay en total.

**Datos de entrada:** dos conjuntos de nombres, uno por turno.

**Estrategia:** usar intersección para los que comparten turno, diferencia para los exclusivos y unión para el total.

```python
manana = {'Ana', 'Luis', 'Marta'}
tarde = {'Luis', 'Marta', 'Sofía'}

print(f'En ambos: {sorted(manana & tarde)}')
print(f'Solo por la mañana: {sorted(manana - tarde)}')
print(f'Solo por la tarde: {sorted(tarde - manana)}')
print(f'Total de personas: {len(manana | tarde)}')
```

Salida esperada:

```text
En ambos: ['Luis', 'Marta']
Solo por la mañana: ['Ana']
Solo por la tarde: ['Sofía']
Total de personas: 4
```

**Lectura paso a paso:**

- `manana & tarde` devuelve los nombres presentes en los dos conjuntos.
- `manana - tarde` quita de la mañana quienes también están por la tarde; por eso `Luis` y `Marta` no aparecen.
- `tarde - manana` hace lo contrario y deja solo a `Sofía`.
- `manana | tarde` reúne a todas las personas sin repetir; `len()` cuenta cuatro, no seis.
- `sorted()` convierte cada conjunto en una lista ordenada solo para mostrarla. El conjunto original no cambia.

**Modificación propuesta:** añade `'Pedro'` a `manana` y `'Ana'` a `tarde`, y predice cómo cambian las cuatro líneas.

## Laboratorio práctico

**Objetivo:** practicar `add()`, `discard()`, la pertenencia y la visualización ordenada de un conjunto.

**Archivo:** `conjuntos.py` en tu carpeta de proyecto.

**Pasos:**

1. Crea el archivo con este contenido:

   ```python
   etiquetas = {'python', 'curso'}
   etiquetas.add('principiante')
   etiquetas.discard('curso')

   print(sorted(etiquetas))
   print('python' in etiquetas)
   print(len(etiquetas))
   ```

2. Ejecuta el archivo y comprueba esta salida:

   ```text
   ['principiante', 'python']
   True
   2
   ```

3. Cambia `discard('curso')` por `remove('curso')` y comprueba que funciona igual, porque `curso` existe.

4. Cambia ahora a `remove('avanzado')` y observa el `KeyError`. Vuelve a `discard()` para comprobar que esa versión no falla.

**Resultado esperado:** dos etiquetas ordenadas al mostrarlas, pertenencia correcta y un `KeyError` controlado en el paso 4.

**Errores previsibles y pistas:**

- Si `sorted(etiquetas)` falla, revisa que `etiquetas` sea un conjunto y no una lista de listas.
- Si `add` no cambia el tamaño, puede que el elemento ya estuviera: los conjuntos no admiten duplicados.
- Si imprimes el conjunto directamente, el orden puede variar; no lo interpretes como un fallo.

## Errores frecuentes y depuración

| Síntoma                                             | Causa probable                              | Cómo localizarlo y corregirlo                                            |
| --------------------------------------------------- | ------------------------------------------- | ------------------------------------------------------------------------ |
| `{}` se comporta como diccionario                   | Esa sintaxis crea un `dict` vacío           | Usa `set()` para el conjunto vacío                                       |
| `TypeError: 'set' object is not subscriptable`      | Se intenta acceder por índice               | Los conjuntos no tienen orden; recorre o convierte con `sorted()`        |
| `KeyError` al quitar un elemento                    | `remove()` exige que el elemento exista     | Comprueba con `in` o usa `discard()`                                     |
| El orden cambia entre ejecuciones                   | Los conjuntos no garantizan orden           | Ordena solo al mostrar con `sorted()`                                    |
| `TypeError: unhashable type: 'list'`                | Se intenta meter una lista en un conjunto   | Convierte cada elemento en tupla o usa una lista de listas               |
| Faltan elementos al convertir una lista en conjunto | Había duplicados, y el conjunto los elimina | Es el comportamiento esperado; conserva la lista si necesitas duplicados |
| La unión no elimina lo que esperabas                | Se usó `-` o `&` en lugar de `              | `                                                                        | Revisa el operador: unión ` | `, intersección `&`, diferencia `-` |

> **Advertencia:** no uses `pop()` para sacar «el primero» de un conjunto. No hay primero: el elemento extraído es arbitrario y puede cambiar entre ejecuciones.

## Buenas prácticas y criterio profesional

- **Regla del lenguaje:** los conjuntos no tienen orden, no admiten duplicados y sus elementos deben ser hashables.
- **Convención aceptada:** usar conjuntos para pertenencia, unicidad y operaciones entre grupos; no para conservar orden.
- **Preferencia de estilo:** `discard()` cuando la ausencia es normal; `remove()` cuando quieres que el error se note.
- **Decisión de contexto:** si además de la unicidad necesitas posición o recorrido estable, usa una lista; si necesitas asociar valores, un diccionario.

En un proyecto junior, un conjunto bien usado simplifica comparaciones que de otro modo exigirían bucles anidados. La contrapartida es recordar que su orden no es parte del contrato.

## Ejercicios

Intenta cada ejercicio antes de abrir su solución.

### Ejercicio 1. Nivel 1 — Comprensión

Predice la salida y explica por qué `len(a | b)` es `4` y no `6`:

```python
a = {1, 2, 3}
b = {2, 3, 4}
print(sorted(a & b))
print(sorted(a - b))
print(len(a | b))
print(2 in a)
```

**Criterios de aceptación:** cuatro líneas correctas y una frase sobre la unicidad en la unión.

<details>
<summary>Ver la solución del ejercicio 1</summary>

#### Resolución

```text
[2, 3]
[1]
4
True
```

#### Por qué funciona

La intersección conserva los elementos presentes en ambos: `2` y `3`. La diferencia `a - b` deja solo lo que está en `a` y no en `b`: `1`. La unión reúne `1`, `2`, `3` y `4`, y como `2` y `3` se repiten en los dos conjuntos, se cuentan una sola vez. `in` comprueba pertenencia.

#### Conceptos utilizados

- Intersección, diferencia y unión.
- Unicidad de los conjuntos.
- Pertenencia con `in`.
- `sorted()` para mostrar en orden.

#### Errores habituales

- Esperar `[1, 2, 3, 4]` de la intersección.
- Creer que `a - b` y `b - a` son iguales.
- Sumar `len(a) + len(b)` para la unión y contar dos veces los elementos comunes.

</details>

### Ejercicio 2. Nivel 2 — Aplicación

Escribe `etiquetas.py` a partir de la lista `['python', 'curso', 'python', 'datos', 'curso']`. Convierte la lista en un conjunto, añade `'junior'`, elimina `'datos'` con `discard()`, muestra las etiquetas ordenadas y el número final.

**Criterios de aceptación:** `['curso', 'junior', 'python']` y `3`.

<details>
<summary>Ver la solución del ejercicio 2</summary>

#### Resolución

```python
lista = ['python', 'curso', 'python', 'datos', 'curso']
etiquetas = set(lista)

etiquetas.add('junior')
etiquetas.discard('datos')

print(sorted(etiquetas))
print(len(etiquetas))
```

Salida esperada:

```text
['curso', 'junior', 'python']
3
```

#### Por qué funciona

`set(lista)` elimina `python` y `curso` repetidos. `add('junior')` añade uno nuevo y `discard('datos')` quita otro sin fallar si no estuviera. `sorted()` devuelve una lista ordenada para mostrar; el conjunto sigue sin orden interno.

#### Conceptos utilizados

- Conversión de lista a conjunto.
- `add()` y `discard()`.
- Unicidad.
- `sorted()` y `len()`.

#### Errores habituales

- Usar `append()` en un conjunto: no existe.
- Usar `remove('datos')` sin comprobar que existe, aunque aquí sí está.
- Pensar que `sorted()` modifica el conjunto; devuelve una lista nueva.

</details>

### Ejercicio 3. Nivel 3 — Transferencia

Escribe `equipos.py` con dos conjuntos de jugadores. Muestra los que están en ambos equipos, los exclusivos de cada uno, el total de jugadores distintos y si los equipos no comparten a nadie.

**Datos:** `rojo = {'Ana', 'Luis', 'Marta'}` y `azul = {'Luis', 'Pedro', 'Sofía'}`.

**Criterios de aceptación:** `En ambos: ['Luis']`, `Solo rojo: ['Ana', 'Marta']`, `Solo azul: ['Pedro', 'Sofía']`, `Total: 5` y `Comparten: True`.

<details>
<summary>Ver la solución del ejercicio 3</summary>

#### Resolución

```python
rojo = {'Ana', 'Luis', 'Marta'}
azul = {'Luis', 'Pedro', 'Sofía'}

print(f'En ambos: {sorted(rojo & azul)}')
print(f'Solo rojo: {sorted(rojo - azul)}')
print(f'Solo azul: {sorted(azul - rojo)}')
print(f'Total: {len(rojo | azul)}')
print(f'Comparten: {not rojo.isdisjoint(azul)}')
```

Salida esperada:

```text
En ambos: ['Luis']
Solo rojo: ['Ana', 'Marta']
Solo azul: ['Pedro', 'Sofía']
Total: 5
Comparten: True
```

#### Por qué funciona

La intersección deja a `Luis`; las diferencias reparten a los exclusivos; la unión cuenta cinco personas distintas porque `Luis` no se duplica. `isdisjoint()` devuelve `False` cuando hay al menos un elemento común, y el `not` lo convierte en `True` para la pregunta «¿comparten?».

#### Conceptos utilizados

- Intersección, diferencias y unión.
- `isdisjoint()`.
- `not` para invertir un booleano.
- `sorted()` y `len()`.

#### Errores habituales

- Invertir `rojo - azul` y `azul - rojo`.
- Usar `isdisjoint()` sin `not` y responder lo contrario.
- Contar `len(rojo) + len(azul)` y sumar dos veces a `Luis`.

</details>

### Reto opcional

Escribe `palabras.py` con dos frases: `'python es simple'` y `'python es potente y simple'`. Obtén las palabras únicas de cada frase, las que comparten y el total de palabras distintas sin contar repetidas.

**Criterio de aceptación:** las comunes son `['es', 'python', 'simple']`; el total de únicas es `5`; solo en la segunda aparecen `['potente', 'y']`.

<details>
<summary>Ver la solución del reto opcional</summary>

#### Resolución

```python
frase1 = 'python es simple'
frase2 = 'python es potente y simple'

palabras1 = set(frase1.split())
palabras2 = set(frase2.split())

print(f'Comunes: {sorted(palabras1 & palabras2)}')
print(f'Solo en la segunda: {sorted(palabras2 - palabras1)}')
print(f'Total: {len(palabras1 | palabras2)}')
```

Salida esperada:

```text
Comunes: ['es', 'python', 'simple']
Solo en la segunda: ['potente', 'y']
Total: 5
```

#### Por qué funciona

`split()` separa cada frase por espacios y `set()` elimina las palabras repetidas. La intersección encuentra el vocabulario compartido, la diferencia muestra lo nuevo y la unión cuenta el vocabulario total sin duplicados.

#### Conceptos utilizados

- `split()` para dividir texto.
- Conversión de lista a conjunto.
- Intersección, diferencia y unión.
- `sorted()` y `len()`.

#### Errores habituales

- Aplicar `set()` a la cadena completa en lugar de a la lista de palabras: se obtendrían caracteres.
- Usar `frase1 & frase2`, que no tiene sentido porque son cadenas.
- Esperar conservar el orden de aparición; para eso haría falta una lista.

</details>

## Integración con el proyecto longitudinal

Cada tarea puede llevar **etiquetas** para clasificarla. Un conjunto es la estructura adecuada: una tarea no debería tener la etiqueta `casa` dos veces, y el orden de las etiquetas no importa.

```python
tareas = [
    {'id': 1, 'titulo': 'Comprar leche', 'hecha': False, 'etiquetas': {'casa'}},
    {'id': 2, 'titulo': 'Estudiar Python', 'hecha': False, 'etiquetas': {'estudio', 'python'}},
    {'id': 3, 'titulo': 'Llamar a Ana', 'hecha': True, 'etiquetas': {'casa', 'personal'}},
]
```

Las etiquetas de una tarea se añaden con `add()` y se quitan con `discard()`. Para obtener todas las etiquetas del tablero se acumulan en un conjunto:

```python
todas = set()
for tarea in tareas:
    todas.update(tarea['etiquetas'])

print(f'Etiquetas: {sorted(todas)}')
```

Y para filtrar las tareas que llevan una etiqueta concreta, la pertenencia se comprueba directamente:

```python
buscada = input('Etiqueta: ').strip().lower()
for tarea in tareas:
    if buscada in tarea['etiquetas']:
        print(f"{tarea['id']}. {tarea['titulo']}")
```

La consulta es inmediata y no necesita recorrer una lista de etiquetas. El `sorted()` aparece solo al mostrar, porque el orden interno del conjunto no forma parte del contrato.

## Resumen

Ideas clave:

- Un conjunto es una colección sin orden y sin duplicados; el vacío se crea con `set()`.
- `add()` añade, `discard()` quita sin fallar, `remove()` exige que el elemento exista.
- `|`, `&`, `-` y `^` calculan unión, intersección, diferencia y diferencia simétrica.
- `<=`, `>=` e `isdisjoint()` comparan grupos.
- `set(lista)` elimina duplicados, pero pierde el orden; `sorted(conjunto)` sirve para mostrar.
- Los conjuntos son ideales para pertenencia, unicidad y etiquetas.

Comprueba que puedes:

- Crear un conjunto, añadir y quitar elementos y explicar por qué no admite índices.
- Elegir entre unión, intersección y diferencia según el problema.
- Eliminar duplicados de una lista y advertir qué ocurre con el orden.
- Modelar etiquetas de una tarea con un conjunto y filtrar por ellas.

## Mini-proyecto: talleres del centro

Crea `talleres.py` para gestionar dos talleres con conjuntos de alumnos. Debe empezar con `manana = {'Ana', 'Luis', 'Marta'}` y `tarde = {'Luis', 'Marta', 'Sofía'}`, y ofrecer un menú con estas opciones:

1. Añadir un alumno a un taller (`manana` o `tarde`).
2. Quitar un alumno de un taller.
3. Mostrar quién está en ambos talleres.
4. Mostrar quién va solo por la mañana.
5. Mostrar quién va solo por la tarde.
6. Mostrar el total de alumnos distintos.
7. Comprobar si un nombre está en algún taller.
8. Salir con el centinela `fin`.

**Criterios de aceptación:**

- Los nombres vacíos no se aceptan y se normalizan con `strip()`.
- Añadir dos veces al mismo alumno al mismo taller no lo duplica.
- Quitar a alguien que no está informa sin provocar `KeyError`.
- Los listados se muestran ordenados con `sorted()`.
- El total usa la unión, no la suma de tamaños.

<details>
<summary>Ver una posible solución del mini-proyecto</summary>

#### Resolución

```python
manana = {'Ana', 'Luis', 'Marta'}
tarde = {'Luis', 'Marta', 'Sofía'}

opcion = ''
while opcion != 'fin':
    print('--- Talleres ---')
    print('1. Añadir | 2. Quitar | 3. Ambos | 4. Solo mañana | 5. Solo tarde')
    print('6. Total | 7. Comprobar | fin. Salir')
    opcion = input('Opción: ').strip().lower()

    if opcion == '1' or opcion == '2':
        nombre = input('Nombre: ').strip()
        taller = input('Taller (manana/tarde): ').strip().lower()
        if nombre == '':
            print('El nombre no puede estar vacío.')
        elif taller != 'manana' and taller != 'tarde':
            print('Taller no válido.')
        elif opcion == '1':
            if taller == 'manana':
                manana.add(nombre)
            else:
                tarde.add(nombre)
            print(f'Añadido: {nombre}')
        else:
            if taller == 'manana':
                if nombre in manana:
                    manana.remove(nombre)
                    print(f'Quitado: {nombre}')
                else:
                    print('Ese alumno no está en el taller.')
            else:
                if nombre in tarde:
                    tarde.remove(nombre)
                    print(f'Quitado: {nombre}')
                else:
                    print('Ese alumno no está en el taller.')
    elif opcion == '3':
        print(f'En ambos: {sorted(manana & tarde)}')
    elif opcion == '4':
        print(f'Solo mañana: {sorted(manana - tarde)}')
    elif opcion == '5':
        print(f'Solo tarde: {sorted(tarde - manana)}')
    elif opcion == '6':
        print(f'Total de alumnos: {len(manana | tarde)}')
    elif opcion == '7':
        nombre = input('Nombre a comprobar: ').strip()
        if nombre in manana or nombre in tarde:
            print(f'{nombre} está en algún taller.')
        else:
            print(f'{nombre} no está en ningún taller.')
    elif opcion == 'fin':
        print('Talleres cerrados.')
    else:
        print('Opción no válida.')
```

Diálogo de consola con las opciones `3`, `6` y `fin`:

```text
--- Talleres ---
1. Añadir | 2. Quitar | 3. Ambos | 4. Solo mañana | 5. Solo tarde
6. Total | 7. Comprobar | fin. Salir
Opción: 3
En ambos: ['Luis', 'Marta']
--- Talleres ---
1. Añadir | 2. Quitar | 3. Ambos | 4. Solo mañana | 5. Solo tarde
6. Total | 7. Comprobar | fin. Salir
Opción: 6
Total de alumnos: 4
--- Talleres ---
1. Añadir | 2. Quitar | 3. Ambos | 4. Solo mañana | 5. Solo tarde
6. Total | 7. Comprobar | fin. Salir
Opción: fin
Talleres cerrados.
```

#### Por qué funciona

Cada taller es un conjunto, así que añadir a alguien que ya está no lo duplica y quitar exige comprobar antes para poder informar. Los listados usan las operaciones de conjunto y ordenan solo al mostrar. La comprobación global combina dos pertenencias con `or`, y el total usa la unión para no contar dos veces a quien va a ambos turnos.

#### Conceptos utilizados

- Conjuntos mutables con `add()` y `remove()`.
- Unión, intersección y diferencias.
- Pertenencia y `or`.
- `sorted()` para presentar.
- Menú con centinela y validación.

#### Errores habituales

- Sumar `len(manana) + len(tarde)` y contar dos veces a quienes van a ambos.
- Usar `remove()` sin comprobar y provocar `KeyError`.
- Añadir el taller como parte del nombre en lugar de elegir el conjunto correcto.
- Imprimir el conjunto directamente y esperar un orden estable.

</details>

## Tu entrega o autoevaluación

1. Ejecuta `talleres.py`, consulta quién está en ambos, añade `Pedro` por la mañana y comprueba que el total sube a `5`.
2. Explica por qué el total se calcula con `|` y no sumando los tamaños de los dos conjuntos.
3. Compara tu solución con la oculta y anota si confundiste algún operador o el papel de `remove()` y `discard()`.

Criterios de revisión: operaciones de conjunto correctas, pertenencia bien comprobada, listados ordenados y total sin duplicados.

**Estado:** lección «Conjuntos», pendiente de autoevaluación. Siguiente lección: «Comprensiones».

## Recursos

- [Sets](https://docs.python.org/3/tutorial/datastructures.html#sets): introducción oficial a los conjuntos y sus operaciones.
- [Set Types — set, frozenset](https://docs.python.org/3/library/stdtypes.html#set-types-set-frozenset): referencia de métodos, operadores y relaciones.
- [Hashable](https://docs.python.org/3/glossary.html#term-hashable): qué significa que un valor pueda formar parte de un conjunto o ser clave.
